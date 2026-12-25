
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local TOGGLE_KEY = Enum.KeyCode.RightShift
local OPEN_SIZE = UDim2.fromOffset(600, 400)
local CLOSED_SIZE = UDim2.fromOffset(540, 350)

local COLORS = {
    Background = Color3.fromRGB(15, 16, 22),
    Surface = Color3.fromRGB(23, 25, 34),
    SurfaceLight = Color3.fromRGB(32, 35, 47),
    Accent = Color3.fromRGB(139, 92, 246),
    AccentLight = Color3.fromRGB(167, 139, 250),
    Text = Color3.fromRGB(240, 240, 250),
    Muted = Color3.fromRGB(135, 140, 160),
    Border = Color3.fromRGB(52, 55, 72),
    Red = Color3.fromRGB(255, 85, 100),
}

local oldGui = playerGui:FindFirstChild("DirectCLI")
if oldGui then
    oldGui:Destroy()
end

local function tween(object, duration, properties, style, direction)
    local info = TweenInfo.new(
        duration,
        style or Enum.EasingStyle.Quint,
        direction or Enum.EasingDirection.Out
    )

    local animation = TweenService:Create(object, info, properties)
    animation:Play()

    return animation
end

local gui = Instance.new("ScreenGui")
gui.Name = "DirectCLI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "DirectFrame"
main.Size = OPEN_SIZE
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.BackgroundColor3 = COLORS.Background
main.BorderSizePixel = 0
main.Active = true
main.Visible = false
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = COLORS.Border
stroke.Thickness = 1
stroke.Transparency = 0.15
stroke.Parent = main

local scale = Instance.new("UIScale")
scale.Scale = 1
scale.Parent = main

local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(26, 27, 39)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(13, 14, 20))
})
gradient.Rotation = 35
gradient.Parent = main

local topbar = Instance.new("Frame")
topbar.Name = "Topbar"
topbar.Size = UDim2.new(1, 0, 0, 54)
topbar.BackgroundColor3 = COLORS.Surface
topbar.BorderSizePixel = 0
topbar.Parent = main

Instance.new("UICorner", topbar).CornerRadius = UDim.new(0, 12)

local topMask = Instance.new("Frame")
topMask.Size = UDim2.new(1, 0, 0, 12)
topMask.Position = UDim2.new(0, 0, 1, -12)
topMask.BackgroundColor3 = COLORS.Surface
topMask.BorderSizePixel = 0
topMask.Parent = topbar

local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(0, 250, 1, 0)
title.Position = UDim2.fromOffset(20, 0)
title.BackgroundTransparency = 1
title.Text = "DIRECT CLI"
title.TextColor3 = COLORS.Text
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = topbar

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(0, 200, 0, 16)
subtitle.Position = UDim2.fromOffset(20, 34)
subtitle.BackgroundTransparency = 1
subtitle.Text = "DEVELOPER INTERFACE"
subtitle.TextColor3 = COLORS.Muted
subtitle.Font = Enum.Font.GothamMedium
subtitle.TextSize = 8
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = topbar

local accent = Instance.new("Frame")
accent.Size = UDim2.new(0, 75, 0, 2)
accent.Position = UDim2.new(0, 20, 1, -1)
accent.BackgroundColor3 = COLORS.Accent
accent.BorderSizePixel = 0
accent.Parent = topbar

local accentGradient = Instance.new("UIGradient")
accentGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, COLORS.Accent),
    ColorSequenceKeypoint.new(1, COLORS.AccentLight)
})
accentGradient.Parent = accent

local status = Instance.new("Frame")
status.Size = UDim2.fromOffset(8, 8)
status.Position = UDim2.new(1, -105, 0.5, -4)
status.BackgroundColor3 = Color3.fromRGB(91, 220, 150)
status.BorderSizePixel = 0
status.Parent = topbar

Instance.new("UICorner", status).CornerRadius = UDim.new(1, 0)

