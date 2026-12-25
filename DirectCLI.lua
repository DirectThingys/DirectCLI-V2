
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local TOGGLE_KEY = Enum.KeyCode.RightShift
local OPEN_SIZE = UDim2.fromOffset(700, 440)
local CLOSED_SIZE = UDim2.fromOffset(620, 380)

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
main.ClipsDescendants = true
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
subtitle.Text = "Direct CLI - Script Hub"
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


local resizeHandle = Instance.new("TextButton")
resizeHandle.Name = "ResizeHandle"
resizeHandle.Size = UDim2.fromOffset(22, 22)
resizeHandle.Position = UDim2.new(1, -22, 1, -22)
resizeHandle.BackgroundTransparency = 1
resizeHandle.Text = "◢"
resizeHandle.TextColor3 = COLORS.Muted
resizeHandle.TextSize = 15
resizeHandle.Font = Enum.Font.GothamBold
resizeHandle.AutoButtonColor = false
resizeHandle.ZIndex = 10
resizeHandle.Parent = main

resizeHandle.MouseEnter:Connect(function()
    tween(resizeHandle, 0.15, {
        TextColor3 = COLORS.AccentLight
    })
end)

resizeHandle.MouseLeave:Connect(function()
    tween(resizeHandle, 0.15, {
        TextColor3 = COLORS.Muted
    })
end)

local resizing = false
local resizeStart
local originalSize

resizeHandle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        resizing = true
        resizeStart = input.Position
        originalSize = main.Size
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if resizing and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - resizeStart

        local viewport = workspace.CurrentCamera.ViewportSize

        local width = math.clamp(
            originalSize.X.Offset + delta.X,
            550,
            math.min(1100, viewport.X - 30)
        )

        local height = math.clamp(
            originalSize.Y.Offset + delta.Y,
            350,
            math.min(800, viewport.Y - 30)
        )

        main.Size = UDim2.fromOffset(width, height)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        resizing = false
    end
end)

local body = Instance.new("Frame")
body.Name = "Body"
body.Size = UDim2.new(1, -40, 1, -100)
body.Position = UDim2.fromOffset(20, 82)
body.BackgroundTransparency = 1
body.Parent = main

local sidebar = Instance.new("Frame")
sidebar.Name = "Sidebar"
sidebar.Size = UDim2.new(0, 155, 1, 0)
sidebar.BackgroundColor3 = COLORS.Surface
sidebar.BorderSizePixel = 0
sidebar.Parent = body

Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 9)

local sidebarTitle = Instance.new("TextLabel")
sidebarTitle.Size = UDim2.new(1, -24, 0, 25)
sidebarTitle.Position = UDim2.fromOffset(12, 12)
sidebarTitle.BackgroundTransparency = 1
sidebarTitle.Text = "NAVIGATION"
sidebarTitle.TextColor3 = COLORS.Muted
sidebarTitle.Font = Enum.Font.GothamBold
sidebarTitle.TextSize = 9
sidebarTitle.TextXAlignment = Enum.TextXAlignment.Left
sidebarTitle.Parent = sidebar

local sidebarSeparator = Instance.new("Frame")
sidebarSeparator.Size = UDim2.new(1, -24, 0, 1)
sidebarSeparator.Position = UDim2.fromOffset(12, 42)
sidebarSeparator.BackgroundColor3 = COLORS.Border
sidebarSeparator.BackgroundTransparency = 0.3
sidebarSeparator.BorderSizePixel = 0
sidebarSeparator.Parent = sidebar

local pageContainer = Instance.new("Frame")
pageContainer.Name = "PageContainer"
pageContainer.Size = UDim2.new(1, -170, 1, 0)
pageContainer.Position = UDim2.fromOffset(170, 0)
pageContainer.BackgroundTransparency = 1
pageContainer.ClipsDescendants = true
pageContainer.Parent = body

local pages = {}
local navigationButtons = {}
local currentPage = nil
local switchingPage = false

local function createPage(name)
    local page = Instance.new("Frame")
    page.Name = name .. "Page"
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = pageContainer

    pages[name] = page

    return page
end

