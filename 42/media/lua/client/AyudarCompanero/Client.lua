-- LX_SPLITSCREEN_GAMEPAD_YoTeLlevo: lee el ORIGINAL de Yo Te Llevo instalado
-- (media/lua/client/AyudarCompanero/Client.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_yotellevo_split.py: no editar a mano.
require "LXYL_Core"
require "LXYL_Pad"

return LXYL.LoadPatched("media/lua/client/AyudarCompanero/Client.lua", {
    {
        id = "cliente_jugadores_y_reloj",
        group = "local",
        count = 1,
        find = [=[
local Client = { pairs = {}, hurt = {}, stopSent = 0 }
]=],
        repl = [=[
local Client = { pairs = {}, hurt = {}, stopSent = {} }
local getPlayerByOnlineID, getTimestampMs = LXYL.find, LXYL.now
]=],
    },
    {
        id = "ordenes_con_su_jugador",
        group = "local",
        count = 1,
        find = [=[
local function send(cmd, args) sendClientCommand(AC.MODULE, cmd, args or {}) end
]=],
        repl = [=[
local function send(cmd, args, player) LXYL.send(player, cmd, args or {}) end
]=],
    },
    {
        id = "pareja_de_cada_jugador",
        group = "local",
        count = 1,
        find = [=[
function Client.myPair()
    local me = getPlayer()
]=],
        repl = [=[
function Client.myPair(me)
    me = me or getPlayer()
]=],
    },
    {
        id = "pedir_con_su_jugador",
        group = "local",
        count = 1,
        find = [=[
function Client.ask(target)
    send("ask", { id = target:getOnlineID() })
]=],
        repl = [=[
function Client.ask(target, me)
    send("ask", { id = target:getOnlineID() }, me)
]=],
    },
    {
        id = "soltar_con_su_jugador",
        group = "local",
        count = 1,
        find = [=[
function Client.stop(now, why)
    local t = getTimestampMs()
    if t - Client.stopSent < 1000 then return end
    Client.stopSent = t
    local pr = Client.myPair()
]=],
        repl = [=[
function Client.stop(now, why, player)
    player = player or getPlayer()
    local t, sent = getTimestampMs(), Client.stopSent[player]
    if sent and t - sent.t < 1000 and (sent.now or now ~= true) then return end
    Client.stopSent[player] = { t = t, now = now == true }
    local pr = Client.myPair(player)
]=],
    },
    {
        id = "soltar_manda_su_jugador",
        group = "local",
        count = 1,
        find = [=[
    send("stop", { now = now == true })
]=],
        repl = [=[
    send("stop", { now = now == true }, player)
]=],
    },
    {
        id = "liberar_la_mira",
        group = "mira",
        count = 1,
        find = [=[
    o:clearVariable("AC_Gait")
]=],
        repl = [=[
    o:clearVariable("AC_Gait")
    LXYL.freeAim(o)
]=],
    },
    {
        id = "despertar_con_parejas",
        group = "local",
        count = 1,
        find = [=[
    Client.pairs = fresh
]=],
        repl = [=[
    Client.pairs = fresh
    LXYL.clientTick.wake()
]=],
    },
    {
        id = "estado_una_vez_por_cuadro_caida",
        group = "estados",
        count = 1,
        find = [=[
local function fell(o)
    return o:isKnockedDown() or o:isBumpFall() or FALLS[o:getCurrentActionContextStateName()] == true
]=],
        repl = [=[
local function fell(o, s)
    return o:isKnockedDown() or o:isBumpFall() or FALLS[s] == true
]=],
    },
    {
        id = "estado_una_vez_por_cuadro_golpe",
        group = "estados",
        count = 1,
        find = [=[
local function hurt(o)
    local s = o:getCurrentActionContextStateName()
]=],
        repl = [=[
local function hurt(o, s)
]=],
    },
    {
        id = "estado_una_vez_por_cuadro",
        group = "estados",
        count = 1,
        find = [=[
    local phase = settle(pr, h, p, t)
]=],
        repl = [=[
    local phase = settle(pr, h, p, t)
    local hs, ps = h:getCurrentActionContextStateName(), p:getCurrentActionContextStateName()
]=],
    },
    {
        id = "estado_en_golpes_y_caidas",
        group = "estados",
        count = 1,
        find = [=[
    local hit = hurt(h)
]=],
        repl = [=[
    local hit = hurt(h, hs)
]=],
    },
    {
        id = "estado_en_perder",
        group = "estados",
        count = 1,
        find = [=[
    local lose = fell(h) or fell(p) or ((phase == "lift" or phase == "drop") and (hit or hurt(p)))
]=],
        repl = [=[
    local lose = fell(h, hs) or fell(p, ps) or ((phase == "lift" or phase == "drop") and (hit or hurt(p, ps)))
]=],
    },
    {
        id = "estado_en_el_paso",
        group = "estados",
        count = 1,
        find = [=[
    local gait = hit and "hit" or GAITS[h:getCurrentActionContextStateName()] or "idle"
]=],
        repl = [=[
    local gait = hit and "hit" or GAITS[hs] or "idle"
]=],
    },
    {
        id = "registro_sin_armar_texto_por_cuadro",
        group = "estados",
        count = 1,
        find = [=[
        local s = h:getCurrentActionContextStateName() .. "/" .. p:getCurrentActionContextStateName()
        if pr.clip == phase and pr.states ~= s then AC.log("cambio de estado en", phase, pr.states, "->", s) end
        pr.clip, pr.states = phase, s
]=],
        repl = [=[
        if pr.clip == phase and (pr.hs ~= hs or pr.ps ~= ps) then
            AC.log("cambio de estado en", phase, pr.hs .. "/" .. pr.ps, "->", hs .. "/" .. ps)
        end
        pr.clip, pr.hs, pr.ps = phase, hs, ps
]=],
    },
    {
        id = "sin_revisar_paredes_en_la_misma_pc",
        count = 1,
        find = [=[
        if not p:isLocalPlayer() then
            put(p, hx, hy, hz)]=],
        repl = [=[
        if LXYL.isLocal() or not p:isLocalPlayer() then
            put(p, hx, hy, hz)]=],
    },
    {
        id = "variables_solo_si_cambian_parado",
        group = "variables",
        count = 1,
        find = [=[
        face(p, angle + 180)
        h:clearVariable("AC_Role")
]=],
        repl = [=[
        face(p, angle + 180)
        LXYL.var(pr.hSeen, h, "AC_Role", nil)
]=],
    },
    {
        id = "variables_solo_si_cambian_cargando",
        group = "variables",
        count = 1,
        find = [=[
        if phase == "set" then h:clearVariable("AC_Role") else h:setVariable("AC_Role", "carrier") end
]=],
        repl = [=[
        LXYL.var(pr.hSeen, h, "AC_Role", phase ~= "set" and "carrier" or nil)
]=],
    },
    {
        id = "variables_solo_si_cambian",
        group = "variables",
        count = 1,
        find = [=[
    h:setVariable("AC_Phase", phase)
    p:setVariable("AC_Role", "carried")
    p:setVariable("AC_Phase", phase == "ready" and "stand" or phase)
    p:setVariable("AC_Gait", gait)
]=],
        repl = [=[
    LXYL.var(pr.hSeen, h, "AC_Phase", phase)
    LXYL.var(pr.pSeen, p, "AC_Role", "carried")
    LXYL.var(pr.pSeen, p, "AC_Phase", phase == "ready" and "stand" or phase)
    LXYL.var(pr.pSeen, p, "AC_Gait", gait)
]=],
    },
    {
        id = "variables_de_un_personaje_nuevo",
        group = "variables",
        count = 1,
        find = [=[
    pr.hObj, pr.pObj = h, p
]=],
        repl = [=[
    if pr.hObj ~= h then pr.hSeen = {} end
    if pr.pObj ~= p then pr.pSeen = {} end
    pr.hObj, pr.pObj = h, p
]=],
    },
    {
        id = "mando_no_baja_al_apuntar",
        group = "mira",
        count = 1,
        find = [=[
        local free = phase == "hold" and not pr.dropAt
]=],
        repl = [=[
        local free = phase == "hold" and not pr.dropAt
        LXYL.holdAim(h)
]=],
    },
    {
        id = "cargado_no_queda_apuntando",
        group = "mira",
        count = 1,
        find = [=[
        p:setBlockMovement(true)
]=],
        repl = [=[
        p:setBlockMovement(true)
        LXYL.dropAim(p)
]=],
    },
    {
        id = "caida_suelta_quien_carga",
        group = "local",
        count = 1,
        find = [=[
return Client.stop(true, lose and "golpe o caida" or AC.unfit(h)) end
]=],
        repl = [=[
return Client.stop(true, lose and "golpe o caida" or AC.unfit(h), h) end
]=],
    },
    {
        id = "apuntar_suelta_quien_carga",
        group = "local",
        count = 1,
        find = [=[
Client.stop(false, "apunta")]=],
        repl = [=[
Client.stop(false, "apunta", h)]=],
    },
    {
        id = "caida_suelta_el_cargado",
        group = "local",
        count = 1,
        find = [=[
            Client.stop(true, lose and "golpe o caida" or AC.unfit(p) or "trabada")
]=],
        repl = [=[
            Client.stop(true, lose and "golpe o caida" or AC.unfit(p) or "trabada", p)
]=],
    },
    {
        id = "contesta_su_jugador",
        group = "local",
        count = 1,
        find = [=[
    send("answer", { ok = button.internal == "YES" })
    Client.modal = nil
]=],
        repl = [=[
    LXYL.questions[button.player] = nil
    send("answer", { ok = button.internal == "YES" }, getSpecificPlayer(button.player))
]=],
    },
    {
        id = "cartel_en_su_mitad",
        group = "local",
        count = 1,
        find = [=[
    local helper, me = getPlayerByOnlineID(args.id), getPlayer()
    if not helper or not me then return end
]=],
        repl = [=[
    local helper, me = getPlayerByOnlineID(args.id), LXYL.addressee(args)
    if not helper or not me then return end
    if LXYL.ask then return LXYL.ask(me, helper, onAnswer) end
]=],
    },
    {
        id = "aviso_a_su_jugador",
        group = "local",
        count = 1,
        find = [=[
    elseif cmd == "info" and getPlayer() then
        getPlayer():setHaloNote(]=],
        repl = [=[
    elseif cmd == "info" and LXYL.addressee(args) then
        LXYL.addressee(args):setHaloNote(]=],
    },
    {
        id = "menu_de_cada_jugador",
        group = "local",
        count = 1,
        find = [=[
    if test or not isClient() then return end
    local me = getSpecificPlayer(playerNum)
    if not me or me ~= getPlayer() then return end
    local _, role = Client.myPair()
    if role then
]=],
        repl = [=[
    local me = getSpecificPlayer(playerNum)
    if not me then return end
    local _, role = Client.myPair(me)
    if role then
        if test then return ISWorldObjectContextMenu.setTest() end
]=],
    },
    {
        id = "menu_suelta_su_jugador",
        group = "local",
        count = 1,
        find = [=[
false, Client.stop, "menu")
]=],
        repl = [=[
false, Client.stop, "menu", me)
]=],
    },
    {
        id = "menu_busca_en_la_misma_pc",
        group = "local",
        count = 1,
        find = [=[
    local online = getOnlinePlayers()
    for i = 0, online:size() - 1 do
        local other = online:get(i)
        if other ~= me and Client.hurt[other:getOnlineID()] and not other:isInvisible() and not AC.unfit(other) and AC.near(me, other, AC.ASK_RANGE) then
            context:addOption(getText("IGUI_AyudarCompanero_Carry", other:getDisplayName()), other, Client.ask)
]=],
        repl = [=[
    for _, other in ipairs(LXYL.others(me)) do
        if AC.near(me, other, AC.ASK_RANGE) and not other:isInvisible() and not AC.unfit(other) and LXYL.isHurt(Client, other) then
            if test then return ISWorldObjectContextMenu.setTest() end
            context:addOption(getText("IGUI_AyudarCompanero_Carry", LXYL.nameOf(other)), other, Client.ask, me)
]=],
    },
    {
        id = "cliente_reloj_propio",
        group = "local",
        count = 1,
        find = [=[
Events.OnTick.Add(Client.onTick)
Events.OnTick.Add(Client.closeOldModal)
]=],
        repl = [=[
LXYL.startClient(Client)
]=],
    },
})