local statusText = Instance.new("TextLabel")
statusText.Size = UDim2.fromOffset(80, 20)
statusText.Position = UDim2.new(1, -92, 0.5, -10)
statusText.BackgroundTransparency = 1
statusText.Text = "ONLINE"
statusText.TextColor3 = COLORS.Muted
statusText.Font = Enum.Font.GothamBold
statusText.TextSize = 10
statusText.TextXAlignment = Enum.TextXAlignment.Left
statusText.Parent = topbar

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.fromOffset(30, 30)
closeButton.Position = UDim2.new(1, -42, 0, 12)
closeButton.BackgroundColor3 = COLORS.SurfaceLight
closeButton.Text = "×"
closeButton.TextColor3 = COLORS.Muted
closeButton.Font = Enum.Font.GothamMedium
closeButton.TextSize = 23
closeButton.AutoButtonColor = false
closeButton.Parent = topbar

Instance.new("UICorner", closeButton).CornerRadius = UDim.new(0, 7)

local separator = Instance.new("Frame")
separator.Size = UDim2.new(1, -40, 0, 1)
separator.Position = UDim2.fromOffset(20, 68)
separator.BackgroundColor3 = COLORS.Border
separator.BackgroundTransparency = 0.3
separator.BorderSizePixel = 0
separator.Parent = main

local content = Instance.new("Frame")
content.Name = "Content"
content.Size = UDim2.new(1, -40, 1, -100)
content.Position = UDim2.fromOffset(20, 82)
content.BackgroundTransparency = 1
content.Parent = main

local welcome = Instance.new("TextLabel")
welcome.Size = UDim2.new(1, 0, 0, 30)
welcome.BackgroundTransparency = 1
welcome.Text = "Welcome back."
welcome.TextColor3 = COLORS.Text
welcome.Font = Enum.Font.GothamBold
welcome.TextSize = 20
welcome.TextXAlignment = Enum.TextXAlignment.Left
welcome.Parent = content

local description = Instance.new("TextLabel")
description.Size = UDim2.new(1, 0, 0, 20)
description.Position = UDim2.fromOffset(0, 30)
description.BackgroundTransparency = 1
description.Text = "Manage your developer environment."
description.TextColor3 = COLORS.Muted
description.Font = Enum.Font.Gotham
description.TextSize = 12
description.TextXAlignment = Enum.TextXAlignment.Left
description.Parent = content


local function createButton(name, text, position)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.new(0, 170, 0, 43)
    button.Position = position
    button.BackgroundColor3 = COLORS.Surface
    button.Text = ""
    button.AutoButtonColor = false
    button.Parent = content

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    local buttonStroke = Instance.new("UIStroke")
    buttonStroke.Color = COLORS.Border
    buttonStroke.Transparency = 0.25
    buttonStroke.Thickness = 1
    buttonStroke.Parent = button

    local buttonScale = Instance.new("UIScale")
    buttonScale.Scale = 1
    buttonScale.Parent = button

    local buttonText = Instance.new("TextLabel")
    buttonText.Size = UDim2.new(1, -20, 1, 0)
    buttonText.Position = UDim2.fromOffset(12, 0)
    buttonText.BackgroundTransparency = 1
    buttonText.Text = text
    buttonText.TextColor3 = COLORS.Text
    buttonText.Font = Enum.Font.GothamSemibold
    buttonText.TextSize = 12
    buttonText.TextXAlignment = Enum.TextXAlignment.Left
    buttonText.Parent = button

    local arrow = Instance.new("TextLabel")
    arrow.Size = UDim2.fromOffset(25, 25)
    arrow.Position = UDim2.new(1, -30, 0.5, -12)
    arrow.BackgroundTransparency = 1
    arrow.Text = "›"
    arrow.TextColor3 = COLORS.AccentLight
    arrow.Font = Enum.Font.GothamBold
    arrow.TextSize = 22
    arrow.Parent = button

    local hovering = false
    local pressed = false

    local function updateAnimation()
        if pressed then
            tween(buttonScale, 0.1, {
                Scale = 0.97
            })
        elseif hovering then
            tween(buttonScale, 0.2, {
                Scale = 1.04
            }, Enum.EasingStyle.Back)
        else
            tween(buttonScale, 0.2, {
                Scale = 1
            }, Enum.EasingStyle.Quint)
        end
    end

    button.MouseEnter:Connect(function()
        hovering = true
        updateAnimation()

        tween(button, 0.2, {
            BackgroundColor3 = COLORS.SurfaceLight
        })

        tween(buttonStroke, 0.2, {
            Color = COLORS.Accent,
            Transparency = 0
        })

        tween(arrow, 0.2, {
            Position = UDim2.new(1, -25, 0.5, -12)
        })
    end)

    button.MouseLeave:Connect(function()
        hovering = false
        pressed = false
        updateAnimation()

        tween(button, 0.2, {
            BackgroundColor3 = COLORS.Surface
        })

        tween(buttonStroke, 0.2, {
            Color = COLORS.Border,
            Transparency = 0.25
        })

        tween(arrow, 0.2, {
            Position = UDim2.new(1, -30, 0.5, -12)
        })
    end)

    button.MouseButton1Down:Connect(function()
        pressed = true
        updateAnimation()
    end)

    button.MouseButton1Up:Connect(function()
        pressed = false
        updateAnimation()
    end)

    return button
