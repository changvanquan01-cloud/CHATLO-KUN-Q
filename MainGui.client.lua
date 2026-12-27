
-- CHAT LO NEON V4 - CHRISTMAS EDITION
-- LocalScript: StarterPlayerScripts

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local Theme = require(
    game:GetService("ReplicatedStorage"):WaitForChild("ChristmasTheme")
)
local C = Theme.Colors

local gui = Instance.new("ScreenGui")
gui.Name = "ChatLoNeonV4"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(570, 390)
main.Position = UDim2.new(0.5, -285, 0.5, -195)
main.BackgroundColor3 = C.Background
main.Parent = gui
Theme.Round(main, 16)
Theme.Stroke(main, C.Purple, 2)

local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 58)
top.BackgroundColor3 = C.Panel
top.BorderSizePixel = 0
top.Parent = main
Theme.Round(top, 14)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -110, 1, 0)
title.Position = UDim2.fromOffset(16, 0)
title.BackgroundTransparency = 1
title.Text = "❄ CHAT LỎ NEON V4"
title.TextColor3 = C.White
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(34, 32)
close.Position = UDim2.new(1, -45, 0, 13)
close.BackgroundColor3 = C.Red
close.Text = "×"
close.TextColor3 = C.White
close.TextSize = 22
close.Parent = top
Theme.Round(close, 8)
close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(34, 32)
minimize.Position = UDim2.new(1, -85, 0, 13)
minimize.BackgroundColor3 = C.PanelLight
minimize.Text = "−"
minimize.TextColor3 = C.White
minimize.TextSize = 22
minimize.Parent = top
Theme.Round(minimize, 8)

local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(12, 70)
sidebar.Size = UDim2.new(0, 160, 1, -82)
sidebar.BackgroundColor3 = C.Panel
sidebar.Parent = main
Theme.Round(sidebar, 12)

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.Parent = sidebar

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 10)
padding.PaddingLeft = UDim.new(0, 8)
padding.PaddingRight = UDim.new(0, 8)
padding.Parent = sidebar

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(182, 70)
content.Size = UDim2.new(1, -194, 1, -82)
content.BackgroundColor3 = C.Panel
content.Parent = main
Theme.Round(content, 12)

local heading = Instance.new("TextLabel")
heading.Position = UDim2.fromOffset(16, 15)
heading.Size = UDim2.new(1, -32, 0, 32)
heading.BackgroundTransparency = 1
heading.Text = "🎄 Welcome!"
heading.TextColor3 = C.White
heading.TextSize = 21
heading.Font = Enum.Font.GothamBold
heading.TextXAlignment = Enum.TextXAlignment.Left
heading.Parent = content

local description = Instance.new("TextLabel")
description.Position = UDim2.fromOffset(16, 55)
description.Size = UDim2.new(1, -32, 0, 90)
description.BackgroundTransparency = 1
description.Text = "Chào mừng đến với CHAT LỎ NEON V4!"
description.TextColor3 = C.Muted
description.TextSize = 14
description.TextWrapped = true
description.Font = Enum.Font.Gotham
description.TextXAlignment = Enum.TextXAlignment.Left
description.TextYAlignment = Enum.TextYAlignment.Top
description.Parent = content

local tabs = {
    "🏠 Home",
    "🌾 Farm",
    "🍎 Fruit & Raid",
    "🌊 Sea Event",
    "🪞 Mirage & Race",
    "📊 Stats & ESP",
    "⚔️ PvP",
    "🎄 Christmas Event"
}

local function showPage(name)
    heading.Text = name
    description.Text =
        "Bạn đang xem " .. name ..
        ". Đây là trang giao diện minh họa trong Roblox Studio."
end

for _, name in ipairs(tabs) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 35)
    button.BackgroundColor3 = C.PanelLight
    button.Text = name
    button.TextColor3 = C.White
    button.TextSize = 12
    button.Font = Enum.Font.GothamSemibold
    button.Parent = sidebar
    Theme.Round(button, 8)

    button.MouseButton1Click:Connect(function()
        showPage(name)
    end)
end

local footer = Instance.new("TextLabel")
footer.Position = UDim2.new(0, 12, 1, -30)
footer.Size = UDim2.new(1, -24, 0, 20)
footer.BackgroundTransparency = 1
footer.Text = "❄ MERRY CHRISTMAS 2026 ❄"
footer.TextColor3 = C.Cyan
footer.TextSize = 11
footer.Font = Enum.Font.GothamBold
footer.Parent = content

local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    sidebar.Visible = not minimized
    content.Visible = not minimized
    main.Size = minimized
        and UDim2.fromOffset(570, 58)
        or UDim2.fromOffset(570, 390)
    minimize.Text = minimized and "+" or "−"
end)

-- Kéo cửa sổ bằng thanh tiêu đề
local dragging = false
local dragStart
local startPosition

top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

top.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

top.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

print("CHAT LO NEON V4 loaded!")
