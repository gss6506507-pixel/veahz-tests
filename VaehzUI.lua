local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

local setClipboard = setclipboard or toclipboard or writeclipboard or write_clipboard
	or (syn and syn.write_clipboard) or (Clipboard and Clipboard.set)
local httpRequest = (syn and syn.request) or (http and http.request) or http_request or request

local Theme = {
	Background = Color3.fromRGB(16, 16, 16),
	Secondary  = Color3.fromRGB(27, 27, 27),
	Element    = Color3.fromRGB(34, 34, 34),
	ElementHover = Color3.fromRGB(42, 42, 42),
	Off        = Color3.fromRGB(55, 55, 55),
	Stroke     = Color3.fromRGB(171, 171, 171),
	Text       = Color3.fromRGB(255, 255, 255),
	SubText    = Color3.fromRGB(175, 175, 175),
	Warning    = Color3.fromRGB(255, 190, 70),
	Accent     = Color3.fromRGB(100, 160, 255),
	BackgroundImage = nil,
	BackgroundImageTransparency = 1,
	BackgroundImageEnabled = true,
}

local activeThemeName = "Default"

local ThemePresets = {
	Default = {
		Background = Color3.fromRGB(16, 16, 16), Secondary = Color3.fromRGB(27, 27, 27),
		Element = Color3.fromRGB(34, 34, 34), ElementHover = Color3.fromRGB(42, 42, 42),
		Off = Color3.fromRGB(55, 55, 55), Stroke = Color3.fromRGB(171, 171, 171),
		Text = Color3.fromRGB(255, 255, 255), SubText = Color3.fromRGB(175, 175, 175),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(100, 160, 255),
	},
	Purple = {
		Background = Color3.fromRGB(18, 15, 24), Secondary = Color3.fromRGB(29, 24, 38),
		Element = Color3.fromRGB(42, 34, 55), ElementHover = Color3.fromRGB(53, 43, 69),
		Off = Color3.fromRGB(70, 59, 84), Stroke = Color3.fromRGB(180, 163, 201),
		Text = Color3.fromRGB(255, 255, 255), SubText = Color3.fromRGB(190, 178, 207),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(177, 116, 255),
	},
	Red = {
		Background = Color3.fromRGB(24, 14, 16), Secondary = Color3.fromRGB(40, 23, 26),
		Element = Color3.fromRGB(55, 29, 33), ElementHover = Color3.fromRGB(72, 37, 42),
		Off = Color3.fromRGB(86, 53, 57), Stroke = Color3.fromRGB(203, 153, 158),
		Text = Color3.fromRGB(255, 255, 255), SubText = Color3.fromRGB(207, 177, 180),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(255, 92, 106),
	},
	Green = {
		Background = Color3.fromRGB(13, 22, 18), Secondary = Color3.fromRGB(21, 38, 30),
		Element = Color3.fromRGB(29, 54, 41), ElementHover = Color3.fromRGB(37, 70, 52),
		Off = Color3.fromRGB(52, 84, 65), Stroke = Color3.fromRGB(150, 199, 169),
		Text = Color3.fromRGB(255, 255, 255), SubText = Color3.fromRGB(174, 207, 187),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(85, 214, 137),
	},
	NeonBlue = {
		Background = Color3.fromRGB(10, 14, 28), Secondary = Color3.fromRGB(15, 22, 48),
		Element = Color3.fromRGB(12, 18, 40), ElementHover = Color3.fromRGB(20, 36, 80),
		Off = Color3.fromRGB(20, 30, 70), Stroke = Color3.fromRGB(0, 80, 160),
		Text = Color3.fromRGB(230, 245, 255), SubText = Color3.fromRGB(120, 170, 220),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(0, 180, 255),
	},
	EmeraldDark = {
		Background = Color3.fromRGB(8, 20, 14), Secondary = Color3.fromRGB(10, 28, 18),
		Element = Color3.fromRGB(8, 22, 14), ElementHover = Color3.fromRGB(14, 42, 26),
		Off = Color3.fromRGB(14, 40, 24), Stroke = Color3.fromRGB(0, 110, 55),
		Text = Color3.fromRGB(220, 255, 235), SubText = Color3.fromRGB(120, 200, 155),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(0, 220, 120),
	},
	Sunset = {
		Background = Color3.fromRGB(28, 16, 12), Secondary = Color3.fromRGB(36, 22, 16),
		Element = Color3.fromRGB(30, 18, 13), ElementHover = Color3.fromRGB(56, 34, 24),
		Off = Color3.fromRGB(50, 30, 20), Stroke = Color3.fromRGB(160, 70, 25),
		Text = Color3.fromRGB(255, 240, 230), SubText = Color3.fromRGB(220, 170, 145),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(255, 110, 50),
	},
	SlateStatic = {
		Background = Color3.fromRGB(22, 24, 28), Secondary = Color3.fromRGB(28, 30, 35),
		Element = Color3.fromRGB(24, 26, 30), ElementHover = Color3.fromRGB(34, 37, 42),
		Off = Color3.fromRGB(40, 43, 48), Stroke = Color3.fromRGB(60, 64, 72),
		Text = Color3.fromRGB(235, 237, 240), SubText = Color3.fromRGB(150, 155, 165),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(140, 150, 165),
	},
	SlateAnimated = {
		Background = Color3.fromRGB(22, 24, 28), Secondary = Color3.fromRGB(28, 30, 35),
		Element = Color3.fromRGB(24, 26, 30), ElementHover = Color3.fromRGB(34, 37, 42),
		Off = Color3.fromRGB(40, 43, 48), Stroke = Color3.fromRGB(60, 64, 72),
		Text = Color3.fromRGB(235, 237, 240), SubText = Color3.fromRGB(150, 155, 165),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(140, 150, 165),
	},
	AMOLED = {
		Background = Color3.fromRGB(0, 0, 0), BackgroundImage = "rbxassetid://134736124666311", BackgroundImageTransparency = 0,
		Secondary = Color3.fromRGB(28, 28, 28),
		Element = Color3.fromRGB(10, 10, 10), ElementHover = Color3.fromRGB(22, 22, 22),
		Off = Color3.fromRGB(30, 30, 30), Stroke = Color3.fromRGB(20, 20, 20),
		Text = Color3.fromRGB(255, 255, 255), SubText = Color3.fromRGB(150, 150, 150),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(255, 255, 255),
	},
	["Ash Gray"] = {
		Background = Color3.fromRGB(60, 60, 60), Secondary = Color3.fromRGB(120, 120, 120),
		Element = Color3.fromRGB(120, 120, 120), ElementHover = Color3.fromRGB(150, 150, 150),
		Off = Color3.fromRGB(120, 120, 120), Stroke = Color3.fromRGB(90, 90, 90),
		Text = Color3.fromRGB(240, 240, 240), SubText = Color3.fromRGB(170, 170, 170),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(150, 150, 150),
	},
	["Blood Red"] = {
		Background = Color3.fromRGB(35, 8, 10), BackgroundImage = "rbxassetid://121343473918667", BackgroundImageTransparency = 0.15,
		Secondary = Color3.fromRGB(145, 15, 25),
		Element = Color3.fromRGB(130, 12, 22), ElementHover = Color3.fromRGB(180, 10, 20),
		Off = Color3.fromRGB(180, 10, 20), Stroke = Color3.fromRGB(150, 18, 28),
		Text = Color3.fromRGB(255, 230, 230), SubText = Color3.fromRGB(210, 175, 178),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(180, 10, 20),
	},
	Charcoal = {
		Background = Color3.fromRGB(20, 20, 20), Secondary = Color3.fromRGB(40, 40, 40),
		Element = Color3.fromRGB(35, 35, 35), ElementHover = Color3.fromRGB(90, 160, 255),
		Off = Color3.fromRGB(90, 160, 255), Stroke = Color3.fromRGB(60, 60, 60),
		Text = Color3.fromRGB(240, 240, 240), SubText = Color3.fromRGB(170, 170, 170),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(102, 102, 102),
	},
	["Deep Ocean"] = {
		Background = Color3.fromRGB(15, 30, 45), Secondary = Color3.fromRGB(0, 100, 150),
		Element = Color3.fromRGB(0, 90, 135), ElementHover = Color3.fromRGB(0, 150, 200),
		Off = Color3.fromRGB(0, 150, 200), Stroke = Color3.fromRGB(0, 100, 150),
		Text = Color3.fromRGB(240, 248, 255), SubText = Color3.fromRGB(180, 210, 230),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(0, 150, 200),
	},
	["Galaxy Purple"] = {
		Background = Color3.fromRGB(12, 5, 25), Secondary = Color3.fromRGB(125, 45, 190),
		Element = Color3.fromRGB(112, 40, 170), ElementHover = Color3.fromRGB(160, 60, 220),
		Off = Color3.fromRGB(160, 60, 220), Stroke = Color3.fromRGB(120, 40, 185),
		Text = Color3.fromRGB(242, 232, 255), SubText = Color3.fromRGB(200, 178, 228),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(160, 60, 220),
	},
	["Midnight Blue"] = {
		Background = Color3.fromRGB(10, 8, 25), Secondary = Color3.fromRGB(60, 45, 140),
		Element = Color3.fromRGB(55, 40, 125), ElementHover = Color3.fromRGB(100, 80, 200),
		Off = Color3.fromRGB(100, 80, 200), Stroke = Color3.fromRGB(60, 45, 140),
		Text = Color3.fromRGB(220, 220, 255), SubText = Color3.fromRGB(170, 170, 210),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(100, 80, 200),
	},
	["Neon Cyber"] = {
		Background = Color3.fromRGB(5, 10, 5), Secondary = Color3.fromRGB(57, 255, 20),
		Element = Color3.fromRGB(10, 22, 10), ElementHover = Color3.fromRGB(15, 40, 15),
		Off = Color3.fromRGB(57, 255, 20), Stroke = Color3.fromRGB(40, 200, 20),
		Text = Color3.fromRGB(200, 255, 190), SubText = Color3.fromRGB(80, 200, 60),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(57, 255, 20),
	},
	["Neon Purple"] = {
		Background = Color3.fromRGB(5, 0, 15), Secondary = Color3.fromRGB(130, 0, 230),
		Element = Color3.fromRGB(120, 0, 210), ElementHover = Color3.fromRGB(150, 0, 255),
		Off = Color3.fromRGB(180, 0, 255), Stroke = Color3.fromRGB(140, 0, 255),
		Text = Color3.fromRGB(252, 245, 255), SubText = Color3.fromRGB(210, 185, 255),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(180, 0, 255),
	},
	["Pearl White"] = {
		Background = Color3.fromRGB(240, 240, 240), Secondary = Color3.fromRGB(230, 230, 230),
		Element = Color3.fromRGB(220, 220, 220), ElementHover = Color3.fromRGB(60, 160, 255),
		Off = Color3.fromRGB(60, 160, 255), Stroke = Color3.fromRGB(200, 200, 200),
		Text = Color3.fromRGB(20, 20, 20), SubText = Color3.fromRGB(90, 90, 90),
		Warning = Color3.fromRGB(255, 140, 30), Accent = Color3.fromRGB(214, 214, 214),
	},
	RGB = {
		Background = Color3.fromRGB(8, 8, 14), Secondary = Color3.fromRGB(0, 200, 160),
		Element = Color3.fromRGB(20, 20, 35), ElementHover = Color3.fromRGB(0, 50, 40),
		Off = Color3.fromRGB(0, 180, 140), Stroke = Color3.fromRGB(0, 200, 160),
		Text = Color3.fromRGB(220, 255, 245), SubText = Color3.fromRGB(100, 220, 190),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(0, 255, 180),
	},
	["Royal Blue"] = {
		Background = Color3.fromRGB(10, 25, 50), Secondary = Color3.fromRGB(10, 65, 150),
		Element = Color3.fromRGB(9, 58, 135), ElementHover = Color3.fromRGB(15, 82, 186),
		Off = Color3.fromRGB(15, 82, 186), Stroke = Color3.fromRGB(10, 65, 150),
		Text = Color3.fromRGB(220, 235, 255), SubText = Color3.fromRGB(170, 190, 220),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(15, 82, 186),
	},
	Crimson = {
		Background = Color3.fromRGB(8, 6, 10), BackgroundImage = "rbxassetid://112940629596112", BackgroundImageTransparency = 0.15,
		Secondary = Color3.fromRGB(16, 10, 16),
		Element = Color3.fromRGB(14, 8, 14), ElementHover = Color3.fromRGB(50, 12, 22),
		Off = Color3.fromRGB(40, 10, 18), Stroke = Color3.fromRGB(100, 10, 25),
		Text = Color3.fromRGB(255, 235, 240), SubText = Color3.fromRGB(180, 100, 115),
		Warning = Color3.fromRGB(255, 190, 70), Accent = Color3.fromRGB(220, 30, 60),
	},
}

