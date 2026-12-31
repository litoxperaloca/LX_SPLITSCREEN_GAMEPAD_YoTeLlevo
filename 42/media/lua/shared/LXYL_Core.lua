--[[
    LX_SPLITSCREEN_GAMEPAD_YoTeLlevo - nucleo (global LXYL)

    Los archivos de este mod que viven en la MISMA ruta que uno de Yo Te Llevo (AyudarCompanero/Client.lua y Server.lua)
    leen el ORIGINAL instalado, le aplican reemplazos literales verificados y lo ejecutan en memoria (LXYL_Patch). Nada
    del autor se redistribuye ni se pisa en disco.

    El original es solo para servidores: un lado cliente por PC, con un solo jugador, y un lado servidor aparte. En
    pantalla partida no hay servidor, asi que aca esta lo que le falta: quien es cada jugador, como se hablan los dos
    lados en la misma PC, y cuando trabaja cada uno. LXYL_Pad (cliente) tiene el cartel y los botones del mando.
]]

LXYL = LXYL or {}

require("LXYL_Patch").install(LXYL, require("LXYL_Target"), "LoadPatched")

local MODULE = "AyudarCompanero"

-- Sin servidor: un jugador o pantalla partida. El cliente y el "servidor" del original son esta misma PC.
-- No cambia durante una partida, y al salir al menu el juego recarga todo el Lua: se pregunta una sola vez.
local alone = nil

function LXYL.isLocal()
    if alone == nil then alone = not isClient() and not isServer() end
    return alone
end

-- =====================================================================
-- Jugadores
-- =====================================================================

-- Sin servidor el juego no tiene lista de conectados, y el id de cada jugador es su lugar en la pantalla (0 a 3).
function LXYL.find(id)
    if not LXYL.isLocal() then return getPlayerByOnlineID(id) end
    if type(id) ~= "number" or id < 0 or id >= getNumActivePlayers() then return nil end
    return getSpecificPlayer(id)
end

-- Los demas jugadores. Los NPC que ocupan un lugar de jugador no cuentan: no pueden contestar.
function LXYL.others(me)
    local list = {}
    if LXYL.isLocal() then
        for i = 0, getNumActivePlayers() - 1 do
            local other = getSpecificPlayer(i)
            if other and other ~= me and not other:isNpc() then list[#list + 1] = other end
        end
        return list
    end
    local online = getOnlinePlayers()
    for i = 0, online:size() - 1 do
        local other = online:get(i)
        if other ~= me then list[#list + 1] = other end
    end
    return list
end

-- Sin servidor los dos se llaman "Bob" para el juego: se usa el nombre del personaje.
function LXYL.nameOf(player)
    local desc = LXYL.isLocal() and player:getDescriptor()
    return desc and desc:getForename() .. " " .. desc:getSurname() or player:getDisplayName()
end

-- =====================================================================
-- Mensajes entre los dos lados
-- =====================================================================

-- El original no decia quien mandaba la orden, y siempre contaba como del primer jugador de la PC.
function LXYL.send(player, cmd, args)
    player = player or getPlayer()
    if player then sendClientCommand(player, MODULE, cmd, args) end
end

-- "to" dice a cual de los jugadores de esa PC le habla.
function LXYL.tell(player, cmd, args)
    args.to = player:getOnlineID()
    if LXYL.isLocal() then return AyudarCompanero.Client.onCommand(MODULE, cmd, args) end
    sendServerCommand(player, MODULE, cmd, args)
end

function LXYL.tellAll(cmd, args)
    if LXYL.isLocal() then return AyudarCompanero.Client.onCommand(MODULE, cmd, args) end
    sendServerCommand(MODULE, cmd, args)
end

function LXYL.addressee(args)
    local player = args.to and LXYL.find(args.to)
    if player and player:isLocalPlayer() then return player end
    return getPlayer()
end

-- =====================================================================
-- Reloj
-- =====================================================================

-- Las fases de la animacion se cuentan con la hora de la PC. En una partida local hay pausa, y la animacion se detiene
-- pero la hora no: al volver, levantar o bajar se salteaba. Aca la hora no avanza mas que esto entre dos consultas.
local MAX_STEP_MS = 250
local clock, last = nil, nil

function LXYL.now()
    local t = getTimestampMs()
    if not LXYL.isLocal() then return t end
    clock = clock and clock + math.min(MAX_STEP_MS, math.max(0, t - last)) or t
    last = t
    return clock
end

-- =====================================================================
-- Trabajar solo cuando hace falta
-- =====================================================================

function LXYL.any(list)
    for _ in pairs(list) do return true end
    return false
end

-- Engancha fn a OnTick al despertarlo y lo saca cuando busy() dice que no queda nada.
function LXYL.ticker(fn, busy)
    local awake, tick = false, nil
    tick = function()
        fn()
        if busy() then return end
        awake = false
        Events.OnTick.Remove(tick)
    end
    return {
        wake = function()
            if awake then return end
            awake = true
            Events.OnTick.Add(tick)
        end,
        isAwake = function() return awake end,
    }
end

-- Lado servidor: parejas y pedidos. En un servidor de verdad ademas avisa quien esta herido, asi que no descansa.
function LXYL.startServer(server)
    LXYL.serverTick = LXYL.ticker(server.onTick, function()
        return isServer() or #server.pairs > 0 or LXYL.any(server.asks)
    end)
    LXYL.serverTick.wake()
end

-- Lado cliente: parejas y carteles abiertos.
function LXYL.startClient(client)
    LXYL.clientTick = LXYL.ticker(function()
        client.onTick()
        LXYL.checkQuestions()
    end, function() return LXYL.any(client.pairs) or LXYL.any(LXYL.questions) end)
end

-- =====================================================================
-- Mientras lo cargan
-- =====================================================================

-- El original solo sabe quien esta herido por lo que le cuenta el servidor. Sin servidor se mira en el momento.
function LXYL.isHurt(client, player)
    if LXYL.isLocal() then return AyudarCompanero.legHurt(player) end
    return client.hurt[player:getOnlineID()] == true
end

-- Escribe una variable de animacion solo si cambio (nil = borrarla). seen: lo ultimo escrito en ese personaje.
function LXYL.var(seen, player, name, value)
    local wanted = value or false
    if seen[name] == wanted then return end
    seen[name] = wanted
    if value then player:setVariable(name, value) else player:clearVariable(name) end
end

-- Quien carga: con mando, apuntar es mover el stick derecho, y el original lo toma como "bajarlo". Con mando se baja con
-- B; con teclado y mouse sigue siendo apuntar.
function LXYL.holdAim(player) player:setIgnoreAimingInput(player:getJoypadBind() ~= -1) end

-- El juego deja de leer los controles del cargado: si justo apuntaba, quedaba apuntando todo el viaje.
function LXYL.dropAim(player) player:setIgnoreAimingInput(true) end

function LXYL.freeAim(player)
    if player:isLocalPlayer() then player:setIgnoreAimingInput(false) end
end
