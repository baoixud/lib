-- ok completed bye 

local function storeList(value, start, ...)
    for index = 1, select("#", ...) do
        value[start + index - 1] = (select(index, ...))
    end
end

if getgenv().UILibLoaded and game.CoreGui:FindFirstChild("UI Library") then
    for index, child in ipairs(game.CoreGui:GetChildren()) do
        if string.find(child.Name, "UI Library") then
            child:Destroy()
        end
    end
end

getgenv().UILibLoaded = true


local defaultTheme = {
    ["Logo Image"] = "rbxassetid://5009915795", -- ur can change ts
    ["Border Color"] = Color3.fromRGB(255, 85, 85),
    ["Click Effect Color"] = Color3.fromRGB(240, 240, 240),
    ["Setting Icon Color"] = Color3.fromRGB(255, 110, 110),
    ["Search Icon Color"] = Color3.fromRGB(255, 255, 255),
    ["Search Icon Highlight Color"] = Color3.fromRGB(255, 85, 85),
    ["GUI Text Color"] = Color3.fromRGB(235, 235, 235),
    ["Text Color"] = Color3.fromRGB(235, 235, 235),
    ["Placeholder Text Color"] = Color3.fromRGB(178, 178, 178),
    ["Title Text Color"] = Color3.fromRGB(255, 85, 85),
    ["Background Main Color"] = Color3.fromRGB(30, 30, 30),
    ["Background 1 Color"] = Color3.fromRGB(40, 40, 40),
    ["Background 1 Transparency"] = 1,
    ["Background 2 Color"] = Color3.fromRGB(50, 50, 50),
    ["Background 3 Color"] = Color3.fromRGB(60, 60, 60),
    ["Background Image"] = "",
    ["Page Selected Color"] = Color3.fromRGB(255, 85, 85),
    ["Section Text Color"] = Color3.fromRGB(255, 85, 85),
    ["Section Underline Color"] = Color3.fromRGB(255, 85, 85),
    ["Toggle Border Color"] = Color3.fromRGB(255, 85, 85),
    ["Toggle Checked Color"] = Color3.fromRGB(235, 235, 235),
    ["Toggle Desc Color"] = Color3.fromRGB(185, 185, 185),
    ["Button Color"] = Color3.fromRGB(255, 85, 85),
    ["Label Color"] = Color3.fromRGB(255, 100, 100),
    ["Dropdown Icon Color"] = Color3.fromRGB(235, 235, 235),
    ["Dropdown Selected Color"] = Color3.fromRGB(255, 85, 85),
    ["Dropdown Selected Check Color"] = Color3.fromRGB(230, 100, 100),
    ["Textbox Highlight Color"] = Color3.fromRGB(255, 85, 85),
    ["Box Highlight Color"] = Color3.fromRGB(255, 85, 85),
    ["Slider Line Color"] = Color3.fromRGB(70, 70, 70),
    ["Slider Highlight Color"] = Color3.fromRGB(255, 64, 64),
    ["Tween Animation 1 Speed"] = 0,
    ["Tween Animation 2 Speed"] = 0,
    ["Tween Animation 3 Speed"] = 0,
    ["Text Stroke Transparency"] = 0.5,
}

local alternateTheme = {
    ["Logo Image"] = "",
    ["Page Selected Color"] = Color3.fromRGB(255, 214, 94),
    ["Section Underline Color"] = Color3.fromRGB(255, 200, 72),
    ["Toggle Border Color"] = Color3.fromRGB(255, 214, 94),
    ["Toggle Checked Color"] = Color3.fromRGB(250, 190, 50),
    ["Button Color"] = Color3.fromRGB(255, 214, 94),
    ["Dropdown Selected Color"] = Color3.fromRGB(255, 214, 94),
    ["Dropdown Selected Check Color"] = Color3.fromRGB(250, 190, 50),
    ["Textbox Highlight Color"] = Color3.fromRGB(255, 214, 94),
    ["Box Highlight Color"] = Color3.fromRGB(255, 214, 94),
    ["Slider Highlight Color"] = Color3.fromRGB(255, 214, 94),
    ["Background Main Color"] = Color3.fromRGB(18, 18, 22),
    ["Background 1 Color"] = Color3.fromRGB(28, 28, 34),
    ["Background 1 Transparency"] = 0.25,
    ["Background 2 Color"] = Color3.fromRGB(38, 38, 46),
    ["Background 3 Color"] = Color3.fromRGB(48, 48, 56),
    ["Background Image"] = "",
    ["GUI Text Color"] = Color3.fromRGB(235, 235, 230),
    ["Text Color"] = Color3.fromRGB(235, 235, 230),
    ["Title Text Color"] = Color3.fromRGB(255, 214, 94),
    ["Section Text Color"] = Color3.fromRGB(220, 220, 210),
    ["Placeholder Text Color"] = Color3.fromRGB(170, 170, 160),
    ["Toggle Desc Color"] = Color3.fromRGB(190, 190, 180),
    ["Label Color"] = Color3.fromRGB(240, 240, 230),
    ["Border Color"] = Color3.fromRGB(90, 90, 70),
    ["Text Stroke Transparency"] = 0.85,
    ["Setting Icon Color"] = Color3.fromRGB(220, 220, 210),
    ["Dropdown Icon Color"] = Color3.fromRGB(220, 220, 210),
    ["Search Icon Color"] = Color3.fromRGB(240, 240, 230),
    ["Search Icon Highlight Color"] = Color3.fromRGB(255, 214, 94),
    ["Click Effect Color"] = Color3.fromRGB(230, 230, 220),
    ["Slider Line Color"] = Color3.fromRGB(80, 80, 60),
    ["Tween Animation 1 Speed"] = 0,
    ["Tween Animation 2 Speed"] = 0,
    ["Tween Animation 3 Speed"] = 0,
}

local env = getgenv()
local builtInTheme = env.T1 and defaultTheme or alternateTheme
local theme = {}

for key, value in pairs(builtInTheme) do
    theme[key] = value
end

if type(env.UIColor) == "table" then
    for key, value in pairs(env.UIColor) do
        theme[key] = value
    end
end

env.UIColor = theme
getgenv().UIToggled = false
local Library = {}
local options = Library.Options
local options2 = options or {}
Library.Options = options2
local titleMap = Library._TitleMap
local titleMap2 = titleMap or {}
Library._TitleMap = titleMap2

Library.RegisterOption = function(option, onChange, entry)
    local title = onChange.Title
    if not title then
        return
    end
    local extra = { title = title, callback = entry }
    local pageName = onChange.Page_Name
    local pageName2 = pageName or ""
    extra.Page_Name = pageName2
    local sectionName = onChange.Section_Name
    local sectionName2 = sectionName or ""
    extra.Section_Name = sectionName2
    local search = onChange.Search
    local search2 = search or false
    extra.search = search2
    local priority = onChange.Priority
    local priority2 = priority or false
    extra.priority = priority2
    local selected = onChange.Selected
    local selected2 = selected or false
    extra.selected = selected2
    local box = onChange.Box
    local item = box or false
    extra.box = item
    local slider = onChange.Slider
    local slider2 = slider or false
    extra.slider = slider2
    local button = onChange.Button
    local action = button or false
    extra.button = action
    local textLabel = onChange.TextLabel
    local textlabel = textLabel or false
    extra.textlabel = textlabel
    extra.min = onChange.Min
    extra.max = onChange.Max
    extra.step = onChange.Step
    extra.list = onChange.List
    extra.value = onChange.Default
    extra.FunctionCreate = onChange.FunctionCreate

    if onChange.Box then
        extra.type = "box"
    elseif onChange.Button then
        extra.type = "button"
    elseif onChange.TextLabel then
        extra.type = "textlabel"
    elseif onChange.Slider and onChange.Min and onChange.Max then
        extra.type = "slider"
    elseif typeof(onChange.Default) == "boolean" then
        extra.type = "toggle"
    elseif onChange.Slider and type(onChange.List) == "table" then
        extra.type = "slider_dropdown"
    elseif onChange.Priority then
        extra.type = "priority_dropdown"
    elseif onChange.Selected then
        extra.type = "multi_toggle"
    else
        extra.type = "dropdown"
    end

    local data = {}

    for index, entry in ipairs({
        { "title", extra.title },
        { "callback", extra.callback },
        { "Page_Name", extra.Page_Name },
        { "Section_Name", extra.Section_Name },
        { "search", extra.search },
        { "priority", extra.priority },
        { "selected", extra.selected },
        { "box", extra.box },
        { "slider", extra.slider },
        { "min", extra.min },
        { "max", extra.max },
        { "step", extra.step },
        { "list", extra.list },
        { "value", extra.value },
        { "FunctionCreate", extra.FunctionCreate },
        { "type", extra.type },
    }) do
        data[entry[1]] = entry[2]
    end

    Library.Options[title] = data
    Library._TitleMap[title] = onChange
    return data
end

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local function startDrag(value, entry)
    local result = nil
    local data = nil
    local position = nil
    local position2 = nil

    value.InputBegan:Connect(function(input)
        if
            input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch
        then
            result = true
            position = input.Position
            position2 = entry.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    result = false
                end
            end)
        end
    end)

    value.InputChanged:Connect(function(input)
        if
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        then
            data = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == data and result then
            local value = input.Position - position

            if not djtmemay and cac then
                TweenService:Create(entry, TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Position = UDim2.new(
                        position2.X.Scale,
                        position2.X.Offset + value.X,
                        position2.Y.Scale,
                        position2.Y.Offset + value.Y
                    ),
                }):Play()
            elseif not djtmemay and not cac then
                entry.Position = UDim2.new(
                    position2.X.Scale,
                    position2.X.Offset + value.X,
                    position2.Y.Scale,
                    position2.Y.Offset + value.Y
                )
            end
        end
    end)
end

local Context = { Gui = Instance.new("ScreenGui") }
Context.Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Context.Gui.Name = "UI Library"
Context.Gui.Enabled = false
getgenv().ReadyForGuiLoaded = false

spawn(function()
    repeat
        task.wait()
    until getgenv().ReadyForGuiLoaded

    if getgenv().UIToggled then
        Context.Gui.Enabled = true
    end
end)

Context.NotiGui = Instance.new("ScreenGui")
Context.NotiGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Context.NotiGui.Name = "UI Library Notification"
Context.HideGui = Instance.new("ScreenGui")
Context.HideGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Context.HideGui.Name = "UI Library Button"
local textButton = Instance.new("TextButton", Context.HideGui)
textButton.BackgroundTransparency = 1
textButton.Text = ""
textButton.AnchorPoint = Vector2.new(0, 1)
textButton.Size = UDim2.new(0, 50, 0, 50)
textButton.Position = UDim2.new(0, 15, 1, -15)
local frame = Instance.new("Frame", textButton)
frame.AnchorPoint = Vector2.new(0, 1)
frame.Size = UDim2.new(0, 50, 0, 50)
frame.Position = UDim2.new(0, 0, 1, 0)
frame.Name = "dut dit"
frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
local uiToggled = getgenv().UIToggled
local backgroundTransparency = uiToggled and 0 or 0.25
frame.BackgroundTransparency = backgroundTransparency
local imageLabel = Instance.new("ImageLabel", textButton)
imageLabel.AnchorPoint = Vector2.new(0, 0)
imageLabel.Image = getgenv().UIColor["Logo Image"] or ""
imageLabel.BackgroundTransparency = 1
local udim = UDim2.new
local uiToggled2 = getgenv().UIToggled
local item = uiToggled2

if uiToggled2 then
    local useAltTheme = getgenv().T1
    item = useAltTheme and 30 or 40
end

if not item then
    local useAltTheme = getgenv().T1
    item = useAltTheme and 25 or 30
end

local uiToggled3 = getgenv().UIToggled
local data = uiToggled3

if uiToggled3 then
    local useAltTheme = getgenv().T1
    data = useAltTheme and 30 or 40
end

if not data then
    local useAltTheme = getgenv().T1
    data = useAltTheme and 25 or 30
end

imageLabel.Size = udim(0, item, 0, data)
imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
imageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
local uiCorner = Instance.new("UICorner")
uiCorner.Parent = frame
uiCorner.CornerRadius = UDim.new(1, 0)

Library.ToggleUI = function()
    local env = getgenv()
    local uiToggled4

    if getgenv().UIToggled then
        uiToggled4 = false
    else
        uiToggled4 = true
    end

    env.UIToggled = uiToggled4
    local uiToggled5 = getgenv().UIToggled
    local value = uiToggled5

    if uiToggled5 then
        local useAltTheme = getgenv().T1
        value = useAltTheme and 30 or 40
    end

    if not value then
        local useAltTheme = getgenv().T1
        value = useAltTheme and 25 or 30
    end

    TweenService:Create(imageLabel, TweenInfo.new(0), { Size = UDim2.new(0, value, 0, value) }):Play()
    local create = TweenService.Create
    local tweenInfo = TweenInfo.new(0)
    local data = {}
    local uiToggled6 = getgenv().UIToggled
    local backgroundTransparency2 = uiToggled6 and 0 or 0.25
    data.BackgroundTransparency = backgroundTransparency2
    create(TweenService, frame, tweenInfo, data):Play()

    if game.CoreGui:FindFirstChild("UI Library") then
        for index, child in ipairs(game.CoreGui:GetChildren()) do
            if child.Name == "UI Library" then
                child.Enabled = getgenv().UIToggled
            end
        end
    end
end

Library.DestroyUI = function()
    if game.CoreGui:FindFirstChild("UI Library") then
        for index, child in ipairs(game.CoreGui:GetChildren()) do
            if string.find(child.Name, "UI Library") then
                child:Destroy()
            end
        end
    end
end

game:GetService("UserInputService")
local isEnabled = false
local payload = nil
local position = nil
local position2 = nil
local amount = 0

local function dragTo(value)
    local entry = value.Position - position
    textButton.Position =
        UDim2.new(position2.X.Scale, position2.X.Offset + entry.X, position2.Y.Scale, position2.Y.Offset + entry.Y)
end

textButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        amount = tick()
        position = input.Position
        position2 = textButton.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                isEnabled = false
                amount = 0
            end
        end)
    end
end)

textButton.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isEnabled = false
        amount = 0
    end
end)

textButton.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        payload = input
    end
end)

RunService.RenderStepped:Connect(function()
    if amount > 0 and tick() - amount >= 0.1 and not isEnabled then
        isEnabled = true
    end

    if isEnabled and payload then
        dragTo(payload)
    end
end)

textButton.MouseButton1Click:Connect(function()
    Library.ToggleUI()
end)

local notiContainer = Instance.new("Frame")
local uiListLayout = Instance.new("UIListLayout")
notiContainer.Name = "NotiContainer"
notiContainer.Parent = Context.NotiGui
notiContainer.AnchorPoint = Vector2.new(1, 1)
notiContainer.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
notiContainer.BackgroundTransparency = 1
notiContainer.Position = UDim2.new(1, -5, 1, -5)
notiContainer.Size = UDim2.new(0, 350, 1, -10)
uiListLayout.Name = "NotiList"
uiListLayout.Parent = notiContainer
uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
uiListLayout.Padding = UDim.new(0, 5)
Context.Gui.Parent = game:GetService("CoreGui")
Context.NotiGui.Parent = game:GetService("CoreGui")
Context.HideGui.Parent = game:GetService("CoreGui")

Context.Getcolor = function(value)
    return {
        math.floor(value.r * 255),
        math.floor(value.g * 255),
        math.floor(value.b * 255),
    }
end