ThemePresets.Amoled = ThemePresets.AMOLED
ThemePresets.Rgb = ThemePresets.RGB
ThemePresets.Midnight = ThemePresets["Midnight Blue"]
ThemePresets.Cyanic = ThemePresets["Deep Ocean"]
ThemePresets["Amber Glow"] = ThemePresets.Sunset
ThemePresets["Deep Violet"] = ThemePresets.Purple
ThemePresets.Orange = ThemePresets.Sunset
ThemePresets["Cosmic Violet"] = ThemePresets["Galaxy Purple"]
ThemePresets["Cotton Candy"] = ThemePresets["Neon Purple"]
ThemePresets["Arctic Frost"] = ThemePresets["Pearl White"]

local function normalizeKeyCode(value)
	if typeof(value) == "EnumItem" and value.EnumType == Enum.KeyCode and value ~= Enum.KeyCode.Unknown then
		return value
	end
	if type(value) == "string" and value ~= "" then
		local ok, result = pcall(function() return Enum.KeyCode[value] end)
		if ok and result and result ~= Enum.KeyCode.Unknown then return result end
	end
	return nil
end

local function formatKeyCode(value)
	if not value then return "_" end
	local aliases = {
		LeftControl = "LCTRL", RightControl = "RCTRL",
		LeftShift = "LSHIFT", RightShift = "RSHIFT",
		LeftAlt = "LALT", RightAlt = "RALT",
		Backspace = "BACK", Return = "ENTER",
	}
	return aliases[value.Name] or string.upper(value.Name)
end

local function normalizeImageAsset(value)
	if type(value) == "number" then return "rbxassetid://" .. tostring(value) end
	if type(value) == "string" and value ~= "" then
		if string.match(value, "^%d+$") then return "rbxassetid://" .. value end
		return value
	end
	return nil
end

local function normalizeWindowSize(value, fallback)
	if typeof(value) == "Vector2" then return value end
	if typeof(value) == "UDim2" then return Vector2.new(value.X.Offset, value.Y.Offset) end
	if type(value) == "table" then
		local x = tonumber(value.X or value.Width or value[1])
		local y = tonumber(value.Y or value.Height or value[2])
		if x and y then return Vector2.new(x, y) end
	end
	return fallback
end

local BUILDER_ICONS = "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
local KEYBOARD_IMAGE = "rbxassetid://121332782788896"
local FONT_TITLE = Font.new("rbxasset://fonts/families/Jura.json", Enum.FontWeight.Bold)
local FONT_MAIN  = Font.new("rbxasset://fonts/families/Jura.json", Enum.FontWeight.Medium)

local TI    = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local TI_S  = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

local STROKE_T = 0.83

local function create(class, props, children)
	local inst = Instance.new(class)
	for k, v in props do
		if k ~= "Parent" then inst[k] = v end
	end
	if children then
		for _, c in children do c.Parent = inst end
	end
	if props.Parent then inst.Parent = props.Parent end
	return inst
end

local function corner(parent, r)
	return create("UICorner", { CornerRadius = UDim.new(0, r or 6), Parent = parent })
end

local function stroke(parent, color, trans, thick)
	return create("UIStroke", {
		Color = color or Theme.Stroke,
		Transparency = trans or 0.5,
		Thickness = thick or 1,
		Parent = parent,
	})
end

local function addShadow(parent, blur, trans)
	local ok, shadow = pcall(function()
		return create("UIShadow", {
			BlurRadius = UDim.new(0, blur or 16),
			Transparency = trans or 0.5,
			Parent = parent,
		})
	end)
	return ok and shadow or nil
end

local function tween(obj, info, props)
	local t = TweenService:Create(obj, info or TI, props)
	t:Play()
	return t
end

local function icon(name, size, filled, color)
	return create("TextLabel", {
		BackgroundTransparency = 1,
		Text = name or "",
		FontFace = Font.new(BUILDER_ICONS, filled and Enum.FontWeight.Bold or Enum.FontWeight.Regular),
		TextColor3 = color or Theme.Text,
		TextScaled = true,
		Size = UDim2.fromOffset(size or 18, size or 18),
	})
end

local function makeDraggable(frame, handle)
	local dragging, dragInput, startPos, startFramePos
	handle.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			startPos = inp.Position
			startFramePos = frame.Position
			inp.Changed:Connect(function()
				if inp.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	handle.InputChanged:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
			dragInput = inp
		end
	end)
	UserInputService.InputChanged:Connect(function(inp)
		if inp == dragInput and dragging then
			local delta = inp.Position - startPos
			frame.Position = UDim2.new(
				startFramePos.X.Scale, startFramePos.X.Offset + delta.X,
				startFramePos.Y.Scale, startFramePos.Y.Offset + delta.Y)
		end
	end)
end

local function bindDrag(region, onUpdate)
	local dragging = false
	local function upd(inp)
		local ap, sz = region.AbsolutePosition, region.AbsoluteSize
		local ax = math.clamp((inp.Position.X - ap.X) / sz.X, 0, 1)
		local ay = math.clamp((inp.Position.Y - ap.Y) / sz.Y, 0, 1)
		onUpdate(ax, ay)
	end
	region.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dragging = true; upd(inp)
		end
	end)
	region.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
	UserInputService.InputChanged:Connect(function(inp)
		if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
			upd(inp)
		end
	end)
end

local function getGuiParent()
	if gethui then return gethui() end
	local ok, cg = pcall(function()
		return (cloneref and cloneref(game:GetService("CoreGui"))) or game:GetService("CoreGui")
	end)
	return ok and cg or game:GetService("CoreGui")
