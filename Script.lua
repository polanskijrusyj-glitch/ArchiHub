
-- =====================================
--          ARCHI HUB V1.0
--          STEAL A BRAINROT
-- =====================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local parent = (gethui and gethui()) or player:WaitForChild("PlayerGui")

local old = parent:FindFirstChild("ArchiHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "ArchiHub"
gui.ResetOnSpawn = false
gui.Parent = parent

local gold = Color3.fromRGB(255, 195, 85)
local caramel = Color3.fromRGB(177, 105, 48)
local dark = Color3.fromRGB(24, 19, 16)

-- MAIN WINDOW

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(390, 350)
frame.Position = UDim2.new(0.5, -195, 0.5, -175)
frame.BackgroundColor3 = dark
frame.ClipsDescendants = true
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 18)

local outline = Instance.new("UIStroke")
outline.Color = gold
outline.Thickness = 2
outline.Parent = frame

-- ARCHI STRIPES

local stripeColors = {
    Color3.fromRGB(100, 54, 29),
    Color3.fromRGB(190, 119, 57),
    Color3.fromRGB(235, 180, 110),
    Color3.fromRGB(130, 73, 38),
    Color3.fromRGB(220, 160, 90)
}

for i = 1, 16 do
    local stripe = Instance.new("Frame")
    stripe.Size = UDim2.new(0, 7, 1, 0)
    stripe.Position = UDim2.new(0, i * 26, 0, 0)
    stripe.BackgroundColor3 =
        stripeColors[(i - 1) % #stripeColors + 1]
    stripe.BackgroundTransparency = 0.78
    stripe.BorderSizePixel = 0
    stripe.Rotation = 12
    stripe.Parent = frame
end

-- HEADER

local header = Instance.new("TextButton")
header.Size = UDim2.new(1, -60, 0, 55)
header.Position = UDim2.fromOffset(12, 4)
header.BackgroundTransparency = 1
header.Text = "🐶 ARCHI HUB"
header.TextColor3 = gold
header.TextSize = 26
header.Font = Enum.Font.GothamBlack
header.Parent = frame

-- CLOSE

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(32, 32)
close.Position = UDim2.new(1, -43, 0, 12)
close.BackgroundColor3 = Color3.fromRGB(130, 45, 35)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.TextSize = 17
close.Font = Enum.Font.GothamBold
close.Parent = frame

Instance.new("UICorner", close).CornerRadius =
    UDim.new(0, 8)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- DRAGGING

local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = frame.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        frame.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- SUBTITLE

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -30, 0, 30)
subtitle.Position = UDim2.fromOffset(15, 60)
subtitle.BackgroundTransparency = 1
subtitle.Text = "✦ PREMIUM CODE AUTOMATION ✦"
subtitle.TextColor3 = Color3.fromRGB(240, 205, 155)
subtitle.Font = Enum.Font.GothamBold
subtitle.TextSize = 15
subtitle.Parent = frame

-- CODE INPUT

local codeInput = Instance.new("TextBox")
codeInput.Size = UDim2.new(1, -40, 0, 48)
codeInput.Position = UDim2.fromOffset(20, 105)
codeInput.BackgroundColor3 = Color3.fromRGB(43, 34, 26)
codeInput.TextColor3 = Color3.new(1, 1, 1)
codeInput.PlaceholderText = "Developer code..."
codeInput.PlaceholderColor3 =
    Color3.fromRGB(180, 160, 140)
codeInput.ClearTextOnFocus = false
codeInput.Font = Enum.Font.GothamBold
codeInput.TextSize = 17
codeInput.Parent = frame

Instance.new("UICorner", codeInput).CornerRadius =
    UDim.new(0, 10)

-- SPEED

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, -40, 0, 25)
speedLabel.Position = UDim2.fromOffset(20, 162)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "DELAY BETWEEN PARTS (SECONDS)"
speedLabel.TextColor3 = gold
speedLabel.Font = Enum.Font.GothamBold
speedLabel.TextSize = 12
speedLabel.Parent = frame

local speed = Instance.new("TextBox")
speed.Size = UDim2.new(1, -40, 0, 35)
speed.Position = UDim2.fromOffset(20, 188)
speed.BackgroundColor3 = Color3.fromRGB(43, 34, 26)
speed.TextColor3 = Color3.new(1, 1, 1)
speed.Text = "0.01"
speed.Font = Enum.Font.Gotham
speed.TextSize = 16
speed.Parent = frame

Instance.new("UICorner", speed).CornerRadius =
    UDim.new(0, 8)

-- STATUS

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -40, 0, 30)
status.Position = UDim2.fromOffset(20, 230)
status.BackgroundTransparency = 1
status.Text = "● READY"
status.TextColor3 = Color3.fromRGB(100, 230, 120)
status.Font = Enum.Font.GothamBold
status.TextSize = 15
status.Parent = frame

-- START BUTTON

local start = Instance.new("TextButton")
start.Size = UDim2.new(1, -40, 0, 42)
start.Position = UDim2.fromOffset(20, 270)
start.BackgroundColor3 = caramel
start.Text = "⚡ START INPUT"
start.TextColor3 = Color3.new(1, 1, 1)
start.Font = Enum.Font.GothamBlack
start.TextSize = 17
start.Parent = frame

Instance.new("UICorner", start).CornerRadius =
    UDim.new(0, 10)

-- FOOTER

local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, -20, 0, 25)
footer.Position = UDim2.fromOffset(10, 317)
footer.BackgroundTransparency = 1
footer.Text = "🐾 ARCHI HUB • MADE WITH LOVE"
footer.TextColor3 = gold
footer.Font = Enum.Font.GothamBold
footer.TextSize = 11
footer.Parent = frame

-- GOLD GLOW ANIMATION

task.spawn(function()
    while gui.Parent do
        TweenService:Create(
            outline,
            TweenInfo.new(1.2),
            {Color = Color3.fromRGB(255, 225, 145)}
        ):Play()

        task.wait(1.2)

        if not gui.Parent then break end

        TweenService:Create(
            outline,
            TweenInfo.new(1.2),
            {Color = Color3.fromRGB(185, 110, 40)}
        ):Play()

        task.wait(1.2)
    end
end)

-- CODE INPUT

local busy = false

start.MouseButton1Click:Connect(function()

    if busy then return end

    local code = codeInput.Text
    local delayTime = tonumber(speed.Text)

    if code == "" then
        status.Text = "● ENTER CODE"
        return
    end

    if not delayTime or delayTime < 0 then
        status.Text = "● INVALID DELAY"
        return
    end

    busy = true
    start.Text = "WORKING..."

    local target

    for _, obj in ipairs(
        player.PlayerGui:GetDescendants()
    ) do
        if obj:IsA("TextBox")
        and obj.PlaceholderText == "Code Here..." then
            target = obj
            break
        end
    end

    if not target then
        status.Text = "● CODE FIELD NOT FOUND"
        start.Text = "⚡ START INPUT"
        busy = false
        return
    end

    target:CaptureFocus()
    target.Text = ""

    for i = 3, #code, 3 do
        target.Text = code:sub(1, i)
        task.wait(delayTime)
    end

    target.Text = code

    status.Text = "● INPUT COMPLETE"
    start.Text = "⚡ START INPUT"
    busy = false

end)

print("ARCHI HUB V1.0 LOADED!")
