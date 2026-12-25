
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
    Green = Color3.fromRGB(91, 220, 150)
}

local Weapons = {
    "Minigun", "Crossbow", "Slingshot", "Revolver",
    "Banana Pistol", "Potato Launcher", "Paintball Gun",
    "SCAR", "Double Barrel Shotgun", "Ray Gun",
    "Plunger Rifle", "Space Rifle", "SMG", "Sniper",
    "Black Hole Gun", "Crazy Futuristic Minigun",
    "Biochemical Blaster", "Lava Pistol",
    "Golden Pistol", "Fireworks Launcher"
}

local Gears = {
    "Gravity Coil", "Speed Coil", "Super Gravity Coil",
    "Super Speed Coil", "Cash Magnet", "Infinity Coil"
}

local selectedWeapon = Weapons[1]
local selectedGear = Gears[1]

local farmingMoney = false
local farmingLevelMoney = false

local function getRemote(name)
    local things = workspace:FindFirstChild("__THINGS")
    local remotes = things and things:FindFirstChild("__REMOTES")
    return remotes and remotes:FindFirstChild(name)
end

local function fireRemote(name, ...)
    local remote = getRemote(name)

    if remote and remote:IsA("RemoteEvent") then
        remote:FireServer(...)
        return true
    end

    warn("DirectCLI: Remote not found:", name)
    return false
end

local function resetCharacter()
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        humanoid.Health = 0
    end
end

local oldGui = playerGui:FindFirstChild("DirectCLI")
if oldGui then
    oldGui:Destroy()
end

local function tween(object, duration, properties, style, direction)
    local animation = TweenService:Create(
        object,
        TweenInfo.new(
            duration,
            style or Enum.EasingStyle.Quint,
            direction or Enum.EasingDirection.Out
        ),
        properties
    )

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
accentGradient.Color = ColorSequence.new(COLORS.Accent, COLORS.AccentLight)
accentGradient.Parent = accent

local status = Instance.new("Frame")
status.Size = UDim2.fromOffset(8, 8)
status.Position = UDim2.new(1, -105, 0.5, -4)
status.BackgroundColor3 = COLORS.Green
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
    tween(resizeHandle, 0.15, {TextColor3 = COLORS.AccentLight})
end)

resizeHandle.MouseLeave:Connect(function()
    tween(resizeHandle, 0.15, {TextColor3 = COLORS.Muted})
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
sidebarTitle.Text = "Buttons"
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
local currentPage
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

local function createCard(parent, name, titleText, descriptionText, position, height)
    local card = Instance.new("Frame")
    card.Name = name
    card.Size = UDim2.new(1, 0, 0, height or 85)
    card.Position = position
    card.BackgroundColor3 = COLORS.Surface
    card.BorderSizePixel = 0
    card.Parent = parent

    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 9)

    local cardStroke = Instance.new("UIStroke")
    cardStroke.Color = COLORS.Border
    cardStroke.Transparency = 0.35
    cardStroke.Parent = card

    createLabel(
        card, "Title", titleText,
        UDim2.fromOffset(15, 10),
        UDim2.new(1, -30, 0, 20),
        13, COLORS.Text
    ).Font = Enum.Font.GothamBold

    createLabel(
        card, "Description", descriptionText,
        UDim2.fromOffset(15, 32),
        UDim2.new(1, -30, 0, 25),
        10, COLORS.Muted
    )

    return card
end

local mainPage = createPage("Main")
local giantSurvivalPage = createPage("GiantSurvival")

createLabel(
    mainPage, "PageTitle", "Welcome back.",
    UDim2.fromOffset(5, 5),
    UDim2.new(1, -10, 0, 30),
    21, COLORS.Text
).Font = Enum.Font.GothamBold

createLabel(
    mainPage, "PageDescription", "Your DirectCLI dashboard.",
    UDim2.fromOffset(5, 36),
    UDim2.new(1, -10, 0, 20),
    11, COLORS.Muted
)

local content = Instance.new("ScrollingFrame")
content.Name = "MainContent"
content.Size = UDim2.new(1, -5, 1, -65)
content.Position = UDim2.fromOffset(5, 65)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 3
content.ScrollBarImageColor3 = COLORS.Accent
content.CanvasSize = UDim2.new(0, 0, 0, 520)
content.Parent = giantSurvivalPage