end

local function copyToClipboard(str)
	if not setClipboard then return false end
	return pcall(setClipboard, str)
end

local function openDiscordInvite(code)
	if not httpRequest then return false end
	return pcall(function()
		httpRequest({
			Url = "http://127.0.0.1:6463/rpc?v=1",
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json", Origin = "https://discord.com" },
			Body = HttpService:JSONEncode({
				cmd = "INVITE_BROWSER",
				nonce = HttpService:GenerateGUID(false),
				args = { code = code },
			}),
		})
	end)
end

local Library = {}
Library.__index = Library

local ScreenGui = create("ScreenGui", {
	Name = "GrossHubUI",
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 999,
})
pcall(function() if syn and syn.protect_gui then syn.protect_gui(ScreenGui) end end)
ScreenGui.Parent = getGuiParent()

local function copyTheme()
	local copy = {}
	for key, value in Theme do copy[key] = value end
	return copy
end

local function applyThemeColors(previous)
	local keys = { "Background", "Secondary", "Element", "ElementHover", "Off", "Stroke", "Text", "SubText", "Warning", "Accent" }
	for _, inst in ScreenGui:GetDescendants() do
		if inst:IsA("UIStroke") then
			for _, key in keys do
				if inst.Color == previous[key] then inst.Color = Theme[key] end
			end
		elseif inst:IsA("GuiObject") and inst.Name ~= "ThemeBackground" then
			for _, property in { "BackgroundColor3", "TextColor3", "ImageColor3" } do
				local ok, current = pcall(function() return inst[property] end)
				if ok and current then
					for _, key in keys do
						if current == previous[key] then
							pcall(function() inst[property] = Theme[key] end)
							break
						end
					end
				end
			end
		end
	end
end

local function applyThemeBackgrounds()
	for _, inst in ScreenGui:GetDescendants() do
		if inst:IsA("ImageLabel") and inst.Name == "ThemeBackground" then
			inst.Image = Theme.BackgroundImage or ""
			inst.ImageTransparency = Theme.BackgroundImageEnabled and (Theme.BackgroundImageTransparency or 1) or 1
		end
	end
end

local function setTheme(name)
	local selectedName = ThemePresets[name] and name or "Default"
	local previous = copyTheme()
	local imagesEnabled = Theme.BackgroundImageEnabled ~= false
	Theme.BackgroundImage = nil
	Theme.BackgroundImageTransparency = 1
	Theme.BackgroundImageEnabled = imagesEnabled
	for key, value in ThemePresets[selectedName] do Theme[key] = value end
	activeThemeName = selectedName
	applyThemeColors(previous)
	applyThemeBackgrounds()
	return selectedName
end

local function setThemeColor(name, color)
	if typeof(color) ~= "Color3" or not Theme[name] then return end
	local previous = copyTheme()
	Theme[name] = color
	applyThemeColors(previous)
end

local NotifHolder = create("Frame", {
	Name = "Notifications",
	BackgroundTransparency = 1,
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -16, 1, -16),
	Size = UDim2.new(0, 260, 1, -32),
	Parent = ScreenGui,
}, {
	create("UIListLayout", {
		Padding = UDim.new(0, 8),
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		VerticalAlignment = Enum.VerticalAlignment.Bottom,
		SortOrder = Enum.SortOrder.LayoutOrder,
	}),
})