end

local button1 = createButton(
    "Button1",
    "Execute",
    UDim2.fromOffset(0, 80)
)

local button2 = createButton(
    "Button2",
    "Settings",
    UDim2.fromOffset(185, 80)
)

local button3 = createButton(
    "Button3",
    "Scripts",
    UDim2.fromOffset(0, 135)
)

local button4 = createButton(
    "Button4",
    "About",
    UDim2.fromOffset(185, 135)
)

local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, 0, 0, 20)
footer.Position = UDim2.new(0, 0, 1, -20)
footer.BackgroundTransparency = 1
footer.Text = "DIRECT CLI  /  VERSION 2.0"
footer.TextColor3 = COLORS.Muted
footer.Font = Enum.Font.GothamMedium
footer.TextSize = 9
footer.TextXAlignment = Enum.TextXAlignment.Left
footer.Parent = content

local opened = false
local animating = false

local function openMenu()
    if opened or animating then return end

    opened = true
    animating = true

    main.Visible = true
    main.Size = CLOSED_SIZE
    main.BackgroundTransparency = 1
    scale.Scale = 0.92

    tween(main, 0.3, {
        Size = OPEN_SIZE,
        BackgroundTransparency = 0
    }, Enum.EasingStyle.Quint)

    tween(scale, 0.35, {
        Scale = 1
    }, Enum.EasingStyle.Back)

    task.delay(0.35, function()
        animating = false
    end)
end

local function closeMenu()
    if not opened or animating then return end

    opened = false
    animating = true

    tween(main, 0.22, {
        Size = CLOSED_SIZE,
        BackgroundTransparency = 1
    }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)

    tween(scale, 0.22, {
        Scale = 0.92
    }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)

    task.delay(0.23, function()
        if not opened then
            main.Visible = false
        end

        animating = false
    end)
end

local function toggleMenu()
    if opened then
        closeMenu()
    else
        openMenu()
    end
end

closeButton.MouseEnter:Connect(function()
    tween(closeButton, 0.15, {
        BackgroundColor3 = COLORS.Red,
        TextColor3 = Color3.new(1, 1, 1)
    })
end)

closeButton.MouseLeave:Connect(function()
    tween(closeButton, 0.15, {
        BackgroundColor3 = COLORS.SurfaceLight,
        TextColor3 = COLORS.Muted
    })
end)

closeButton.MouseButton1Click:Connect(closeMenu)

local dragging = false
local dragStart
local startPosition

topbar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end

    if input.KeyCode == TOGGLE_KEY then
        toggleMenu()
    end
end)

gui.Enabled = true
openMenu()