local function pushNotification(value)
    local env = getgenv()
    local title = value.Title
    local titleNameNoti = title or ""
    env.TitleNameNoti = titleNameNoti
    local desc = value.Desc
    local showTime = value.ShowTime
    local extra = showTime or 10
    local notiFrame = Instance.new("Frame")
    local noticontainer = Instance.new("Frame")
    local corner = Instance.new("UICorner")
    local topnoti = Instance.new("Frame")
    local ruafimg = Instance.new("ImageLabel")
    local ruafimgCorner = Instance.new("UICorner")
    local textLabel = Instance.new("TextLabel")
    local closeContainer = Instance.new("Frame")
    local closeImage = Instance.new("ImageLabel")
    local button = Instance.new("TextButton")
    local textColor = Instance.new("TextLabel")
    notiFrame.Name = "NotiFrame"
    notiFrame.Parent = notiContainer
    notiFrame.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    notiFrame.BackgroundTransparency = 1
    notiFrame.ClipsDescendants = true
    notiFrame.Position = UDim2.new(0, 0, 0, 0)
    notiFrame.Size = UDim2.new(1, 0, 0, 0)
    notiFrame.AutomaticSize = Enum.AutomaticSize.Y
    noticontainer.Name = "Noticontainer"
    noticontainer.Parent = notiFrame
    noticontainer.Position = UDim2.new(1, 0, 0, 0)
    noticontainer.Size = UDim2.new(1, 0, 1, 6)
    noticontainer.AutomaticSize = Enum.AutomaticSize.Y
    noticontainer.BackgroundColor3 = getgenv().UIColor["Background 3 Color"]
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = noticontainer
    topnoti.Name = "Topnoti"
    topnoti.Parent = noticontainer
    topnoti.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    topnoti.BackgroundTransparency = 1
    topnoti.Position = UDim2.new(0, 0, 0, 5)
    topnoti.Size = UDim2.new(1, 0, 0, 25)
    ruafimg.Name = "Ruafimg"
    ruafimg.Parent = topnoti
    ruafimg.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    ruafimg.BackgroundTransparency = 1
    local udim = UDim2.new
    local useAltTheme = getgenv().T1
    local amount = useAltTheme and 5 or 0
    ruafimg.Position = udim(0, 5, 0, amount)
    local position = UDim2.new
    local altTheme = getgenv().T1
    local total = altTheme and 30 or 25
    local other = getgenv().T1
    local offset = other and 15 or 25
    ruafimg.Size = position(0, total, 0, offset)
    ruafimg.Image = getgenv().UIColor["Logo Image"] or ""
    ruafimgCorner.CornerRadius = UDim.new(1, 0)
    ruafimgCorner.Name = "RuafimgCorner"
    ruafimgCorner.Parent = ruafimg
    textLabel.Text = '<font color="rgb('
        .. (tostring(Context.Getcolor(getgenv().UIColor["Title Text Color"])[1]) .. "," .. tostring(
            Context.Getcolor(getgenv().UIColor["Title Text Color"])[2]
        ) .. "," .. tostring(Context.Getcolor(getgenv().UIColor["Title Text Color"])[3]))
        .. ')">'
        .. tostring(getgenv().TitleNameNoti)
        .. "</font>"
    textLabel.Name = "TextLabelNoti"
    textLabel.Parent = topnoti
    textLabel.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    textLabel.BackgroundTransparency = 1
    local dimensions = UDim2.new
    local alt = getgenv().T1
    local delay = alt and 40 or 35
    textLabel.Position = dimensions(0, delay, 0, 0)
    local secondary = UDim2.new
    local detail = getgenv().T1
    local duration = detail and -40 or -35
    textLabel.Size = secondary(1, duration, 1, 0)
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextSize = 14
    textLabel.TextWrapped = true
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    textLabel.RichText = true
    textLabel.TextColor3 = getgenv().UIColor["GUI Text Color"]
    closeContainer.Name = "CloseContainer"
    closeContainer.Parent = topnoti
    closeContainer.AnchorPoint = Vector2.new(1, 0.5)
    closeContainer.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    closeContainer.BackgroundTransparency = 1
    closeContainer.Position = UDim2.new(1, -4, 0.5, 0)
    closeContainer.Size = UDim2.new(0, 22, 0, 22)
    closeImage.Name = "CloseImage"
    closeImage.Parent = closeContainer
    closeImage.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    closeImage.BackgroundTransparency = 1
    closeImage.Size = UDim2.new(1, 0, 1, 0)
    closeImage.Image = "rbxassetid://3926305904"
    closeImage.ImageRectOffset = Vector2.new(284, 4)
    closeImage.ImageRectSize = Vector2.new(24, 24)
    closeImage.ImageColor3 = getgenv().UIColor["Search Icon Color"]
    button.Parent = closeContainer
    button.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    button.BackgroundTransparency = 1
    button.Size = UDim2.new(1, 0, 1, 0)
    button.Font = Enum.Font.SourceSans
    button.Text = ""
    button.TextColor3 = Color3.fromRGB(0, 0, 0)
    button.TextSize = 14

    if desc then
        textColor.Name = "TextColor"
        textColor.Parent = noticontainer
        textColor.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
        textColor.BackgroundTransparency = 1
        textColor.Position = UDim2.new(0, 10, 0, 35)
        textColor.Size = UDim2.new(1, -15, 0, 0)
        textColor.Font = Enum.Font.GothamBold
        textColor.Text = desc
        textColor.TextSize = 14
        textColor.TextXAlignment = Enum.TextXAlignment.Left
        textColor.RichText = true
        textColor.TextColor3 = getgenv().UIColor["Text Color"]
        textColor.AutomaticSize = Enum.AutomaticSize.Y
        textColor.TextWrapped = true
    end

    local function removeNotification()
        TweenService:Create(
            noticontainer,
            TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]),
            { Position = UDim2.new(1, 0, 0, 0) }
        ):Play()
        wait(0.25)
        notiFrame:Destroy()
    end

    TweenService:Create(
        noticontainer,
        TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]),
        { Position = UDim2.new(0, 0, 0, 0) }
    ):Play()

    button.MouseEnter:Connect(function()
        TweenService:Create(closeImage, TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]), {
            ImageColor3 = getgenv().UIColor["Search Icon Highlight Color"],
        }):Play()
    end)

    button.MouseLeave:Connect(function()
        TweenService:Create(
            closeImage,
            TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]),
            { ImageColor3 = getgenv().UIColor["Search Icon Color"] }
        ):Play()
    end)

    button.MouseButton1Click:Connect(function()
        wait(0.25)
        removeNotification()
    end)

    spawn(function()
        wait(extra)
        removeNotification()
    end)
end

Library.CreateNoti = function(config, force)
    if not getgenv().Config or force then
        local ok, result = pcall(function()
            pushNotification(config)
        end)

        if result then
            pcall(function()
                local StarterGui = game:GetService("StarterGui")
                local setCore = StarterGui.SetCore
                local data = { Title = tostring(config.Title or "") }
                local desc = config.Desc
                local text = desc or ""
                data.Text = text
                data.Icon = "rbxassetid://16791647668"
                local showTime = config.ShowTime
                local duration = showTime or 10
                data.Duration = duration
                setCore(StarterGui, "SendNotification", data)
            end)
        end
    end
end