local function createLabel(parent, name, text, position, size, textSize, color)
    local label = Instance.new("TextLabel")
    label.Name = name
    label.Size = size
    label.Position = position
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = color or COLORS.Text
    label.Font = Enum.Font.GothamMedium
    label.TextSize = textSize or 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = parent

    return label
end

local function createCard(parent, name, titleText, descriptionText, position)
    local card = Instance.new("Frame")
    card.Name = name
    card.Size = UDim2.new(1, 0, 0, 85)
    card.Position = position
    card.BackgroundColor3 = COLORS.Surface
    card.BorderSizePixel = 0
    card.Parent = parent

    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 9)

    local cardStroke = Instance.new("UIStroke")
    cardStroke.Color = COLORS.Border
    cardStroke.Transparency = 0.35
    cardStroke.Thickness = 1
    cardStroke.Parent = card

    createLabel(
        card,
        "Title",
        titleText,
        UDim2.fromOffset(15, 13),
        UDim2.new(1, -30, 0, 20),
        13,
        COLORS.Text
    ).Font = Enum.Font.GothamBold

    createLabel(
        card,
        "Description",
        descriptionText,
        UDim2.fromOffset(15, 39),
        UDim2.new(1, -30, 0, 30),
        10,
        COLORS.Muted
    )

    return card
end

local mainPage = createPage("Main")

createLabel(
    mainPage,
    "PageTitle",
    "Welcome back.",
    UDim2.fromOffset(5, 5),
    UDim2.new(1, -10, 0, 30),
    21,
    COLORS.Text
).Font = Enum.Font.GothamBold

createLabel(
    mainPage,
    "PageDescription",
    "Your DirectCLI dashboard.",
    UDim2.fromOffset(5, 36),
    UDim2.new(1, -10, 0, 20),
    11,
    COLORS.Muted
)

createCard(
    mainPage,
    "OverviewCard",
    "Dashboard",
    "Your main functions and tools will appear here.",
    UDim2.fromOffset(5, 75)
)

createCard(
    mainPage,
    "QuickAccessCard",
    "Quick access",
    "Quick actions and useful shortcuts will be added here.",
    UDim2.fromOffset(5, 175)
)

local settingsPage = createPage("Settings")

createLabel(
    settingsPage,
    "PageTitle",
    "Settings",
    UDim2.fromOffset(5, 5),
    UDim2.new(1, -10, 0, 30),
    21,
    COLORS.Text
).Font = Enum.Font.GothamBold

createLabel(
    settingsPage,
    "PageDescription",
    "Customize your DirectCLI experience.",
    UDim2.fromOffset(5, 36),
    UDim2.new(1, -10, 0, 20),
    11,
    COLORS.Muted
)

createCard(
    settingsPage,
    "AppearanceCard",
    "Appearance",
    "Interface customization options will be added here.",
    UDim2.fromOffset(5, 75)
)

createCard(
    settingsPage,
    "GeneralCard",
    "General",
    "General settings and preferences will be added here.",
    UDim2.fromOffset(5, 175)
)

local function switchPage(pageName)
    if switchingPage or currentPage == pageName then
        return
    end

    local newPage = pages[pageName]
    if not newPage then
        return
    end

    switchingPage = true

    local previousPage = currentPage and pages[currentPage]

    if previousPage then
        tween(previousPage, 0.12, {
            Position = UDim2.fromOffset(-12, 0)
        })

        task.delay(0.12, function()
            previousPage.Visible = false
            previousPage.Position = UDim2.new(0, 0, 0, 0)
        end)
    end

    newPage.Visible = true
    newPage.Position = UDim2.fromOffset(12, 0)

    tween(newPage, 0.22, {
        Position = UDim2.new(0, 0, 0, 0)
    }, Enum.EasingStyle.Quint)

    currentPage = pageName

    for name, buttonData in pairs(navigationButtons) do
        local selected = name == pageName

        tween(buttonData.Button, 0.2, {
            BackgroundColor3 = selected and COLORS.SurfaceLight or COLORS.Surface
        })

        tween(buttonData.Stroke, 0.2, {
            Color = selected and COLORS.Accent or COLORS.Border,
            Transparency = selected and 0 or 0.65
        })

        tween(buttonData.Indicator, 0.2, {
            BackgroundTransparency = selected and 0 or 1
        })

        tween(buttonData.Label, 0.2, {
            TextColor3 = selected and COLORS.Text or COLORS.Muted
        })
    end

    task.delay(0.23, function()
        switchingPage = false
    end)
