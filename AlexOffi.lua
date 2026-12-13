--[[
    AlexOffi Library
    Creado por AlexOffi
    Licencia: MIT
    Versión: 1.1.0
--]]

local library = {flags = {}, windows = {}, open = true}
local runService = game:GetService("RunService")
local tweenService = game:GetService("TweenService")
local textService = game:GetService("TextService")
local inputService = game:GetService("UserInputService")
local ui = Enum.UserInputType.MouseButton1
local dragging, dragInput, dragStart, startPos, dragObject

local function round(num, bracket)
    bracket = bracket or 1
    local a = math.floor(num/bracket + (math.sign(num) * 0.5)) * bracket
    if a < 0 then a = a + bracket end
    return a
end

local function update(input)
    local delta = input.Position - dragStart
    local yPos = (startPos.Y.Offset + delta.Y) < -36 and -36 or startPos.Y.Offset + delta.Y
    dragObject:TweenPosition(UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, yPos), "Out", "Quint", 0.1, true)
end

function library:Create(class, properties)
    properties = typeof(properties) == "table" and properties or {}
    local inst = Instance.new(class)
    for property, value in next, properties do inst[property] = value end
    return inst
end

local function createOptionHolder(holderTitle, parent, parentTable, subHolder)
    local size = subHolder and 34 or 40
    parentTable.main = library:Create("ImageButton", {
        LayoutOrder = subHolder and parentTable.position or 0,
        Position = UDim2.new(0, 20 + (250 * (parentTable.position or 0)), 0, 20),
        Size = UDim2.new(0, 230, 0, size),
        BackgroundTransparency = 1,
        Image = "rbxassetid://3570695787",
        ImageColor3 = Color3.fromRGB(20, 20, 20),
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(100, 100, 100, 100),
        SliceScale = 0.04,
        ClipsDescendants = true,
        Parent = parent
    })
    
    local round
    if not subHolder then
        round = library:Create("ImageLabel", {
            Size = UDim2.new(1, 0, 0, size),
            BackgroundTransparency = 1,
            Image = "rbxassetid://3570695787",
            ImageColor3 = parentTable.open and Color3.fromRGB(10, 10, 10) or Color3.fromRGB(6, 6, 6),
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(100, 100, 100, 100),
            SliceScale = 0.04,
            Parent = parentTable.main
        })
    end
    
    local title = library:Create("TextLabel", {
        Size = UDim2.new(1, 0, 0, size),
        BackgroundTransparency = subHolder and 0 or 1,
        BackgroundColor3 = Color3.fromRGB(10, 10, 10),
        BorderSizePixel = 0,
        Text = holderTitle,
        TextSize = subHolder and 16 or 17,
        Font = Enum.Font.GothamBold,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        Parent = parentTable.main
    })
    
    local closeHolder = library:Create("Frame", {
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(-1, 0, 1, 0),
        SizeConstraint = Enum.SizeConstraint.RelativeYY,
        BackgroundTransparency = 1,
        Parent = title
    })
    
    local close = library:Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1, -size - 10, 1, -size - 10),
        Rotation = parentTable.open and 90 or 180,
        BackgroundTransparency = 1,
        Image = "rbxassetid://4918373417",
        ImageColor3 = parentTable.open and Color3.fromRGB(50, 50, 50) or Color3.fromRGB(30, 30, 30),
        ScaleType = Enum.ScaleType.Fit,
        Parent = closeHolder
    })
    
    parentTable.content = library:Create("Frame", {
        Position = UDim2.new(0, 0, 0, size),
        Size = UDim2.new(1, 0, 1, -size),
        BackgroundTransparency = 1,
        Parent = parentTable.main
    })
    
    local layout = library:Create("UIListLayout", {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = parentTable.content
    })
    
    layout.Changed:connect(function()
        parentTable.content.Size = UDim2.new(1, 0, 0, layout.AbsoluteContentSize.Y)
        parentTable.main.Size = #parentTable.options > 0 and parentTable.open and UDim2.new(0, 230, 0, layout.AbsoluteContentSize.Y + size) or UDim2.new(0, 230, 0, size)
    end)
    
    if not subHolder then
        library:Create("UIPadding", {Parent = parentTable.content})
        title.InputBegan:connect(function(input)
            if input.UserInputType == ui or input.UserInputType == Enum.UserInputType.Touch then
                dragObject = parentTable.main; dragging = true; dragStart = input.Position; startPos = dragObject.Position
            end
        end)
        title.InputChanged:connect(function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then dragInput = input end
        end)
        title.InputEnded:connect(function(input)
            if input.UserInputType == ui or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
        end)
    end
    
    closeHolder.InputBegan:connect(function(input)
        if input.UserInputType == ui or input.UserInputType == Enum.UserInputType.Touch then
            parentTable.open = not parentTable.open
            tweenService:Create(close, TweenInfo.new(0.2), {Rotation = parentTable.open and 90 or 180, ImageColor3 = parentTable.open and Color3.fromRGB(50, 50, 50) or Color3.fromRGB(30, 30, 30)}):Play()
            if subHolder then
                tweenService:Create(title, TweenInfo.new(0.2), {BackgroundColor3 = parentTable.open and Color3.fromRGB(16, 16, 16) or Color3.fromRGB(10, 10, 10)}):Play()
            else
                tweenService:Create(round, TweenInfo.new(0.2), {ImageColor3 = parentTable.open and Color3.fromRGB(10, 10, 10) or Color3.fromRGB(6, 6, 6)}):Play()
            end
            parentTable.main:TweenSize(#parentTable.options > 0 and parentTable.open and UDim2.new(0, 230, 0, layout.AbsoluteContentSize.Y + size) or UDim2.new(0, 230, 0, size), "Out", "Quad", 0.2, true)
        end
    end)
    
    return parentTable
end

-- Funciones de elementos
function createToggle(option, parent)
    local main = library:Create("TextLabel", {LayoutOrder = option.position, Size = UDim2.new(1, 0, 0, 31), BackgroundTransparency = 1, Text = " " .. option.text, TextSize = 17, Font = Enum.Font.Gotham, TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left, Parent = parent.content})
    local outline = library:Create("ImageLabel", {Position = UDim2.new(1, -6, 0, 4), Size = UDim2.new(-1, 10, 1, -10), SizeConstraint = Enum.SizeConstraint.RelativeYY, BackgroundTransparency = 1, Image = "rbxassetid://3570695787", ImageColor3 = option.state and Color3.fromRGB(255, 65, 65) or Color3.fromRGB(100, 100, 100), ScaleType = Enum.ScaleType.Slice, SliceCenter = Rect.new(100, 100, 100, 100), SliceScale = 0.02, Parent = main})
    local inner = library:Create("ImageLabel", {Position = UDim2.new(0, 2, 0, 2), Size = UDim2.new(1, -4, 1, -4), BackgroundTransparency = 1, Image = "rbxassetid://3570695787", ImageColor3 = option.state and Color3.fromRGB(255, 65, 65) or Color3.fromRGB(20, 20, 20), ScaleType = Enum.ScaleType.Slice, SliceCenter = Rect.new(100, 100, 100, 100), SliceScale = 0.02, Parent = outline})
    main.InputBegan:connect(function(input)
        if input.UserInputType == ui or input.UserInputType == Enum.UserInputType.Touch then
            option.state = not option.state
            tweenService:Create(inner, TweenInfo.new(0.2), {ImageColor3 = option.state and Color3.fromRGB(255, 65, 65) or Color3.fromRGB(20, 20, 20)}):Play()
            tweenService:Create(outline, TweenInfo.new(0.2), {ImageColor3 = option.state and Color3.fromRGB(255, 65, 65) or Color3.fromRGB(100, 100, 100)}):Play()
            option.callback(option.state)
        end
    end)
end

function createButton(option, parent)
    local main = library:Create("TextLabel", {ZIndex = 2, LayoutOrder = option.position, Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, Text = " " .. option.text, TextSize = 17, Font = Enum.Font.Gotham, TextColor3 = Color3.fromRGB(255, 255, 255), Parent = parent.content})
    library:Create("ImageLabel", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(1, -12, 1, -10), BackgroundTransparency = 1, Image = "rbxassetid://3570695787", ImageColor3 = Color3.fromRGB(40, 40, 40), ScaleType = Enum.ScaleType.Slice, SliceCenter = Rect.new(100, 100, 100, 100), SliceScale = 0.02, Parent = main})
    main.InputBegan:connect(function(input)
        if input.UserInputType == ui or input.UserInputType == Enum.UserInputType.Touch then option.callback() end
    end)