Library.CreateMain = function(config)
    local word = tostring(config.Title)
    local text = word or ""
    local env = getgenv()
    local desc = config.Desc
    local mainDesc = desc or ""
    env.MainDesc = mainDesc
    cac = false
    local main = Instance.new("Frame")
    local maingui = Instance.new("ImageLabel")
    local mainCorner = Instance.new("UICorner")
    local topMain = Instance.new("Frame")
    local image = Instance.new("ImageLabel")
    local textLabel = Instance.new("TextLabel")
    local frame = Instance.new("Frame")
    local corner = Instance.new("UICorner")
    local scrollingFrame = Instance.new("ScrollingFrame")
    local listLayout = Instance.new("UIListLayout")
    local label = Instance.new("TextLabel")
    local panel = Instance.new("Frame")
    local uiPageLayout = Instance.new("UIPageLayout")
    local concacontainer = Instance.new("Frame")
    local concacmain = Instance.new("Frame")
    main.Name = "Main"
    main.Parent = Context.Gui
    main.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
    main.BackgroundTransparency = 1
    main.Position = UDim2.new(0.5, 0, 0.5, 0)
    main.AnchorPoint = Vector2.new(0.5, 0.5)
    main.Size = UDim2.new(0, 629, 0, 359)
    startDrag(main, main)
    maingui.Name = "maingui"
    maingui.Parent = main
    maingui.AnchorPoint = Vector2.new(0.5, 0.5)
    maingui.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    maingui.BackgroundTransparency = 1
    maingui.Position = UDim2.new(0.5, 0, 0.5, 0)
    maingui.Selectable = true
    maingui.Size = UDim2.new(1, 30, 1, 30)
    maingui.Image = "rbxassetid://8068653048"
    maingui.ScaleType = Enum.ScaleType.Slice
    maingui.SliceCenter = Rect.new(15, 15, 175, 175)
    maingui.SliceScale = 1.3
    maingui.ImageColor3 = getgenv().UIColor["Border Color"]
    maingui.ImageTransparency = 1
    maingui.ImageColor3 = getgenv().UIColor["Title Text Color"]
    textLabel.Text = '<font color="rgb('
        .. (tostring(Context.Getcolor(getgenv().UIColor["Title Text Color"])[1]) .. "," .. tostring(
            Context.Getcolor(getgenv().UIColor["Title Text Color"])[2]
        ) .. "," .. tostring(Context.Getcolor(getgenv().UIColor["Title Text Color"])[3]))
        .. ')">'
        .. text
        .. "</font> "
        .. getgenv().MainDesc
    local mainContainer = Instance.new("ImageLabel")
    mainContainer.Name = "MainContainer"
    mainContainer.Parent = main
    mainContainer.BackgroundColor3 = getgenv().UIColor["Background Main Color"]
    mainContainer.Size = UDim2.new(1, 0, 1, 0)
    getgenv().ReadyForGuiLoaded = true
    local shadow = Instance.new("ImageLabel")
    shadow.Name = "Shadow"
    shadow.Parent = main
    shadow.BackgroundTransparency = 1
    shadow.Image = "rbxassetid://5028857084"
    shadow.ImageTransparency = 0.35
    shadow.ScaleType = Enum.ScaleType.Slice
    shadow.SliceCenter = Rect.new(24, 24, 276, 276)
    shadow.Size = UDim2.new(1, 40, 1, 40)
    shadow.Position = UDim2.new(0.5, 0, 0.5, 0)
    shadow.AnchorPoint = Vector2.new(0.5, 0.5)
    shadow.ZIndex = mainContainer.ZIndex - 1
    local uiStroke = Instance.new("UIStroke")
    uiStroke.Parent = mainContainer
    uiStroke.Thickness = 1
    uiStroke.Transparency = 0.35
    uiStroke.Color = getgenv().UIColor["Border Color"]
    local uiGradient = Instance.new("UIGradient")
    uiGradient.Parent = mainContainer
    uiGradient.Rotation = 90

    uiGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 200, 200)),
    })

    uiGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.92),
        NumberSequenceKeypoint.new(1, 0.92),
    })

    mainCorner.CornerRadius = UDim.new(0, 5)
    mainCorner.Name = "MainCorner"
    mainCorner.Parent = mainContainer
    concacontainer.Name = "Concacontainer"
    concacontainer.Parent = mainContainer
    concacontainer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    concacontainer.BackgroundTransparency = 1
    concacontainer.ClipsDescendants = true
    concacontainer.Position = UDim2.new(0, 0, 0, 30)
    concacontainer.Size = UDim2.new(1, 0, 1, -30)
    concacmain.Name = "Concacmain"
    concacmain.Parent = concacontainer
    concacmain.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    concacmain.BackgroundTransparency = 1
    concacmain.Selectable = true
    concacmain.Size = UDim2.new(1, 0, 1, 0)
    topMain.Name = "TopMain"
    topMain.Parent = mainContainer
    topMain.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    topMain.BackgroundTransparency = 1
    topMain.Size = UDim2.new(1, 0, 0, 25)
    local topStroke = Instance.new("Frame")
    topStroke.Name = "TopStroke"
    topStroke.Parent = topMain
    topStroke.BackgroundColor3 = getgenv().UIColor["Border Color"]
    topStroke.BackgroundTransparency = 0.6
    topStroke.BorderSizePixel = 0
    topStroke.Position = UDim2.new(0, 0, 1, -1)
    topStroke.Size = UDim2.new(1, 0, 0, 1)
    local stroke = Instance.new("UIStroke")
    stroke.Parent = textLabel
    stroke.Thickness = 1
    stroke.Transparency = 0.85
    stroke.Color = Color3.new(0, 0, 0)
    image.Name = "Ruafimg"
    image.Parent = topMain
    image.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    image.BackgroundTransparency = 1
    local udim = UDim2.new
    local useAltTheme = getgenv().T1
    local amount = useAltTheme and 5 or 0
    image.Position = udim(0, 5, 0, amount)
    local position = UDim2.new
    local altTheme = getgenv().T1
    local total = altTheme and 30 or 25
    local extra = getgenv().T1
    local offset = extra and 15 or 25
    image.Size = position(0, total, 0, offset)
    image.Image = getgenv().UIColor["Logo Image"] or ""
    textLabel.Name = "TextLabelMain"
    textLabel.Parent = topMain
    textLabel.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    textLabel.BackgroundTransparency = 1
    local dimensions = UDim2.new
    local other = getgenv().T1
    local duration = other and 50 or 220
    textLabel.Position = dimensions(0, duration, 0, 0)
    local alt = UDim2.new
    local secondary = getgenv().T1
    local size = secondary and -40 or -35
    textLabel.Size = alt(1, size, 1, 0)
    textLabel.Font = Enum.Font.GothamBold
    textLabel.RichText = true
    textLabel.TextSize = 16
    textLabel.TextWrapped = true
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    textLabel.TextColor3 = getgenv().UIColor["GUI Text Color"]
    textLabel.Text = '<font color="rgb('
        .. (tostring(Context.Getcolor(getgenv().UIColor["Title Text Color"])[1]) .. "," .. tostring(
            Context.Getcolor(getgenv().UIColor["Title Text Color"])[2]
        ) .. "," .. tostring(Context.Getcolor(getgenv().UIColor["Title Text Color"])[3]))
        .. ')">'
        .. text
        .. "</font> "
        .. getgenv().MainDesc
    frame.Name = "Background1"
    frame.Parent = concacmain
    frame.Position = UDim2.new(0, 5, 0, 0)
    frame.Size = UDim2.new(0, 180, 0, 325)
    frame.BackgroundTransparency = 0.1
    frame.BackgroundColor3 = getgenv().UIColor["Background 1 Color"]
    local border = Instance.new("UIStroke")
    border.Parent = frame
    border.Thickness = 1
    border.Transparency = 0.5
    border.Color = getgenv().UIColor["Border Color"]
    local gradient = Instance.new("UIGradient")
    gradient.Parent = frame
    gradient.Rotation = 90
    local colorSequence = ColorSequence.new
    local data = {}
    local entry = ColorSequenceKeypoint.new(0, getgenv().UIColor["Background 1 Color"])
    local new = ColorSequenceKeypoint.new
    local background2Color = getgenv().UIColor["Background 2 Color"]
    local background1Color = background2Color or getgenv().UIColor["Background 1 Color"]
    local items = table.pack(new(1, background1Color))
    data[1] = entry
    storeList(data, 2, table.unpack(items, 1, items.item))
    gradient.Color = colorSequence(data)

    gradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.06),
        NumberSequenceKeypoint.new(1, 0.12),
    })

    local uiPadding = Instance.new("UIPadding")
    uiPadding.Parent = frame
    uiPadding.PaddingLeft = UDim.new(0, 4)
    uiPadding.PaddingRight = UDim.new(0, 4)
    uiPadding.PaddingTop = UDim.new(0, 4)
    uiPadding.PaddingBottom = UDim.new(0, 4)
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = frame
    scrollingFrame.Name = "ControlList"
    scrollingFrame.Parent = frame
    scrollingFrame.Active = true
    scrollingFrame.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    scrollingFrame.BackgroundTransparency = 1
    scrollingFrame.BorderColor3 = Color3.fromRGB(27, 42, 53)
    scrollingFrame.BorderSizePixel = 0
    scrollingFrame.Position = UDim2.new(0, 0, 0, 30)
    scrollingFrame.Size = UDim2.new(1, -5, 1, -30)
    scrollingFrame.BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
    scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    scrollingFrame.ScrollBarThickness = 5
    scrollingFrame.TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
    listLayout.Parent = scrollingFrame
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Padding = UDim.new(0, 5)
    label.Name = "GUITextColor"
    label.Parent = frame
    label.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    label.BackgroundTransparency = 1
    label.Position = UDim2.new(0, 5, 0, 0)
    label.Size = UDim2.new(1, 0, 0, 25)
    label.Font = Enum.Font.GothamBold
    label.Text = text
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextColor3 = getgenv().UIColor["GUI Text Color"]
    panel.Name = "MainPage"
    panel.Parent = concacmain
    panel.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    panel.BackgroundTransparency = 1
    panel.ClipsDescendants = true
    panel.Position = UDim2.new(0, 190, 0, 0)
    panel.Size = UDim2.new(0, 435, 0, 325)
    uiPageLayout.Name = "UIPage"
    uiPageLayout.Parent = panel
    uiPageLayout.FillDirection = Enum.FillDirection.Vertical
    uiPageLayout.SortOrder = Enum.SortOrder.LayoutOrder
    uiPageLayout.EasingDirection = Enum.EasingDirection.InOut
    uiPageLayout.EasingStyle = Enum.EasingStyle.Quart
    uiPageLayout.Padding = UDim.new(0, 10)
    uiPageLayout.TweenTime = getgenv().UIColor["Tween Animation 1 Speed"]
    local pageSearch = Instance.new("Frame")
    local rounding = Instance.new("UICorner")
    local searchFrame = Instance.new("Frame")
    local searchIcon = Instance.new("ImageLabel")
    local textBox = Instance.new("TextBox")
    pageSearch.Name = "PageSearch"
    pageSearch.Parent = frame
    pageSearch.AnchorPoint = Vector2.new(1, 0)
    pageSearch.BackgroundColor3 = getgenv().UIColor["Background 2 Color"]
    pageSearch.Position = UDim2.new(1, -5, 0, 5)
    pageSearch.Size = UDim2.new(0, frame.AbsoluteSize.X - 10, 0, 25)
    pageSearch.ClipsDescendants = true
    rounding.CornerRadius = UDim.new(0, 4)
    rounding.Parent = pageSearch
    searchFrame.Name = "SearchFrame"
    searchFrame.Parent = pageSearch
    searchFrame.BackgroundTransparency = 1
    searchFrame.Size = UDim2.new(0, 25, 1, 0)
    searchIcon.Name = "SearchIcon"
    searchIcon.Parent = searchFrame
    searchIcon.AnchorPoint = Vector2.new(0.5, 0.5)
    searchIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
    searchIcon.Size = UDim2.new(0, 16, 0, 16)
    searchIcon.BackgroundTransparency = 1
    searchIcon.Image = "rbxassetid://8154282545"
    searchIcon.ImageColor3 = getgenv().UIColor["Search Icon Color"]
    textBox.Name = "SearchBox"
    textBox.Parent = pageSearch
    textBox.BackgroundTransparency = 1
    textBox.Position = UDim2.new(0, 30, 0, 0)
    textBox.Size = UDim2.new(1, -30, 1, 0)
    textBox.Font = Enum.Font.GothamBold
    textBox.Text = ""
    textBox.TextSize = 14
    textBox.TextXAlignment = Enum.TextXAlignment.Left
    textBox.PlaceholderText = "Search section or Function..."
    textBox.PlaceholderColor3 = getgenv().UIColor["Placeholder Text Color"]
    textBox.TextColor3 = getgenv().UIColor["Text Color"]
    local result = nil
    local removeNotification

    removeNotification = function(value)
        local data = {}
        local entry, item, result = pairs(value:GetChildren())
        local payload = result
        local record = entry
        local temp = item

        while true do
            local value, entry = record(temp, payload)
            if value == nil then
                break
            end

            if entry:IsA("TextLabel") then
                table.insert(data, entry)
            end

            local item = removeNotification(entry)

            for index, value in pairs(item) do
                table.insert(data, value)
            end

            payload = value
        end

        return data
    end

    textBox:GetPropertyChangedSignal("Text"):Connect(function()
        local text = string.lower(textBox.Text)
        local data = {}
        local value, entry, item = pairs(panel:GetChildren())
        local payload = item
        local record = value
        local temp = entry

        while true do
            local value, entry = record(temp, payload)
            if value == nil then
                break
            end
            payload = value

            if entry:IsA("Frame") and entry:FindFirstChild("PageList") then
                local isEnabled = false
                local item, result, record = pairs(entry.PageList:GetChildren())
                local temp = record
                local extra = item
                local other = result

                while true do
                    local value, entry = extra(other, temp)
                    if value == nil then
                        break
                    end
                    temp = value

                    if not entry:IsA("UIListLayout") then
                        local active = false
                        local topsec = entry:FindFirstChild("Topsec")
                        local sectiontitle = topsec and entry.Topsec:FindFirstChild("Sectiontitle")

                        if sectiontitle and text ~= "" and string.find(string.lower(sectiontitle.Text), text) then
                            active = true

                            for index, child in pairs(entry:GetChildren()) do
                                if child:IsA("Frame") then
                                    child.Visible = true
                                end
                            end

                            temp = value
                        end

                        local item, result, data = pairs(entry:GetChildren())
                        local payload = data
                        local record = item
                        local extra = result

                        while true do
                            local value, entry = record(extra, payload)
                            if value == nil then
                                break
                            end
                            payload = value

                            if entry:IsA("Frame") then
                                local isEnabled = false
                                local item = removeNotification(entry)

                                for index, value in pairs(item) do
                                    if string.find(string.lower(value.Text), text) then
                                        isEnabled = true
                                        break
                                    end
                                    continue
                                end

                                payload = value
                                local visible = text == "" or isEnabled
                                entry.Visible = visible

                                if entry.Visible then
                                    active = true
                                end
                            end
                        end

                        local visible = text == "" or active
                        entry.Visible = visible

                        if entry.Visible then
                            isEnabled = true
                        end
                    end
                end

                payload = value
                local visible = text == "" or isEnabled
                entry.Visible = visible

                if entry.Visible then
                    table.insert(data, entry)
                end
            end
        end

        for index, child in pairs(scrollingFrame:GetChildren()) do
            if child:IsA("Frame") then
                local value = panel:FindFirstChild("Page" .. child.LayoutOrder + 1)

                if value then
                    child.Visible = value.Visible
                end
            end
        end

        if text == "" then
            if result then
                uiPageLayout:JumpTo(result)
            end

            return
        end

        if #data == 1 then
            uiPageLayout:JumpTo(data[1])
        end
    end)

    listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 5)
    end)

    local layoutOrder = -1
    local layoutOrder2 = -1
    local count = 1

    return {
        CreatePage = function(config)
            local text = tostring(config.Page_Name)
            local word = tostring(config.Page_Title)
            layoutOrder2 = layoutOrder2 + 1
            layoutOrder = layoutOrder + 1
            local frame = Instance.new("Frame")
            local row = Instance.new("Frame")
            local tabNameCorner = Instance.new("UICorner")
            local entry = Instance.new("Frame")
            local pageInLine = Instance.new("Frame")
            local lineCorner = Instance.new("UICorner")
            local tabTitleContainer = Instance.new("Frame")
            local gUITextColor = Instance.new("TextLabel")
            local pageButton = Instance.new("TextButton")
            frame.Name = text .. "_Control"
            frame.Parent = scrollingFrame
            frame.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
            frame.BackgroundTransparency = 1
            frame.Size = UDim2.new(1, -10, 0, 25)
            frame.LayoutOrder = layoutOrder
            row.Parent = frame
            row.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
            row.BackgroundTransparency = 1
            row.Position = UDim2.new(0, 5, 0, 0)
            row.Size = UDim2.new(1, -5, 1, 0)
            tabNameCorner.CornerRadius = UDim.new(0, 4)
            tabNameCorner.Name = "TabNameCorner"
            tabNameCorner.Parent = row
            entry.Name = "Line"
            entry.Parent = row
            entry.AnchorPoint = Vector2.new(0, 0.5)
            entry.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
            entry.BackgroundTransparency = 1
            entry.Position = UDim2.new(0, 0, 0.5, 0)
            entry.Size = UDim2.new(0, 14, 1, 0)
            pageInLine.Name = "PageInLine"
            pageInLine.Parent = entry
            pageInLine.AnchorPoint = Vector2.new(0.5, 0.5)
            pageInLine.BorderSizePixel = 0
            pageInLine.Position = UDim2.new(0.5, 0, 0.5, 0)
            pageInLine.Size = UDim2.new(1, -10, 1, -10)
            pageInLine.BackgroundColor3 = getgenv().UIColor["Page Selected Color"]
            pageInLine.BackgroundTransparency = 1
            lineCorner.Name = "LineCorner"
            lineCorner.Parent = pageInLine
            tabTitleContainer.Name = "TabTitleContainer"
            tabTitleContainer.Parent = row
            tabTitleContainer.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
            tabTitleContainer.BackgroundTransparency = 1
            tabTitleContainer.Position = UDim2.new(0, 15, 0, 0)
            tabTitleContainer.Size = UDim2.new(1, -15, 1, 0)
            gUITextColor.Name = "GUITextColor"
            gUITextColor.Parent = tabTitleContainer
            gUITextColor.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
            gUITextColor.BackgroundTransparency = 1
            gUITextColor.Size = UDim2.new(1, 0, 1, 0)
            gUITextColor.Font = Enum.Font.GothamBold
            gUITextColor.Text = text
            gUITextColor.TextColor3 = Color3.fromRGB(230, 230, 230)
            gUITextColor.TextSize = 14
            gUITextColor.TextXAlignment = Enum.TextXAlignment.Left
            gUITextColor.TextColor3 = getgenv().UIColor["GUI Text Color"]
            pageButton.Name = "PageButton"
            pageButton.Parent = frame
            pageButton.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
            pageButton.BackgroundTransparency = 1
            pageButton.Size = UDim2.new(1, 0, 1, 0)
            pageButton.Font = Enum.Font.SourceSans
            pageButton.Text = ""
            pageButton.TextColor3 = Color3.fromRGB(0, 0, 0)
            pageButton.TextSize = 14
            local page = Instance.new("Frame")
            local corner = Instance.new("UICorner")
            local extra = Instance.new("TextLabel")
            local pageList = Instance.new("ScrollingFrame")
            local pagelistlayout = Instance.new("UIListLayout")
            local data = count
            count = count + 1
            page.Name = "Page" .. data
            page.Parent = panel
            page.BackgroundColor3 = getgenv().UIColor["Background 1 Color"]
            page.Position = UDim2.new(0, 190, 0, 30)
            page.Size = UDim2.new(0, 435, 0, 325)
            page.LayoutOrder = layoutOrder2
            page.BackgroundTransparency = getgenv().UIColor["Background 1 Transparency"]
            local stroke = Instance.new("UIStroke")
            stroke.Parent = page
            stroke.Thickness = 1
            stroke.Transparency = 0.55
            stroke.Color = getgenv().UIColor["Border Color"]
            local gradient = Instance.new("UIGradient")
            gradient.Parent = page
            gradient.Rotation = 90
            local colorSequence = ColorSequence.new
            local store = {}
            local payload = ColorSequenceKeypoint.new(0, getgenv().UIColor["Background 1 Color"])
            local new2 = ColorSequenceKeypoint.new
            local background2Color2 = getgenv().UIColor["Background 2 Color"]
            local background1Color2 = background2Color2 or getgenv().UIColor["Background 1 Color"]
            local items = table.pack(new2(1, background1Color2))
            store[1] = payload
            storeList(store, 2, table.unpack(items, 1, items.item))
            gradient.Color = colorSequence(store)

            gradient.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.04),
                NumberSequenceKeypoint.new(1, 0.08),
            })

            local padding = Instance.new("UIPadding")
            padding.Parent = page
            padding.PaddingLeft = UDim.new(0, 5)
            padding.PaddingRight = UDim.new(0, 5)
            padding.PaddingTop = UDim.new(0, 2)
            padding.PaddingBottom = UDim.new(0, 5)
            corner.CornerRadius = UDim.new(0, 4)
            corner.Parent = page
            extra.Name = "GUITextColor"
            extra.Parent = page
            extra.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
            extra.BackgroundTransparency = 1
            extra.Position = UDim2.new(0, 5, 0, 0)
            extra.Size = UDim2.new(1, 0, 0, 25)
            extra.Font = Enum.Font.GothamBold
            extra.Text = word
            extra.TextSize = 16
            extra.TextXAlignment = Enum.TextXAlignment.Left
            extra.TextColor3 = getgenv().UIColor["GUI Text Color"]
            pageList.Name = "PageList"
            pageList.Parent = page
            pageList.Active = true
            pageList.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
            pageList.BackgroundTransparency = 1
            pageList.BorderColor3 = Color3.fromRGB(27, 42, 53)
            pageList.BorderSizePixel = 0
            pageList.Position = UDim2.new(0, 5, 0, 25)
            pageList.Size = UDim2.new(1, -10, 1, -25)
            pageList.BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
            pageList.ScrollBarThickness = 5
            pageList.TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
            pageList.ScrollingEnabled = true
            pageList.VerticalScrollBarInset = Enum.ScrollBarInset.Always
            pagelistlayout.Name = "Pagelistlayout"
            pagelistlayout.Parent = pageList
            pagelistlayout.SortOrder = Enum.SortOrder.LayoutOrder
            pagelistlayout.Padding = UDim.new(0, 5)

            pagelistlayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                pageList.CanvasSize = UDim2.new(0, 0, 0, pagelistlayout.AbsoluteContentSize.Y)
            end)

            local pageSearch = Instance.new("Frame")
            local pageSearchCorner = Instance.new("UICorner")
            local searchFrame = Instance.new("Frame")
            local searchIcon = Instance.new("ImageLabel")
            local searchButton = Instance.new("TextButton")
            local searchBox = Instance.new("TextBox")
            pageSearch.Name = "Page Search"
            pageSearch.Parent = page
            pageSearch.AnchorPoint = Vector2.new(1, 0)
            pageSearch.BackgroundColor3 = getgenv().UIColor["Background 2 Color"]
            pageSearch.Position = UDim2.new(1, -5, 0, 5)
            pageSearch.Size = UDim2.new(0, 20, 0, 20)
            pageSearch.ClipsDescendants = true
            pageSearchCorner.CornerRadius = UDim.new(0, 2)
            pageSearchCorner.Name = "PageSearchCorner"
            pageSearchCorner.Parent = pageSearch
            searchFrame.Name = "SearchFrame"
            searchFrame.Parent = pageSearch
            searchFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            searchFrame.BackgroundTransparency = 1
            searchFrame.Size = UDim2.new(0, 20, 0, 20)
            searchIcon.Name = "SearchIcon"
            searchIcon.Parent = searchFrame
            searchIcon.AnchorPoint = Vector2.new(0.5, 0.5)
            searchIcon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            searchIcon.BackgroundTransparency = 1
            searchIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
            searchIcon.Size = UDim2.new(0, 16, 0, 16)
            searchIcon.Image = "rbxassetid://8154282545"
            searchIcon.ImageColor3 = getgenv().UIColor["Search Icon Color"]
            searchButton.Name = "Search Button"
            searchButton.Parent = searchFrame
            searchButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            searchButton.BackgroundTransparency = 1
            searchButton.Size = UDim2.new(1, 0, 1, 0)
            searchButton.Font = Enum.Font.SourceSans
            searchButton.Text = ""
            searchButton.TextColor3 = Color3.fromRGB(0, 0, 0)
            searchButton.TextSize = 14
            searchBox.Name = "Search Box"
            searchBox.Parent = pageSearch
            searchBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            searchBox.BackgroundTransparency = 1
            searchBox.Position = UDim2.new(0, 30, 0, 0)
            searchBox.Size = UDim2.new(1, -30, 1, 0)
            searchBox.Font = Enum.Font.GothamBold
            searchBox.Text = ""
            searchBox.TextSize = 14
            searchBox.TextXAlignment = Enum.TextXAlignment.Left
            searchBox.PlaceholderText = "Search Section name"
            searchBox.PlaceholderColor3 = getgenv().UIColor["Placeholder Text Color"]
            searchBox.TextColor3 = getgenv().UIColor["Text Color"]
            local isEnabled = false

            searchButton.MouseEnter:Connect(function()
                TweenService:Create(searchIcon, TweenInfo.new(getgenv().UIColor["Tween Animation 3 Speed"]), {
                    ImageColor3 = getgenv().UIColor["Search Icon Highlight Color"],
                }):Play()
            end)

            searchButton.MouseLeave:Connect(function()
                TweenService:Create(
                    searchIcon,
                    TweenInfo.new(getgenv().UIColor["Tween Animation 3 Speed"]),
                    { ImageColor3 = getgenv().UIColor["Search Icon Color"] }
                ):Play()
            end)

            searchButton.MouseButton1Click:Connect(function()
                local value

                if isEnabled then
                    value = false
                else
                    value = true
                end

                isEnabled = value
                local entry = isEnabled
                local item = entry and UDim2.new(0, 175, 0, 20) or UDim2.new(0, 20, 0, 20)
                game.TweenService
                    :Create(pageSearch, TweenInfo.new(getgenv().UIColor["Tween Animation 2 Speed"]), { Size = item })
                    :Play()
            end)

            local function handler()
                local value = next
                local children, entry = pageList:GetChildren()

                for index, item in value, children, entry do
                    if not item:IsA("UIListLayout") then
                        item.Visible = false
                    end
                end
            end

            local function run()
                for index, child in pairs(pageList:GetChildren()) do
                    if
                        not child:IsA("UIListLayout")
                        and string.find(string.lower(child.Name), string.lower(searchBox.Text))
                    then
                        child.Visible = true
                    end
                end
            end

            searchBox:GetPropertyChangedSignal("Text"):Connect(function()
                handler()
                run()
            end)

            for index, child in pairs(scrollingFrame:GetChildren()) do
                if not child:IsA("UIListLayout") and index == 2 then
                    child.Frame.Line.PageInLine.BackgroundTransparency = 0
                end
            end

            pageButton.MouseButton1Click:Connect(function()
                if uiPageLayout.CurrentPage ~= page then
                    uiPageLayout:JumpTo(page)
                end

                local value = next
                local children, entry = scrollingFrame:GetChildren()

                for index, item in value, children, entry do
                    if
                        item:FindFirstChild("Frame")
                        and item.Frame:FindFirstChild("Line")
                        and item.Frame.Line:FindFirstChild("PageInLine")
                    then
                        local value = item.Name == text .. "_Control" and 0 or 1
                        TweenService:Create(
                            item.Frame.Line.PageInLine,
                            TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]),
                            { BackgroundTransparency = value }
                        ):Play()
                    end
                end

                result = page
            end)

            return {
                CreateSection = function(sectionName, defaultOpen, second, third)
                    local entry = defaultOpen or false
                    local frame = Instance.new("Frame")
                    local corner = Instance.new("UICorner")
                    local topsec = Instance.new("Frame")
                    local sectiontitle = Instance.new("TextLabel")
                    local linesec = Instance.new("Frame")
                    local gradient = Instance.new("UIGradient")
                    local listLayout = Instance.new("UIListLayout")
                    frame.Name = sectionName .. "_Dot"
                    frame.Parent = pageList
                    frame.Size = UDim2.new(1, -5, 0, 30)
                    frame.BackgroundColor3 = getgenv().UIColor["Background 3 Color"]
                    frame.BackgroundTransparency = getgenv().UIColor["Background 1 Transparency"]
                    frame.ClipsDescendants = true
                    corner.CornerRadius = UDim.new(0, 4)
                    corner.Parent = frame
                    topsec.Name = "Topsec"
                    topsec.Parent = frame
                    topsec.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                    topsec.BackgroundTransparency = 1
                    topsec.Size = UDim2.new(0, 415, 0, 30)
                    sectiontitle.Name = "Sectiontitle"
                    sectiontitle.Parent = topsec
                    sectiontitle.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                    sectiontitle.BackgroundTransparency = 1
                    sectiontitle.Size = UDim2.new(1, 0, 1, 0)
                    sectiontitle.Font = Enum.Font.GothamBold
                    sectiontitle.Text = sectionName
                    sectiontitle.TextSize = 14
                    local sectionTextColor = third and third or getgenv().UIColor["Section Text Color"]
                    sectiontitle.TextColor3 = sectionTextColor
                    linesec.Name = "Linesec"
                    linesec.Parent = topsec
                    linesec.AnchorPoint = Vector2.new(0.5, 1)
                    linesec.BorderSizePixel = 0
                    linesec.Position = UDim2.new(0.5, 0, 1, -2)
                    linesec.Size = UDim2.new(1, -10, 0, 2)
                    local sectionUnderlineColor = third and third or getgenv().UIColor["Section Underline Color"]
                    linesec.BackgroundColor3 = sectionUnderlineColor
                    local stroke = Instance.new("UIStroke")
                    stroke.Parent = frame
                    stroke.Color = getgenv().UIColor["Border Color"]
                    stroke.Thickness = 1
                    stroke.Transparency = 0.6
                    local shade = Instance.new("UIGradient")
                    shade.Parent = frame
                    shade.Rotation = 90

                    shade.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, getgenv().UIColor["Background 2 Color"]),
                        ColorSequenceKeypoint.new(1, getgenv().UIColor["Background 3 Color"]),
                    })

                    shade.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.05),
                        NumberSequenceKeypoint.new(1, 0.15),
                    })

                    gradient.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(253, 224, 71)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(234, 179, 8)),
                    })

                    gradient.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.8),
                        NumberSequenceKeypoint.new(0.5, 0),
                        NumberSequenceKeypoint.new(1, 0.8),
                    })

                    local lineShadow = Instance.new("ImageLabel")
                    lineShadow.Name = "LineShadow"
                    lineShadow.Parent = linesec
                    lineShadow.BackgroundTransparency = 1
                    lineShadow.Image = "rbxassetid://5028857084"
                    lineShadow.ImageTransparency = 0.6
                    lineShadow.ScaleType = Enum.ScaleType.Slice
                    lineShadow.SliceCenter = Rect.new(24, 24, 276, 276)
                    lineShadow.Size = UDim2.new(1, 8, 1, 8)
                    lineShadow.Position = UDim2.new(0.5, 0, 0.5, 0)
                    lineShadow.AnchorPoint = Vector2.new(0.5, 0.5)
                    lineShadow.ZIndex = linesec.ZIndex - 1
                    local item = nil
                    local isEnabled = false

                    if entry then
                        local visibilitySectionFrame = Instance.new("Frame")
                        local visibilitySectionFrameCorner = Instance.new("UICorner")
                        local imageButton = Instance.new("ImageButton")
                        local visibilityOff = Instance.new("ImageButton")
                        local visibilityButton = Instance.new("TextButton")
                        visibilityButton.Name = "VisibilityButton"
                        visibilityButton.Parent = topsec
                        visibilityButton.AnchorPoint = Vector2.new(1, 0.5)
                        visibilityButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        visibilityButton.BackgroundTransparency = 1
                        visibilityButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        visibilityButton.BorderSizePixel = 0
                        visibilityButton.Font = Enum.Font.SourceSans
                        visibilityButton.Text = ""
                        visibilityButton.TextColor3 = Color3.fromRGB(0, 0, 0)
                        visibilityButton.TextSize = 14
                        visibilityButton.ZIndex = 2
                        visibilityButton.Position = UDim2.new(1, -5, 0.5, 0)
                        visibilityButton.Size = UDim2.new(0, 20, 0, 20)
                        visibilitySectionFrame.Name = "VisibilitySectionFrame"
                        visibilitySectionFrame.Parent = topsec
                        visibilitySectionFrame.AnchorPoint = Vector2.new(1, 0.5)
                        visibilitySectionFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                        visibilitySectionFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        visibilitySectionFrame.BorderSizePixel = 0
                        visibilitySectionFrame.Position = UDim2.new(1, -12, 0.5, 0)
                        visibilitySectionFrame.Size = UDim2.new(0, 20, 0, 20)
                        visibilitySectionFrameCorner.CornerRadius = UDim.new(0, 4)
                        visibilitySectionFrameCorner.Name = "VisibilitySectionFrameCorner"
                        visibilitySectionFrameCorner.Parent = visibilitySectionFrame
                        imageButton.Name = "visibility"
                        imageButton.Parent = visibilitySectionFrame
                        imageButton.AnchorPoint = Vector2.new(0.5, 0.5)
                        imageButton.BackgroundTransparency = 1
                        imageButton.LayoutOrder = 4
                        imageButton.Position = UDim2.new(0.5, 0, 0.5, 0)
                        imageButton.Size = UDim2.new(1, -4, 1, -4)
                        imageButton.ZIndex = 2
                        imageButton.Image = "rbxassetid://3926307971"
                        imageButton.ImageRectOffset = Vector2.new(84, 44)
                        imageButton.ImageRectSize = Vector2.new(36, 36)
                        imageButton.ImageTransparency = 1
                        visibilityOff.Name = "visibility_off"
                        visibilityOff.Parent = visibilitySectionFrame
                        visibilityOff.AnchorPoint = Vector2.new(0.5, 0.5)
                        visibilityOff.BackgroundTransparency = 1
                        visibilityOff.LayoutOrder = 4
                        visibilityOff.Position = UDim2.new(0.5, 0, 0.5, 0)
                        visibilityOff.Size = UDim2.new(1, -4, 1, -4)
                        visibilityOff.ZIndex = 2
                        visibilityOff.Image = "rbxassetid://3926307971"
                        visibilityOff.ImageRectOffset = Vector2.new(564, 44)
                        visibilityOff.ImageRectSize = Vector2.new(36, 36)
                        visibilityOff.ImageTransparency = 0

                        visibilityButton.MouseButton1Down:Connect(function()
                            local value

                            if isEnabled then
                                value = false
                            else
                                value = true
                            end

                            isEnabled = value
                            local create = TweenService.Create
                            local tweenInfo = TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"] / 2)
                            local data = {}
                            local entry = isEnabled
                            local imageTransparency = entry and 0 or 1
                            data.ImageTransparency = imageTransparency
                            create(TweenService, imageButton, tweenInfo, data):Play()
                            wait(getgenv().UIColor["Tween Animation 1 Speed"] / 4)
                            local result = TweenService.Create
                            local animation = TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"] / 2)
                            local store = {}
                            local payload = isEnabled
                            local imageTransparency2 = payload and 1 or 0
                            store.ImageTransparency = imageTransparency2
                            result(TweenService, visibilityOff, animation, store):Play()
                            local record = TweenService.Create
                            local extra = TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"])
                            local collection = {}
                            local udim = UDim2.new
                            local temp = isEnabled
                            local other = temp and item or 30
                            collection.Size = udim(1, -5, 0, other)
                            record(TweenService, frame, extra, collection):Play()
                        end)
                    end

                    if second then
                        local sectionGap = Instance.new("Frame")
                        sectionGap.Name = "SectionGap"
                        sectionGap.Parent = pageList
                        sectionGap.Size = UDim2.new(1, -5, 0, 30)
                        sectionGap.ClipsDescendants = true
                        sectionGap.Transparency = 1
                    end

                    gradient.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(0.5, 0),
                        NumberSequenceKeypoint.new(0.51, 0.02),
                        NumberSequenceKeypoint.new(1, 1),
                    })

                    gradient.Parent = linesec
                    listLayout.Name = "SectionList"
                    listLayout.Parent = frame
                    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
                    listLayout.Padding = UDim.new(0, 5)

                    listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                        if not entry then
                            frame.Size = UDim2.new(1, -5, 0, listLayout.AbsoluteContentSize.Y + 5)
                        end

                        item = listLayout.AbsoluteContentSize.Y + 5

                        if isEnabled then
                            TweenService:Create(
                                frame,
                                TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]),
                                { Size = UDim2.new(1, -5, 0, item) }
                            ):Play()
                        end
                    end)

                    return {
                        CreateToggle = function(option, onChange)
                            local word = tostring(option.Title)
                            local value = option.Desc
                            local default = option.Default

                            if default == nil then
                                default = false
                            end

                            local listener = onChange or function() end
                            local toggleFrame = Instance.new("Frame")
                            local togFrame1 = Instance.new("Frame")
                            local checkbox = Instance.new("Frame")
                            local checkbox2 = Instance.new("Frame")
                            local check = Instance.new("Frame")
                            local toggleDesc = Instance.new("TextLabel")
                            local textColor = Instance.new("TextLabel")
                            local background1 = Instance.new("Frame")
                            local toggleCorner = Instance.new("UICorner")
                            local toggleButton = Instance.new("TextButton")
                            local toggleList = Instance.new("UIListLayout")
                            toggleFrame.Name = "ToggleFrame"
                            toggleFrame.Parent = frame
                            toggleFrame.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            toggleFrame.BackgroundTransparency = 1
                            toggleFrame.Position = UDim2.new(0, 0, 0.300000012, 0)
                            toggleFrame.Size = UDim2.new(1, 0, 0, 0)
                            toggleFrame.AutomaticSize = Enum.AutomaticSize.Y
                            togFrame1.Name = "TogFrame1"
                            togFrame1.Parent = toggleFrame
                            togFrame1.AnchorPoint = Vector2.new(0.5, 0.5)
                            togFrame1.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            togFrame1.BackgroundTransparency = 1
                            togFrame1.Position = UDim2.new(0.5, 0, 0.5, 0)
                            togFrame1.Size = UDim2.new(1, -10, 0, 0)
                            togFrame1.AutomaticSize = Enum.AutomaticSize.Y
                            checkbox.Name = "checkbox"
                            checkbox.Parent = togFrame1
                            checkbox.AnchorPoint = Vector2.new(1, 0.5)
                            checkbox.BackgroundColor3 = getgenv().UIColor["Toggle Border Color"]
                            checkbox.Position = UDim2.new(1, -5, 0.5, 3)
                            checkbox.Size = UDim2.new(0, 22.5, 0, 22.5)
                            checkbox.BorderSizePixel = 0
                            checkbox2.Name = "checkbox2"
                            checkbox2.Parent = checkbox
                            checkbox2.AnchorPoint = Vector2.new(0.5, 0.5)
                            checkbox2.BackgroundColor3 = getgenv().UIColor["Background 1 Color"]
                            checkbox2.Position = UDim2.new(0.5, 0, 0.5, 0)
                            checkbox2.Size = UDim2.new(0, 18, 0, 18)
                            checkbox2.BorderSizePixel = 0
                            local checkboxCorner = Instance.new("UICorner")
                            checkboxCorner.CornerRadius = UDim.new(0, 4)
                            checkboxCorner.Name = "checkboxCorner"
                            checkboxCorner.Parent = checkbox
                            check.Name = "check"
                            check.Parent = checkbox2
                            check.AnchorPoint = Vector2.new(0, 1)
                            check.BackgroundColor3 = getgenv().UIColor["Toggle Checked Color"]
                            check.Position = UDim2.new(0, 0, 1, 0)
                            local amount = 5

                            if value then
                                amount = 0
                                toggleDesc.Name = "ToggleDesc"
                                toggleDesc.Parent = togFrame1
                                toggleDesc.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                                toggleDesc.BackgroundTransparency = 1
                                toggleDesc.Position = UDim2.new(0, 15, 0, 20)
                                toggleDesc.Size = UDim2.new(1, -50, 0, 0)
                                toggleDesc.Font = Enum.Font.GothamBlack
                                toggleDesc.Text = value
                                toggleDesc.TextSize = 13
                                toggleDesc.TextWrapped = true
                                toggleDesc.TextXAlignment = Enum.TextXAlignment.Left
                                toggleDesc.RichText = true
                                toggleDesc.AutomaticSize = Enum.AutomaticSize.Y
                                toggleDesc.TextColor3 = getgenv().UIColor["Toggle Desc Color"]
                            else
                                toggleDesc.Text = ""
                            end

                            textColor.Name = "TextColor"
                            textColor.Parent = togFrame1
                            textColor.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            textColor.BackgroundTransparency = 1
                            textColor.Position = UDim2.new(0, 10, 0, amount)
                            textColor.Size = UDim2.new(1, -10, 0, 20)
                            textColor.Font = Enum.Font.GothamBlack
                            textColor.Text = word
                            textColor.TextSize = 14
                            textColor.TextXAlignment = Enum.TextXAlignment.Left
                            textColor.TextYAlignment = Enum.TextYAlignment.Center
                            textColor.RichText = true
                            textColor.AutomaticSize = Enum.AutomaticSize.Y
                            textColor.TextColor3 = getgenv().UIColor["Text Color"]
                            background1.Name = "Background1"
                            background1.Parent = togFrame1
                            background1.Size = UDim2.new(1, 0, 1, 6)
                            background1.ZIndex = 0
                            background1.BackgroundColor3 = getgenv().UIColor["Background 1 Color"]
                            background1.BackgroundTransparency = getgenv().UIColor["Background 1 Transparency"]
                            toggleCorner.CornerRadius = UDim.new(0, 4)
                            toggleCorner.Name = "ToggleCorner"
                            toggleCorner.Parent = background1
                            toggleButton.Name = "ToggleButton"
                            toggleButton.Parent = togFrame1
                            toggleButton.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            toggleButton.BackgroundTransparency = 1
                            toggleButton.AnchorPoint = Vector2.new(1, 0.5)
                            toggleButton.Size = UDim2.new(0, 25, 0, 25)
                            toggleButton.Position = UDim2.new(1, -5, 0.5, 3)
                            toggleButton.Font = Enum.Font.SourceSans
                            toggleButton.Text = ""
                            toggleButton.TextColor3 = Color3.fromRGB(0, 0, 0)
                            toggleButton.TextSize = 14
                            toggleList.Name = "ToggleList"
                            toggleList.Parent = toggleFrame
                            toggleList.HorizontalAlignment = Enum.HorizontalAlignment.Center
                            toggleList.SortOrder = Enum.SortOrder.LayoutOrder
                            toggleList.VerticalAlignment = Enum.VerticalAlignment.Center
                            toggleList.Padding = UDim.new(0, 5)

                            local function handler(value)
                                local entry = value and UDim2.new(0.8, 0, 0.8, 0) or UDim2.new(0, 0, 0, 0)
                                local udim = UDim2.new(0.5, 0, 0.5, 0)
                                local vector = Vector2.new(0.5, 0.5)
                                game.TweenService
                                    :Create(
                                        check,
                                        TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]),
                                        { Size = entry, Position = udim, AnchorPoint = vector }
                                    )
                                    :Play()
                                listener(value)
                            end

                            if listener then
                                handler(default)
                            end

                            local function run()
                                local value

                                if default then
                                    value = false
                                else
                                    value = true
                                end

                                default = value
                                handler(default)
                            end

                            toggleButton.MouseButton1Down:Connect(function()
                                run()
                            end)

                            local functionCreate = {
                                SetStage = function(value)
                                    if value ~= default then
                                        run()
                                    end
                                end,
                                GetText = function()
                                    return textColor
                                end,
                            }

                            option.FunctionCreate = functionCreate
                            option.Page_Name = text
                            option.Section_Name = sectionName
                            Library:RegisterOption(option, callback)
                            return functionCreate
                        end,
                        CreateButton = function(option, callback)
                            local title = option.Title
                            local icon = option.Icon
                            local onChange = callback or function() end
                            local value = onChange
                            option.Page_Name = text
                            option.Section_Name = sectionName
                            option.Button = true
                            local TweenService2 = game:GetService("TweenService")
                            local panel = Instance.new("Frame")
                            local rowBG = Instance.new("Frame")
                            local corner = Instance.new("UICorner")
                            local rowHover = Instance.new("Frame")
                            local rounding = Instance.new("UICorner")
                            local textColor = Instance.new("TextLabel")
                            local clickArea = Instance.new("Frame")
                            local radius = Instance.new("UICorner")
                            local uiScale = Instance.new("UIScale")
                            local gradient = Instance.new("UIGradient")
                            local row = Instance.new("Frame")
                            local extra = Instance.new("UICorner")
                            local image = Instance.new("ImageLabel")
                            local button = Instance.new("TextButton")
                            local entry = title or "Button"
                            panel.Name = entry .. "_Row"
                            panel.Parent = frame
                            panel.BackgroundTransparency = 1
                            panel.Size = UDim2.new(1, 0, 0, 40)
                            rowBG.Name = "RowBG"
                            rowBG.Parent = panel
                            rowBG.AnchorPoint = Vector2.new(0.5, 0.5)
                            rowBG.Position = UDim2.new(0.5, 0, 0.5, 0)
                            rowBG.Size = UDim2.new(1, -10, 1, 0)
                            local uiColor = getgenv().UIColor
                            local background2Color3 = uiColor and getgenv().UIColor["Background 2 Color"]
                                or Color3.fromRGB(36, 36, 48)
                            rowBG.BackgroundColor3 = background2Color3
                            local uiColor2 = getgenv().UIColor
                            local background1Transparency = uiColor2 and getgenv().UIColor["Background 1 Transparency"]
                                or 0.2
                            rowBG.BackgroundTransparency = background1Transparency
                            corner.CornerRadius = UDim.new(0, 10)
                            corner.Parent = rowBG
                            rowHover.Name = "RowHover"
                            rowHover.Parent = rowBG
                            local uiColor3 = getgenv().UIColor
                            local background3Color = uiColor3 and getgenv().UIColor["Background 3 Color"]
                                or Color3.fromRGB(255, 255, 255)
                            rowHover.BackgroundColor3 = background3Color
                            rowHover.BackgroundTransparency = 1
                            rowHover.Size = UDim2.new(1, 0, 1, 0)
                            rowHover.ZIndex = rowBG.ZIndex + 1
                            rounding.CornerRadius = UDim.new(0, 10)
                            rounding.Parent = rowHover
                            textColor.Name = "TextColor"
                            textColor.Parent = rowBG
                            textColor.BackgroundTransparency = 1
                            textColor.Position = UDim2.new(0, 12, 0, 0)
                            textColor.Size = UDim2.new(1, -110, 1, 0)
                            textColor.Font = Enum.Font.GothamBold
                            local item = title or "Button"
                            textColor.Text = item
                            textColor.TextSize = 14
                            textColor.TextXAlignment = Enum.TextXAlignment.Left
                            local uiColor4 = getgenv().UIColor
                            local guiTextColor = uiColor4 and getgenv().UIColor["GUI Text Color"]
                                or Color3.fromRGB(225, 228, 233)
                            textColor.TextColor3 = guiTextColor

                            if getgenv().UIColor and getgenv().UIColor["Text Stroke Transparency"] then
                                textColor.TextStrokeTransparency = getgenv().UIColor["Text Stroke Transparency"]
                            end

                            clickArea.Name = "ClickArea"
                            clickArea.Parent = rowBG
                            clickArea.AnchorPoint = Vector2.new(1, 0.5)
                            clickArea.Position = UDim2.new(1, -8, 0.5, 0)
                            clickArea.Size = UDim2.new(0, 94, 0, 30)
                            clickArea.BackgroundTransparency = 0
                            radius.CornerRadius = UDim.new(0, 12)
                            radius.Parent = clickArea
                            gradient.Parent = clickArea
                            gradient.Rotation = 90

                            gradient.Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 241, 196)),
                                ColorSequenceKeypoint.new(0.65, Color3.fromRGB(255, 219, 120)),
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 198, 92)),
                            })

                            image.Parent = clickArea
                            image.BackgroundTransparency = 1
                            image.Image = "rbxassetid://5028857084"
                            image.ImageTransparency = 0.55
                            image.ScaleType = Enum.ScaleType.Slice
                            image.SliceCenter = Rect.new(24, 24, 276, 276)
                            image.Size = UDim2.new(1, 14, 1, 14)
                            image.Position = UDim2.new(0.5, 0, 0.5, 0)
                            image.AnchorPoint = Vector2.new(0.5, 0.5)
                            image.ZIndex = clickArea.ZIndex - 1
                            row.Parent = clickArea
                            row.BackgroundTransparency = 0.85
                            row.Size = UDim2.new(1, -6, 0, 10)
                            row.Position = UDim2.new(0.5, 0, 0, 2)
                            row.AnchorPoint = Vector2.new(0.5, 0)
                            row.ZIndex = clickArea.ZIndex + 1
                            row.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                            extra.CornerRadius = UDim.new(0, 10)
                            extra.Parent = row
                            uiScale.Parent = clickArea
                            uiScale.Scale = 1
                            button.Name = "Button"
                            button.Parent = clickArea
                            button.BackgroundTransparency = 1
                            button.Size = UDim2.new(1, 0, 1, 0)
                            button.AutoButtonColor = false
                            button.Font = Enum.Font.GothamBold
                            local result = icon
                                    and (typeof(icon) == "string" and string.find(icon, "rbxassetid://") == 1)
                                    and ""
                                or "Click"
                            button.Text = result
                            button.TextSize = 13
                            button.TextColor3 = Color3.fromRGB(25, 28, 36)
                            button.TextXAlignment = Enum.TextXAlignment.Center

                            if icon then
                                if typeof(icon) == "string" and string.find(icon, "rbxassetid://") == 1 then
                                    local image = Instance.new("ImageLabel")
                                    image.Parent = clickArea
                                    image.BackgroundTransparency = 1
                                    image.Size = UDim2.new(0, 18, 0, 18)
                                    image.Position = UDim2.new(0, 10, 0.5, -9)
                                    image.Image = icon
                                    image.ImageTransparency = 0
                                    image.ScaleType = Enum.ScaleType.Fit
                                    button.Text = "Click"
                                    button.TextXAlignment = Enum.TextXAlignment.Left
                                    button.Position = UDim2.new(0, 34, 0, 0)
                                    button.Size = UDim2.new(1, -36, 1, 0)
                                else
                                    local label = Instance.new("TextLabel")
                                    label.Parent = clickArea
                                    label.BackgroundTransparency = 1
                                    label.Size = UDim2.new(0, 18, 1, 0)
                                    label.Position = UDim2.new(0, 10, 0, 0)
                                    label.Font = Enum.Font.GothamBold
                                    label.Text = tostring(icon)
                                    label.TextSize = 14
                                    label.TextColor3 = Color3.fromRGB(25, 28, 36)
                                    button.Text = "Click"
                                    button.TextXAlignment = Enum.TextXAlignment.Left
                                    button.Position = UDim2.new(0, 34, 0, 0)
                                    button.Size = UDim2.new(1, -36, 1, 0)
                                end
                            end

                            local tween = TweenService2:Create(uiScale, TweenInfo.new(0.12), { Scale = 1.05 })
                            local tween2 = TweenService2:Create(uiScale, TweenInfo.new(0.12), { Scale = 1 })
                            local tween3 =
                                TweenService2:Create(rowHover, TweenInfo.new(0.12), { BackgroundTransparency = 0.94 })
                            local tween4 =
                                TweenService2:Create(rowHover, TweenInfo.new(0.12), { BackgroundTransparency = 1 })
                            local tween5 = TweenService2:Create(gradient, TweenInfo.new(0.15), { Rotation = 75 })
                            local tween6 = TweenService2:Create(gradient, TweenInfo.new(0.15), { Rotation = 90 })

                            button.MouseEnter:Connect(function()
                                tween:Play()
                                tween3:Play()
                                tween5:Play()
                            end)

                            button.MouseLeave:Connect(function()
                                tween2:Play()
                                tween4:Play()
                                tween6:Play()
                            end)

                            button.MouseButton1Down:Connect(function()
                                TweenService2:Create(uiScale, TweenInfo.new(0.08), { Scale = 0.96 }):Play()
                                local ripple = Instance.new("Frame")
                                ripple.Name = "Ripple"
                                ripple.Parent = clickArea
                                ripple.AnchorPoint = Vector2.new(0.5, 0.5)
                                ripple.Position = UDim2.new(0.5, 0, 0.5, 0)
                                ripple.Size = UDim2.new(0, 0, 0, 0)
                                ripple.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                ripple.BackgroundTransparency = 0.6
                                ripple.ZIndex = clickArea.ZIndex + 2
                                Instance.new("UICorner", ripple).CornerRadius = UDim.new(1, 0)
                                TweenService2
                                    :Create(
                                        ripple,
                                        TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                                        { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 }
                                    )
                                    :Play()

                                task.delay(0.36, function()
                                    ripple:Destroy()
                                end)

                                task.defer(value)
                                task.wait(0.08)
                                tween:Play()
                            end)

                            option.FunctionCreate = {
                                GetText = function()
                                    return textColor
                                end,
                            }

                            Library:RegisterOption(option, value)
                        end,
                        CreateLabel = function(option)
                            local word = tostring
                            local title = option.Title
                            local value = title or "Label"
                            local entry = word(value)
                            local labelFrame = Instance.new("Frame")
                            local labelBG = Instance.new("Frame")
                            local corner = Instance.new("UICorner")
                            local stroke = Instance.new("UIStroke")
                            local extra = Instance.new("TextLabel")
                            labelFrame.Name = "LabelFrame"
                            labelFrame.Parent = frame
                            labelFrame.BackgroundTransparency = 1
                            labelFrame.Size = UDim2.new(1, 0, 0, 0)
                            labelFrame.AutomaticSize = Enum.AutomaticSize.Y
                            labelBG.Name = "LabelBG"
                            labelBG.Parent = labelFrame
                            labelBG.AnchorPoint = Vector2.new(0.5, 0)
                            labelBG.Position = UDim2.new(0.5, 0, 0, 0)
                            labelBG.Size = UDim2.new(1, -10, 0, -10)
                            local color = option.Color
                            local background2Color3 = color or getgenv().UIColor["Background 2 Color"]
                            labelBG.BackgroundColor3 = background2Color3
                            labelBG.AutomaticSize = Enum.AutomaticSize.Y
                            labelBG.BackgroundTransparency = getgenv().UIColor["Background 1 Transparency"]

                            if option.Invisible then
                                labelBG.BackgroundTransparency = 1
                            end

                            corner.CornerRadius = UDim.new(0, 6)
                            corner.Parent = labelBG
                            stroke.Parent = labelBG
                            stroke.Thickness = 1
                            stroke.Transparency = 0.7
                            stroke.Color = getgenv().UIColor["Border Color"]
                            extra.Name = "TextColor"
                            extra.Parent = labelBG
                            extra.BackgroundTransparency = 1
                            extra.Position = UDim2.new(0, 12, 0, 6)
                            extra.Size = UDim2.new(1, -24, 1, -12)
                            extra.Font = Enum.Font.GothamSemibold
                            extra.Text = entry
                            extra.TextSize = 14
                            extra.TextXAlignment = Enum.TextXAlignment.Left
                            extra.AutomaticSize = Enum.AutomaticSize.Y
                            extra.TextWrapped = true
                            local textColor = option.TextColor
                            local labelColor = textColor or getgenv().UIColor["Label Color"]
                            extra.TextColor3 = labelColor
                            extra.TextStrokeTransparency = getgenv().UIColor["Text Stroke Transparency"]

                            if option.Invisible then
                                extra.TextTransparency = 1
                            end

                            local functionCreate = {
                                SetText = function(value)
                                    extra.Text = value
                                end,
                                GetText = function()
                                    return extra.Text
                                end,
                                SetColor = function(textColor3)
                                    extra.TextColor3 = textColor3
                                end,
                                Highlight = function(value)
                                    local create = TweenService.Create
                                    local tweenInfo = TweenInfo.new(0.25)
                                    local data = { Transparency = 0.2 }
                                    local pageSelectedColor = value or getgenv().UIColor["Page Selected Color"]
                                    data.Color = pageSelectedColor
                                    create(TweenService, stroke, tweenInfo, data):Play()
                                    TweenService:Create(labelBG, TweenInfo.new(0.25), { BackgroundTransparency = 0.15 })
                                        :Play()
                                end,
                            }

                            option.Page_Name = text
                            option.Section_Name = sectionName
                            option.TextLabel = true
                            option.FunctionCreate = functionCreate
                            Library:RegisterOption(option, Callback)
                            return functionCreate
                        end,
                        CreateDropdown = function(option, onChange)
                            local word = tostring(option.Title)
                            local list = option.List
                            local search = option.Search
                            local extra = search or false
                            local selected = option.Selected
                            local other = selected or false
                            local slider = option.Slider
                            local alt = slider or false
                            local sliderRelease = option.SliderRelease
                            local secondary = sliderRelease or false
                            local default = option.Default
                            local priority = option.Priority
                            local detail = priority or false
                            local listener = onChange or function() end
                            local indexTable = option.IndexTable
                            local sortPairs = option.SortPairs or pairs
                            local panel = Instance.new("Frame")
                            local background1 = Instance.new("Frame")
                            local dropdowncorner = Instance.new("UICorner")
                            local background2 = Instance.new("Frame")
                            local corner = Instance.new("UICorner")
                            local image = Instance.new("ImageLabel")
                            local button = Instance.new("TextButton")
                            local row = Instance.new("Frame")
                            local scroll = Instance.new("ScrollingFrame")
                            local card = Instance.new("Frame")
                            local listLayout = Instance.new("UIListLayout")
                            local data = {}
                            local store = {}

                            if alt and type(default) == "table" then
                                for index, value in sortPairs(default) do
                                    data[index] = value
                                end
                            end

                            local textColorPlaceholder

                            if extra then
                                textColorPlaceholder = Instance.new("TextBox")
                            else
                                textColorPlaceholder = Instance.new("TextLabel")
                            end

                            panel.Name = word .. "DropdownFrame"
                            panel.Parent = frame
                            panel.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            panel.BackgroundTransparency = 1
                            panel.Position = UDim2.new(0, 0, 0.473684222, 0)
                            panel.Size = UDim2.new(1, 0, 0, 25)
                            background1.Name = "Background1"
                            background1.Parent = panel
                            background1.AnchorPoint = Vector2.new(0.5, 0.5)
                            background1.Position = UDim2.new(0.5, 0, 0.5, 0)
                            background1.Size = UDim2.new(1, -10, 1, 0)
                            background1.ClipsDescendants = true
                            background1.BackgroundColor3 = getgenv().UIColor["Background 1 Color"]
                            background1.BackgroundTransparency = getgenv().UIColor["Background 1 Transparency"]
                            dropdowncorner.CornerRadius = UDim.new(0, 4)
                            dropdowncorner.Name = "Dropdowncorner"
                            dropdowncorner.Parent = background1
                            background2.Name = "Background2"
                            background2.Parent = background1
                            background2.Size = UDim2.new(1, 0, 0, 25)
                            background2.BackgroundColor3 = getgenv().UIColor["Background 2 Color"]
                            background2.BackgroundTransparency = getgenv().UIColor["Background 1 Transparency"]
                            corner.CornerRadius = UDim.new(0, 4)
                            corner.Parent = background2
                            textColorPlaceholder.Name = "TextColorPlaceholder"
                            textColorPlaceholder.Parent = background2
                            textColorPlaceholder.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            textColorPlaceholder.BackgroundTransparency = 1
                            textColorPlaceholder.Position = UDim2.new(0, 10, 0, 0)
                            local udim = UDim2.new(1, -40, 1, 0)
                            textColorPlaceholder.Size = udim
                            textColorPlaceholder.Font = Enum.Font.GothamBlack
                            textColorPlaceholder.Text = ""
                            textColorPlaceholder.TextSize = 14
                            textColorPlaceholder.TextXAlignment = Enum.TextXAlignment.Left
                            textColorPlaceholder.ClipsDescendants = true
                            local stringValue = Instance.new("StringValue", textColorPlaceholder)
                            stringValue.Value = ""
                            local entry = nil

                            if detail then
                                entry = {}

                                if typeof(default) == "table" then
                                    for index, value in ipairs(default) do
                                        table.insert(entry, value)
                                    end
                                end
                            end

                            if default and table.find(list, default) then
                                stringValue.Value = default
                            end

                            if other then
                                if extra then
                                    textColorPlaceholder.PlaceholderColor3 = getgenv().UIColor["Placeholder Text Color"]
                                    local caption = tostring
                                    local preset = default or ""
                                    textColorPlaceholder.PlaceholderText = word .. ": " .. caption(preset)
                                else
                                    local caption = tostring
                                    local preset = default or ""
                                    textColorPlaceholder.Text = word .. ": " .. caption(preset)
                                end
                            elseif extra then
                                textColorPlaceholder.PlaceholderColor3 = getgenv().UIColor["Placeholder Text Color"]
                                local text = tostring
                                local fallback = default or ""
                                textColorPlaceholder.PlaceholderText = word .. ": " .. text(fallback)
                            else
                                local text = tostring
                                local fallback = default or ""
                                textColorPlaceholder.Text = word .. ": " .. text(fallback)
                            end

                            textColorPlaceholder.TextColor3 = getgenv().UIColor["Text Color"]
                            image.Name = "ImgDrop"
                            image.Parent = background2
                            image.AnchorPoint = Vector2.new(1, 0.5)
                            image.BackgroundTransparency = 1
                            image.BorderColor3 = Color3.fromRGB(27, 42, 53)
                            image.Position = UDim2.new(1, -6, 0.5, 0)
                            image.Size = UDim2.new(0, 15, 0, 15)
                            image.Image = "rbxassetid://6954383209"
                            image.ImageColor3 = getgenv().UIColor["Dropdown Icon Color"]
                            button.Name = "DropdownButton"
                            button.Parent = background2
                            button.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            button.BackgroundTransparency = 1
                            local item = extra and UDim2.new(0, 30, 0, 30) or UDim2.new(1, 0, 1, 0)
                            button.Size = item
                            local result = extra and UDim2.new(1, -35, 0, 0) or UDim2.new(0, 0, 0, 0)
                            button.Position = result
                            button.Font = Enum.Font.GothamBold
                            button.Text = ""
                            button.TextColor3 = Color3.fromRGB(230, 230, 230)
                            button.TextSize = 14
                            row.Name = "Dropdownlisttt"
                            row.Parent = background1
                            row.BackgroundTransparency = 1
                            row.BorderSizePixel = 0
                            row.Position = UDim2.new(0, 0, 0, 25)
                            row.Size = UDim2.new(1, 0, 0, 25)
                            row.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            scroll.Name = "DropdownScroll"
                            scroll.Parent = row
                            scroll.Active = true
                            scroll.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            scroll.BackgroundTransparency = 1
                            scroll.BorderSizePixel = 0
                            scroll.Size = UDim2.new(1, 0, 1, 0)
                            scroll.BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
                            scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
                            scroll.ScrollBarThickness = 5
                            scroll.TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
                            scroll.ScrollingEnabled = true
                            scroll.VerticalScrollBarInset = Enum.ScrollBarInset.Always
                            card.Name = "ScrollContainer"
                            card.Parent = scroll
                            card.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            card.BackgroundTransparency = 1
                            card.Position = UDim2.new(0, 5, 0, 5)
                            card.Size = UDim2.new(1, -15, 1, -5)
                            listLayout.Name = "ScrollContainerList"
                            listLayout.Parent = card
                            listLayout.SortOrder = Enum.SortOrder.LayoutOrder
                            listLayout.Padding = UDim.new(0, 5)

                            listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                                scroll.CanvasSize = UDim2.new(0, 0, 0, 10 + listLayout.AbsoluteContentSize.Y + 5)
                            end)

                            local isEnabled = false
                            local collection = {}
                            local records = {}

                            local function handler()
                                for index in sortPairs(collection) do
                                    collection[index] = nil
                                end

                                for index, child in sortPairs(card:GetChildren()) do
                                    if
                                        not child:IsA("UIListLayout")
                                        and not child:IsA("UIPadding")
                                        and not child:IsA("UIGridLayout")
                                    then
                                        child.Visible = false
                                    end
                                end

                                local text = string.lower(textColorPlaceholder.Text)
                                textColorPlaceholder.Text = text
                            end

                            local function run()
                                for index, entry in sortPairs(records) do
                                    if string.find(entry, textColorPlaceholder.Text) then
                                        table.insert(collection, entry)
                                    end
                                end

                                local value, entry, item = sortPairs(card:GetChildren())
                                local result = item
                                local data = value
                                local payload = entry

                                while true do
                                    local value, entry = data(payload, result)
                                    if value == nil then
                                        break
                                    end

                                    for index, value in sortPairs(collection) do
                                        if value == entry.Name then
                                            entry.Visible = true
                                        end
                                    end

                                    result = value
                                end
                            end

                            local function apply()
                                local value = next
                                local children, entry = card:GetChildren()

                                for index, item in value, children, entry do
                                    if item:IsA("Frame") then
                                        item:Destroy()
                                    end
                                end
                            end

                            local payload = list
                            local record

                            record = function(value)
                                local item = value or sortPairs
                                sortPairs = item
                                apply()
                                records = {}

                                for index, value in sortPairs(payload) do
                                    if other then
                                        table.insert(records, string.lower(index))
                                    elseif alt then
                                        table.insert(records, string.lower(value.Title))
                                    else
                                        table.insert(records, string.lower(value))
                                    end
                                end

                                if other then
                                    for index, value in sortPairs(payload) do
                                        local entry = value
                                        local frame = Instance.new("Frame")
                                        local sampleItemCorner = Instance.new("UICorner")
                                        local sampleItemBG = Instance.new("Frame")
                                        local sampleItemBGCorner = Instance.new("UICorner")
                                        local sampleItemTitle = Instance.new("TextLabel")
                                        local imageButton = Instance.new("ImageButton")
                                        local sampleItemButton = Instance.new("TextButton")
                                        frame.Name = string.lower(index)
                                        frame.Parent = card
                                        frame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                                        frame.BackgroundTransparency = 1
                                        frame.BorderColor3 = Color3.fromRGB(27, 42, 53)
                                        frame.LayoutOrder = 1
                                        frame.Position = UDim2.new(0, 0, 0.208333328, 0)
                                        frame.Size = UDim2.new(1, 0, 0, 25)
                                        sampleItemCorner.CornerRadius = UDim.new(0, 4)
                                        sampleItemCorner.Name = "SampleItemCorner"
                                        sampleItemCorner.Parent = frame
                                        sampleItemBG.Name = "SampleItemBG"
                                        sampleItemBG.Parent = frame
                                        sampleItemBG.AnchorPoint = Vector2.new(0.5, 0.5)
                                        local dropdownSelectedCheckColor = entry
                                                and getgenv().UIColor["Dropdown Selected Check Color"]
                                            or Color3.fromRGB(255, 255, 255)
                                        sampleItemBG.BackgroundColor3 = dropdownSelectedCheckColor
                                        local backgroundTransparency2 = entry and 0.5 or 1
                                        sampleItemBG.BackgroundTransparency = backgroundTransparency2
                                        sampleItemBG.BorderColor3 = Color3.fromRGB(27, 42, 53)
                                        sampleItemBG.Position = UDim2.new(0.5, 0, 0.5, 0)
                                        sampleItemBG.Size = UDim2.new(1, 0, 1, 0)
                                        sampleItemBGCorner.CornerRadius = UDim.new(0, 4)
                                        sampleItemBGCorner.Name = "SampleItemBGCorner"
                                        sampleItemBGCorner.Parent = sampleItemBG
                                        sampleItemTitle.Name = "SampleItemTitle"
                                        sampleItemTitle.Parent = sampleItemBG
                                        sampleItemTitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        sampleItemTitle.BackgroundTransparency = 1
                                        sampleItemTitle.BorderColor3 = Color3.fromRGB(27, 42, 53)
                                        sampleItemTitle.Position = UDim2.new(0, 10, 0, 0)
                                        sampleItemTitle.Size = UDim2.new(1, -40, 0, 25)
                                        sampleItemTitle.Font = Enum.Font.GothamBlack
                                        sampleItemTitle.Text = index
                                        sampleItemTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
                                        sampleItemTitle.TextSize = 14
                                        sampleItemTitle.TextStrokeTransparency = 0.5
                                        sampleItemTitle.TextXAlignment = Enum.TextXAlignment.Left
                                        imageButton.Name = "SampleItemCheck"
                                        imageButton.Parent = sampleItemBG
                                        imageButton.AnchorPoint = Vector2.new(1, 0.5)
                                        imageButton.BackgroundTransparency = 1
                                        imageButton.Position = UDim2.new(1, 0, 0.5, 0)
                                        imageButton.Size = UDim2.new(0, 25, 0, 25)
                                        imageButton.ZIndex = 2
                                        imageButton.Image = "rbxassetid://3926305904"
                                        imageButton.ImageColor3 = getgenv().UIColor["Dropdown Selected Check Color"]
                                        imageButton.ImageRectOffset = Vector2.new(312, 4)
                                        imageButton.ImageRectSize = Vector2.new(24, 24)
                                        local imageTransparency = entry and 0 or 1
                                        imageButton.ImageTransparency = imageTransparency
                                        sampleItemButton.Name = "SampleItemButton"
                                        sampleItemButton.Parent = frame
                                        sampleItemButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        sampleItemButton.BackgroundTransparency = 1
                                        sampleItemButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                        sampleItemButton.BorderSizePixel = 0
                                        sampleItemButton.Size = UDim2.new(1, 0, 1, 0)
                                        sampleItemButton.Font = Enum.Font.SourceSans
                                        sampleItemButton.TextColor3 = getgenv().UIColor["Text Color"]
                                        sampleItemButton.TextSize = 14
                                        sampleItemButton.TextTransparency = 1

                                        sampleItemButton.MouseEnter:Connect(function()
                                            if entry then
                                                return
                                            end
                                            TweenService
                                                :Create(
                                                    sampleItemBG,
                                                    TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]),
                                                    { BackgroundColor3 = Color3.fromRGB(255, 255, 255) }
                                                )
                                                :Play()
                                            TweenService
                                                :Create(
                                                    sampleItemBG,
                                                    TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]),
                                                    { BackgroundTransparency = 0.7 }
                                                )
                                                :Play()
                                        end)

                                        sampleItemButton.MouseLeave:Connect(function()
                                            if entry then
                                                return
                                            end
                                            TweenService
                                                :Create(
                                                    sampleItemBG,
                                                    TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]),
                                                    { BackgroundColor3 = Color3.fromRGB(255, 255, 255) }
                                                )
                                                :Play()
                                            TweenService
                                                :Create(
                                                    sampleItemBG,
                                                    TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]),
                                                    { BackgroundTransparency = 1 }
                                                )
                                                :Play()
                                        end)

                                        sampleItemButton.MouseButton1Click:Connect(function()
                                            local value

                                            if entry then
                                                value = false
                                            else
                                                value = true
                                            end

                                            entry = value
                                            local create = TweenService.Create
                                            local tweenInfo =
                                                TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"])
                                            local data = {}
                                            local item = entry
                                            local imageTransparency2 = item and 0 or 1
                                            data.ImageTransparency = imageTransparency2
                                            create(TweenService, imageButton, tweenInfo, data):Play()
                                            local result = TweenService.Create
                                            local animation =
                                                TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"])
                                            local store = {}
                                            local record = entry
                                            local dropdownSelectedCheckColor2 = record
                                                    and getgenv().UIColor["Dropdown Selected Check Color"]
                                                or Color3.fromRGB(255, 255, 255)
                                            store.BackgroundColor3 = dropdownSelectedCheckColor2
                                            result(TweenService, sampleItemBG, animation, store):Play()
                                            local temp = TweenService.Create
                                            local other = TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"])
                                            local collection = {}
                                            local alt = entry
                                            local backgroundTransparency3 = alt and 0.5 or 1
                                            collection.BackgroundTransparency = backgroundTransparency3
                                            temp(TweenService, sampleItemBG, other, collection):Play()

                                            if listener then
                                                listener(index, entry)
                                                payload[index] = entry
                                            end

                                            if extra then
                                                textColorPlaceholder.PlaceholderText = word .. ": "
                                            else
                                                textColorPlaceholder.Text = word .. ": "
                                            end
                                        end)
                                    end
                                elseif alt then
                                    for index, value in sortPairs(payload) do
                                        local text = tostring(value.Title)
                                        local entry = text or ""
                                        local amount = tonumber(value.Min)
                                        local item = amount or 0
                                        local total = tonumber(value.Max)
                                        local result = total or 100
                                        local precise = value.Precise
                                        local extra = precise or false
                                        local offset = tonumber(value.Default)
                                        local record = offset or item
                                        local frame = Instance.new("Frame")
                                        local sliderCorner = Instance.new("UICorner")
                                        local background1 = Instance.new("Frame")
                                        local sliderBGCorner = Instance.new("UICorner")
                                        local textColor = Instance.new("TextLabel")
                                        local sliderBar = Instance.new("Frame")
                                        local sliderButton = Instance.new("TextButton")
                                        local sliderBarCorner = Instance.new("UICorner")
                                        local temp = Instance.new("Frame")
                                        local barCorner = Instance.new("UICorner")
                                        local background2 = Instance.new("Frame")
                                        local sliderbox = Instance.new("UICorner")
                                        local other = Instance.new("TextBox")
                                        frame.Name = string.lower(value.Title)
                                        frame.Parent = card
                                        frame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                                        frame.BackgroundTransparency = 1
                                        frame.Position = UDim2.new(0, 0, 0.208333328, 0)
                                        frame.Size = UDim2.new(1, 0, 0, 50)
                                        sliderCorner.CornerRadius = UDim.new(0, 4)
                                        sliderCorner.Name = "SliderCorner"
                                        sliderCorner.Parent = frame
                                        background1.Name = "Background1"
                                        background1.Parent = frame
                                        background1.AnchorPoint = Vector2.new(0.5, 0.5)
                                        background1.Position = UDim2.new(0.5, 0, 0.5, 0)
                                        background1.Size = UDim2.new(1, -10, 1, 0)
                                        background1.BackgroundColor3 = getgenv().UIColor["Background 1 Color"]
                                        background1.BackgroundTransparency =
                                            getgenv().UIColor["Background 1 Transparency"]
                                        sliderBGCorner.CornerRadius = UDim.new(0, 4)
                                        sliderBGCorner.Name = "SliderBGCorner"
                                        sliderBGCorner.Parent = background1
                                        textColor.Name = "TextColor"
                                        textColor.Parent = background1
                                        textColor.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                                        textColor.BackgroundTransparency = 1
                                        textColor.Position = UDim2.new(0, 10, 0, 0)
                                        textColor.Size = UDim2.new(1, -10, 0, 25)
                                        textColor.Font = Enum.Font.GothamBlack
                                        textColor.Text = entry
                                        textColor.TextSize = 14
                                        textColor.TextXAlignment = Enum.TextXAlignment.Left
                                        textColor.TextColor3 = getgenv().UIColor["Text Color"]
                                        sliderBar.Name = "SliderBar"
                                        sliderBar.Parent = frame
                                        sliderBar.AnchorPoint = Vector2.new(0.5, 0.5)
                                        sliderBar.Position = UDim2.new(0.5, 0, 0.5, 14)
                                        sliderBar.Size = UDim2.new(1, -20, 0, 6)
                                        sliderBar.BackgroundColor3 = getgenv().UIColor["Background 2 Color"]
                                        sliderButton.Name = "SliderButton "
                                        sliderButton.Parent = sliderBar
                                        sliderButton.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                                        sliderButton.BackgroundTransparency = 1
                                        sliderButton.Size = UDim2.new(1, 0, 1, 0)
                                        sliderButton.Font = Enum.Font.GothamBold
                                        sliderButton.Text = ""
                                        sliderButton.TextColor3 = Color3.fromRGB(230, 230, 230)
                                        sliderButton.TextSize = 14
                                        sliderBarCorner.CornerRadius = UDim.new(1, 0)
                                        sliderBarCorner.Name = "SliderBarCorner"
                                        sliderBarCorner.Parent = sliderBar
                                        temp.Name = "Bar"
                                        temp.BorderSizePixel = 0
                                        temp.Parent = sliderBar
                                        temp.Size = UDim2.new(0, 0, 1, 0)
                                        temp.BackgroundColor3 = getgenv().UIColor["Slider Line Color"]
                                        barCorner.CornerRadius = UDim.new(1, 0)
                                        barCorner.Name = "BarCorner"
                                        barCorner.Parent = temp
                                        background2.Name = "Background2"
                                        background2.Parent = frame
                                        background2.AnchorPoint = Vector2.new(1, 0)
                                        background2.Position = UDim2.new(1, -10, 0, 5)
                                        background2.Size = UDim2.new(0, 150, 0, 25)
                                        background2.BackgroundColor3 = getgenv().UIColor["Background 2 Color"]
                                        sliderbox.CornerRadius = UDim.new(0, 4)
                                        sliderbox.Name = "Sliderbox"
                                        sliderbox.Parent = background2
                                        other.Name = "TextColor"
                                        other.Parent = background2
                                        other.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                                        other.BackgroundTransparency = 1
                                        other.Size = UDim2.new(1, 0, 1, 0)
                                        other.Font = Enum.Font.GothamBold
                                        other.Text = ""
                                        other.TextSize = 14
                                        other.TextColor3 = getgenv().UIColor["Text Color"]

                                        sliderButton.MouseEnter:Connect(function()
                                            TweenService
                                                :Create(
                                                    temp,
                                                    TweenInfo.new(getgenv().UIColor["Tween Animation 2 Speed"]),
                                                    {
                                                        BackgroundColor3 = getgenv().UIColor["Slider Highlight Color"],
                                                    }
                                                )
                                                :Play()
                                        end)

                                        sliderButton.MouseLeave:Connect(function()
                                            TweenService
                                                :Create(
                                                    temp,
                                                    TweenInfo.new(getgenv().UIColor["Tween Animation 2 Speed"]),
                                                    { BackgroundColor3 = getgenv().UIColor["Slider Line Color"] }
                                                )
                                                :Play()
                                        end)

                                        local function apply(value)
                                            other.Text = tostring(value)
                                            payload[index].Default = value
                                            data[index] = value
                                        end

                                        if record then
                                            if record <= item then
                                                record = item
                                            elseif result <= record then
                                                record = result
                                            end

                                            temp.Size = UDim2.new(1 - (result - record) / (result - item), 0, 0, 6)
                                            apply(record)
                                        end

                                        if secondary then
                                            local isEnabled = false
                                            local value = nil
                                            local amount = 0

                                            sliderButton.InputBegan:Connect(function(input)
                                                if
                                                    input.UserInputType == Enum.UserInputType.MouseButton1
                                                    or input.UserInputType == Enum.UserInputType.Touch
                                                then
                                                    amount = tick()

                                                    input.Changed:Connect(function()
                                                        if input.UserInputState == Enum.UserInputState.End then
                                                            isEnabled = false
                                                            amount = 0
                                                        end
                                                    end)
                                                end
                                            end)

                                            sliderButton.InputEnded:Connect(function(input)
                                                if
                                                    input.UserInputType == Enum.UserInputType.MouseButton1
                                                    or input.UserInputType == Enum.UserInputType.Touch
                                                then
                                                    isEnabled = false
                                                    amount = 0
                                                end
                                            end)

                                            sliderButton.InputChanged:Connect(function(input)
                                                if
                                                    input.UserInputType == Enum.UserInputType.MouseMovement
                                                    or input.UserInputType == Enum.UserInputType.Touch
                                                then
                                                    value = input
                                                end
                                            end)

                                            RunService.RenderStepped:Connect(function()
                                                if amount > 0 and tick() - amount >= 0 and not isEnabled then
                                                    isEnabled = true
                                                end

                                                if isEnabled and value then
                                                    local entry = (result - item) / 365 * temp.AbsoluteSize.X + item
                                                    local payload = extra and tonumber(string.format("%.1f", entry))
                                                        or math.floor(entry)
                                                    apply(payload)
                                                    temp.Size = UDim2.new(
                                                        0,
                                                        math.clamp(value.Position.X - temp.AbsolutePosition.X, 0, 365),
                                                        0,
                                                        6
                                                    )

                                                    listener({
                                                        Type = "SliderDropdown",
                                                        KeyName = index,
                                                        Value = payload,
                                                        State = table.clone(data),
                                                    })
                                                end
                                            end)
                                        else
                                            local isEnabled = false
                                            local value = nil
                                            local amount = 0

                                            sliderButton.InputBegan:Connect(function(input)
                                                if
                                                    input.UserInputType == Enum.UserInputType.MouseButton1
                                                    or input.UserInputType == Enum.UserInputType.Touch
                                                then
                                                    amount = tick()

                                                    input.Changed:Connect(function()
                                                        if input.UserInputState == Enum.UserInputState.End then
                                                            isEnabled = false
                                                            amount = 0
                                                        end
                                                    end)
                                                end
                                            end)

                                            sliderButton.InputEnded:Connect(function(input)
                                                if
                                                    input.UserInputType == Enum.UserInputType.MouseButton1
                                                    or input.UserInputType == Enum.UserInputType.Touch
                                                then
                                                    isEnabled = false
                                                    amount = 0
                                                end
                                            end)

                                            sliderButton.InputChanged:Connect(function(input)
                                                if
                                                    input.UserInputType == Enum.UserInputType.MouseMovement
                                                    or input.UserInputType == Enum.UserInputType.Touch
                                                then
                                                    value = input
                                                end
                                            end)

                                            RunService.RenderStepped:Connect(function()
                                                if amount > 0 and tick() - amount >= 0 and not isEnabled then
                                                    isEnabled = true
                                                end

                                                if isEnabled and value then
                                                    local entry = (result - item) / 365 * temp.AbsoluteSize.X + item
                                                    local payload = extra and tonumber(string.format("%.1f", entry))
                                                        or math.floor(entry)
                                                    apply(payload)
                                                    temp.Size = UDim2.new(
                                                        0,
                                                        math.clamp(value.Position.X - temp.AbsolutePosition.X, 0, 365),
                                                        0,
                                                        6
                                                    )

                                                    listener({
                                                        Type = "SliderDropdown",
                                                        KeyName = index,
                                                        Value = payload,
                                                        State = table.clone(data),
                                                    })
                                                end
                                            end)
                                        end

                                        local function invoke(value, entry)
                                            local amount = tonumber(value)
                                            local payload = amount
                                            if not amount then
                                                return
                                            end

                                            if amount <= item then
                                                payload = item
                                            elseif result <= amount then
                                                payload = result
                                            end

                                            temp.Size = UDim2.new(1 - (result - payload) / (result - item), 0, 0, 6)
                                            apply(payload)

                                            if entry then
                                                listener({
                                                    Type = "SliderDropdown",
                                                    KeyName = index,
                                                    Value = payload,
                                                    State = table.clone(data),
                                                })
                                            end
                                        end

                                        other.FocusLost:Connect(function()
                                            invoke(other.Text, true)
                                        end)

                                        store[index] = { Bar = temp, TextBox = other, Min = item, Max = result }
                                    end
                                else
                                    local function handler(value)
                                        local item = detail and table.find(entry, value) ~= nil
                                        return item
                                    end

                                    local function run(value)
                                        local entry

                                        if detail then
                                            entry = false
                                        else
                                            entry = true
                                        end

                                        if entry then
                                            entry = stringValue.Value == value
                                        end

                                        return entry
                                    end

                                    for index, value in sortPairs(payload) do
                                        if typeof(value) == "string" then
                                            local frame = Instance.new("Frame")
                                            local sampleItemCorner = Instance.new("UICorner")
                                            local sampleItemBG = Instance.new("Frame")
                                            local sampleItemBGCorner = Instance.new("UICorner")
                                            local sampleItemTitle = Instance.new("TextLabel")
                                            local imageButton = Instance.new("ImageButton")
                                            local sampleItemButton = Instance.new("TextButton")
                                            frame.Name = string.lower(value)
                                            frame.Parent = card
                                            frame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                                            frame.BackgroundTransparency = 1
                                            frame.BorderColor3 = Color3.fromRGB(27, 42, 53)
                                            frame.LayoutOrder = 1
                                            frame.Position = UDim2.new(0, 0, 0.208333328, 0)
                                            frame.Size = UDim2.new(1, 0, 0, 25)
                                            sampleItemCorner.CornerRadius = UDim.new(0, 4)
                                            sampleItemCorner.Name = "SampleItemCorner"
                                            sampleItemCorner.Parent = frame
                                            sampleItemBG.Name = "SampleItemBG"
                                            sampleItemBG.Parent = frame
                                            sampleItemBG.AnchorPoint = Vector2.new(0.5, 0.5)
                                            sampleItemBG.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                            sampleItemBG.BackgroundTransparency = 1
                                            sampleItemBG.BorderColor3 = Color3.fromRGB(27, 42, 53)
                                            sampleItemBG.Position = UDim2.new(0.5, 0, 0.5, 0)
                                            sampleItemBG.Size = UDim2.new(1, 0, 1, 0)
                                            sampleItemBGCorner.CornerRadius = UDim.new(0, 4)
                                            sampleItemBGCorner.Name = "SampleItemBGCorner"
                                            sampleItemBGCorner.Parent = sampleItemBG
                                            local item = nil

                                            if detail then
                                                local orderLabel = Instance.new("TextLabel")
                                                item = orderLabel
                                                orderLabel.Name = "OrderLabel"
                                                orderLabel.Parent = sampleItemBG
                                                orderLabel.AnchorPoint = Vector2.new(0, 0.5)
                                                orderLabel.Position = UDim2.new(0, 6, 0.5, 0)
                                                orderLabel.Size = UDim2.new(0, 22, 0, 22)
                                                orderLabel.BackgroundTransparency = 1
                                                orderLabel.Font = Enum.Font.GothamBold
                                                orderLabel.TextSize = 12
                                                orderLabel.TextColor3 = Color3.new(1, 1, 1)
                                                orderLabel.TextXAlignment = Enum.TextXAlignment.Center
                                                orderLabel.Text = ""
                                            end

                                            if detail then
                                                local result = entry
                                                local data = result or {}
                                                entry = data
                                                local items = table.find(entry, value)

                                                if items then
                                                    item.Text = tostring(items)
                                                    sampleItemBG.BackgroundTransparency = 0.4
                                                    sampleItemBG.BackgroundColor3 =
                                                        getgenv().UIColor["Dropdown Selected Check Color"]
                                                    imageButton.ImageTransparency = 0
                                                    frame.LayoutOrder = items
                                                else
                                                    item.Text = ""

                                                    if stringValue.Value ~= value then
                                                        sampleItemBG.BackgroundTransparency = 1
                                                    end

                                                    imageButton.ImageTransparency = 1
                                                    frame.LayoutOrder = 999
                                                end
                                            end

                                            sampleItemTitle.Name = "SampleItemTitle"
                                            sampleItemTitle.Parent = sampleItemBG
                                            sampleItemTitle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                            sampleItemTitle.BackgroundTransparency = 1
                                            sampleItemTitle.BorderColor3 = Color3.fromRGB(27, 42, 53)
                                            sampleItemTitle.Position = UDim2.new(0, 10, 0, 0)
                                            sampleItemTitle.Size = UDim2.new(1, -40, 0, 25)
                                            sampleItemTitle.Font = Enum.Font.GothamBlack
                                            sampleItemTitle.Text = value
                                            sampleItemTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
                                            sampleItemTitle.TextSize = 14
                                            sampleItemTitle.TextStrokeTransparency = 0.5
                                            sampleItemTitle.TextXAlignment = Enum.TextXAlignment.Left
                                            imageButton.Name = "SampleItemCheck"
                                            imageButton.Parent = sampleItemBG
                                            imageButton.AnchorPoint = Vector2.new(1, 0.5)
                                            imageButton.BackgroundTransparency = 1
                                            imageButton.Position = UDim2.new(1, 0, 0.5, 0)
                                            imageButton.Size = UDim2.new(0, 25, 0, 25)
                                            imageButton.ZIndex = 2
                                            imageButton.Image = "rbxassetid://3926305904"
                                            imageButton.ImageColor3 = getgenv().UIColor["Dropdown Selected Check Color"]
                                            imageButton.ImageRectOffset = Vector2.new(312, 4)
                                            imageButton.ImageRectSize = Vector2.new(24, 24)
                                            imageButton.ImageTransparency = 1
                                            sampleItemButton.Name = "SampleItemButton"
                                            sampleItemButton.Parent = frame
                                            sampleItemButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                            sampleItemButton.BackgroundTransparency = 1
                                            sampleItemButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                            sampleItemButton.BorderSizePixel = 0
                                            sampleItemButton.Size = UDim2.new(1, 0, 1, 0)
                                            sampleItemButton.Font = Enum.Font.SourceSans
                                            sampleItemButton.TextColor3 = getgenv().UIColor["Text Color"]
                                            sampleItemButton.TextSize = 14
                                            sampleItemButton.TextTransparency = 1

                                            sampleItemButton.MouseEnter:Connect(function()
                                                if handler(value) or run(value) then
                                                    return
                                                end
                                                TweenService
                                                    :Create(
                                                        sampleItemBG,
                                                        TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]),
                                                        { BackgroundColor3 = Color3.fromRGB(255, 255, 255) }
                                                    )
                                                    :Play()
                                                TweenService
                                                    :Create(
                                                        sampleItemBG,
                                                        TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]),
                                                        { BackgroundTransparency = 0.7 }
                                                    )
                                                    :Play()
                                            end)

                                            sampleItemButton.MouseLeave:Connect(function()
                                                if handler(value) or run(value) then
                                                    return
                                                end
                                                TweenService
                                                    :Create(
                                                        sampleItemBG,
                                                        TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]),
                                                        { BackgroundColor3 = Color3.fromRGB(255, 255, 255) }
                                                    )
                                                    :Play()
                                                TweenService
                                                    :Create(
                                                        sampleItemBG,
                                                        TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]),
                                                        { BackgroundTransparency = 1 }
                                                    )
                                                    :Play()
                                            end)

                                            sampleItemButton.MouseButton1Click:Connect(function()
                                                if not detail then
                                                    if extra then
                                                        local entry = word .. ": " .. value
                                                        local placeholderText = entry or ""
                                                        textColorPlaceholder.PlaceholderText = placeholderText
                                                        stringValue.Value = value
                                                    else
                                                        local entry = word .. ": " .. value
                                                        local item = entry or ""
                                                        textColorPlaceholder.Text = item
                                                        stringValue.Value = value
                                                    end

                                                    TweenService
                                                        :Create(
                                                            sampleItemBG,
                                                            TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]),
                                                            {
                                                                BackgroundColor3 = getgenv().UIColor["Dropdown Selected Check Color"],
                                                            }
                                                        )
                                                        :Play()

                                                    TweenService
                                                        :Create(
                                                            sampleItemBG,
                                                            TweenInfo.new(getgenv().UIColor["Tween Animation 1 Speed"]),
                                                            { BackgroundTransparency = 0.5 }
                                                        )
                                                        :Play()

                                                    if listener then
                                                        listener(value)
                                                    end

                                                    if extra then
                                                        textColorPlaceholder.Text = ""
                                                    end

                                                    record()
                                                    return
                                                end

                                                local items = table.find(entry, value)

                                                if items then
                                                    table.remove(entry, items)
                                                else
                                                    table.insert(entry, value)
                                                end

                                                if extra then
                                                    local placeholderText = word .. ": " .. table.concat(entry, " > ")
                                                    textColorPlaceholder.PlaceholderText = placeholderText
                                                else
                                                    local value = word .. ": " .. table.concat(entry, " > ")
                                                    textColorPlaceholder.Text = value
                                                end

                                                record()

                                                if listener then
                                                    listener(entry)
                                                end
                                            end)

                                            if stringValue.Value == value then
                                                sampleItemBG.BackgroundTransparency = 0.5
                                                sampleItemBG.BackgroundColor3 =
                                                    getgenv().UIColor["Dropdown Selected Check Color"]
                                                frame.LayoutOrder = 0
                                            end
                                        end
                                    end
                                end
                            end

                            if extra then
                                textColorPlaceholder.Changed:Connect(function()
                                    handler()
                                    run()
                                end)
                            end

                            if detail and typeof(default) == "table" then
                                local count = #default > 0 and table.concat(default, " > ") or "None"

                                if extra then
                                    textColorPlaceholder.PlaceholderText = word .. ": " .. count
                                else
                                    textColorPlaceholder.Text = word .. ": " .. count
                                end
                            elseif typeof(default) == "table" then
                                if alt then
                                    textColorPlaceholder.Text = ""
                                    textColorPlaceholder.PlaceholderText = word .. ": "
                                elseif other then
                                    if extra then
                                        textColorPlaceholder.PlaceholderText = word .. ": "
                                    else
                                        textColorPlaceholder.Text = word .. ": "
                                    end
                                end
                            else
                                listener(default)

                                if extra then
                                    local text = tostring
                                    local fallback = default or ""
                                    textColorPlaceholder.PlaceholderText = word .. ": " .. text(fallback)
                                else
                                    local text = tostring
                                    local fallback = default or ""
                                    local value = word .. ": " .. text(fallback)
                                    textColorPlaceholder.Text = value
                                end
                            end

                            button.MouseButton1Click:Connect(function()
                                record()
                                local value

                                if isEnabled then
                                    value = false
                                else
                                    value = true
                                end

                                isEnabled = value
                                local entry = isEnabled
                                local item = entry and UDim2.new(1, 0, 0, 170) or UDim2.new(1, 0, 0, 0)
                                local result = isEnabled
                                local data = result and UDim2.new(1, 0, 0, 200) or UDim2.new(1, 0, 0, 25)
                                local payload = isEnabled
                                local amount = payload and 90 or 0
                                TweenService
                                    :Create(
                                        row,
                                        TweenInfo.new(getgenv().UIColor["Tween Animation 2 Speed"]),
                                        { Size = item }
                                    )
                                    :Play()
                                TweenService
                                    :Create(
                                        panel,
                                        TweenInfo.new(getgenv().UIColor["Tween Animation 2 Speed"]),
                                        { Size = data }
                                    )
                                    :Play()
                                TweenService
                                    :Create(
                                        image,
                                        TweenInfo.new(getgenv().UIColor["Tween Animation 2 Speed"]),
                                        { Rotation = amount }
                                    )
                                    :Play()
                            end)

                            local functionCreate = {
                                rf = record,
                                ClearText = function(value, entry)
                                    if detail and typeof(entry) == "table" then
                                        local count = #entry > 0 and table.concat(entry, " > ") or "None"

                                        if extra then
                                            textColorPlaceholder.PlaceholderText = word .. ": " .. count
                                        else
                                            textColorPlaceholder.Text = word .. ": " .. count
                                        end

                                        return
                                    end

                                    if other then
                                        local text = tostring
                                        local value = entry or ""
                                        local item = word .. ": " .. text(value)
                                        textColorPlaceholder.Text = item
                                    elseif extra then
                                        local text = tostring
                                        local value = entry or ""
                                        local placeholderText = word .. ": " .. text(value)
                                        textColorPlaceholder.PlaceholderText = placeholderText
                                    else
                                        local text = tostring
                                        local value = entry or ""
                                        local item = word .. ": " .. text(value)
                                        textColorPlaceholder.Text = item
                                    end
                                end,
                                SetValue = function(value)
                                    if detail and typeof(value) == "table" then
                                        entry = table.clone(value)
                                        local count = #entry > 0 and table.concat(entry, " > ") or "None"

                                        if extra then
                                            textColorPlaceholder.PlaceholderText = word .. ": " .. count
                                        else
                                            textColorPlaceholder.Text = word .. ": " .. count
                                        end

                                        record()
                                        return
                                    end

                                    if typeof(value) == "string" then
                                        if table.find(payload, value) then
                                            stringValue.Value = value
                                        else
                                            if payload[value] == nil then
                                                warn("[Dropdown:SetValue] Value not found:", value)
                                                return
                                            end
                                            stringValue.Value = value
                                        end

                                        if extra then
                                            textColorPlaceholder.PlaceholderText = word .. ": " .. value
                                        else
                                            textColorPlaceholder.Text = word .. ": " .. value
                                        end

                                        record()

                                        if listener then
                                            listener(value)
                                        end
                                    end
                                end,
                                SetSubValue = function(value, entry, item)
                                    if not store then
                                        return
                                    end
                                    local result = store[entry]
                                    if not result then
                                        return
                                    end
                                    local amount = tonumber(item)
                                    if not amount then
                                        return
                                    end
                                    local min = result.Min
                                    local extra = min or 0
                                    local max = result.Max
                                    local other = max or 100
                                    local total = math.clamp(amount, extra, other)
                                    data[entry] = total
                                    payload[entry].Default = total
                                    result.Bar.Size = UDim2.new((total - extra) / (other - extra), 0, 0, 6)
                                    result.TextBox.Text = tostring(total)

                                    if listener then
                                        listener({
                                            Type = "SliderDropdown",
                                            KeyName = entry,
                                            Value = total,
                                            State = table.clone(data),
                                        })
                                    end
                                end,
                                GetNewList = function(value, entry)
                                    stringValue.Value = ""
                                    isEnabled = false
                                    local udim = UDim2.new(1, 0, 0, 0)
                                    local item = isEnabled
                                    local result = item and UDim2.new(1, 0, 0, 200) or UDim2.new(1, 0, 0, 25)
                                    local data = isEnabled
                                    local amount = data and 90 or 0
                                    TweenService
                                        :Create(
                                            row,
                                            TweenInfo.new(getgenv().UIColor["Tween Animation 2 Speed"]),
                                            { Size = udim }
                                        )
                                        :Play()
                                    TweenService
                                        :Create(
                                            panel,
                                            TweenInfo.new(getgenv().UIColor["Tween Animation 2 Speed"]),
                                            { Size = result }
                                        )
                                        :Play()
                                    TweenService
                                        :Create(
                                            image,
                                            TweenInfo.new(getgenv().UIColor["Tween Animation 2 Speed"]),
                                            { Rotation = amount }
                                        )
                                        :Play()
                                    payload = {}
                                    payload = entry
                                    record()

                                    if extra then
                                        textColorPlaceholder.PlaceholderText = word .. ": "
                                    else
                                        textColorPlaceholder.Text = word .. ": "
                                    end
                                end,
                            }

                            option.FunctionCreate = functionCreate
                            option.Page_Name = text
                            option.Section_Name = sectionName
                            Library:RegisterOption(option, callback)
                            return functionCreate
                        end,
                        CreateBind = function(option, callback)
                            local text = tostring(option.Title)
                            local value = text or ""
                            local key = option.Key
                            local default = option.Default or option.Key
                            local word = tostring(default):match("UserInputType") and "UserInputType" or "KeyCode"
                            local onChange = callback or function() end
                            local caption = tostring(key):gsub("Enum.UserInputType.", "")
                            tostring(caption):gsub("Enum.KeyCode.", "")
                            local panel = Instance.new("Frame")
                            local bindCorner = Instance.new("UICorner")
                            local background1 = Instance.new("Frame")
                            local buttonCorner = Instance.new("UICorner")
                            local textColor = Instance.new("TextLabel")
                            Instance.new("TextButton")
                            local background2 = Instance.new("Frame")
                            local extra = Instance.new("UICorner")
                            local bindkey = Instance.new("TextButton")
                            panel.Name = value .. "bguvl"
                            panel.Parent = frame
                            panel.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                            panel.BackgroundTransparency = 1
                            panel.Position = UDim2.new(0, 0, 0.208333328, 0)
                            panel.Size = UDim2.new(1, 0, 0, 35)
                            bindCorner.CornerRadius = UDim.new(0, 4)
                            bindCorner.Name = "BindCorner"
                            bindCorner.Parent = panel
                            background1.Name = "Background1"
                            background1.Parent = panel
                            background1.AnchorPoint = Vector2.new(0.5, 0.5)
                            background1.Position = UDim2.new(0.5, 0, 0.5, 0)
                            background1.Size = UDim2.new(1, -10, 1, 0)
                            background1.BackgroundColor3 = getgenv().UIColor["Background 1 Color"]
                            background1.BackgroundTransparency = getgenv().UIColor["Background 1 Transparency"]
                            buttonCorner.CornerRadius = UDim.new(0, 4)
                            buttonCorner.Name = "ButtonCorner"
                            buttonCorner.Parent = background1
                            textColor.Name = "TextColor"
                            textColor.Parent = background1
                            textColor.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            textColor.BackgroundTransparency = 1
                            textColor.Position = UDim2.new(0, 10, 0, 0)
                            textColor.Size = UDim2.new(1, -10, 1, 0)
                            textColor.Font = Enum.Font.GothamBlack
                            textColor.Text = value
                            textColor.TextSize = 14
                            textColor.TextXAlignment = Enum.TextXAlignment.Left
                            textColor.TextColor3 = getgenv().UIColor["Text Color"]
                            background2.Name = "Background2"
                            background2.Parent = background1
                            background2.AnchorPoint = Vector2.new(1, 0.5)
                            background2.Position = UDim2.new(1, -5, 0.5, 0)
                            background2.Size = UDim2.new(0, 150, 0, 25)
                            background2.BackgroundColor3 = getgenv().UIColor["Background 2 Color"]
                            extra.CornerRadius = UDim.new(0, 4)
                            extra.Name = "ButtonCorner"
                            extra.Parent = background2
                            bindkey.Name = "Bindkey"
                            bindkey.Parent = background2
                            bindkey.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            bindkey.BackgroundTransparency = 1
                            bindkey.Size = UDim2.new(1, 0, 1, 0)
                            bindkey.Font = Enum.Font.GothamBold
                            bindkey.Text = tostring(default):gsub("Enum.KeyCode.", "")
                            bindkey.TextSize = 14
                            bindkey.TextColor3 = getgenv().UIColor["Text Color"]
                            local data = {}
                            data[Enum.UserInputType.MouseButton1] = "Mouse1"
                            data[Enum.UserInputType.MouseButton2] = "Mouse2"
                            data[Enum.UserInputType.MouseButton3] = "Mouse3"

                            bindkey.MouseButton1Click:Connect(function()
                                local connection = nil
                                bindkey.Text = "..."

                                connection = game:GetService("UserInputService").InputBegan:Connect(function(input)
                                    if data[input.UserInputType] then
                                        bindkey.Text = data[input.UserInputType]

                                        spawn(function()
                                            wait(0.1)
                                            default = input.UserInputType
                                            word = "UserInputType"
                                        end)
                                    elseif input.KeyCode ~= Enum.KeyCode.Unknown then
                                        bindkey.Text = tostring(input.KeyCode):gsub("Enum.KeyCode.", "")

                                        spawn(function()
                                            wait(0.1)
                                            default = input.KeyCode
                                            word = "KeyCode"
                                        end)
                                    end

                                    connection:Disconnect()
                                end)
                            end)

                            game:GetService("UserInputService").InputBegan:Connect(function(input)
                                if default == input.UserInputType or default == input.KeyCode then
                                    onChange(default)
                                end
                            end)
                        end,
                        CreateBox = function(option, callback)
                            local word = tostring(option.Title)
                            local value = word or ""
                            local caption = tostring(option.Placeholder)
                            local placeholderText = caption or ""
                            local default = option.Default
                            local fallback = default or false
                            local number = option.Number
                            local amount = number or false
                            local onChange = callback or function() end
                            local boxFrame = Instance.new("Frame")
                            local boxCorner = Instance.new("UICorner")
                            local background1 = Instance.new("Frame")
                            local buttonCorner = Instance.new("UICorner")
                            local textColor = Instance.new("TextLabel")
                            local background2 = Instance.new("Frame")
                            local extra = Instance.new("UICorner")
                            local textColorPlaceholder = Instance.new("TextBox")
                            local textNSBoxLineeeee = Instance.new("Frame")
                            local corner = Instance.new("UICorner")
                            boxFrame.Name = "BoxFrame"
                            boxFrame.Parent = frame
                            boxFrame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                            boxFrame.BackgroundTransparency = 1
                            boxFrame.Position = UDim2.new(0, 0, 0.208333328, 0)
                            boxFrame.Size = UDim2.new(1, 0, 0, 60)
                            boxCorner.CornerRadius = UDim.new(0, 4)
                            boxCorner.Name = "BoxCorner"
                            boxCorner.Parent = boxFrame
                            background1.Name = "Background1"
                            background1.Parent = boxFrame
                            background1.AnchorPoint = Vector2.new(0.5, 0.5)
                            background1.Position = UDim2.new(0.5, 0, 0.5, 0)
                            background1.Size = UDim2.new(1, -10, 1, 0)
                            background1.BackgroundColor3 = getgenv().UIColor["Background 1 Color"]
                            background1.BackgroundTransparency = getgenv().UIColor["Background 1 Transparency"]
                            buttonCorner.CornerRadius = UDim.new(0, 4)
                            buttonCorner.Name = "ButtonCorner"
                            buttonCorner.Parent = background1
                            textColor.Name = "TextColor"
                            textColor.Parent = background1
                            textColor.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            textColor.BackgroundTransparency = 1
                            textColor.Position = UDim2.new(0, 10, 0, 0)
                            textColor.Size = UDim2.new(1, -10, 0.5, 0)
                            textColor.Font = Enum.Font.GothamBlack
                            textColor.Text = value
                            textColor.TextSize = 14
                            textColor.TextXAlignment = Enum.TextXAlignment.Left
                            textColor.TextColor3 = getgenv().UIColor["Text Color"]
                            background2.Name = "Background2"
                            background2.Parent = background1
                            background2.AnchorPoint = Vector2.new(1, 0.5)
                            background2.ClipsDescendants = true
                            background2.Position = UDim2.new(1, -5, 0, 40)
                            background2.Size = UDim2.new(1, -10, 0, 25)
                            background2.BackgroundColor3 = getgenv().UIColor["Background 2 Color"]
                            extra.CornerRadius = UDim.new(0, 4)
                            extra.Name = "ButtonCorner"
                            extra.Parent = background2
                            textColorPlaceholder.Name = "TextColorPlaceholder"
                            textColorPlaceholder.Parent = background2
                            textColorPlaceholder.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            textColorPlaceholder.BackgroundTransparency = 1
                            textColorPlaceholder.Position = UDim2.new(0, 5, 0, 0)
                            textColorPlaceholder.Size = UDim2.new(1, -5, 1, 0)
                            textColorPlaceholder.Font = Enum.Font.GothamBold
                            textColorPlaceholder.PlaceholderText = placeholderText
                            textColorPlaceholder.Text = ""
                            textColorPlaceholder.TextSize = 14
                            textColorPlaceholder.TextXAlignment = Enum.TextXAlignment.Left
                            textColorPlaceholder.PlaceholderColor3 = getgenv().UIColor["Placeholder Text Color"]
                            textColorPlaceholder.TextColor3 = getgenv().UIColor["Text Color"]
                            textNSBoxLineeeee.Name = "TextNSBoxLineeeee"
                            textNSBoxLineeeee.Parent = background2
                            textNSBoxLineeeee.BackgroundTransparency = 1
                            textNSBoxLineeeee.Position = UDim2.new(0, 0, 1, -2)
                            textNSBoxLineeeee.Size = UDim2.new(1, 0, 0, 6)
                            textNSBoxLineeeee.BackgroundColor3 = getgenv().UIColor["Box Highlight Color"]
                            corner.CornerRadius = UDim.new(1, 0)
                            corner.Parent = textNSBoxLineeeee

                            textColorPlaceholder.Focused:Connect(function()
                                TweenService
                                    :Create(
                                        textNSBoxLineeeee,
                                        TweenInfo.new(getgenv().UIColor["Tween Animation 2 Speed"]),
                                        { BackgroundTransparency = 0 }
                                    )
                                    :Play()
                            end)

                            if amount then
                                textColorPlaceholder:GetPropertyChangedSignal("Text"):Connect(function()
                                    if not tonumber(textColorPlaceholder.Text) then
                                        textColorPlaceholder.PlaceholderText = placeholderText
                                        textColorPlaceholder.Text = ""
                                    end
                                end)
                            end

                            textColorPlaceholder.FocusLost:Connect(function()
                                TweenService
                                    :Create(
                                        textNSBoxLineeeee,
                                        TweenInfo.new(getgenv().UIColor["Tween Animation 2 Speed"]),
                                        { BackgroundTransparency = 1 }
                                    )
                                    :Play()

                                if textColorPlaceholder.Text ~= "" then
                                    onChange(textColorPlaceholder.Text)
                                end
                            end)

                            local data = {}

                            if fallback then
                                textColorPlaceholder.Text = fallback
                                onChange(fallback)
                            end

                            data.SetValue = function(value)
                                textColorPlaceholder.Text = value
                                onChange(value)
                            end

                            Library:RegisterOption({
                                Title = option.Title,
                                Default = fallback,
                                Box = true,
                                Page_Name = text,
                                Section_Name = sectionName,
                                FunctionCreate = data,
                            }, onChange)

                            return data
                        end,
                        CreateSlider = function(option, callback)
                            local word = tostring(option.Title)
                            local value = word or ""
                            local amount = tonumber(option.Min)
                            local entry = amount or 0
                            local total = tonumber(option.Max)
                            local item = total or 100
                            local precise = option.Precise
                            local extra = precise or false
                            local offset = tonumber(option.Default)
                            local result = offset or 0
                            local onChange = callback or function() end
                            local listener = onChange or function() end
                            local panel = Instance.new("Frame")
                            local sliderCorner = Instance.new("UICorner")
                            local background1 = Instance.new("Frame")
                            local sliderBGCorner = Instance.new("UICorner")
                            local textColor = Instance.new("TextLabel")
                            local sliderBar = Instance.new("Frame")
                            local sliderButton = Instance.new("TextButton")
                            local sliderBarCorner = Instance.new("UICorner")
                            local data = Instance.new("Frame")
                            local barCorner = Instance.new("UICorner")
                            local background2 = Instance.new("Frame")
                            local sliderbox = Instance.new("UICorner")
                            local other = Instance.new("TextBox")
                            panel.Name = value .. "buda"
                            panel.Parent = frame
                            panel.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                            panel.BackgroundTransparency = 1
                            panel.Position = UDim2.new(0, 0, 0.208333328, 0)
                            panel.Size = UDim2.new(1, 0, 0, 50)
                            sliderCorner.CornerRadius = UDim.new(0, 4)
                            sliderCorner.Name = "SliderCorner"
                            sliderCorner.Parent = panel
                            background1.Name = "Background1"
                            background1.Parent = panel
                            background1.AnchorPoint = Vector2.new(0.5, 0.5)
                            background1.Position = UDim2.new(0.5, 0, 0.5, 0)
                            background1.Size = UDim2.new(1, -10, 1, 0)
                            background1.BackgroundColor3 = getgenv().UIColor["Background 1 Color"]
                            background1.BackgroundTransparency = getgenv().UIColor["Background 1 Transparency"]
                            sliderBGCorner.CornerRadius = UDim.new(0, 4)
                            sliderBGCorner.Name = "SliderBGCorner"
                            sliderBGCorner.Parent = background1
                            textColor.Name = "TextColor"
                            textColor.Parent = background1
                            textColor.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            textColor.BackgroundTransparency = 1
                            textColor.Position = UDim2.new(0, 10, 0, 0)
                            textColor.Size = UDim2.new(1, -10, 0, 25)
                            textColor.Font = Enum.Font.GothamBlack
                            textColor.Text = value
                            textColor.TextSize = 14
                            textColor.RichText = true
                            textColor.TextXAlignment = Enum.TextXAlignment.Left
                            textColor.TextColor3 = getgenv().UIColor["Text Color"]
                            sliderBar.Name = "SliderBar"
                            sliderBar.Parent = panel
                            sliderBar.AnchorPoint = Vector2.new(0.5, 0.5)
                            sliderBar.Position = UDim2.new(0.5, 0, 0.5, 14)
                            sliderBar.Size = UDim2.new(0, 400, 0, 6)
                            sliderBar.BackgroundColor3 = getgenv().UIColor["Background 2 Color"]
                            sliderButton.Name = "SliderButton "
                            sliderButton.Parent = sliderBar
                            sliderButton.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            sliderButton.BackgroundTransparency = 1
                            sliderButton.Size = UDim2.new(1, 0, 1, 0)
                            sliderButton.Font = Enum.Font.GothamBold
                            sliderButton.Text = ""
                            sliderButton.TextColor3 = Color3.fromRGB(230, 230, 230)
                            sliderButton.TextSize = 14
                            sliderBarCorner.CornerRadius = UDim.new(1, 0)
                            sliderBarCorner.Name = "SliderBarCorner"
                            sliderBarCorner.Parent = sliderBar
                            data.Name = "Bar"
                            data.BorderSizePixel = 0
                            data.Parent = sliderBar
                            data.Size = UDim2.new(0, 0, 1, 0)
                            data.BackgroundColor3 = getgenv().UIColor["Slider Line Color"]
                            barCorner.CornerRadius = UDim.new(1, 0)
                            barCorner.Name = "BarCorner"
                            barCorner.Parent = data
                            background2.Name = "Background2"
                            background2.Parent = panel
                            background2.AnchorPoint = Vector2.new(1, 0)
                            background2.Position = UDim2.new(1, -10, 0, 5)
                            background2.Size = UDim2.new(0, 150, 0, 25)
                            background2.BackgroundColor3 = getgenv().UIColor["Background 2 Color"]
                            sliderbox.CornerRadius = UDim.new(0, 4)
                            sliderbox.Name = "Sliderbox"
                            sliderbox.Parent = background2
                            other.Name = "TextColor"
                            other.Parent = background2
                            other.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
                            other.BackgroundTransparency = 1
                            other.Size = UDim2.new(1, 0, 1, 0)
                            other.Font = Enum.Font.GothamBold
                            other.Text = ""
                            other.TextSize = 14
                            other.TextColor3 = getgenv().UIColor["Text Color"]

                            sliderButton.MouseEnter:Connect(function()
                                TweenService
                                    :Create(data, TweenInfo.new(getgenv().UIColor["Tween Animation 2 Speed"]), {
                                        BackgroundColor3 = getgenv().UIColor["Slider Highlight Color"],
                                    })
                                    :Play()
                            end)

                            sliderButton.MouseLeave:Connect(function()
                                TweenService
                                    :Create(
                                        data,
                                        TweenInfo.new(getgenv().UIColor["Tween Animation 2 Speed"]),
                                        { BackgroundColor3 = getgenv().UIColor["Slider Line Color"] }
                                    )
                                    :Play()
                            end)

                            local function handler(value)
                                other.Text = value
                                listener(tonumber(value))
                            end

                            if result then
                                if result <= entry then
                                    result = entry
                                elseif item <= result then
                                    result = item
                                end

                                data.Size = UDim2.new(1 - (item - result) / (item - entry), 0, 0, 6)
                                handler(result)
                            end

                            local isEnabled = false
                            local payload = nil
                            local delay = 0

                            sliderButton.InputBegan:Connect(function(input)
                                if
                                    input.UserInputType == Enum.UserInputType.MouseButton1
                                    or input.UserInputType == Enum.UserInputType.Touch
                                then
                                    delay = tick()

                                    input.Changed:Connect(function()
                                        if input.UserInputState == Enum.UserInputState.End then
                                            isEnabled = false
                                            delay = 0
                                        end
                                    end)
                                end
                            end)

                            sliderButton.InputEnded:Connect(function(input)
                                if
                                    input.UserInputType == Enum.UserInputType.MouseButton1
                                    or input.UserInputType == Enum.UserInputType.Touch
                                then
                                    isEnabled = false
                                    delay = 0
                                end
                            end)

                            sliderButton.InputChanged:Connect(function(input)
                                if
                                    input.UserInputType == Enum.UserInputType.MouseMovement
                                    or input.UserInputType == Enum.UserInputType.Touch
                                then
                                    payload = input
                                end
                            end)

                            RunService.RenderStepped:Connect(function()
                                if delay > 0 and tick() - delay >= 0 and not isEnabled then
                                    isEnabled = true
                                end

                                if isEnabled and payload then
                                    local value = extra
                                            and tonumber(
                                                string.format(
                                                    "%.1f",
                                                    (tonumber(item) - tonumber(entry)) / 400 * data.AbsoluteSize.X
                                                        + tonumber(entry)
                                                )
                                            )
                                        or math.floor(
                                            (tonumber(item) - tonumber(entry)) / 400 * data.AbsoluteSize.X
                                                + tonumber(entry)
                                        )

                                    pcall(function()
                                        handler(value)
                                    end)

                                    data.Size = UDim2.new(
                                        0,
                                        math.clamp(payload.Position.X - data.AbsolutePosition.X, 0, 400),
                                        0,
                                        6
                                    )
                                end
                            end)

                            local function run(value)
                                if tonumber(value) <= entry then
                                    data.Size = UDim2.new(0, 0, 0, 6)
                                    handler(entry)
                                elseif item <= tonumber(value) then
                                    data.Size = UDim2.new(0, item / item * 400, 0, 6)
                                    handler(item)
                                else
                                    data.Size = UDim2.new(1 - (item - value) / (item - entry), 0, 0, 6)
                                    handler(value)
                                end
                            end

                            other.FocusLost:Connect(function()
                                run(other.Text)
                            end)

                            local store = {
                                SetValue = function(value)
                                    run(value)
                                end,
                                GetText = function()
                                    return textColor
                                end,
                            }

                            Library:RegisterOption({
                                Title = option.Title,
                                Default = result,
                                Slider = true,
                                Min = entry,
                                Max = item,
                                Precise = extra,
                                Page_Name = text,
                                Section_Name = sectionName,
                                FunctionCreate = store,
                            }, listener)

                            return store
                        end,
                    }
                end,
            }
        end,
    }
end

Library.CreateNoti({
    Title = "UI Library",
    Desc = "The UI automatically hides once executed.\nPress the button at the bottom-left of the screen to show the GUI.",
    ShowTime = 10,
}, true)

return Library