function Library:Notify(cfg)
	cfg = cfg or {}
	local dur = cfg.Duration or 4

	local card = create("Frame", {
		BackgroundColor3 = Theme.Secondary,
		BackgroundTransparency = 1,
		Size = UDim2.new(0, 260, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		ClipsDescendants = true,
		Parent = NotifHolder,
	})
	corner(card, 8)
	local st = stroke(card, Theme.Stroke, 1)

	local accent = create("Frame", {
		BackgroundColor3 = Theme.Accent, BackgroundTransparency = 1,
		Size = UDim2.new(0, 3, 1, 0), BorderSizePixel = 0, Parent = card,
	})

	local content = create("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 14, 0, 0), Size = UDim2.new(1, -24, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y, Parent = card,
	}, {
		create("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }),
		create("UIPadding", { PaddingTop = UDim.new(0, 11), PaddingBottom = UDim.new(0, 11) }),
	})

	local titleLbl = create("TextLabel", {
		BackgroundTransparency = 1, Text = cfg.Title or "Notification", TextTransparency = 1,
		FontFace = FONT_TITLE, TextColor3 = Theme.Text, TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
		Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 1, Parent = content,
	})
	local bodyLbl
	if cfg.Content then
		bodyLbl = create("TextLabel", {
			BackgroundTransparency = 1, Text = cfg.Content, TextTransparency = 1,
			FontFace = FONT_MAIN, TextColor3 = Theme.SubText, TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = 2, Parent = content,
		})
	end

	card.Position = UDim2.new(0, 26, 0, 0)
	tween(card, TI_S, { BackgroundTransparency = 0, Position = UDim2.new(0, 0, 0, 0) })
	tween(st, TI_S, { Transparency = STROKE_T })
	tween(accent, TI_S, { BackgroundTransparency = 0 })
	tween(titleLbl, TI_S, { TextTransparency = 0 })
	if bodyLbl then tween(bodyLbl, TI_S, { TextTransparency = 0 }) end

	task.delay(dur, function()
		tween(card, TI, { BackgroundTransparency = 1, Position = UDim2.new(0, 26, 0, 0) })
		tween(st, TI, { Transparency = 1 })
		tween(accent, TI, { BackgroundTransparency = 1 })
		tween(titleLbl, TI, { TextTransparency = 1 })
		if bodyLbl then tween(bodyLbl, TI, { TextTransparency = 1 }) end
		task.wait(0.2)
		card:Destroy()
	end)
end

local function attachElements(api, page)
	api._order = 0

	local function newRow(height)
		api._order += 1
		local row = create("Frame", {
			BackgroundColor3 = Theme.Element, Size = UDim2.new(1, 0, 0, height or 34),
			LayoutOrder = api._order, BorderSizePixel = 0, Parent = page,
		})
		corner(row, 6)
		stroke(row, Theme.Stroke, STROKE_T)
		return row
	end

	function api:CreateLabel(text)
		api._order += 1
		local row = create("Frame", {
			BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = api._order,
			BorderSizePixel = 0, Parent = page,
		})
		local lbl = create("TextLabel", {
			BackgroundTransparency = 1, Text = text or "Label",
			FontFace = FONT_MAIN, TextColor3 = Theme.SubText, TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
			AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, -8, 0, 0),
			Position = UDim2.new(0, 4, 0, 0), Parent = row,
		})
		create("UIPadding", { PaddingTop = UDim.new(0, 3), PaddingBottom = UDim.new(0, 3), Parent = row })
		return { Set = function(_, t) lbl.Text = t end, Instance = row }
	end

	function api:CreateWarning(text)
		local row = newRow(0)
		row.AutomaticSize = Enum.AutomaticSize.Y
		row.BackgroundColor3 = Color3.fromRGB(40, 34, 20)
		for _, s in row:GetChildren() do if s:IsA("UIStroke") then s.Color = Theme.Warning; s.Transparency = 0.5 end end
		create("UIPadding", {
			PaddingTop = UDim.new(0, 9), PaddingBottom = UDim.new(0, 9),
			PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), Parent = row,
		})
		local ico = icon("triangle-exclamation", 18, false, Theme.Warning)
		ico.AnchorPoint = Vector2.new(0, 0.5)
		ico.Position = UDim2.new(0, 0, 0.5, 0)
		ico.Parent = row
		local lbl = create("TextLabel", {
			BackgroundTransparency = 1, Text = text or "Warning",
			FontFace = FONT_MAIN, TextColor3 = Theme.Warning, TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
			TextWrapped = true, AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, -28, 0, 0), Position = UDim2.new(0, 28, 0, 0), Parent = row,
		})
		return { Set = function(_, t) lbl.Text = t end, Instance = row }
	end

	function api:CreateButton(bcfg)
		bcfg = bcfg or {}
		api._order += 1
		local btnEl = create("TextButton", {
			Text = "", AutoButtonColor = false, BackgroundColor3 = Theme.Element,
			Size = UDim2.new(1, 0, 0, 36), LayoutOrder = api._order, BorderSizePixel = 0, Parent = page,
		})
		corner(btnEl, 6); stroke(btnEl, Theme.Stroke, STROKE_T)
		create("TextLabel", {
			BackgroundTransparency = 1, Text = bcfg.Name or "Button",
			FontFace = FONT_MAIN, TextColor3 = Theme.Text, TextSize = 14,
			Size = UDim2.new(1, 0, 1, 0), Parent = btnEl,
		})
		btnEl.MouseEnter:Connect(function() tween(btnEl, TI, { BackgroundColor3 = Theme.ElementHover }) end)
		btnEl.MouseLeave:Connect(function() tween(btnEl, TI, { BackgroundColor3 = Theme.Element }) end)
		btnEl.Activated:Connect(function()
			tween(btnEl, TI, { BackgroundColor3 = Theme.Accent })
			task.wait(0.12); tween(btnEl, TI, { BackgroundColor3 = Theme.Element })
			if bcfg.Callback then task.spawn(bcfg.Callback) end
		end)
		return { Instance = btnEl }
	end

		function api:CreateKeybind(kcfg)
			kcfg = kcfg or {}
			local keyCode = normalizeKeyCode(kcfg.Keybind or kcfg.Default)
			local listening = false
			local captureConnection
			local row = newRow(36)
			create("TextLabel", {
				BackgroundTransparency = 1, Text = kcfg.Name or "Keybind",
				FontFace = FONT_MAIN, TextColor3 = Theme.Text, TextSize = 14,
				TextXAlignment = Enum.TextXAlignment.Left, AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.new(1, -112, 1, 0), Parent = row,
			})
			local keybindBtn = create("TextButton", {
				Text = "", AutoButtonColor = false, BackgroundColor3 = Theme.Secondary,
				BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(88, 26),
				ZIndex = 3, Parent = row,
			})
			corner(keybindBtn, 5)
			local keyImage = create("ImageLabel", {
				Name = "KeyboardIcon", Image = kcfg.KeybindImage or KEYBOARD_IMAGE,
				BackgroundTransparency = 1, ImageColor3 = Theme.SubText,
				AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 4, 0.5, 0),
				Size = UDim2.fromOffset(19, 19), ZIndex = 4, Parent = keybindBtn,
			})
			local captureLabel = create("TextLabel", {
				BackgroundTransparency = 1, Text = "...", FontFace = FONT_TITLE,
				TextColor3 = Theme.Accent, TextSize = 11, TextTransparency = 1,
				TextXAlignment = Enum.TextXAlignment.Left, AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 28, 0.5, 0), Size = UDim2.fromOffset(24, 18),
				ZIndex = 4, Parent = keybindBtn,
			})
			local keyLabel = create("TextLabel", {
				BackgroundTransparency = 1, Text = formatKeyCode(keyCode), FontFace = FONT_TITLE,
				TextColor3 = keyCode and Theme.Accent or Theme.SubText, TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -4, 0.5, 0), Size = UDim2.fromOffset(48, 18),
				TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 4, Parent = keybindBtn,
			})

			local api_obj = {}
			local function refreshKeybindVisual()
				keyLabel.Text = formatKeyCode(keyCode)
				keyLabel.TextColor3 = keyCode and Theme.Accent or Theme.SubText
			end
			local function stopCapture(selectedKey, fireCallback)
				if captureConnection then
					captureConnection:Disconnect()
					captureConnection = nil
				end
				listening = false
				if kcfg.OnCaptureChanged then task.spawn(kcfg.OnCaptureChanged, false) end
				local changed = selectedKey ~= false
				if changed then keyCode = selectedKey end
				refreshKeybindVisual()
				captureLabel.TextTransparency = 1
				tween(keyImage, TI, { Position = UDim2.new(0, 4, 0.5, 0), ImageColor3 = Theme.SubText })
				tween(keybindBtn, TI, { BackgroundTransparency = 1 })
				if changed and fireCallback ~= false and kcfg.KeybindCallback then
					task.spawn(kcfg.KeybindCallback, keyCode)
				end
			end
			local function beginCapture()
				if listening then
					stopCapture(false, false)
					return
				end
				listening = true
				if kcfg.OnCaptureChanged then task.spawn(kcfg.OnCaptureChanged, true) end
				keyLabel.Text = ""
				captureLabel.Text = "..."
				captureLabel.TextTransparency = 0
				tween(keyImage, TI, { Position = UDim2.new(0, -2, 0.5, 0), ImageColor3 = Theme.Accent })
				tween(keybindBtn, TI, { BackgroundTransparency = 0.35 })
				captureConnection = UserInputService.InputBegan:Connect(function(input)
					if not listening or input.UserInputType ~= Enum.UserInputType.Keyboard then return end
					if input.KeyCode == Enum.KeyCode.Escape then
						stopCapture(false, false)
					elseif input.KeyCode ~= Enum.KeyCode.Unknown then
						stopCapture(input.KeyCode, true)
					end
				end)
			end

			function api_obj:SetKeybind(v)
				if listening then stopCapture(false, false) end
				keyCode = normalizeKeyCode(v)
				refreshKeybindVisual()
				if kcfg.KeybindCallback then task.spawn(kcfg.KeybindCallback, keyCode) end
			end
			function api_obj:GetKeybind() return keyCode end
			function api_obj:ClearKeybind() api_obj:SetKeybind(nil) end

			local inputConnection = UserInputService.InputBegan:Connect(function(input, gameProcessedEvent)
				if gameProcessedEvent or listening or not keyCode then return end
				if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == keyCode then
					if kcfg.Callback then task.spawn(kcfg.Callback, keyCode) end
				end
			end)
			row.AncestryChanged:Connect(function(_, parent)
				if not parent then
					inputConnection:Disconnect()
					if captureConnection then captureConnection:Disconnect() end
				end
			end)
			keybindBtn.MouseEnter:Connect(function()
				if not listening then tween(keybindBtn, TI, { BackgroundTransparency = 0.5 }) end
			end)
			keybindBtn.MouseLeave:Connect(function()
				if not listening then tween(keybindBtn, TI, { BackgroundTransparency = 1 }) end
			end)
			keybindBtn.Activated:Connect(beginCapture)
			api_obj.Instance = row
			return api_obj
		end

		function api:CreateToggle(tocfg)
			tocfg = tocfg or {}
			local state = tocfg.Default or false
			local keyCode = normalizeKeyCode(tocfg.Keybind or tocfg.DefaultKeybind or tocfg.Bind)
			local listening = false
			local captureConnection
			local row = newRow(36)
			local btnEl = create("TextButton", {
				Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Parent = row,
			})
			create("TextLabel", {
				BackgroundTransparency = 1, Text = tocfg.Name or "Toggle",
				FontFace = FONT_MAIN, TextColor3 = Theme.Text, TextSize = 14,
				TextXAlignment = Enum.TextXAlignment.Left, AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.new(1, -154, 1, 0), Parent = btnEl,
			})
			local track = create("Frame", {
				BackgroundColor3 = state and Theme.Accent or Theme.Off,
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0),
				Size = UDim2.fromOffset(40, 20), BorderSizePixel = 0, Parent = btnEl,
			})
			corner(track, 10)
			local knob = create("Frame", {
				BackgroundColor3 = Theme.Text, AnchorPoint = Vector2.new(0, 0.5),
				Position = state and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
				Size = UDim2.fromOffset(16, 16), BorderSizePixel = 0, Parent = track,
			})
			corner(knob, 8)

			local keybindZone = create("Frame", {
				Name = "Keybind", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -56, 0.5, 0), Size = UDim2.fromOffset(84, 26),
				ZIndex = 3, Parent = row,
			})
			local keybindBtn = create("TextButton", {
				Text = "", AutoButtonColor = false, BackgroundColor3 = Theme.Secondary,
				BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0),
				ZIndex = 3, Parent = keybindZone,
			})
			corner(keybindBtn, 5)
			local keyImage = create("ImageLabel", {
				Name = "KeyboardIcon", Image = tocfg.KeybindImage or KEYBOARD_IMAGE,
				BackgroundTransparency = 1, ImageColor3 = Theme.SubText,
				AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 2, 0.5, 0),
				Size = UDim2.fromOffset(19, 19), ZIndex = 4, Parent = keybindBtn,
			})
			local captureLabel = create("TextLabel", {
				BackgroundTransparency = 1, Text = "...", FontFace = FONT_TITLE,
				TextColor3 = Theme.Accent, TextSize = 11, TextTransparency = 1,
				TextXAlignment = Enum.TextXAlignment.Left, AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 25, 0.5, 0), Size = UDim2.fromOffset(24, 18),
				ZIndex = 4, Parent = keybindBtn,
			})
			local keyLabel = create("TextLabel", {
				BackgroundTransparency = 1, Text = formatKeyCode(keyCode), FontFace = FONT_TITLE,
				TextColor3 = keyCode and Theme.Accent or Theme.SubText, TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -3, 0.5, 0), Size = UDim2.fromOffset(48, 18),
				TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 4, Parent = keybindBtn,
			})

			local api_obj = {}
			local function refreshKeybindVisual()
				keyLabel.Text = formatKeyCode(keyCode)
				keyLabel.TextColor3 = keyCode and Theme.Accent or Theme.SubText
			end
				local function stopCapture(selectedKey)
					if captureConnection then
						captureConnection:Disconnect()
						captureConnection = nil
					end
					listening = false
					if tocfg.OnCaptureChanged then task.spawn(tocfg.OnCaptureChanged, false) end
					if selectedKey ~= false then keyCode = selectedKey end
				refreshKeybindVisual()
				captureLabel.TextTransparency = 1
				tween(keyImage, TI, { Position = UDim2.new(0, 2, 0.5, 0), ImageColor3 = Theme.SubText })
				tween(keybindBtn, TI, { BackgroundTransparency = 1 })
				if tocfg.KeybindCallback and selectedKey ~= false then
					task.spawn(tocfg.KeybindCallback, keyCode)
				end
			end
				local function beginCapture()
					if listening then
						stopCapture(false)
						return
					end
					listening = true
					if tocfg.OnCaptureChanged then task.spawn(tocfg.OnCaptureChanged, true) end
					keyLabel.Text = ""
					captureLabel.Text = "..."
					captureLabel.TextTransparency = 0
					tween(keyImage, TI, { Position = UDim2.new(0, -4, 0.5, 0), ImageColor3 = Theme.Accent })
				tween(keybindBtn, TI, { BackgroundTransparency = 0.35 })
				captureConnection = UserInputService.InputBegan:Connect(function(input)
					if not listening or input.UserInputType ~= Enum.UserInputType.Keyboard then return end
					if input.KeyCode == Enum.KeyCode.Escape then
						stopCapture(false)
					elseif input.KeyCode ~= Enum.KeyCode.Unknown then
						stopCapture(input.KeyCode)
					end
				end)
			end

			function api_obj:Set(v)
				state = v == true
				tween(track, TI, { BackgroundColor3 = state and Theme.Accent or Theme.Off })
				tween(knob, TI, { Position = state and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0) })
				if tocfg.Callback then task.spawn(tocfg.Callback, state) end
			end
			function api_obj:Get() return state end
			function api_obj:SetKeybind(v)
				if listening then stopCapture(false) end
				keyCode = normalizeKeyCode(v)
				refreshKeybindVisual()
				if tocfg.KeybindCallback then task.spawn(tocfg.KeybindCallback, keyCode) end
			end
			function api_obj:GetKeybind() return keyCode end
			function api_obj:ClearKeybind() api_obj:SetKeybind(nil) end

			local inputConnection = UserInputService.InputBegan:Connect(function(input, gameProcessedEvent)
				if gameProcessedEvent or listening or not keyCode then return end
				if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == keyCode then
					api_obj:Set(not state)
				end
			end)
			row.AncestryChanged:Connect(function(_, parent)
				if not parent then
					inputConnection:Disconnect()
					if captureConnection then captureConnection:Disconnect() end
				end
			end)

			keybindBtn.MouseEnter:Connect(function()
				if not listening then tween(keybindBtn, TI, { BackgroundTransparency = 0.5 }) end
			end)
			keybindBtn.MouseLeave:Connect(function()
				if not listening then tween(keybindBtn, TI, { BackgroundTransparency = 1 }) end
			end)
			keybindBtn.Activated:Connect(beginCapture)
			btnEl.Activated:Connect(function() api_obj:Set(not state) end)
			if state and tocfg.Callback then task.spawn(tocfg.Callback, true) end
			api_obj.Instance = row
			return api_obj
		end

	function api:CreateStat(scfg)
		scfg = scfg or {}
		local row = newRow(34)
		create("TextLabel", {
			BackgroundTransparency = 1, Text = scfg.Name or "Stat",
			FontFace = FONT_MAIN, TextColor3 = Theme.SubText, TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left, AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.new(0.5, -10, 1, 0), Parent = row,
		})
		local valLbl = create("TextLabel", {
			BackgroundTransparency = 1, Text = tostring(scfg.Value or "-"),
			FontFace = FONT_TITLE, TextColor3 = Theme.Accent, TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.new(0.5, -10, 1, 0), Parent = row,
		})
		return { Set = function(_, v) valLbl.Text = tostring(v) end, Instance = row }
	end

	function api:CreateSlider(slcfg)
		slcfg = slcfg or {}
		local min, max = slcfg.Min or 0, slcfg.Max or 100
		local inc = slcfg.Increment or 1
		local value = math.clamp(slcfg.Default or min, min, max)
		local row = newRow(50)

		create("TextLabel", {
			BackgroundTransparency = 1, Text = slcfg.Name or "Slider",
			FontFace = FONT_MAIN, TextColor3 = Theme.Text, TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.new(0, 10, 0, 6),
			Size = UDim2.new(1, -70, 0, 16), Parent = row,
		})
		local valLbl = create("TextLabel", {
			BackgroundTransparency = 1, Text = tostring(value),
			FontFace = FONT_TITLE, TextColor3 = Theme.Accent, TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -10, 0, 6), Size = UDim2.new(0, 60, 0, 16), Parent = row,
		})
		local track = create("Frame", {
			BackgroundColor3 = Theme.Off, AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 10, 1, -14), Size = UDim2.new(1, -20, 0, 6),
			BorderSizePixel = 0, Parent = row,
		})
		corner(track, 3)
		local fill = create("Frame", {
			BackgroundColor3 = Theme.Accent, Size = UDim2.new((value - min) / (max - min), 0, 1, 0),
			BorderSizePixel = 0, Parent = track,
		})
		corner(fill, 3)
		local knob = create("Frame", {
			BackgroundColor3 = Theme.Text, AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new((value - min) / (max - min), 0, 0.5, 0),
			Size = UDim2.fromOffset(14, 14), BorderSizePixel = 0, ZIndex = 2, Parent = track,
		})
		corner(knob, 7)

		local api_obj = {}
		local function apply(alpha, fire)
			local raw = min + (max - min) * alpha
			value = math.clamp(math.floor(raw / inc + 0.5) * inc, min, max)
			local a = (max - min) == 0 and 0 or (value - min) / (max - min)
			fill.Size = UDim2.new(a, 0, 1, 0)
			knob.Position = UDim2.new(a, 0, 0.5, 0)
			valLbl.Text = tostring(value)
			if fire and slcfg.Callback then task.spawn(slcfg.Callback, value) end
		end
		bindDrag(track, function(ax) apply(ax, true) end)
		function api_obj:Set(v) apply((math.clamp(v, min, max) - min) / (max - min), true) end
		function api_obj:Get() return value end
		api_obj.Instance = row
		return api_obj
	end

	function api:CreateTextbox(txcfg)
		txcfg = txcfg or {}
		local row = newRow(36)
		create("TextLabel", {
			BackgroundTransparency = 1, Text = txcfg.Name or "Textbox",
			FontFace = FONT_MAIN, TextColor3 = Theme.Text, TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left, AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.new(0.4, -10, 1, 0), Parent = row,
		})
		local boxWrap = create("Frame", {
			BackgroundColor3 = Theme.Secondary, AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.new(0, 0, 0, 24),
			AutomaticSize = Enum.AutomaticSize.X, ClipsDescendants = true,
			BorderSizePixel = 0, Parent = row,
		}, {
			create("UIPadding", { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7) }),
		})
		corner(boxWrap, 5)
		local tbStroke = stroke(boxWrap, Theme.Stroke, STROKE_T)
		local tb = create("TextBox", {
			BackgroundTransparency = 1, Text = txcfg.Default or "",
			PlaceholderText = txcfg.Placeholder or "...", PlaceholderColor3 = Theme.SubText,
			FontFace = FONT_MAIN, TextColor3 = Theme.Text, TextSize = 13,
			ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
			AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), Parent = boxWrap,
		}, {
			create("UISizeConstraint", {
				MinSize = Vector2.new(txcfg.MinWidth or 56, 0),
				MaxSize = Vector2.new(txcfg.MaxWidth or 180, math.huge),
			}),
		})
		tb.Focused:Connect(function() tween(tbStroke, TI, { Color = Theme.Accent, Transparency = 0.2 }) end)
		tb.FocusLost:Connect(function()
			tween(tbStroke, TI, { Color = Theme.Stroke, Transparency = STROKE_T })
			if txcfg.Callback then task.spawn(txcfg.Callback, tb.Text) end
		end)
		return {
			Set = function(_, t) tb.Text = t end,
			Get = function() return tb.Text end,
			Instance = row,
		}
	end

	function api:CreateColorPicker(ccfg)
		ccfg = ccfg or {}
		local color = ccfg.Default or Color3.fromRGB(255, 0, 0)
		local h, s, v = color:ToHSV()

		local row = newRow(36)
		row.ClipsDescendants = true
		local header = create("TextButton", { Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 36), Parent = row })
		create("TextLabel", {
			BackgroundTransparency = 1, Text = ccfg.Name or "Color",
			FontFace = FONT_MAIN, TextColor3 = Theme.Text, TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left, AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.new(1, -60, 1, 0), Parent = header,
		})
		local swatch = create("Frame", {
			BackgroundColor3 = color, AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(34, 18),
			BorderSizePixel = 0, Parent = header,
		})
		corner(swatch, 4); stroke(swatch, Theme.Stroke, 0.4)

		local body = create("Frame", {
			BackgroundTransparency = 1, Position = UDim2.new(0, 0, 0, 36),
			Size = UDim2.new(1, 0, 0, 130), Visible = false, Parent = row,
		})
		create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), Parent = body })

		local sv = create("Frame", {
			BackgroundColor3 = Color3.fromHSV(h, 1, 1), Size = UDim2.new(1, -34, 1, 0),
			BorderSizePixel = 0, Parent = body,
		})
		corner(sv, 4)
		create("Frame", { BackgroundColor3 = Color3.new(1,1,1), Size = UDim2.new(1,0,1,0), BorderSizePixel = 0, Parent = sv }, {
			create("UIGradient", { Color = ColorSequence.new(Color3.new(1,1,1)), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0,0), NumberSequenceKeypoint.new(1,1) }) }),
			create("UICorner", { CornerRadius = UDim.new(0,4) }),
		})
		create("Frame", { BackgroundColor3 = Color3.new(0,0,0), Size = UDim2.new(1,0,1,0), BorderSizePixel = 0, Parent = sv }, {
			create("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.new(0,0,0)), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0,1), NumberSequenceKeypoint.new(1,0) }) }),
			create("UICorner", { CornerRadius = UDim.new(0,4) }),
		})
		local svCursor = create("Frame", {
			BackgroundColor3 = Color3.new(1,1,1), AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(s, 0, 1 - v, 0), Size = UDim2.fromOffset(8, 8),
			BorderSizePixel = 0, ZIndex = 5, Parent = sv,
		})
		corner(svCursor, 4); stroke(svCursor, Color3.new(0,0,0), 0.2)

		local hue = create("Frame", {
			AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0),
			Size = UDim2.new(0, 22, 1, 0), BorderSizePixel = 0, Parent = body,
		}, {
			create("UIGradient", {
				Rotation = 90,
				Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255,0,0)),
					ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255,255,0)),
					ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0,255,0)),
					ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0,255,255)),
					ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0,0,255)),
					ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255,0,255)),
					ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255,0,0)),
				}),
			}),
			create("UICorner", { CornerRadius = UDim.new(0, 4) }),
		})
		local hueCursor = create("Frame", {
			BackgroundColor3 = Color3.new(1,1,1), AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, h, 0), Size = UDim2.new(1, 4, 0, 4),
			BorderSizePixel = 0, ZIndex = 5, Parent = hue,
		})
		corner(hueCursor, 2); stroke(hueCursor, Color3.new(0,0,0), 0.2)

		local function refresh(fire)
			color = Color3.fromHSV(h, s, v)
			sv.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
			svCursor.Position = UDim2.new(s, 0, 1 - v, 0)
			hueCursor.Position = UDim2.new(0.5, 0, h, 0)
			swatch.BackgroundColor3 = color
			if fire and ccfg.Callback then task.spawn(ccfg.Callback, color) end
		end
		bindDrag(sv, function(ax, ay) s = ax; v = 1 - ay; refresh(true) end)
		bindDrag(hue, function(_, ay) h = ay; refresh(true) end)

		local open = false
		header.Activated:Connect(function()
			open = not open
			if open then body.Visible = true end
			tween(row, TI_S, { Size = UDim2.new(1, 0, 0, open and 172 or 36) })
			if not open then task.delay(0.12, function() if not open then body.Visible = false end end) end
		end)

		local api_obj = {}
		function api_obj:Set(c) h, s, v = c:ToHSV(); refresh(true) end
		function api_obj:Get() return color end
		api_obj.Instance = row
		return api_obj
	end

	function api:CreateDropdown(dcfg)
		dcfg = dcfg or {}
		local options = dcfg.Options or {}
		local multi = dcfg.Multi or false
		local selected = {}
		if dcfg.Default then
			if type(dcfg.Default) == "table" then
				for _, d in dcfg.Default do selected[d] = true end
			else selected[dcfg.Default] = true end
		end

		local row = newRow(36)
		row.ClipsDescendants = true
		local header = create("TextButton", { Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 36), Parent = row })
		create("TextLabel", {
			BackgroundTransparency = 1, Text = dcfg.Name or "Dropdown",
			FontFace = FONT_MAIN, TextColor3 = Theme.Text, TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left, AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.new(0.5, 0, 1, 0), Parent = header,
		})
		local valLbl = create("TextLabel", {
			BackgroundTransparency = 1, Text = "",
			FontFace = FONT_MAIN, TextColor3 = Theme.SubText, TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -32, 0.5, 0),
			Size = UDim2.new(0.5, -8, 1, 0), Parent = header,
		})
		local chev = icon("chevron-down", 16, false, Theme.SubText)
		chev.AnchorPoint = Vector2.new(1, 0.5)
		chev.Position = UDim2.new(1, -10, 0.5, 0)
		chev.Parent = header

		local list = create("Frame", {
			BackgroundTransparency = 1, Position = UDim2.new(0, 0, 0, 36),
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
			Visible = false, Parent = row,
		}, {
			create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }),
			create("UIPadding", { PaddingLeft = UDim.new(0,8), PaddingRight = UDim.new(0,8), PaddingBottom = UDim.new(0,8) }),
		})

		local function updateValLabel()
			local picked = {}
			for _, o in options do if selected[o] then table.insert(picked, o) end end
			valLbl.Text = #picked == 0 and "None" or table.concat(picked, ", ")
		end

		local api_obj = {}
		local optionBtns = {}

		local function rebuild()
			for _, b in optionBtns do b.btn:Destroy() end
			table.clear(optionBtns)
			for i, opt in options do
				local ob = create("TextButton", {
					Text = "", AutoButtonColor = false, BackgroundColor3 = Theme.Secondary,
					Size = UDim2.new(1, 0, 0, 28), LayoutOrder = i, BorderSizePixel = 0, Parent = list,
				})
				corner(ob, 5)
				local txt = create("TextLabel", {
					BackgroundTransparency = 1, Text = opt, FontFace = FONT_MAIN,
					TextColor3 = selected[opt] and Theme.Accent or Theme.SubText, TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.new(0, 8, 0, 0),
					Size = UDim2.new(1, -30, 1, 0), Parent = ob,
				})
				local check = icon("check", 14, false, Theme.Accent)
				check.AnchorPoint = Vector2.new(1, 0.5)
				check.Position = UDim2.new(1, -8, 0.5, 0)
				check.Visible = selected[opt] == true
				check.Parent = ob

				ob.MouseEnter:Connect(function() tween(ob, TI, { BackgroundColor3 = Theme.ElementHover }) end)
				ob.MouseLeave:Connect(function() tween(ob, TI, { BackgroundColor3 = Theme.Secondary }) end)
				ob.Activated:Connect(function()
					if multi then
						selected[opt] = not selected[opt]
					else
						table.clear(selected); selected[opt] = true
					end
					for _, b in optionBtns do
						local on = selected[b.opt] == true
						b.check.Visible = on
						tween(b.txt, TI, { TextColor3 = on and Theme.Accent or Theme.SubText })
					end
					updateValLabel()
					if dcfg.Callback then
						if multi then
							local out = {}
							for _, o in options do if selected[o] then table.insert(out, o) end end
							task.spawn(dcfg.Callback, out)
						else
							task.spawn(dcfg.Callback, opt)
						end
					end
					if not multi then
						task.wait(0.05)
						api_obj._toggle(false)
					end
				end)
				table.insert(optionBtns, { btn = ob, opt = opt, txt = txt, check = check })
			end
			updateValLabel()
		end

		local function openHeight()
			local n = #options
			if n == 0 then return 44 end
			return 36 + (n * 28) + ((n - 1) * 2) + 8
		end

		local open = false
		function api_obj._toggle(force)
			if force ~= nil then open = force else open = not open end
			if open then list.Visible = true end
			tween(row, TI_S, { Size = UDim2.new(1, 0, 0, open and openHeight() or 36) })
			tween(chev, TI, { Rotation = open and 180 or 0 })
			if not open then task.delay(0.12, function() if not open then list.Visible = false end end) end
		end
		header.Activated:Connect(function() api_obj._toggle() end)

		function api_obj:Refresh(newOpts)
			options = newOpts or options
			rebuild()
			if open then api_obj._toggle(true) end
		end
		function api_obj:Set(val)
			table.clear(selected)
			if type(val) == "table" then for _, x in val do selected[x] = true end
			else selected[val] = true end
			rebuild()
		end
		function api_obj:Get()
			local out = {}
			for _, o in options do if selected[o] then table.insert(out, o) end end
			return multi and out or out[1]
		end
		api_obj.Instance = row
		rebuild()
		return api_obj
	end