end

local function createNavigationButton(name, text, position)
    local button = Instance.new("TextButton")
    button.Name = name .. "Button"
    button.Size = UDim2.new(1, -20, 0, 39)
    button.Position = position
    button.BackgroundColor3 = COLORS.Surface
    button.Text = ""
    button.AutoButtonColor = false
    button.Parent = sidebar

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)

    local buttonStroke = Instance.new("UIStroke")
    buttonStroke.Color = COLORS.Border
    buttonStroke.Transparency = 0.65
    buttonStroke.Thickness = 1
    buttonStroke.Parent = button

    local buttonScale = Instance.new("UIScale")
    buttonScale.Parent = button

    local indicator = Instance.new("Frame")
    indicator.Size = UDim2.new(0, 3, 0, 19)
    indicator.Position = UDim2.fromOffset(0, 10)
    indicator.BackgroundColor3 = COLORS.Accent
    indicator.BackgroundTransparency = 1
    indicator.BorderSizePixel = 0
    indicator.Parent = button

    Instance.new("UICorner", indicator).CornerRadius = UDim.new(1, 0)

    local buttonLabel = Instance.new("TextLabel")
    buttonLabel.Size = UDim2.new(1, -24, 1, 0)
    buttonLabel.Position = UDim2.fromOffset(13, 0)
    buttonLabel.BackgroundTransparency = 1
    buttonLabel.Text = text
    buttonLabel.TextColor3 = COLORS.Muted
    buttonLabel.Font = Enum.Font.GothamSemibold
    buttonLabel.TextSize = 11
    buttonLabel.TextXAlignment = Enum.TextXAlignment.Left
    buttonLabel.Parent = button

    local hovering = false
    local pressed = false

    local function updateScale()
        local target = pressed and 0.97 or hovering and 1.04 or 1

        tween(buttonScale, 0.18, {
            Scale = target
        }, Enum.EasingStyle.Quint)
    end

    button.MouseEnter:Connect(function()
        hovering = true
        updateScale()

        if currentPage ~= name then
            tween(button, 0.2, {
                BackgroundColor3 = COLORS.SurfaceLight
            })
        end
    end)

    button.MouseLeave:Connect(function()
        hovering = false
        pressed = false
        updateScale()

        if currentPage ~= name then
            tween(button, 0.2, {
                BackgroundColor3 = COLORS.Surface
            })
        end
    end)

    button.MouseButton1Down:Connect(function()
        pressed = true
        updateScale()
    end)

    button.MouseButton1Up:Connect(function()
        pressed = false
        updateScale()
    end)

    button.MouseButton1Click:Connect(function()
        switchPage(name)
    end)

    navigationButtons[name] = {
        Button = button,
        Stroke = buttonStroke,
        Indicator = indicator,
        Label = buttonLabel
    }

    return button
end

createNavigationButton(
    "Main",
    "Main",
    UDim2.fromOffset(10, 55)
)

createNavigationButton(
    "Settings",
    "Settings",
    UDim2.fromOffset(10, 101)
)

local sidebarFooter = Instance.new("TextLabel")
sidebarFooter.Size = UDim2.new(1, -20, 0, 25)
sidebarFooter.Position = UDim2.new(0, 10, 1, -35)
sidebarFooter.BackgroundTransparency = 1
sidebarFooter.Text = "DIRECT CLI  /  V2.1"
sidebarFooter.TextColor3 = COLORS.Muted
sidebarFooter.Font = Enum.Font.GothamMedium
sidebarFooter.TextSize = 8
sidebarFooter.TextXAlignment = Enum.TextXAlignment.Left
sidebarFooter.Parent = sidebar

switchPage("Main")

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