local function createSection(name, titleText, description, y, height)
    local card = createCard(
        content, name, titleText, description,
        UDim2.fromOffset(0, y), height
    )
    return card
end

local function createActionButton(parent, name, text, position, size, callback)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = size
    button.Position = position
    button.BackgroundColor3 = COLORS.SurfaceLight
    button.Text = text
    button.TextColor3 = COLORS.Text
    button.Font = Enum.Font.GothamSemibold
    button.TextSize = 10
    button.AutoButtonColor = false
    button.Parent = parent

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 6)

    local buttonStroke = Instance.new("UIStroke")
    buttonStroke.Color = COLORS.Border
    buttonStroke.Transparency = 0.4
    buttonStroke.Parent = button

    button.MouseEnter:Connect(function()
        tween(button, 0.15, {BackgroundColor3 = COLORS.Accent})
    end)

    button.MouseLeave:Connect(function()
        tween(button, 0.15, {BackgroundColor3 = COLORS.SurfaceLight})
    end)

    button.MouseButton1Click:Connect(callback)

    return button
end

local function createDropdown(parent, name, options, initialValue, position, callback)
    local holder = Instance.new("Frame")
    holder.Name = name .. "Dropdown"
    holder.Size = UDim2.fromOffset(190, 31)
    holder.Position = position
    holder.BackgroundColor3 = COLORS.SurfaceLight
    holder.BorderSizePixel = 0
    holder.Parent = parent

    Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 6)

    local currentIndex = table.find(options, initialValue) or 1
    local expanded = false

    local selector = Instance.new("TextButton")
    selector.Size = UDim2.new(1, 0, 1, 0)
    selector.BackgroundTransparency = 1
    selector.Text = ""
    selector.AutoButtonColor = false
    selector.Parent = holder

    local selectedLabel = Instance.new("TextLabel")
    selectedLabel.Size = UDim2.new(1, -35, 1, 0)
    selectedLabel.Position = UDim2.fromOffset(10, 0)
    selectedLabel.BackgroundTransparency = 1
    selectedLabel.Text = options[currentIndex]
    selectedLabel.TextColor3 = COLORS.Text
    selectedLabel.Font = Enum.Font.GothamMedium
    selectedLabel.TextSize = 10
    selectedLabel.TextXAlignment = Enum.TextXAlignment.Left
    selectedLabel.TextTruncate = Enum.TextTruncate.AtEnd
    selectedLabel.Parent = selector

    local arrow = Instance.new("TextLabel")
    arrow.Size = UDim2.fromOffset(25, 31)
    arrow.Position = UDim2.new(1, -27, 0, 0)
    arrow.BackgroundTransparency = 1
    arrow.Text = "⌄"
    arrow.TextColor3 = COLORS.AccentLight
    arrow.TextSize = 15
    arrow.Font = Enum.Font.GothamBold
    arrow.Parent = selector

    local list = Instance.new("ScrollingFrame")
    list.Name = "Options"
    list.Size = UDim2.new(1, 0, 0, 130)
    list.Position = UDim2.new(0, 0, 1, 4)
    list.BackgroundColor3 = COLORS.Surface
    list.BorderSizePixel = 0
    list.ScrollBarThickness = 3
    list.ScrollBarImageColor3 = COLORS.Accent
    list.CanvasSize = UDim2.new(0, 0, 0, #options * 29)
    list.Visible = false
    list.ZIndex = 20
    list.Parent = holder

    Instance.new("UICorner", list).CornerRadius = UDim.new(0, 6)

    local listStroke = Instance.new("UIStroke")
    listStroke.Color = COLORS.Border
    listStroke.Parent = list

    local function choose(index)
        currentIndex = index
        selectedLabel.Text = options[index]
        expanded = false
        list.Visible = false
        arrow.Text = "⌄"

        if callback then
            callback(options[index])
        end
    end

    for index, option in ipairs(options) do
        local optionButton = Instance.new("TextButton")
        optionButton.Size = UDim2.new(1, -6, 0, 27)
        optionButton.Position = UDim2.fromOffset(3, (index - 1) * 29)
        optionButton.BackgroundColor3 = COLORS.Surface
        optionButton.Text = option
        optionButton.TextColor3 = COLORS.Text
        optionButton.Font = Enum.Font.GothamMedium
        optionButton.TextSize = 9
        optionButton.TextXAlignment = Enum.TextXAlignment.Left
        optionButton.AutoButtonColor = false
        optionButton.ZIndex = 21
        optionButton.Parent = list

        optionButton.MouseEnter:Connect(function()
            optionButton.BackgroundColor3 = COLORS.SurfaceLight
        end)

        optionButton.MouseLeave:Connect(function()
            optionButton.BackgroundColor3 = COLORS.Surface
        end)

        optionButton.MouseButton1Click:Connect(function()
            choose(index)
        end)
    end

    selector.MouseButton1Click:Connect(function()
        expanded = not expanded
        list.Visible = expanded
        arrow.Text = expanded and "⌃" or "⌄"
    end)

    return {
        GetSelected = function()
            return options[currentIndex]
        end,
        SetSelected = choose
    }
end

local function createToggle(parent, name, description, position, callback)
    local holder = Instance.new("Frame")
    holder.Name = name
    holder.Size = UDim2.new(1, -30, 0, 43)
    holder.Position = position
    holder.BackgroundTransparency = 1
    holder.Parent = parent

    local label = createLabel(
        holder, "ToggleTitle", name,
        UDim2.fromOffset(0, 1),
        UDim2.new(1, -65, 0, 18),
        11, COLORS.Text
    )
    label.Font = Enum.Font.GothamSemibold

    createLabel(
        holder, "ToggleDescription", description,
        UDim2.fromOffset(0, 20),
        UDim2.new(1, -65, 0, 16),
        9, COLORS.Muted
    )

    local switch = Instance.new("TextButton")
    switch.Size = UDim2.fromOffset(38, 21)
    switch.Position = UDim2.new(1, -42, 0, 9)
    switch.BackgroundColor3 = COLORS.SurfaceLight
    switch.Text = ""
    switch.AutoButtonColor = false
    switch.Parent = holder

    Instance.new("UICorner", switch).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.fromOffset(15, 15)
    knob.Position = UDim2.fromOffset(3, 3)
    knob.BackgroundColor3 = COLORS.Muted
    knob.BorderSizePixel = 0
    knob.Parent = switch

    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local enabled = false

    local function update(value)
        enabled = value

        tween(switch, 0.18, {
            BackgroundColor3 = enabled and COLORS.Accent or COLORS.SurfaceLight
        })

        tween(knob, 0.18, {
            Position = enabled and UDim2.fromOffset(20, 3) or UDim2.fromOffset(3, 3),
            BackgroundColor3 = enabled and Color3.new(1, 1, 1) or COLORS.Muted
        })

        callback(enabled)
    end

    switch.MouseButton1Click:Connect(function()
        update(not enabled)
    end)

    return {
        Set = update,
        Get = function()
            return enabled
        end
    }
end

local equipmentCard = createSection(
    "EquipmentCard",
    "Equipment",
    "Choose and equip your items.",
    0, 165
)

createLabel(
    equipmentCard, "WeaponLabel", "WEAPON",
    UDim2.fromOffset(15, 60),
    UDim2.fromOffset(70, 20),
    9, COLORS.Muted
).Font = Enum.Font.GothamBold

local weaponDropdown = createDropdown(
    equipmentCard, "Weapons", Weapons, selectedWeapon,
    UDim2.fromOffset(15, 83),
    function(value)
        selectedWeapon = value
    end
)

createActionButton(
    equipmentCard, "EquipWeapon", "EQUIP",
    UDim2.new(1, -100, 0, 83),
    UDim2.fromOffset(85, 31),
    function()
        if selectedWeapon then
            if fireRemote("weaponequipped", {
                [1] = selectedWeapon
            }) then
                resetCharacter()
            end
        end
    end
)

local gearCard = createSection(
    "GearCard",
    "Gear",
    "Choose and equip your gear.",
    175, 165
)

createLabel(
    gearCard, "GearLabel", "GEAR",
    UDim2.fromOffset(15, 60),
    UDim2.fromOffset(70, 20),
    9, COLORS.Muted
).Font = Enum.Font.GothamBold

local gearDropdown = createDropdown(
    gearCard, "Gears", Gears, selectedGear,
    UDim2.fromOffset(15, 83),
    function(value)
        selectedGear = value
    end
)

createActionButton(
    gearCard, "EquipGear", "EQUIP",
    UDim2.new(1, -100, 0, 83),
    UDim2.fromOffset(85, 31),
    function()
        if selectedGear then
            if fireRemote("gearequipped", {
                [1] = selectedGear
            }) then
                resetCharacter()
            end
        end
    end
)

local farmingCard = createSection(
    "FarmingCard",
    "Farming",
    "Automated money and level-money collection.",
    350, 145
)

local moneyToggle = createToggle(
    farmingCard,
    "Farm Money",
    "Automatically collect currency.",
    UDim2.fromOffset(15, 53),
    function(enabled)
        farmingMoney = enabled

        if enabled then
            task.spawn(function()
                while farmingMoney do
                    fireRemote("currencycollected", {})
                    task.wait(0.1)
                end
            end)
        end
    end
)

local levelToggle
levelToggle = createToggle(
    farmingCard,
    "Farm Level-Money",
    "Automatically deal damage to moving giants.",
    UDim2.fromOffset(15, 98),
    function(enabled)
        farmingLevelMoney = enabled

        if enabled then
            task.spawn(function()
                local remote = getRemote("giant_dealdamage")
                if not remote then
                    warn("DirectCLI: giant_dealdamage remote not found")
                    farmingLevelMoney = false
                    levelToggle:Set(false)
                    return
                end

                local lastPositions = {}
                local activeGiants = {}

                while farmingLevelMoney do
                    for i = 1, 11 do
                        local model = workspace:FindFirstChild("Giant_" .. i)
                        local root = model and model:FindFirstChild("HumanoidRootPart")

                        if root then
                            local currentPosition = root.Position
                            local previousPosition = lastPositions[i]

                            if previousPosition and currentPosition ~= previousPosition then
                                activeGiants[i] = true
                            end

                            lastPositions[i] = currentPosition

                            if activeGiants[i] then
                                remote:FireServer({
                                    [1] = {
                                        [1] = "Giant_" .. i,
                                        [2] = 20,
                                        [3] = 0
                                    }
                                })
                            end
                        else
                            lastPositions[i] = nil
                            activeGiants[i] = nil
                        end
                    end

                    task.wait(0.15)
                end

                table.clear(activeGiants)
                table.clear(lastPositions)
            end)
        end
    end
)

content.CanvasSize = UDim2.new(0, 0, 0, 510)

local settingsPage = createPage("Settings")

createLabel(
    settingsPage, "PageTitle", "Settings",
    UDim2.fromOffset(5, 5),
    UDim2.new(1, -10, 0, 30),
    21, COLORS.Text
).Font = Enum.Font.GothamBold

createLabel(
    settingsPage, "PageDescription",
    "Customize your DirectCLI experience.",
    UDim2.fromOffset(5, 36),
    UDim2.new(1, -10, 0, 20),
    11, COLORS.Muted
)

createCard(
    settingsPage, "AppearanceCard",
    "Appearance",
    "Interface customization options will be added here.",
    UDim2.fromOffset(5, 75)
)

createCard(
    settingsPage, "GeneralCard",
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
    })

    currentPage = pageName

    for name, data in pairs(navigationButtons) do
        local selected = name == pageName or (pageName == "GiantSurvival" and name == "Main")

        tween(data.Button, 0.2, {
            BackgroundColor3 = selected and COLORS.SurfaceLight or COLORS.Surface
        })

        tween(data.Stroke, 0.2, {
            Color = selected and COLORS.Accent or COLORS.Border,
            Transparency = selected and 0 or 0.65
        })

        tween(data.Indicator, 0.2, {
            BackgroundTransparency = selected and 0 or 1
        })

        tween(data.Label, 0.2, {
            TextColor3 = selected and COLORS.Text or COLORS.Muted
        })
    end

    task.delay(0.23, function()
        switchingPage = false
    end)
