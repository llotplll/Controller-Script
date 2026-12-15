
local Players = game:GetService("Players")
local ContextActionService = game:GetService("ContextActionService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local camera = workspace.CurrentCamera

local player = Players.LocalPlayer

-- timings
local speedDelay = 0.007
local comboSpeed = 0.004
local comboHold = 0.015
local rpgSpeed = speedDelay * 2.5
local snowballSlow = 0.04

task.wait(1)

local viewport = camera.ViewportSize
local CLICK_X = viewport.X / 2
local CLICK_Y = viewport.Y / 2 - 15
local LOCK_X = viewport.X - 170
local LOCK_Y = viewport.Y - 100

-------------------------------------------------
-- Red Star Spiderweb Crosshair
-------------------------------------------------

local gui = Instance.new("ScreenGui")
gui.Name = "StarWebCrosshair"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local crossX = CLICK_X
local crossY = CLICK_Y - 45

-- Star outline
local star = Instance.new("TextLabel")
star.Size = UDim2.new(0, 42, 0, 42)
star.Position = UDim2.new(0, crossX - 21, 0, crossY - 21)
star.BackgroundTransparency = 1
star.Text = "☆"
star.TextColor3 = Color3.fromRGB(255, 0, 0)
star.TextSize = 40
star.Font = Enum.Font.GothamBold
star.TextXAlignment = Enum.TextXAlignment.Center
star.TextYAlignment = Enum.TextYAlignment.Center
star.Parent = gui

-- Spiderweb container
local web = Instance.new("Frame")
web.Size = UDim2.fromOffset(20, 20)
web.Position = UDim2.fromOffset(crossX - 10, crossY - 10)
web.BackgroundTransparency = 1
web.ClipsDescendants = true
web.Parent = gui

-- Spiderweb rings
for i = 1, 3 do
    local ring = Instance.new("Frame")
    local ringSize = i * 5

    ring.Size = UDim2.fromOffset(ringSize, ringSize)
    ring.Position = UDim2.new(0.5, 0, 0.5, 0)
    ring.AnchorPoint = Vector2.new(0.5, 0.5)
    ring.BackgroundTransparency = 1
    ring.Parent = web

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = ring

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(255, 0, 0)
    stroke.Thickness = 1
    stroke.Parent = ring
end

-- Spiderweb spokes
for i = 0, 7 do
    local line = Instance.new("Frame")
    line.Size = UDim2.fromOffset(1, 10)
    line.Position = UDim2.new(0.5, 0, 0.5, 0)
    line.AnchorPoint = Vector2.new(0.5, 1)
    line.Rotation = i * 45
    line.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    line.BorderSizePixel = 0
    line.Parent = web
end


-------------------------------------------------
-- Helpers
-------------------------------------------------

local function click()
    VirtualInputManager:SendMouseButtonEvent(CLICK_X, CLICK_Y, 0, true, game, 0)
    task.wait(speedDelay)
    VirtualInputManager:SendMouseButtonEvent(CLICK_X, CLICK_Y, 0, false, game, 0)
end

local function pressAndClick(key, speed)
    VirtualInputManager:SendKeyEvent(true, key, false, game)
    task.wait(speed)
    VirtualInputManager:SendKeyEvent(false, key, false, game)
    click()
end

local function comboPress(key)
    VirtualInputManager:SendKeyEvent(true, key, false, game)
    task.wait(comboHold)
    VirtualInputManager:SendKeyEvent(false, key, false, game)
    click()
end

-------------------------------------------------
-- Snowballs
-------------------------------------------------

ContextActionService:BindAction("Snowballs", function(_, state)
    if state == Enum.UserInputState.Begin then
        pressAndClick(Enum.KeyCode.Eight, snowballSlow)
        pressAndClick(Enum.KeyCode.Nine, snowballSlow)
        pressAndClick(Enum.KeyCode.Two, snowballSlow)
    end
end, false, Enum.KeyCode.ButtonR3)

-------------------------------------------------
-- Combo
-------------------------------------------------

local holdingL3 = false

ContextActionService:BindAction("Combo", function(_, state)
    if state == Enum.UserInputState.Begin then
        holdingL3 = true

        comboPress(Enum.KeyCode.Four)
        comboPress(Enum.KeyCode.Five)
        comboPress(Enum.KeyCode.Six)
        comboPress(Enum.KeyCode.Seven)

        click()

        if not holdingL3 then
            comboPress(Enum.KeyCode.Two)
        end

    elseif state == Enum.UserInputState.End then
        holdingL3 = false
    end
end, false, Enum.KeyCode.ButtonL3)

-------------------------------------------------
-- RPG
-------------------------------------------------

ContextActionService:BindAction("RPG", function(_, state)
    if state == Enum.UserInputState.Begin then
        pressAndClick(Enum.KeyCode.One, rpgSpeed)
        pressAndClick(Enum.KeyCode.R, rpgSpeed)
        pressAndClick(Enum.KeyCode.Two, rpgSpeed)
    end
end, false, Enum.KeyCode.ButtonL1)

-------------------------------------------------
-- Grenade
-------------------------------------------------

ContextActionService:BindAction("Grenade", function(_, state)
    if state == Enum.UserInputState.Begin then
        pressAndClick(Enum.KeyCode.Three, speedDelay)
        pressAndClick(Enum.KeyCode.Two, speedDelay)
    end
end, false, Enum.KeyCode.ButtonR1)

-------------------------------------------------
-- Taser
-------------------------------------------------

ContextActionService:BindAction("Taser", function(_, state)
    if state == Enum.UserInputState.Begin then

        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Zero, false, game)
        task.wait(speedDelay)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Zero, false, game)
        click()

        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Two, false, game)
        task.wait(speedDelay)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Two, false, game)
        click()

    end
end, false, Enum.KeyCode.DPadRight)

-------------------------------------------------
-- Off
-------------------------------------------------

ContextActionService:BindAction("Off", function(_, state)
    if state == Enum.UserInputState.Begin then
        pressAndClick(Enum.KeyCode.Two, speedDelay)
    end
end, false, Enum.KeyCode.DPadDown)

-------------------------------------------------
-- Lock
-------------------------------------------------

ContextActionService:BindAction("Lock", function(_, state)
    if state == Enum.UserInputState.Begin then

        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.G, false, game)
        task.wait(speedDelay)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.G, false, game)

        VirtualInputManager:SendMouseButtonEvent(LOCK_X, LOCK_Y, 0, true, game, 0)
        task.wait(speedDelay)
        VirtualInputManager:SendMouseButtonEvent(LOCK_X, LOCK_Y, 0, false, game, 0)

    end
end, false, Enum.KeyCode.ButtonY)
