-- LX_SPLITSCREEN_GAMEPAD_YoTeLlevo: lee el ORIGINAL de Yo Te Llevo instalado
-- (media/lua/server/AyudarCompanero/Server.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_yotellevo_split.py: no editar a mano.
require "LXYL_Core"

return LXYL.LoadPatched("media/lua/server/AyudarCompanero/Server.lua", {
    {
        id = "servidor_en_la_misma_pc",
        group = "local",
        count = 1,
        find = [=[
if not isServer() then return end
]=],
        repl = [=[
if isClient() then return end
]=],
    },
    {
        id = "servidor_jugadores_y_reloj",
        group = "local",
        count = 1,
        find = [=[
local function now() return getTimestampMs() end
]=],
        repl = [=[
local getPlayerByOnlineID = LXYL.find
local function now() return LXYL.now() end
]=],
    },
    {
        id = "servidor_habla_con_un_jugador",
        group = "local",
        count = 1,
        find = [=[
local function tell(player, cmd, args) sendServerCommand(player, AC.MODULE, cmd, args) end
]=],
        repl = [=[
local function tell(player, cmd, args) LXYL.tell(player, cmd, args) end
]=],
    },
    {
        id = "servidor_avisa_parejas",
        group = "local",
        count = 1,
        find = [=[
    sendServerCommand(AC.MODULE, "state", { list = stateList() })
]=],
        repl = [=[
    LXYL.tellAll("state", { list = stateList() })
]=],
    },
    {
        id = "servidor_solo_cuando_hace_falta",
        group = "local",
        count = 1,
        find = [=[
    if module == AC.MODULE and Commands[cmd] and player then Commands[cmd](player, args) end
]=],
        repl = [=[
    if module == AC.MODULE and Commands[cmd] and player then
        Commands[cmd](player, args)
        LXYL.serverTick.wake()
    end
]=],
    },
    {
        id = "servidor_reloj_propio",
        group = "local",
        count = 1,
        find = [=[
Events.OnTick.Add(Server.onTick)]=],
        repl = [=[
LXYL.startServer(Server)]=],
    },
    {
        id = "heridos_solo_en_red",
        group = "local",
        count = 1,
        find = [=[
    if t >= Server.nextHurt then
]=],
        repl = [=[
    if t >= Server.nextHurt and isServer() then
]=],
    },
    {
        id = "sin_reenvios_en_la_misma_pc",
        count = 1,
        find = [=[
    if #Server.pairs > 0 and t >= Server.nextState then sendState() end
]=],
        repl = [=[
    if #Server.pairs > 0 and t >= Server.nextState and isServer() then sendState() end
]=],
    },
    {
        id = "avisar_si_no_contesta",
        count = 1,
        find = [=[
        if ask.untilMs >= t then alive[id] = ask end
]=],
        repl = [=[
        local helper = ask.untilMs < t and find(ask.h, ask.hu)
        if ask.untilMs >= t then alive[id] = ask elseif helper then info(helper, "Declined") end
]=],
    },
})