end

local dashboardButton = createActionButton(
    mainPage,
    "GiantSurvivalButton",
    "GIANT SURVIVAL  →",
    UDim2.fromOffset(5, 92),
    UDim2.new(1, -10, 0, 58),
    function()
        switchPage("GiantSurvival")
    end
)
dashboardButton.TextSize = 13
dashboardButton.Font = Enum.Font.GothamBold

local dashboardButtonGradient = Instance.new("UIGradient")
dashboardButtonGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(42, 38, 58)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 27, 38))
})
dashboardButtonGradient.Rotation = 0
dashboardButtonGradient.Parent = dashboardButton

local dashboardHint = createLabel(
    mainPage,
    "GiantSurvivalHint",
    "Open weapons, gear and farming controls.",
    UDim2.fromOffset(5, 160),
    UDim2.new(1, -10, 0, 22),
    10,
    COLORS.Muted
)

local backButton = createActionButton(
    giantSurvivalPage,
    "BackButton",
    "← BACK",
    UDim2.fromOffset(5, 5),
    UDim2.fromOffset(76, 27),
    function()
        switchPage("Main")
    end
)
backButton.TextSize = 9

createLabel(
    giantSurvivalPage,
    "PageTitle",
    "Giant Survival",
    UDim2.fromOffset(92, 3),
    UDim2.new(1, -100, 0, 25),
    17,
    COLORS.Text
).Font = Enum.Font.GothamBold