end

function Library:CreateWindow(cfg)
	cfg = cfg or {}
	if cfg.Theme then setTheme(cfg.Theme) end
	if cfg.Accent then Theme.Accent = cfg.Accent end
	if cfg.Background then setThemeColor("Background", cfg.Background) end
	if cfg.BackgroundImage ~= nil then Theme.BackgroundImage = normalizeImageAsset(cfg.BackgroundImage) end
	if cfg.BackgroundImageTransparency ~= nil then Theme.BackgroundImageTransparency = math.clamp(tonumber(cfg.BackgroundImageTransparency) or 1, 0, 1) end
	if cfg.BackgroundImages ~= nil then Theme.BackgroundImageEnabled = cfg.BackgroundImages == true end

	local Window = { Tabs = {}, _current = nil }
	local windowSize = normalizeWindowSize(cfg.Size, Vector2.new(532, 410))
	windowSize = Vector2.new(math.clamp(windowSize.X, 470, 2048), math.clamp(windowSize.Y, 380, 2048))
	local minimized = false

	local BG = create("CanvasGroup", {
		Name = "Window",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.fromOffset(windowSize.X, windowSize.Y),
		BackgroundColor3 = Theme.Background,
		BackgroundTransparency = 0.05,
		BorderSizePixel = 0,
		Parent = ScreenGui,
	})
	corner(BG, 6)
	stroke(BG, Theme.Stroke, 0.5)
	addShadow(BG, 20, 0.5)

	local BackgroundImage = create("ImageLabel", {
		Name = "ThemeBackground", Image = Theme.BackgroundImage or "",
		ImageTransparency = Theme.BackgroundImageEnabled and (Theme.BackgroundImageTransparency or 1) or 1,
		BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromScale(0, 0), ScaleType = Enum.ScaleType.Crop,
		ZIndex = 0, Parent = BG,
	})
	corner(BackgroundImage, 6)

	local ToggleBtn = create("TextButton", {
		Name = "GrossHubToggle",
		BackgroundColor3 = Theme.Secondary,
		Position = UDim2.new(0, 30, 0, 200),
		Size = UDim2.fromOffset(50, 50),
		AutoButtonColor = false,
		Text = "",
		ZIndex = 99,
		Parent = ScreenGui,
	})
	corner(ToggleBtn, 12)
	stroke(ToggleBtn, Theme.Accent, 0.3, 1.5)
	addShadow(ToggleBtn, 12, 0.4)

	local toggleLogo = create("ImageLabel", {
		Name = "Logo",
		Image = "rbxassetid://120694317945692",
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0.85, 0, 0.85, 0),
		Parent = ToggleBtn
	})

	makeDraggable(ToggleBtn, ToggleBtn)

	local isOpen = true
	local libraryKeyCode = normalizeKeyCode(cfg.LibraryKeybind or cfg.ToggleKeybind or cfg.OpenKeybind) or Enum.KeyCode.RightShift
	local function setHubOpen(value)
		value = value == true
		if isOpen == value then return end
		isOpen = value
		BG.Visible = isOpen
		tween(ToggleBtn, TI, { BackgroundColor3 = isOpen and Theme.Accent or Theme.Secondary })
		tween(toggleLogo, TI, { ImageColor3 = isOpen and Theme.Text or Color3.new(1,1,1) })
	end
	local function toggleHub() setHubOpen(not isOpen) end

	ToggleBtn.Activated:Connect(toggleHub)
	local libraryKeyConnection = UserInputService.InputBegan:Connect(function(input, gameProcessedEvent)
		if gameProcessedEvent or not libraryKeyCode or Window._capturingKeybind then return end
		if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == libraryKeyCode then
			toggleHub()
		end
	end)

	local TopBar = create("Frame", {
		Name = "TopBar",
		BackgroundColor3 = Theme.Secondary,
		BackgroundTransparency = 0.05,
		Size = UDim2.new(1, 0, 0, 45),
		BorderSizePixel = 0,
		ZIndex = 5,
		Parent = BG,
	})
	stroke(TopBar, Theme.Stroke, STROKE_T)
	addShadow(TopBar, 10, 0.86)

	create("TextLabel", {
		Name = "Title", Text = cfg.Title or "GROSS HUB",
		FontFace = FONT_TITLE, TextColor3 = Theme.Text, TextSize = 16,
		TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
		BackgroundTransparency = 1, AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 16, 0.5, 0), Size = UDim2.new(0, 300, 0, 22),
		Parent = TopBar,
	})

	local function ctrlBtn(iconName, offsetX, hoverColor)
		local b = create("TextButton", {
			Text = "", AutoButtonColor = false, BackgroundColor3 = Theme.Element,
			BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, offsetX, 0.5, 0), Size = UDim2.fromOffset(26, 26),
			Parent = TopBar,
		})
		corner(b, 6)
		local ic = icon(iconName, 16, false, Theme.SubText)
		ic.AnchorPoint = Vector2.new(0.5, 0.5)
		ic.Position = UDim2.new(0.5, 0, 0.5, 0)
		ic.Parent = b
		b.MouseEnter:Connect(function()
			tween(b, TI, { BackgroundTransparency = 0 })
			tween(ic, TI, { TextColor3 = hoverColor or Theme.Text })
		end)
		b.MouseLeave:Connect(function()
			tween(b, TI, { BackgroundTransparency = 1 })
			tween(ic, TI, { TextColor3 = Theme.SubText })
		end)
		return b
	end

	local CloseBtn = ctrlBtn("x", -10, Color3.fromRGB(255, 90, 90))
	local MinBtn   = ctrlBtn("minus", -42, Theme.Text)
	local DcBtn    = ctrlBtn("discord", -74, Color3.fromRGB(88, 101, 242))

	local DC_LINK = cfg.DiscordInvite or "https://discord.gg/grosshub"
	local DC_CODE = cfg.DiscordCode or "grosshub"

	DcBtn.Activated:Connect(function()
		local copied = copyToClipboard(DC_LINK)
		local opened = openDiscordInvite(DC_CODE)
		local msg
		if opened and copied then msg = "Opening invite - link also copied"
		elseif opened then msg = "Opening invite in Discord"
		elseif copied then msg = "Invite link copied to clipboard"
		else msg = "Clipboard unavailable: " .. DC_LINK end
		Library:Notify({ Title = "Discord", Content = msg, Duration = 3 })
	end)

	local Body = create("Frame", {
		Name = "Body", BackgroundTransparency = 1,
		Position = UDim2.new(0, 0, 0, 45), Size = UDim2.new(1, 0, 1, -45),
		Parent = BG,
	})

	local TabList = create("ScrollingFrame", {
		Name = "TabList", BackgroundColor3 = Theme.Secondary, BackgroundTransparency = 0.2,
		BorderSizePixel = 0, Size = UDim2.new(0, 140, 1, 0),
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.Stroke, ScrollBarImageTransparency = 0.5,
		Parent = Body,
	}, {
		create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
		create("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
	})

	local Content = create("Frame", {
		Name = "Content", BackgroundTransparency = 1,
		Position = UDim2.new(0, 141, 0, 0), Size = UDim2.new(1, -141, 1, 0),
		Parent = Body,
	})

	create("Frame", {
		Name = "SideDivider", BackgroundColor3 = Theme.Stroke, BackgroundTransparency = STROKE_T,
		BorderSizePixel = 0, Position = UDim2.new(0, 140, 0, 0), Size = UDim2.new(0, 1, 1, 0),
		ZIndex = 2, Parent = Body,
	})

	makeDraggable(BG, TopBar)

	local function applyWindowSize(value, animate)
		local nextSize = normalizeWindowSize(value, windowSize)
		windowSize = Vector2.new(math.clamp(nextSize.X, 470, 2048), math.clamp(nextSize.Y, 380, 2048))
		local target = UDim2.fromOffset(windowSize.X, minimized and 45 or windowSize.Y)
		if animate then tween(BG, TI, { Size = target }) else BG.Size = target end
	end
	function Window:SetSize(value, animate)
		applyWindowSize(value, animate == true)
	end
	function Window:GetSize() return windowSize end

	local ResizeHandle = create("TextButton", {
		Name = "ResizeHandle", Text = "", AutoButtonColor = false,
		BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -2, 1, -2), Size = UDim2.fromOffset(22, 22),
		ZIndex = 6, Parent = BG,
	})
	local ResizeIcon = create("ImageLabel", {
		Name = "ResizeIcon", Image = "rbxassetid://10734898934", ImageTransparency = 0.1,
		BackgroundTransparency = 1, ImageColor3 = Theme.SubText, AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -1, 1, -1), Size = UDim2.fromOffset(16, 16),
		ZIndex = 7, Parent = ResizeHandle,
	})
	local resizing = false
	local resizeStart
	local resizeOrigin
	ResizeHandle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			resizing = true
			resizeStart = Vector2.new(input.Position.X, input.Position.Y)
			resizeOrigin = windowSize
		end
	end)
	ResizeHandle.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			resizing = false
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if not resizing then return end
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			local currentPosition = Vector2.new(input.Position.X, input.Position.Y)
			applyWindowSize(resizeOrigin + (currentPosition - resizeStart), false)
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			resizing = false
		end
	end)

	CloseBtn.Activated:Connect(function()
		if libraryKeyConnection then libraryKeyConnection:Disconnect() end
		tween(BG, TI, { GroupTransparency = 1, Size = UDim2.fromOffset(BG.AbsoluteSize.X, 0) })
		task.wait(0.18)
		ScreenGui:Destroy()
	end)

	MinBtn.Activated:Connect(function()
		minimized = not minimized
		Body.Visible = not minimized
		tween(BG, TI, { Size = UDim2.fromOffset(windowSize.X, minimized and 45 or windowSize.Y) })
	end)

	function Window:SetTheme(name)
		local selectedName = setTheme(name)
		if self._themeDropdown then self._themeDropdown:Set(selectedName) end
		if self._settingsBackground then self._settingsBackground:Set(Theme.Background) end
		return selectedName
	end
	function Window:GetTheme() return activeThemeName end
	function Window:SetBackgroundColor(color)
		setThemeColor("Background", color)
		if self._settingsBackground then self._settingsBackground:Set(Theme.Background) end
	end
	function Window:GetBackgroundColor() return Theme.Background end
	function Window:SetBackgroundImage(value, transparency)
		Theme.BackgroundImage = normalizeImageAsset(value)
		if transparency ~= nil then Theme.BackgroundImageTransparency = math.clamp(tonumber(transparency) or 1, 0, 1) end
		applyThemeBackgrounds()
	end
	function Window:GetBackgroundImage() return Theme.BackgroundImage end
	function Window:SetBackgroundImagesEnabled(value)
		Theme.BackgroundImageEnabled = value == true
		applyThemeBackgrounds()
	end
	function Window:GetBackgroundImagesEnabled() return Theme.BackgroundImageEnabled end
	function Window:SetLibraryKeybind(value)
		if self._libraryKeybind then
			self._libraryKeybind:SetKeybind(value)
		else
			libraryKeyCode = normalizeKeyCode(value)
		end
	end
	function Window:GetLibraryKeybind() return libraryKeyCode end

	function Window:CreateTab(tcfg)
		tcfg = tcfg or {}
		local tabName = tcfg.Name or "Tab"
		local tabIcon = tcfg.Icon or "folder"
		local tabImage = normalizeImageAsset(tcfg.Image or tcfg.Decal or tcfg.ImageId)

		local Tab = { SubTabs = {}, _currentSub = nil }

		local pageWrap = create("Frame", {
			Name = tabName .. "Page", BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, 0), Visible = false, Parent = Content,
		})

		local subNav = create("ScrollingFrame", {
			Name = "SubNav", BackgroundColor3 = Theme.Secondary, BackgroundTransparency = 0.5,
			BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 32),
			CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.X,
			ScrollBarThickness = 0, Visible = false, Parent = pageWrap,
		}, {
			create("UIListLayout", { Padding = UDim.new(0, 0), FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder }),
		})
		stroke(subNav, Theme.Stroke, STROKE_T, 1)

		local mainScroll = create("ScrollingFrame", {
			Name = "MainScroll", BackgroundTransparency = 1,
			Position = UDim2.new(0, 0, 0, 0), Size = UDim2.new(1, 0, 1, 0),
			CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.Stroke,
			ScrollBarImageTransparency = 0.5, Parent = pageWrap,
		}, {
			create("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
			create("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }),
		})

		local btn = create("TextButton", {
			Name = tabName .. "Btn", Text = "", AutoButtonColor = false,
			BackgroundColor3 = Theme.Element, BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 34), Parent = TabList,
		})
		corner(btn, 6)
		local ic = icon(tabIcon, 16, false, Theme.SubText)
		ic.AnchorPoint = Vector2.new(0, 0.5)
		ic.Position = UDim2.new(0, 8, 0.5, 0)
		ic.Parent = btn
		local tabImageLabel
		if tabImage then
			tabImageLabel = create("ImageLabel", {
				Name = "TabImage", Image = tabImage, BackgroundTransparency = 1,
				ImageColor3 = Theme.SubText, AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 8, 0.5, 0), Size = UDim2.fromOffset(18, 18),
				ZIndex = 2, Parent = btn,
			})
			ic.Visible = false
		end
		local nameOffset = tabImage and 34 or 32
		local nameLbl = create("TextLabel", {
			BackgroundTransparency = 1, Text = tabName, FontFace = FONT_MAIN,
			TextColor3 = Theme.SubText, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
			AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, nameOffset, 0.5, 0),
			Size = UDim2.new(1, -nameOffset - 8, 1, 0), Parent = btn,
		})

		local function select()
			if Window._current == Tab then return end
			if Window._current then
				local cur = Window._current
				cur._wrap.Visible = false
				tween(cur._btn, TI, { BackgroundTransparency = 1 })
					tween(cur._icon, TI, { TextColor3 = Theme.SubText })
					if cur._image then tween(cur._image, TI, { ImageColor3 = Theme.SubText }) end
					tween(cur._name, TI, { TextColor3 = Theme.SubText })
			end
			Window._current = Tab
			pageWrap.Visible = true
			tween(btn, TI, { BackgroundTransparency = 0.6 })
			tween(ic, TI, { TextColor3 = Theme.Accent })
			if tabImageLabel then tween(tabImageLabel, TI, { ImageColor3 = Theme.Accent }) end
			tween(nameLbl, TI, { TextColor3 = Theme.Text })
		end

		btn.MouseEnter:Connect(function() if not pageWrap.Visible then tween(btn, TI, { BackgroundTransparency = 0.6 }) end end)
		btn.MouseLeave:Connect(function() if not pageWrap.Visible then tween(btn, TI, { BackgroundTransparency = 1 }) end end)
		btn.Activated:Connect(select)

			Tab._btn, Tab._icon, Tab._image, Tab._name, Tab._wrap = btn, ic, tabImageLabel, nameLbl, pageWrap
		table.insert(Window.Tabs, Tab)
		if #Window.Tabs == 1 then select() end

		attachElements(Tab, mainScroll)

		function Tab:CreateSubTab(stcfg)
			stcfg = stcfg or {}
			local subName = stcfg.Name or "SubTab"
			subNav.Visible = true
			mainScroll.Position = UDim2.new(0, 0, 0, 32)
			mainScroll.Size = UDim2.new(1, 0, 1, -32)

			local SubTab = {}
			local subPage = create("ScrollingFrame", {
				Name = subName .. "Page", BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 1, 0), CanvasSize = UDim2.new(),
				AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 3,
				ScrollBarImageColor3 = Theme.Stroke, ScrollBarImageTransparency = 0.5,
				Visible = false, Parent = pageWrap,
				Position = UDim2.new(0, 0, 0, 32), Size = UDim2.new(1, 0, 1, -32),
			}, {
				create("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
				create("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }),
			})

			local subBtn = create("TextButton", {
				Name = subName .. "Btn", Text = subName, FontFace = FONT_MAIN,
				TextColor3 = Theme.SubText, TextSize = 13, AutoButtonColor = false,
				BackgroundColor3 = Theme.Accent, BackgroundTransparency = 1,
				Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X,
				Parent = subNav,
			}, {
				create("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }),
			})
			local underline = create("Frame", {
				BackgroundColor3 = Theme.Accent, BorderSizePixel = 0,
				Position = UDim2.new(0, 0, 1, -2), Size = UDim2.new(1, 0, 0, 2),
				Visible = false, Parent = subBtn,
			})

			local function subSelect()
				if Tab._currentSub == SubTab then return end
				if Tab._currentSub then
					local cur = Tab._currentSub
					cur._page.Visible = false
					cur._line.Visible = false
					tween(cur._btn, TI, { TextColor3 = Theme.SubText })
				end
				
				mainScroll.Visible = false
				Tab._currentSub = SubTab
				subPage.Visible = true
				underline.Visible = true
				tween(subBtn, TI, { TextColor3 = Theme.Text })
			end

			subBtn.Activated:Connect(subSelect)
			SubTab._btn, SubTab._page, SubTab._line = subBtn, subPage, underline
			table.insert(Tab.SubTabs, SubTab)
			if #Tab.SubTabs == 1 then subSelect() end

			attachElements(SubTab, subPage)
			return SubTab
		end

		return Tab
	end

	local SettingsTab = Window:CreateTab({ Name = "Settings", Icon = "gear" })
	SettingsTab:CreateLabel("Configure o visual, o tamanho e o atalho global da biblioteca.")
	Window._themeDropdown = SettingsTab:CreateDropdown({
		Name = "Theme",
		Options = {
			"Default", "Purple", "Red", "Green", "NeonBlue", "EmeraldDark", "Sunset",
			"SlateStatic", "SlateAnimated", "Crimson", "AMOLED", "Amoled", "Ash Gray",
			"Blood Red", "Charcoal", "Deep Ocean", "Galaxy Purple", "Midnight Blue",
			"Neon Cyber", "Neon Purple", "Pearl White", "RGB", "Rgb", "Royal Blue",
			"Cyanic", "Amber Glow", "Deep Violet", "Orange", "Midnight", "Cosmic Violet",
			"Cotton Candy", "Arctic Frost",
		},
		Default = activeThemeName,
		Callback = function(name) Window:SetTheme(name) end,
	})
	local backgroundPicker = SettingsTab:CreateColorPicker({
		Name = "Background",
		Default = Theme.Background,
		Callback = function(color) setThemeColor("Background", color) end,
	})
	Window._settingsBackground = backgroundPicker
	SettingsTab:CreateToggle({
		Name = "Theme Background Image",
		Default = Theme.BackgroundImageEnabled,
		Callback = function(value) Window:SetBackgroundImagesEnabled(value) end,
	})
	SettingsTab:CreateSlider({
		Name = "Window Width", Min = 470, Max = 2048, Default = windowSize.X, Increment = 1,
		Callback = function(value) Window:SetSize(Vector2.new(value, windowSize.Y), true) end,
	})
	SettingsTab:CreateSlider({
		Name = "Window Height", Min = 380, Max = 2048, Default = windowSize.Y, Increment = 1,
		Callback = function(value) Window:SetSize(Vector2.new(windowSize.X, value), true) end,
	})
	Window._libraryKeybind = SettingsTab:CreateKeybind({
		Name = "Library Keybind",
		Keybind = libraryKeyCode,
		KeybindCallback = function(key) libraryKeyCode = key end,
		OnCaptureChanged = function(value) Window._capturingKeybind = value end,
	})
	Window._settingsTab = SettingsTab

	Window.Instance = BG
	return Window
end

return Library