end

function createSlider(option, parent)
    local main = library:Create("Frame", {LayoutOrder = option.position, Size = UDim2.new(1, 0, 0, 50), BackgroundTransparency = 1, Parent = parent.content})
    library:Create("TextLabel", {Position = UDim2.new(0, 0, 0, 4), Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, Text = " " .. option.text, TextSize = 17, Font = Enum.Font.Gotham, TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left, Parent = main})
    library:Create("ImageLabel", {Position = UDim2.new(0, 10, 0, 34), Size = UDim2.new(1, -20, 0, 5), BackgroundTransparency = 1, Image = "rbxassetid://3570695787", ImageColor3 = Color3.fromRGB(30, 30, 30), ScaleType = Enum.ScaleType.Slice, SliceCenter = Rect.new(100, 100, 100, 100), SliceScale = 0.02, Parent = main})
    option.callback(option.value)
end

function createLabel(option, parent)
    library:Create("TextLabel", {LayoutOrder = option.position, Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Text = " " .. option.text, TextSize = 17, Font = Enum.Font.Gotham, TextColor3 = Color3.fromRGB(255, 255, 255), TextXAlignment = Enum.TextXAlignment.Left, Parent = parent.content})
end

local function getFnctions(parent)
    function parent:AddLabel(option) table.insert(self.options, {type = "label", text = option.text, position = #self.options}) end
    function parent:AddToggle(option) table.insert(self.options, {type = "toggle", text = option.text, state = option.state, callback = option.callback, position = #self.options}) end
    function parent:AddButton(option) table.insert(self.options, {type = "button", text = option.text, callback = option.callback, position = #self.options}) end
    function parent:AddSlider(option) table.insert(self.options, {type = "slider", text = option.text, min = option.min, max = option.max, value = option.value, callback = option.callback, position = #self.options}) end
    function parent:AddFolder(title) local folder = {title = title, options = {}, open = false, type = "folder", position = #self.options}; getFnctions(folder); table.insert(self.options, folder); return folder end
end

function library:CreateWindow(title)
    local window = {title = tostring(title), options = {}, open = true, canInit = true, init = false, position = #self.windows}
    getFnctions(window)
    table.insert(library.windows, window)
    return window
end

function library:Init()
    self.base = self.base or self:Create("ScreenGui")
    if syn and syn.protect_gui then syn.protect_gui(self.base)
    elseif gethui then gethui(self.base)
    else self.base.Parent = game:GetService("CoreGui") end
    self.base.ResetOnSpawn = true
    self.base.Name = "AlexOffiLibrary"
    
    for _, window in next, self.windows do
        if window.canInit and not window.init then
            window.init = true
            createOptionHolder(window.title, self.base, window)
            for _, opt in next, window.options do
                if opt.type == "label" then createLabel(opt, window)
                elseif opt.type == "toggle" then createToggle(opt, window)
                elseif opt.type == "button" then createButton(opt, window)
                elseif opt.type == "slider" then createSlider(opt, window)
                elseif opt.type == "folder" then createOptionHolder(opt.title, window.content, opt, true) end
            end
        end
    end
    return self.base
end

return library
