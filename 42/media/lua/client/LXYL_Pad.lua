--[[
    LX_SPLITSCREEN_GAMEPAD_YoTeLlevo - lo que se ve y se aprieta.

    - El cartel de "¿aceptas?" sale en la mitad de quien tiene que contestar y toma su mando: A si, B no.
    - Mientras uno carga a otro, B es bajarlo (o pedir que te baje), con el aviso de botones del juego en cada mitad.
    Para cargar no hay boton propio a proposito: se elige del menu de X, asi nadie abre un cartel sin querer en una pelea.
]]
require "LXYL_Core"
require "ISUI/ISModalDialog"
require "ISUI/ISButtonPrompt"
require "ISUI/Gamepad/JoyPadSetup"

local AC = AyudarCompanero

-- =====================================================================
-- Cartel
-- =====================================================================

LXYL.questions = {}          -- numero de jugador -> cartel abierto

local WIDTH, HEIGHT = 350, 150
local IGNORE_MS = 400        -- un boton que ya venia apretando para otra cosa no contesta

function LXYL.closeQuestion(num)
    local dialog = LXYL.questions[num]
    if not dialog then return end
    LXYL.questions[num] = nil
    dialog:destroy()         -- devuelve el mando; el original solo lo sacaba de la pantalla
end

function LXYL.ask(me, helper, onAnswer)
    local num = me:getPlayerNum()
    LXYL.closeQuestion(num)
    local text = getText("IGUI_AyudarCompanero_QuestionCarry", LXYL.nameOf(helper))
    local dialog = ISModalDialog:new(1, 1, WIDTH, HEIGHT, text, true, nil, onAnswer, num)
    dialog:initialise()
    dialog:addToUIManager()
    dialog:setX(getPlayerScreenLeft(num) + (getPlayerScreenWidth(num) - dialog:getWidth()) / 2)
    dialog:setY(getPlayerScreenTop(num) + (getPlayerScreenHeight(num) - dialog:getHeight()) / 2)
    dialog.moveWithMouse = true
    local opened = LXYL.now()
    dialog.lxUntil = opened + AC.ASK_TIMEOUT
    dialog.onJoypadDown = function(self, button)
        if LXYL.now() - opened >= IGNORE_MS then ISModalDialog.onJoypadDown(self, button) end
    end
    if getJoypadData(num) then
        dialog.prevFocus = getFocusForPlayer(num)
        setJoypadFocus(num, dialog)
    end
    LXYL.questions[num] = dialog
    LXYL.clientTick.wake()
end

-- Se cierra solo si se acabo el tiempo, si murio o si ya esta con alguien.
function LXYL.checkQuestions()
    local now = LXYL.now()
    for num = 0, 3 do
        local dialog = LXYL.questions[num]
        if dialog then
            local me = getSpecificPlayer(num)
            if now > dialog.lxUntil or not me or me:isDead() or AC.Client.myPair(me) then LXYL.closeQuestion(num) end
        end
    end
end

-- =====================================================================
-- Botones
-- =====================================================================

local function onB(prompt)
    local player = getSpecificPlayer(prompt.player)
    local pair = AC.Client.myPair(player)
    if not pair then return end
    pair.lxAsked = true      -- ya se pidio: el aviso se va, aunque todavia lo este levantando
    AC.Client.stop(false, "boton", player)
end

local function setPrompts(num)
    local player, prompt = getSpecificPlayer(num), getButtonPrompts(num)
    if not player or not prompt then return end
    local pair, role = AC.Client.myPair(player)
    if not pair then return end
    if role == "patient" then -- en andas no puede abrir puertas ni sentarse; Y, el inventario, si
        prompt:setAPrompt(nil, nil)
        prompt:setXPrompt(nil, nil)
    end
    if isPlayerDoingActionThatCanBeCancelled(player) then return end -- B sigue siendo cancelar
    if pair.lxAsked or pair.dropAt then return prompt:setBPrompt(nil, nil) end
    prompt:setBPrompt(getText("IGUI_AyudarCompanero_" .. (role == "helper" and "DropCarry" or "LetGoCarry")), onB)
end

-- El juego rehace los avisos en cada cuadro, para cada mando libre: los nuestros van despues, y solo si hay una pareja.
local updateFocus = updateJoypadFocus

function updateJoypadFocus(joypadData)
    updateFocus(joypadData)
    if not LXYL.clientTick or not LXYL.clientTick.isAwake() then return end
    if joypadData.player == nil or joypadData.focus ~= nil or JoypadState.disableControllerPrompt then return end
    local speed = UIManager.getSpeedControls()
    if speed and speed:getCurrentGameSpeed() == 0 then return end
    setPrompts(joypadData.player)
end