createLabel(
    giantSurvivalPage,
    "PageDescription",
    "Weapons, gear and farming controls.",
    UDim2.fromOffset(92, 28),
    UDim2.new(1, -100, 0, 18),
    9,
    COLORS.Muted
)

content.Position = UDim2.fromOffset(5, 65)
content.Size = UDim2.new(1, -10, 1, -70)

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
    buttonStroke.Parent = button

    local indicator = Instance.new("Frame")
    indicator.Size = UDim2.new(0, 3, 0, 19)
    indicator.Position = UDim2.fromOffset(0, 10)
    indicator.BackgroundColor3 = COLORS.Accent
    indicator.BackgroundTransparency = 1
    indicator.BorderSizePixel = 0
    indicator.Parent = button

    Instance.new("UICorner", indicator).CornerRadius = UDim.new(1, 0)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -24, 1, 0)
    label.Position = UDim2.fromOffset(13, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = COLORS.Muted
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 11
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = button

    button.MouseEnter:Connect(function()
        if currentPage ~= name then
            tween(button, 0.2, {
                BackgroundColor3 = COLORS.SurfaceLight
            })
        end
    end)

    button.MouseLeave:Connect(function()
        if currentPage ~= name then
            tween(button, 0.2, {
                BackgroundColor3 = COLORS.Surface
            })
        end
    end)

    button.MouseButton1Click:Connect(function()
        switchPage(name)
    end)

    navigationButtons[name] = {
        Button = button,
        Stroke = buttonStroke,
        Indicator = indicator,
        Label = label
    }

    return button
end

createNavigationButton("Main", "Main", UDim2.fromOffset(10, 55))
createNavigationButton("Settings", "Settings", UDim2.fromOffset(10, 101))

local sidebarFooter = Instance.new("TextLabel")
sidebarFooter.Size = UDim2.new(1, -20, 0, 25)
sidebarFooter.Position = UDim2.new(0, 10, 1, -35)
sidebarFooter.BackgroundTransparency = 1
sidebarFooter.Text = "DIRECT CLI  /  V2.3"
sidebarFooter.TextColor3 = COLORS.Muted
sidebarFooter.Font = Enum.Font.GothamMedium
sidebarFooter.TextSize = 8
sidebarFooter.TextXAlignment = Enum.TextXAlignment.Left
sidebarFooter.Parent = sidebar

switchPage("Main")

local opened = false
local animating = false
local currentSize = OPEN_SIZE

local function openMenu()
    if opened or animating then return end

    opened = true
    animating = true

    main.Visible = true
    main.Size = UDim2.fromOffset(
        currentSize.X.Offset * 0.9,
        currentSize.Y.Offset * 0.9
    )
    main.BackgroundTransparency = 1
    scale.Scale = 0.92

    tween(main, 0.3, {
        Size = currentSize,
        BackgroundTransparency = 0
    })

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
        Size = UDim2.fromOffset(
            currentSize.X.Offset * 0.9,
            currentSize.Y.Offset * 0.9
        ),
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
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        if dragging then
            local delta = input.Position - dragStart

            main.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end

        if resizing then
            local delta = input.Position - resizeStart
            local viewport = workspace.CurrentCamera.ViewportSize

            local maxWidth = math.max(550, math.min(1100, viewport.X - 30))
            local maxHeight = math.max(350, math.min(800, viewport.Y - 30))

            local width = math.clamp(
                originalSize.X.Offset + delta.X,
                550,
                maxWidth
            )

            local height = math.clamp(
                originalSize.Y.Offset + delta.Y,
                350,
                maxHeight
            )

            currentSize = UDim2.fromOffset(width, height)
            main.Size = currentSize
        end
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
        resizing = false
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
