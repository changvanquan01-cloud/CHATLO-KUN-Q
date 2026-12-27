
-- CHAT LO NEON V4
-- CHRISTMAS THEME MODULE

local Theme = {}

Theme.Colors = {
    Background = Color3.fromRGB(17, 19, 36),
    Panel = Color3.fromRGB(29, 31, 58),
    PanelLight = Color3.fromRGB(42, 45, 78),

    Purple = Color3.fromRGB(160, 95, 255),
    Blue = Color3.fromRGB(65, 190, 255),
    Cyan = Color3.fromRGB(110, 240, 255),

    White = Color3.fromRGB(245, 247, 255),
    Muted = Color3.fromRGB(165, 174, 205),

    Green = Color3.fromRGB(85, 220, 155),
    Red = Color3.fromRGB(255, 105, 125),
}

function Theme.Round(instance, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 10)
    corner.Parent = instance
    return corner
end

function Theme.Stroke(instance, color, thickness)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or Theme.Colors.Purple
    stroke.Thickness = thickness or 1
    stroke.Transparency = 0.15
    stroke.Parent = instance
    return stroke
end

return Theme
