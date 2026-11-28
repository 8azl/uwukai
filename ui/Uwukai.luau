local Assets = {
	Wordmark = "https://raw.githubusercontent.com/8azl/uwukai/main/assets/uwukai_wordmark_white.png",
	WordmarkDark = "https://raw.githubusercontent.com/8azl/uwukai/main/assets/uwukai_wordmark_dark.png",
	Icon = "https://raw.githubusercontent.com/8azl/uwukai/main/assets/uwukai_icon_white.png",
	IconSolid = "https://raw.githubusercontent.com/8azl/uwukai/main/assets/uwukai_icon_solid.png",
}

local WORDMARK_RATIO = 929 / 257

local Env = (getgenv and getgenv()) or _G
if type(Env.uwukai) == "table" and type(Env.uwukai.Unload) == "function" then
	pcall(Env.uwukai.Unload, Env.uwukai)
end

local cloneref = cloneref or function(object)
	return object
end

local Players = cloneref(game:GetService("Players"))
local UserInputService = cloneref(game:GetService("UserInputService"))
local TweenService = cloneref(game:GetService("TweenService"))
local HttpService = cloneref(game:GetService("HttpService"))
local GuiService = cloneref(game:GetService("GuiService"))

local LocalPlayer = Players.LocalPlayer

local IconIds = {
	["axe"] = 132405197863294,
	["bell"] = 97392696311902,
	["bone"] = 111242153474115,
	["bot"] = 80451686744860,
	["box"] = 101768155599700,
	["bug"] = 83626408925438,
	["car"] = 121065933462582,
	["cat"] = 124252153404931,
	["check"] = 93898873302694,
	["chevron-down"] = 134243273101015,
	["chevron-left"] = 73780377692148,
	["chevron-right"] = 92473583511724,
	["chevron-up"] = 122444883127455,
	["chevrons-up-down"] = 131833120209646,
	["circle-alert"] = 83898160590116,
	["circle-check"] = 85262178816537,
	["clock"] = 121808839832144,
	["coins"] = 116510979641930,
	["copy"] = 78979572434545,
	["crosshair"] = 134242818164054,
	["crown"] = 127843403295538,
	["dog"] = 71920105558570,
	["dollar-sign"] = 127320961224019,
	["download"] = 134814648082393,
	["egg"] = 117851493400222,
	["eye"] = 100033680381365,
	["eye-off"] = 135928786788378,
	["fish"] = 124360663785796,
	["flame"] = 98218034436456,
	["folder"] = 80846616596607,
	["footprints"] = 139192589041315,
	["gamepad-2"] = 92483947987410,
	["gauge"] = 110273524101447,
	["gem"] = 112904952151156,
	["ghost"] = 113822048130017,
	["gift"] = 109855212076373,
	["globe"] = 114238209622913,
	["grip-vertical"] = 137183678565296,
	["hammer"] = 83545120140895,
	["heart"] = 116559368303288,
	["house"] = 98755624629571,
	["info"] = 124560466474914,
	["keyboard"] = 121474456068237,
	["layers"] = 81973586053257,
	["layout-grid"] = 81344910161871,
	["list-checks"] = 99809353635593,
	["lock"] = 134724289526879,
	["log-out"] = 84895399304975,
	["magnet"] = 135162361226972,
	["map"] = 95107167260947,
	["map-pin"] = 84279202219901,
	["menu"] = 77021539815611,
	["message-square"] = 83881670383280,
	["minus"] = 118026365011536,
	["moon"] = 83380517901735,
	["mouse-pointer"] = 72322454962935,
	["move"] = 116138709011735,
	["package"] = 97261141732706,
	["paintbrush"] = 125572663700289,
	["palette"] = 86350350950064,
	["panel-left"] = 97419752870313,
	["paw-print"] = 112218825427601,
	["person-standing"] = 125020872044147,
	["pickaxe"] = 105888023317688,
	["pin"] = 120978111007514,
	["plus"] = 111774323017047,
	["power"] = 96479131758775,
	["refresh-cw"] = 138133190015277,
	["rocket"] = 87412317685854,
	["rotate-ccw"] = 110116685948665,
	["save"] = 126116963775616,
	["scan-eye"] = 99244790601968,
	["search"] = 121018724060431,
	["settings"] = 80758916183665,
	["settings-2"] = 135684703553372,
	["shield"] = 110987169760162,
	["shield-check"] = 87354736164608,
	["shopping-cart"] = 128420521375441,
	["skull"] = 137726256442333,
	["sliders-horizontal"] = 85538382643347,
	["sparkles"] = 138635884129147,
	["sprout"] = 100091687832508,
	["star"] = 136141469398409,
	["sun"] = 110150589884127,
	["sword"] = 124448418211665,
	["swords"] = 81872698913435,
	["target"] = 87563802520297,
	["terminal"] = 106783148545356,
	["trash-2"] = 109843431391323,
	["tree-pine"] = 124662547202594,
	["triangle-alert"] = 125920361880643,
	["trophy"] = 131545003268773,
	["upload"] = 138212042425501,
	["user"] = 81589895647169,
	["users"] = 115398113982385,
	["wand-sparkles"] = 82546429942392,
	["wrench"] = 112148279212860,
	["x"] = 110786993356448,
	["zap"] = 130551565616516,
}

local IconAliases = {
	home = "house",
	["alert-circle"] = "circle-alert",
	["alert-triangle"] = "triangle-alert",
	["check-circle"] = "circle-check",
	sliders = "sliders-horizontal",
	gear = "settings",
	close = "x",
	trash = "trash-2",
	refresh = "refresh-cw",
	paw = "paw-print",
}

local function resolveIcon(icon)
	if icon == nil or icon == false or icon == "" then
		return nil
	end
	if type(icon) == "number" then
		return "rbxassetid://" .. tostring(icon)
	end
	if type(icon) ~= "string" then
		return nil
	end
	if icon:match("^rbxassetid://%d+$") or icon:match("^rbxasset://") or icon:match("^rbxthumb://") then
		return icon
	end
	if icon:match("^%d+$") then
		return "rbxassetid://" .. icon
	end
	local name = string.lower(icon)
	name = IconAliases[name] or name
	local id = IconIds[name]
	if id then
		return "rbxassetid://" .. tostring(id)
	end
	return nil
end

local function rgb(r, g, b)
	return Color3.fromRGB(r, g, b)
end

local Themes = {
	Dark = {
		IsDark = true,
		Background = rgb(14, 14, 16),
		Sidebar = rgb(10, 10, 12),
		Surface = rgb(21, 21, 24),
		Element = rgb(30, 30, 34),
		ElementHover = rgb(39, 39, 44),
		Track = rgb(48, 48, 54),
		Knob = rgb(176, 176, 184),
		Stroke = rgb(37, 37, 42),
		Divider = rgb(30, 30, 34),
		Text = rgb(244, 244, 245),
		SubText = rgb(161, 161, 170),
		Muted = rgb(108, 108, 116),
		Primary = rgb(244, 244, 245),
		OnPrimary = rgb(14, 14, 16),
		Accent = rgb(154, 160, 255),
		Shadow = rgb(0, 0, 0),
	},
	Light = {
		IsDark = false,
		Background = rgb(250, 250, 251),
		Sidebar = rgb(243, 243, 245),
		Surface = rgb(255, 255, 255),
		Element = rgb(242, 242, 244),
		ElementHover = rgb(232, 232, 236),
		Track = rgb(220, 220, 225),
		Knob = rgb(255, 255, 255),
		Stroke = rgb(228, 228, 232),
		Divider = rgb(238, 238, 241),
		Text = rgb(10, 10, 12),
		SubText = rgb(82, 82, 91),
		Muted = rgb(150, 150, 160),
		Primary = rgb(10, 10, 12),
		OnPrimary = rgb(255, 255, 255),
		Accent = rgb(91, 91, 214),
		Shadow = rgb(0, 0, 0),
	},
	Midnight = {
		IsDark = true,
		Background = rgb(11, 13, 20),
		Sidebar = rgb(8, 10, 16),
		Surface = rgb(17, 20, 30),
		Element = rgb(26, 30, 43),
		ElementHover = rgb(34, 39, 55),
		Track = rgb(42, 48, 66),
		Knob = rgb(160, 170, 196),
		Stroke = rgb(32, 37, 52),
		Divider = rgb(25, 29, 42),
		Text = rgb(236, 240, 250),
		SubText = rgb(150, 160, 185),
		Muted = rgb(98, 108, 132),
		Primary = rgb(120, 160, 255),
		OnPrimary = rgb(8, 10, 16),
		Accent = rgb(120, 160, 255),
		Shadow = rgb(0, 0, 0),
	},
	Graphite = {
		IsDark = true,
		Background = rgb(28, 28, 30),
		Sidebar = rgb(22, 22, 24),
		Surface = rgb(36, 36, 38),
		Element = rgb(46, 46, 49),
		ElementHover = rgb(56, 56, 60),
		Track = rgb(66, 66, 70),
		Knob = rgb(196, 196, 202),
		Stroke = rgb(52, 52, 56),
		Divider = rgb(44, 44, 47),
		Text = rgb(242, 242, 244),
		SubText = rgb(170, 170, 176),
		Muted = rgb(120, 120, 128),
		Primary = rgb(242, 242, 244),
		OnPrimary = rgb(28, 28, 30),
		Accent = rgb(110, 231, 183),
		Shadow = rgb(0, 0, 0),
	},
}

local ThemeOrder = { "Dark", "Light", "Midnight", "Graphite" }

local FONT_FAMILY = "rbxasset://fonts/families/BuilderSans.json"
local Fonts = {
	Regular = Font.new(FONT_FAMILY, Enum.FontWeight.Regular, Enum.FontStyle.Normal),
	Medium = Font.new(FONT_FAMILY, Enum.FontWeight.Medium, Enum.FontStyle.Normal),
	SemiBold = Font.new(FONT_FAMILY, Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
	Bold = Font.new(FONT_FAMILY, Enum.FontWeight.Bold, Enum.FontStyle.Normal),
}

local IsTouch = UserInputService.TouchEnabled and not UserInputService.MouseEnabled

local Metrics = {
	Row = IsTouch and 44 or 38,
	Field = IsTouch and 38 or 32,
	Nav = IsTouch and 42 or 36,
	SidebarWide = 208,
	SidebarCompact = 64,
	TopBar = 56,
	Gap = 16,
	Inset = 16,
	WindowRadius = 16,
	CardRadius = 12,
	ControlRadius = 8,
	SwitchWidth = IsTouch and 44 or 36,
	SwitchHeight = IsTouch and 26 or 20,
	Knob = IsTouch and 20 or 14,
	TrackHeight = IsTouch and 6 or 4,
	Option = IsTouch and 40 or 32,
}

local Library = {
	Version = "1.0.0",
	Folder = "uwukai",
	Assets = Assets,
	Flags = {},
	Options = {},
	Windows = {},
	Themes = Themes,
	ThemeName = "Dark",
	Theme = Themes.Dark,
	MenuKey = Enum.KeyCode.RightControl,
	UserScale = 1,
	Scale = 1,
	IsTouch = IsTouch,
	NotificationsEnabled = true,
	KeybindListEnabled = true,
	Unloaded = false,
	_connections = {},
	_threads = {},
	_themed = setmetatable({}, { __mode = "k" }),
	_themeListeners = {},
	_binds = {},
	_search = {},
	_onUnload = {},
	_brand = {},
	_brandListeners = {},
	_drag = nil,
	_popup = nil,
	_loading = false,
}
Library.__index = Library

local Util = {}

function Util.safeCall(fn, ...)
	if type(fn) ~= "function" then
		return
	end
	local args = table.pack(...)
	task.spawn(function()
		local ok, err = pcall(fn, table.unpack(args, 1, args.n))
		if not ok then
			warn("[uwukai] callback error: " .. tostring(err))
		end
	end)
end

function Util.connect(signal, fn)
	local connection = signal:Connect(fn)
	table.insert(Library._connections, connection)
	return connection
end

function Util.spawn(fn, ...)
	local thread = task.spawn(fn, ...)
	table.insert(Library._threads, thread)
	return thread
end

function Util.lowerKeys(source)
	local result = {}
	if type(source) == "table" then
		for key, value in source do
			if type(key) == "string" then
				result[string.lower(key)] = value
			else
				result[key] = value
			end
		end
	end
	return result
end

function Util.isArray(value)
	if type(value) ~= "table" then
		return false
	end
	local count = 0
	for _ in value do
		count += 1
	end
	return count == #value
end

function Util.round(value, step)
	step = step or 1
	if step <= 0 then
		return value
	end
	local rounded = math.floor(value / step + 0.5) * step
	local decimals = Util.decimals(step)
	if decimals > 0 then
		local factor = 10 ^ decimals
		rounded = math.floor(rounded * factor + 0.5) / factor
	end
	return rounded
end

function Util.decimals(step)
	local text = tostring(step)
	local dot = string.find(text, ".", 1, true)
	if not dot then
		return 0
	end
	return #text - dot
end

function Util.formatNumber(value, step)
	local decimals = Util.decimals(step or 1)
	if decimals == 0 then
		return tostring(math.floor(value + 0.5))
	end
	return string.format("%." .. decimals .. "f", value)
end

function Util.tween(instance, properties, duration, style, direction)
	local info = TweenInfo.new(duration or 0.18, style or Enum.EasingStyle.Quint, direction or Enum.EasingDirection.Out)
	local tween = TweenService:Create(instance, info, properties)
	tween:Play()
	return tween
end

local TEXT_CLASSES = { TextLabel = true, TextButton = true, TextBox = true }
local BUTTON_CLASSES = { TextButton = true, ImageButton = true }

function Util.bindTheme(instance, map)
	local bound = Library._themed[instance]
	if not bound then
		bound = {}
		Library._themed[instance] = bound
	end
	for property, key in map do
		bound[property] = key
		instance[property] = Library.Theme[key]
	end
end

function Util.setThemed(instance, property, key, animate)
	local bound = Library._themed[instance]
	if not bound then
		bound = {}
		Library._themed[instance] = bound
	end
	bound[property] = key
	if animate then
		Util.tween(instance, { [property] = Library.Theme[key] }, 0.16)
	else
		instance[property] = Library.Theme[key]
	end
end

function Util.create(className, properties, theme)
	local instance = Instance.new(className)
	properties = properties or {}
	if instance:IsA("GuiObject") then
		instance.BorderSizePixel = 0
	end
	if TEXT_CLASSES[className] then
		instance.FontFace = Fonts.Regular
		instance.TextSize = 14
		instance.RichText = false
		if className ~= "TextBox" then
			instance.Text = ""
		end
	end
	if BUTTON_CLASSES[className] then
		instance.AutoButtonColor = false
	end
	local parent = properties.Parent
	local children = properties.Children
	for property, value in properties do
		if property ~= "Parent" and property ~= "Children" then
			instance[property] = value
		end
	end
	if theme then
		Util.bindTheme(instance, theme)
	end
	if children then
		for _, child in children do
			child.Parent = instance
		end
	end
	if parent then
		instance.Parent = parent
	end
	return instance
end

function Util.corner(parent, radius)
	return Util.create("UICorner", { CornerRadius = UDim.new(0, radius or Metrics.ControlRadius), Parent = parent })
end

function Util.pill(parent)
	return Util.create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = parent })
end

function Util.stroke(parent, key, thickness)
	return Util.create("UIStroke", {
		Thickness = thickness or 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = parent,
	}, { Color = key or "Stroke" })
end

function Util.padding(parent, top, right, bottom, left)
	return Util.create("UIPadding", {
		PaddingTop = UDim.new(0, top or 0),
		PaddingRight = UDim.new(0, right or top or 0),
		PaddingBottom = UDim.new(0, bottom or top or 0),
		PaddingLeft = UDim.new(0, left or right or top or 0),
		Parent = parent,
	})
end

function Util.list(parent, spacing, direction, horizontalAlign, verticalAlign)
	return Util.create("UIListLayout", {
		Padding = UDim.new(0, spacing or 0),
		FillDirection = direction or Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = horizontalAlign or Enum.HorizontalAlignment.Left,
		VerticalAlignment = verticalAlign or Enum.VerticalAlignment.Top,
		Parent = parent,
	})
end

function Util.label(properties, theme)
	properties.BackgroundTransparency = 1
	properties.TextXAlignment = properties.TextXAlignment or Enum.TextXAlignment.Left
	properties.TextYAlignment = properties.TextYAlignment or Enum.TextYAlignment.Center
	return Util.create("TextLabel", properties, theme or { TextColor3 = "Text" })
end

function Util.icon(name, properties, colorKey)
	properties = properties or {}
	properties.BackgroundTransparency = 1
	properties.Image = resolveIcon(name) or ""
	properties.ScaleType = Enum.ScaleType.Fit
	return Util.create("ImageLabel", properties, { ImageColor3 = colorKey or "SubText" })
end

function Util.button(properties, theme)
	properties.Text = properties.Text or ""
	return Util.create("TextButton", properties, theme)
end

function Util.isPress(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

function Util.inputPosition(input)
	local inset = GuiService:GetGuiInset()
	return Vector2.new(input.Position.X, input.Position.Y + inset.Y)
end

function Util.drag(gui, onBegin, onMove, onEnd)
	Util.connect(gui.InputBegan, function(input)
		if not Util.isPress(input) then
			return
		end
		local previous = Library._drag
		if previous then
			Library._drag = nil
			if previous.End then
				previous.End()
			end
		end
		Library._drag = { Input = input, Move = onMove, End = onEnd }
		if onBegin then
			onBegin(Util.inputPosition(input), input)
		end
	end)
end

function Util.hover(button, target, property, normalKey, hoverKey)
	if IsTouch then
		return
	end
	Util.connect(button.MouseEnter, function()
		Util.setThemed(target, property, hoverKey, true)
	end)
	Util.connect(button.MouseLeave, function()
		Util.setThemed(target, property, normalKey, true)
	end)
end

function Util.textFocused()
	return UserInputService:GetFocusedTextBox() ~= nil
end

local KeyNames = {
	LeftShift = "LShift",
	RightShift = "RShift",
	LeftControl = "LCtrl",
	RightControl = "RCtrl",
	LeftAlt = "LAlt",
	RightAlt = "RAlt",
	MouseButton2 = "MB2",
	MouseButton3 = "MB3",
	Return = "Enter",
	Backspace = "Back",
	CapsLock = "Caps",
	Space = "Space",
	One = "1",
	Two = "2",
	Three = "3",
	Four = "4",
	Five = "5",
	Six = "6",
	Seven = "7",
	Eight = "8",
	Nine = "9",
	Zero = "0",
}

function Util.keyName(key)
	if key == nil then
		return "None"
	end
	return KeyNames[key.Name] or key.Name
end

function Util.keyType(key)
	if key == nil then
		return "None"
	end
	if key.EnumType == Enum.KeyCode then
		return "KeyCode"
	end
	return "UserInputType"
end

function Util.keyFromData(data)
	if type(data) ~= "table" or type(data.key) ~= "string" or data.key == "None" then
		return nil
	end
	local enumName = data.type == "UserInputType" and "UserInputType" or "KeyCode"
	local ok, result = pcall(function()
		return Enum[enumName][data.key]
	end)
	if ok then
		return result
	end
	return nil
end

function Util.inputMatches(input, key)
	if key == nil then
		return false
	end
	if key.EnumType == Enum.KeyCode then
		return input.KeyCode == key
	end
	return input.UserInputType == key
end

function Util.ensureFolders()
	if not (isfolder and makefolder) then
		return false
	end
	for _, path in { Library.Folder, Library.Folder .. "/configs", Library.Folder .. "/assets" } do
		pcall(function()
			if not isfolder(path) then
				makefolder(path)
			end
		end)
	end
	return true
end

function Util.guiParent()
	local ok, hidden = pcall(function()
		return gethui and gethui()
	end)
	if ok and hidden then
		return hidden
	end
	local coreOk, core = pcall(function()
		local service = cloneref(game:GetService("CoreGui"))
		local probe = Instance.new("Folder")
		probe.Parent = service
		probe:Destroy()
		return service
	end)
	if coreOk and core then
		return core
	end
	return LocalPlayer:WaitForChild("PlayerGui")
end

function Util.randomName()
	local ok, guid = pcall(function()
		return HttpService:GenerateGUID(false)
	end)
	return ok and string.gsub(guid, "-", "") or tostring(math.random(1e8, 9e8))
end
local Brand = {}

function Brand.load(key)
	local cached = Library._brand[key]
	if cached ~= nil then
		return cached or nil
	end
	local url = Library.Assets[key]
	local result = false
	if type(url) == "string" and string.match(url, "^https?://") and writefile and getcustomasset then
		local ok, data = pcall(function()
			return game:HttpGet(url)
		end)
		if ok and type(data) == "string" and string.sub(data, 2, 4) == "PNG" then
			Util.ensureFolders()
			local path = Library.Folder .. "/assets/" .. key .. ".png"
			if pcall(writefile, path, data) then
				local assetOk, asset = pcall(getcustomasset, path)
				if assetOk and type(asset) == "string" and asset ~= "" then
					result = asset
				end
			end
		end
	end
	Library._brand[key] = result
	return result or nil
end

function Brand.loadAll()
	if Library._brandLoading then
		return
	end
	Library._brandLoading = true
	Util.spawn(function()
		for _, key in { "Wordmark", "Icon", "IconSolid", "WordmarkDark" } do
			Brand.load(key)
			for _, listener in Library._brandListeners do
				pcall(listener, key)
			end
		end
	end)
end

function Brand.get(key)
	local value = Library._brand[key]
	return value or nil
end

function Brand.wordmark()
	if Library.Theme.IsDark then
		return Brand.get("Wordmark"), "Wordmark"
	end
	local dark = Brand.get("WordmarkDark")
	if dark then
		return dark, "WordmarkDark"
	end
	return Brand.get("Wordmark"), "WordmarkTinted"
end

function Library:SetTheme(name)
	local theme = Themes[name]
	if not theme then
		return false
	end
	self.ThemeName = name
	self.Theme = theme
	for instance, map in self._themed do
		for property, key in map do
			pcall(function()
				instance[property] = theme[key]
			end)
		end
	end
	for _, listener in self._themeListeners do
		pcall(listener, theme)
	end
	return true
end

function Library:AddTheme(name, colors)
	local theme = table.clone(Themes.Dark)
	for key, value in colors or {} do
		theme[key] = value
	end
	Themes[name] = theme
	if not table.find(ThemeOrder, name) then
		table.insert(ThemeOrder, name)
	end
	for _, window in self.Windows do
		if window._themeDropdown then
			window._themeDropdown:Refresh(ThemeOrder)
		end
	end
	return theme
end

function Library:GetThemes()
	return table.clone(ThemeOrder)
end

function Library:_viewport()
	local size = self._gui and self._gui.AbsoluteSize
	if not size or size.X < 2 then
		local camera = workspace.CurrentCamera
		size = camera and camera.ViewportSize or Vector2.new(1280, 720)
	end
	return size
end

function Library:RootSize()
	return self._root.Size.X.Offset, self._root.Size.Y.Offset
end

function Library:ToLocal(absolute)
	return (absolute - self._root.AbsolutePosition) / self.Scale
end

function Library:_layout()
	if not self._root then
		return
	end
	local viewport = self:_viewport()
	local base
	if IsTouch then
		base = math.clamp(math.min(viewport.X * 0.96 / 760, viewport.Y * 0.92 / 480), 0.6, 1)
	else
		base = math.clamp(math.min(viewport.X / 900, viewport.Y / 560), 0.65, 1)
	end
	local scale = math.clamp(base * self.UserScale, 0.45, 1.6)
	self.Scale = scale
	self._uiScale.Scale = scale
	self._root.Size = UDim2.fromOffset(math.floor(viewport.X / scale), math.floor(viewport.Y / scale))
	self:_closePopup()
	for _, window in self.Windows do
		window:_relayout()
	end
end

function Library:SetScale(value)
	self.UserScale = math.clamp(tonumber(value) or 1, 0.5, 1.5)
	self:_layout()
end

function Library:_ensureGui()
	if self._gui then
		return
	end
	local gui = Util.create("ScreenGui", {
		Name = Util.randomName(),
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 10000,
	})
	local root = Util.create("Frame", {
		Name = "Root",
		BackgroundTransparency = 1,
		Size = UDim2.fromOffset(1280, 720),
		Parent = gui,
	})
	self._uiScale = Util.create("UIScale", { Parent = root })
	self._overlay = Util.create("Frame", {
		Name = "Overlay",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 100,
		Parent = root,
	})
	local holder = Util.create("Frame", {
		Name = "Notifications",
		BackgroundTransparency = 1,
		ZIndex = 90,
		Parent = root,
	})
	if IsTouch then
		holder.AnchorPoint = Vector2.new(0.5, 0)
		holder.Position = UDim2.new(0.5, 0, 0, 16)
		holder.Size = UDim2.new(0, 320, 1, -32)
		Util.list(holder, 8, nil, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Top)
	else
		holder.AnchorPoint = Vector2.new(1, 1)
		holder.Position = UDim2.new(1, -16, 1, -16)
		holder.Size = UDim2.new(0, 304, 1, -32)
		Util.list(holder, 8, nil, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Bottom)
	end
	self._gui = gui
	self._root = root
	self._notifications = holder
	self._notifyCount = 0
	self:_buildTooltip()
	self:_buildKeybindList()
	self:_installInput()
	gui.Parent = Util.guiParent()
	Util.connect(gui:GetPropertyChangedSignal("AbsoluteSize"), function()
		self:_layout()
	end)
	local camera = workspace.CurrentCamera
	if camera then
		Util.connect(camera:GetPropertyChangedSignal("ViewportSize"), function()
			self:_layout()
		end)
	end
	self:_layout()
	Brand.loadAll()
end

function Library:_installInput()
	Util.connect(UserInputService.InputChanged, function(input)
		local drag = self._drag
		if not drag then
			return
		end
		local source = drag.Input.UserInputType
		local matches = (
			source == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement
		) or (source == Enum.UserInputType.Touch and input == drag.Input)
		if matches and drag.Move then
			drag.Move(Util.inputPosition(input), input)
		end
	end)
	Util.connect(UserInputService.InputEnded, function(input)
		local drag = self._drag
		if drag then
			local source = drag.Input.UserInputType
			if
				input == drag.Input
				or (
					source == Enum.UserInputType.MouseButton1
					and input.UserInputType == Enum.UserInputType.MouseButton1
				)
			then
				self._drag = nil
				if drag.End then
					drag.End()
				end
			end
		end
		for _, bind in table.clone(self._binds) do
			if bind.Active and bind.Key and Util.inputMatches(input, bind.Key) then
				bind.Active = false
				bind:Release()
			end
		end
	end)
	Util.connect(UserInputService.InputBegan, function(input, processed)
		if self._listening or self.Unloaded then
			return
		end
		if input.KeyCode == Enum.KeyCode.Escape and self._popup then
			self:_closePopup()
			return
		end
		if processed or Util.textFocused() then
			return
		end
		if self.MenuKey and Util.inputMatches(input, self.MenuKey) then
			for _, window in self.Windows do
				window:Toggle()
			end
			return
		end
		for _, bind in table.clone(self._binds) do
			if bind.Key and Util.inputMatches(input, bind.Key) then
				bind.Active = true
				bind:Press()
			end
		end
	end)
end

function Library:_captureKey(done)
	if self._captureConnection then
		self._captureConnection:Disconnect()
		self._captureConnection = nil
	end
	self._listening = true
	local connection
	local function finish(changed, key)
		if connection then
			connection:Disconnect()
		end
		self._captureConnection = nil
		task.defer(function()
			self._listening = false
		end)
		done(changed, key)
	end
	connection = UserInputService.InputBegan:Connect(function(input)
		local inputType = input.UserInputType
		if inputType == Enum.UserInputType.Keyboard then
			if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
				finish(true, nil)
			else
				finish(true, input.KeyCode)
			end
		elseif inputType == Enum.UserInputType.MouseButton2 or inputType == Enum.UserInputType.MouseButton3 then
			finish(true, inputType)
		elseif inputType == Enum.UserInputType.MouseButton1 or inputType == Enum.UserInputType.Touch then
			finish(false)
		end
	end)
	self._captureConnection = connection
	table.insert(self._connections, connection)
end

function Library:_openPopup(anchor, width, build)
	self:_closePopup()
	self:_hideTooltip()
	local shield = Util.button({
		Name = "PopupShield",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ZIndex = 1,
		Parent = self._overlay,
	})
	local panel = Util.create("Frame", {
		Name = "Popup",
		Active = true,
		Size = UDim2.fromOffset(width, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		ZIndex = 2,
		Parent = self._overlay,
	}, { BackgroundColor3 = "Surface" })
	Util.corner(panel, Metrics.CardRadius)
	Util.stroke(panel, "Stroke")
	local popScale = Util.create("UIScale", { Scale = 0.96, Parent = panel })
	local popup = { Shield = shield, Panel = panel, Anchor = anchor }
	self._popup = popup
	build(panel, popup)
	shield.Activated:Connect(function()
		self:_closePopup()
	end)
	panel:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		if self._popup == popup then
			self:_placePopup(popup)
		end
	end)
	self:_placePopup(popup)
	task.defer(function()
		if self._popup == popup then
			self:_placePopup(popup)
		end
	end)
	Util.tween(popScale, { Scale = 1 }, 0.16)
	return popup
end

function Library:_placePopup(popup)
	local panel, anchor = popup.Panel, popup.Anchor
	if not anchor or not anchor.Parent then
		return self:_closePopup()
	end
	local rootWidth, rootHeight = self:RootSize()
	local position = self:ToLocal(anchor.AbsolutePosition)
	local anchorSize = anchor.AbsoluteSize / self.Scale
	local width = panel.Size.X.Offset
	local height = panel.AbsoluteSize.Y / self.Scale
	local x = position.X + (popup.AlignRight and (anchorSize.X - width) or 0)
	x = math.clamp(x, 8, math.max(8, rootWidth - width - 8))
	local y = position.Y + anchorSize.Y + 6
	if y + height > rootHeight - 8 then
		local above = position.Y - height - 6
		if above >= 8 then
			y = above
		else
			y = math.max(8, rootHeight - height - 8)
		end
	end
	panel.Position = UDim2.fromOffset(math.floor(x), math.floor(y))
end

function Library:_closePopup()
	local popup = self._popup
	if not popup then
		return
	end
	self._popup = nil
	if popup.OnClose then
		pcall(popup.OnClose)
	end
	popup.Shield:Destroy()
	popup.Panel:Destroy()
end

function Library:_buildTooltip()
	local tip = Util.label({
		Name = "Tooltip",
		Visible = false,
		AutomaticSize = Enum.AutomaticSize.XY,
		Size = UDim2.fromOffset(0, 0),
		BackgroundTransparency = 0,
		TextSize = 12,
		ZIndex = 50,
		Parent = self._overlay,
	}, { TextColor3 = "Text", BackgroundColor3 = "Element" })
	tip.FontFace = Fonts.Medium
	Util.corner(tip, 6)
	Util.padding(tip, 6, 10, 6, 10)
	Util.stroke(tip, "Stroke")
	self._tooltip = tip
end

function Library:_moveTooltip(screen)
	if not self._tooltip or not self._tooltip.Visible then
		return
	end
	local rootWidth = self:RootSize()
	local position = self:ToLocal(screen)
	local width = self._tooltip.AbsoluteSize.X / self.Scale
	self._tooltip.Position = UDim2.fromOffset(math.min(position.X + 14, rootWidth - width - 8), position.Y + 18)
end

function Library:_showTooltip(text, screen)
	if not self._tooltip then
		return
	end
	self._tooltip.Text = text
	self._tooltip.Visible = true
	self:_moveTooltip(screen)
end

function Library:_hideTooltip()
	if self._tooltip then
		self._tooltip.Visible = false
	end
end

function Library:_attachTooltip(gui, text)
	if type(text) ~= "string" or text == "" then
		return
	end
	if IsTouch then
		local holding
		Util.connect(gui.InputBegan, function(input)
			if input.UserInputType ~= Enum.UserInputType.Touch then
				return
			end
			holding = input
			task.delay(0.45, function()
				if holding == input then
					self:_showTooltip(text, Util.inputPosition(input))
				end
			end)
		end)
		Util.connect(gui.InputEnded, function(input)
			if input == holding then
				holding = nil
				task.delay(1.2, function()
					if holding == nil then
						self:_hideTooltip()
					end
				end)
			end
		end)
		return
	end
	Util.connect(gui.MouseEnter, function()
		self:_showTooltip(text, UserInputService:GetMouseLocation())
	end)
	Util.connect(gui.MouseMoved, function()
		self:_moveTooltip(UserInputService:GetMouseLocation())
	end)
	Util.connect(gui.MouseLeave, function()
		self:_hideTooltip()
	end)
end

function Library:Notify(title, text, duration, options)
	if type(title) == "table" then
		local source = Util.lowerKeys(title)
		title = source.title or source.name
		text = source.text or source.content or source.description
		duration = source.duration
		options = source
	end
	options = Util.lowerKeys(options)
	if self.Unloaded or not self.NotificationsEnabled or self._loading then
		return
	end
	self:_ensureGui()
	duration = tonumber(duration) or 4
	self._notifyCount += 1
	local card = Util.create("Frame", {
		Name = "Notification",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = IsTouch and -self._notifyCount or self._notifyCount,
		Parent = self._notifications,
	})
	local body = Util.button({
		Name = "Body",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Position = UDim2.fromOffset(IsTouch and 0 or 340, IsTouch and -24 or 0),
		ClipsDescendants = true,
		Parent = card,
	}, { BackgroundColor3 = "Surface" })
	Util.corner(body, Metrics.CardRadius)
	Util.stroke(body, "Stroke")
	Util.padding(body, 12, 14, 14, 14)
	local solid = Brand.get("IconSolid")
	local iconImage = solid or resolveIcon(options.icon or "bell") or ""
	local icon = Util.create("ImageLabel", {
		Name = "Icon",
		BackgroundTransparency = 1,
		Image = iconImage,
		Size = UDim2.fromOffset(solid and 28 or 18, solid and 28 or 18),
		Position = UDim2.fromOffset(0, solid and 0 or 4),
		ScaleType = Enum.ScaleType.Fit,
		Parent = body,
	})
	if solid then
		icon.ImageColor3 = Color3.new(1, 1, 1)
	else
		Util.bindTheme(icon, { ImageColor3 = "Text" })
	end
	local column = Util.create("Frame", {
		Name = "Text",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(40, 0),
		Size = UDim2.new(1, -40, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = body,
	})
	Util.list(column, 2)
	local titleLabel = Util.label({
		Name = "Title",
		Text = tostring(title or "uwukai"),
		TextSize = 14,
		Size = UDim2.new(1, 0, 0, 18),
		TextTruncate = Enum.TextTruncate.AtEnd,
		LayoutOrder = 1,
		Parent = column,
	})
	titleLabel.FontFace = Fonts.SemiBold
	if text and text ~= "" then
		Util.label({
			Name = "Message",
			Text = tostring(text),
			TextSize = 13,
			TextWrapped = true,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			TextYAlignment = Enum.TextYAlignment.Top,
			LayoutOrder = 2,
			Parent = column,
		}, { TextColor3 = "SubText" })
	end
	local progress = Util.create("Frame", {
		Name = "Progress",
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.new(0, -14, 1, 14),
		Size = UDim2.new(1, 28, 0, 2),
		Parent = body,
	}, { BackgroundColor3 = "Accent" })
	Util.tween(body, { Position = UDim2.fromOffset(0, 0) }, 0.32)
	Util.tween(progress, { Size = UDim2.new(0, 0, 0, 2) }, duration, Enum.EasingStyle.Linear)
	local closed = false
	local function close()
		if closed then
			return
		end
		closed = true
		local out = Util.tween(
			body,
			{ Position = UDim2.fromOffset(IsTouch and 0 or 340, IsTouch and -24 or 0) },
			0.24,
			Enum.EasingStyle.Quint,
			Enum.EasingDirection.In
		)
		out.Completed:Connect(function()
			card:Destroy()
		end)
	end
	body.Activated:Connect(close)
	task.delay(duration, close)
end

function Library:_buildKeybindList()
	local frame = Util.create("Frame", {
		Name = "KeybindList",
		Visible = false,
		Position = UDim2.fromOffset(16, 72),
		Size = UDim2.fromOffset(200, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		ZIndex = 4,
		Parent = self._root,
	}, { BackgroundColor3 = "Surface" })
	Util.corner(frame, Metrics.CardRadius)
	Util.stroke(frame, "Stroke")
	Util.list(frame, 0)
	local header = Util.create("Frame", {
		Name = "Header",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 36),
		LayoutOrder = 0,
		Parent = frame,
	})
	Util.icon(
		"keyboard",
		{ Size = UDim2.fromOffset(16, 16), Position = UDim2.new(0, 12, 0.5, -8), Parent = header },
		"SubText"
	)
	local title = Util.label({
		Text = "Keybinds",
		TextSize = 13,
		Position = UDim2.fromOffset(36, 0),
		Size = UDim2.new(1, -48, 1, 0),
		Parent = header,
	})
	title.FontFace = Fonts.SemiBold
	local rows = Util.create("Frame", {
		Name = "Rows",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 1,
		Parent = frame,
	})
	Util.list(rows, 2)
	Util.padding(rows, 0, 12, 10, 12)
	local dragStart, startPosition
	Util.drag(header, function(position)
		dragStart = position
		startPosition = frame.Position
	end, function(position)
		local delta = (position - dragStart) / self.Scale
		frame.Position = UDim2.fromOffset(startPosition.X.Offset + delta.X, startPosition.Y.Offset + delta.Y)
	end)
	self._keybindList = frame
	self._keybindRows = rows
end

function Library:_refreshKeybindList()
	local frame, rows = self._keybindList, self._keybindRows
	if not frame then
		return
	end
	for _, child in rows:GetChildren() do
		if child:IsA("GuiObject") then
			child:Destroy()
		end
	end
	local count = 0
	for _, bind in self._binds do
		if bind.Key and bind.ShowInList ~= false then
			count += 1
			local active = bind:State()
			local row = Util.create(
				"Frame",
				{
					Name = "Bind",
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 22),
					LayoutOrder = count,
					Parent = rows,
				}
			)
			Util.label(
				{
					Text = bind.Name,
					TextSize = 13,
					Size = UDim2.new(1, -56, 1, 0),
					TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = row,
				},
				{ TextColor3 = active and "Text" or "Muted" }
			)
			Util.label(
				{
					Text = Util.keyName(bind.Key),
					TextSize = 12,
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.fromScale(1, 0),
					Size = UDim2.new(0, 56, 1, 0),
					TextXAlignment = Enum.TextXAlignment.Right,
					Parent = row,
				},
				{ TextColor3 = "SubText" }
			)
		end
	end
	frame.Visible = self.KeybindListEnabled and not IsTouch and count > 0 and not self.Unloaded
end
local Window = {}
Window.__index = Window

local Category = {}
Category.__index = Category

local Tab = {}
Tab.__index = Tab

local Section = {}
Section.__index = Section

local function iconButton(parent, iconName, properties)
	local size = IsTouch and 36 or 32
	properties = properties or {}
	properties.Size = properties.Size or UDim2.fromOffset(size, size)
	properties.BackgroundTransparency = 1
	properties.Parent = parent
	local button = Util.button(properties, { BackgroundColor3 = "Element" })
	Util.corner(button, Metrics.ControlRadius)
	local glyph = Util.icon(iconName, {
		Name = "Glyph",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(16, 16),
		Parent = button,
	}, "SubText")
	if not IsTouch then
		Util.connect(button.MouseEnter, function()
			Util.tween(button, { BackgroundTransparency = 0 }, 0.14)
			Util.setThemed(glyph, "ImageColor3", "Text", true)
		end)
		Util.connect(button.MouseLeave, function()
			Util.tween(button, { BackgroundTransparency = 1 }, 0.14)
			Util.setThemed(glyph, "ImageColor3", "SubText", true)
		end)
	end
	return button, glyph
end

function Library:Window(title, options)
	if type(title) == "table" then
		options = title
		title = nil
	end
	options = Util.lowerKeys(options)
	title = title or options.title or options.name or "uwukai"
	if options.folder then
		self.Folder = tostring(options.folder)
	end
	if options.theme and Themes[options.theme] then
		self:SetTheme(options.theme)
	end
	local key = options.key or options.menukey or options.keybind
	if typeof(key) == "EnumItem" then
		self.MenuKey = key
	end
	self:_ensureGui()
	Util.ensureFolders()
	local width, height = 760, 480
	local size = options.size
	if typeof(size) == "Vector2" then
		width, height = size.X, size.Y
	elseif typeof(size) == "UDim2" then
		width, height = size.X.Offset, size.Y.Offset
	elseif type(size) == "table" then
		width, height = size[1] or width, size[2] or height
	end
	local window = setmetatable({
		Title = tostring(title),
		Width = math.max(420, width),
		Height = math.max(320, height),
		Categories = {},
		Tabs = {},
		Open = true,
		Compact = nil,
		ColumnCount = 2,
		ForceCompact = nil,
		Offset = Vector2.new(0, 0),
		_navOrder = 0,
		_hintShown = false,
	}, Window)
	window:_build(options)
	table.insert(self.Windows, window)
	window:_buildSettings()
	window:_relayout()
	window._openScale.Scale = 0.94
	Util.tween(window._openScale, { Scale = 1 }, 0.35)
	if options.autoload ~= false and not self._autoloadScheduled then
		self._autoloadScheduled = true
		task.delay(0.5, function()
			if not self.Unloaded then
				self:LoadAutoload()
			end
		end)
	end
	return window
end

function Window:_build(options)
	local frame = Util.create("Frame", {
		Name = "Window",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(self.Width, self.Height),
		ClipsDescendants = true,
		ZIndex = 1,
		Parent = Library._root,
	}, { BackgroundColor3 = "Background" })
	Util.corner(frame, Metrics.WindowRadius)
	Util.stroke(frame, "Stroke")
	self._openScale = Util.create("UIScale", { Parent = frame })
	self.Frame = frame

	local sidebar = Util.create("Frame", {
		Name = "Sidebar",
		Size = UDim2.new(0, Metrics.SidebarWide, 1, 0),
		Parent = frame,
	}, { BackgroundColor3 = "Sidebar" })
	Util.create("Frame", {
		Name = "Edge",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = UDim2.new(0, 1, 1, 0),
		Parent = sidebar,
	}, { BackgroundColor3 = "Divider" })
	self.Sidebar = sidebar

	local header = Util.create("Frame", {
		Name = "Header",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 72),
		Parent = sidebar,
	})
	local logoHeight = 24
	local logo = Util.create("ImageLabel", {
		Name = "Logo",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(20, 18),
		Size = UDim2.fromOffset(math.floor(logoHeight * WORDMARK_RATIO), logoHeight),
		ScaleType = Enum.ScaleType.Fit,
		Visible = false,
		Parent = header,
	})
	Util.create("UIAspectRatioConstraint", {
		AspectRatio = WORDMARK_RATIO,
		AspectType = Enum.AspectType.FitWithinMaxSize,
		DominantAxis = Enum.DominantAxis.Height,
		Parent = logo,
	})
	local logoText = Util.label({
		Name = "LogoText",
		Text = "uwukai",
		TextSize = 20,
		Position = UDim2.fromOffset(20, 16),
		Size = UDim2.new(1, -40, 0, 28),
		Parent = header,
	})
	logoText.FontFace = Fonts.Bold
	local caption = Util.label({
		Name = "Caption",
		Text = self.Title,
		TextSize = 12,
		Position = UDim2.fromOffset(20, 46),
		Size = UDim2.new(1, -40, 0, 14),
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = header,
	}, { TextColor3 = "Muted" })
	caption.FontFace = Fonts.Medium
	local mark = Util.create("ImageLabel", {
		Name = "Mark",
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 20),
		Size = UDim2.fromOffset(28, 28),
		ScaleType = Enum.ScaleType.Fit,
		Visible = false,
		Parent = header,
	}, { ImageColor3 = "Text" })
	local markText = Util.label({
		Name = "MarkText",
		Text = "uwu",
		TextSize = 13,
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 20),
		Size = UDim2.fromOffset(40, 28),
		TextXAlignment = Enum.TextXAlignment.Center,
		Visible = false,
		Parent = header,
	})
	markText.FontFace = Fonts.Bold
	self._logo, self._logoText, self._caption, self._mark, self._markText = logo, logoText, caption, mark, markText

	local search = Util.create("Frame", {
		Name = "Search",
		Position = UDim2.fromOffset(12, 72),
		Size = UDim2.new(1, -24, 0, Metrics.Field + 4),
		Parent = sidebar,
	}, { BackgroundColor3 = "Element" })
	Util.corner(search, 10)
	Util.icon(
		"search",
		{ Name = "Glyph", Position = UDim2.new(0, 12, 0.5, -8), Size = UDim2.fromOffset(16, 16), Parent = search },
		"Muted"
	)
	local searchBox = Util.create("TextBox", {
		Name = "Input",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(36, 0),
		Size = UDim2.new(1, -44, 1, 0),
		Text = "",
		PlaceholderText = "Search",
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		ClipsDescendants = true,
		Parent = search,
	}, { TextColor3 = "Text", PlaceholderColor3 = "Muted" })
	local searchExpand = Util.button({
		Name = "Expand",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		Visible = false,
		Parent = search,
	})
	self._search, self._searchBox, self._searchExpand = search, searchBox, searchExpand

	local navTop = 72 + Metrics.Field + 4 + 12
	local nav = Util.create("ScrollingFrame", {
		Name = "Nav",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, navTop),
		Size = UDim2.new(1, 0, 1, -(navTop + 60)),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = 0,
		Parent = sidebar,
	})
	Util.list(nav, 2)
	Util.padding(nav, 0, 12, 8, 12)
	local results = nav:Clone()
	results.Name = "Results"
	results.Visible = false
	results.Parent = sidebar
	self.Nav, self.Results = nav, results

	local footer = Util.create("Frame", {
		Name = "Footer",
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0, 1),
		Position = UDim2.fromScale(0, 1),
		Size = UDim2.new(1, 0, 0, 60),
		Parent = sidebar,
	})
	Util.create(
		"Frame",
		{ Name = "Line", Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -24, 0, 1), Parent = footer },
		{ BackgroundColor3 = "Divider" }
	)
	local avatar = Util.create("ImageLabel", {
		Name = "Avatar",
		Position = UDim2.new(0, 16, 0.5, -14),
		Size = UDim2.fromOffset(28, 28),
		Image = "",
		Parent = footer,
	}, { BackgroundColor3 = "Element" })
	Util.pill(avatar)
	local displayName = Util.label({
		Name = "User",
		Text = LocalPlayer and LocalPlayer.DisplayName or "Player",
		TextSize = 13,
		Position = UDim2.fromOffset(52, 0),
		Size = UDim2.new(1, -104, 1, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = footer,
	})
	displayName.FontFace = Fonts.Medium
	local gear = iconButton(
		footer,
		"settings",
		{ Name = "Settings", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0) }
	)
	self._avatar, self._displayName, self._gear = avatar, displayName, gear
	Util.spawn(function()
		local ok, image = pcall(function()
			return Players:GetUserThumbnailAsync(
				LocalPlayer.UserId,
				Enum.ThumbnailType.HeadShot,
				Enum.ThumbnailSize.Size48x48
			)
		end)
		if ok and image and avatar.Parent then
			avatar.Image = image
		end
	end)

	local content = Util.create("Frame", {
		Name = "Content",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(Metrics.SidebarWide, 0),
		Size = UDim2.new(1, -Metrics.SidebarWide, 1, 0),
		Parent = frame,
	})
	local topBar = Util.create("Frame", {
		Name = "TopBar",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, Metrics.TopBar),
		Parent = content,
	})
	Util.create(
		"Frame",
		{
			Name = "Line",
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale(0, 1),
			Size = UDim2.new(1, 0, 0, 1),
			Parent = topBar,
		},
		{ BackgroundColor3 = "Divider" }
	)
	local toggleSidebar = iconButton(
		topBar,
		"panel-left",
		{ Name = "SidebarToggle", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0) }
	)
	local crumb = Util.label({
		Name = "Category",
		Text = self.Title,
		TextSize = 12,
		Position = UDim2.fromOffset(IsTouch and 58 or 54, 10),
		Size = UDim2.new(1, -150, 0, 14),
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = topBar,
	}, { TextColor3 = "Muted" })
	crumb.FontFace = Fonts.Medium
	local pageTitle = Util.label({
		Name = "Title",
		Text = "",
		TextSize = 16,
		Position = UDim2.fromOffset(IsTouch and 58 or 54, 25),
		Size = UDim2.new(1, -150, 0, 20),
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = topBar,
	})
	pageTitle.FontFace = Fonts.SemiBold
	local close = iconButton(
		topBar,
		"x",
		{ Name = "Close", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0) }
	)
	local minimize = iconButton(
		topBar,
		"minus",
		{ Name = "Minimize", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, IsTouch and -52 or -48, 0.5, 0) }
	)
	local pages = Util.create("Frame", {
		Name = "Pages",
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		Position = UDim2.fromOffset(0, Metrics.TopBar),
		Size = UDim2.new(1, 0, 1, -Metrics.TopBar),
		Parent = content,
	})
	self.Content, self.TopBar, self.Pages = content, topBar, pages
	self._crumb, self._pageTitle = crumb, pageTitle

	Util.connect(close.Activated, function()
		self:SetOpen(false)
	end)
	Util.connect(minimize.Activated, function()
		self:SetOpen(false)
	end)
	Util.connect(toggleSidebar.Activated, function()
		self.ForceCompact = not self.Compact
		self:_relayout()
	end)
	Util.connect(gear.Activated, function()
		if self.SettingsTab then
			self:SelectTab(self.SettingsTab)
		end
	end)
	Util.connect(searchExpand.Activated, function()
		self.ForceCompact = false
		self:_relayout()
		task.defer(function()
			searchBox:CaptureFocus()
		end)
	end)
	Util.connect(searchBox:GetPropertyChangedSignal("Text"), function()
		self:_runSearch(searchBox.Text)
	end)

	local dragStart, dragOffset
	local function beginDrag(position)
		dragStart = position
		dragOffset = self.Offset
	end
	local function moveDrag(position)
		local delta = (position - dragStart) / Library.Scale
		self.Offset = dragOffset + delta
		self:_clampPosition()
	end
	Util.drag(header, beginDrag, moveDrag)
	Util.drag(topBar, beginDrag, moveDrag)

	if IsTouch or options.floating then
		self:_buildLauncher()
	end

	local function refreshBrand()
		local image, mode = Brand.wordmark()
		logo.Image = image or ""
		logo.ImageColor3 = mode == "WordmarkTinted" and Library.Theme.Text or Color3.new(1, 1, 1)
		local icon = Brand.get("Icon")
		mark.Image = icon or ""
		self:_applyCompactVisuals()
		if self._launcherImage then
			local solid = Brand.get("IconSolid")
			self._launcherImage.Image = solid or ""
			self._launcherImage.Visible = solid ~= nil
			self._launcherGlyph.Visible = solid == nil
			self._launcher.BackgroundTransparency = solid and 1 or 0
			self._launcherStroke.Enabled = solid == nil
		end
	end
	self._refreshBrand = refreshBrand
	table.insert(Library._brandListeners, refreshBrand)
	table.insert(Library._themeListeners, refreshBrand)
	refreshBrand()
end

function Window:_buildLauncher()
	local size = IsTouch and 52 or 44
	local launcher = Util.button({
		Name = "Launcher",
		Size = UDim2.fromOffset(size, size),
		Position = UDim2.new(1, -(size + 20), 0, 88),
		ZIndex = 5,
		Parent = Library._root,
	}, { BackgroundColor3 = "Surface" })
	Util.corner(launcher, 14)
	local stroke = Util.stroke(launcher, "Stroke")
	local image = Util.create("ImageLabel", {
		Name = "Image",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		ScaleType = Enum.ScaleType.Fit,
		Visible = false,
		Parent = launcher,
	})
	local glyph = Util.icon("menu", {
		Name = "Glyph",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(22, 22),
		Parent = launcher,
	}, "Text")
	local pressScale = Util.create("UIScale", { Parent = launcher })
	self._launcher, self._launcherImage, self._launcherGlyph, self._launcherStroke = launcher, image, glyph, stroke
	local startPosition, startOffset, moved
	Util.drag(launcher, function(position)
		startPosition = position
		startOffset = Vector2.new(launcher.Position.X.Offset, launcher.Position.Y.Offset)
		moved = false
		Util.tween(pressScale, { Scale = 0.92 }, 0.1)
	end, function(position)
		local delta = (position - startPosition) / Library.Scale
		if delta.Magnitude > 6 then
			moved = true
		end
		if moved then
			self:_placeLauncher(startOffset + delta)
		end
	end, function()
		Util.tween(pressScale, { Scale = 1 }, 0.16)
		if not moved then
			self:Toggle()
		end
	end)
end

function Window:_placeLauncher(offset)
	local launcher = self._launcher
	if not launcher then
		return
	end
	local rootWidth, rootHeight = Library:RootSize()
	local size = launcher.Size.X.Offset
	offset = offset or Vector2.new(launcher.Position.X.Offset, launcher.Position.Y.Offset)
	local x = math.clamp(offset.X, -(rootWidth - 8), -(size + 8))
	local y = math.clamp(offset.Y, 8, math.max(8, rootHeight - size - 8))
	launcher.Position = UDim2.new(1, x, 0, y)
end

function Window:_clampPosition()
	local rootWidth, rootHeight = Library:RootSize()
	local size = self.Frame.Size
	local limitX = math.max(0, (rootWidth - size.X.Offset) / 2 - 8)
	local limitY = math.max(0, (rootHeight - size.Y.Offset) / 2 - 8)
	self.Offset = Vector2.new(math.clamp(self.Offset.X, -limitX, limitX), math.clamp(self.Offset.Y, -limitY, limitY))
	self.Frame.Position = UDim2.new(0.5, math.floor(self.Offset.X), 0.5, math.floor(self.Offset.Y))
end

function Window:_relayout()
	if not self.Frame or not self.Frame.Parent then
		return
	end
	local rootWidth, rootHeight = Library:RootSize()
	local width = math.min(self.Width, rootWidth - 16)
	local height = math.min(self.Height, rootHeight - 16)
	if IsTouch and rootHeight > rootWidth * 1.25 then
		height = math.min(rootHeight - 32, math.max(height, 640))
	end
	self.Frame.Size = UDim2.fromOffset(width, height)
	self:_clampPosition()
	local compact = self.ForceCompact
	if compact == nil then
		compact = width * Library.Scale < 520
	end
	self:_setCompact(compact)
	local sidebarWidth = compact and Metrics.SidebarCompact or Metrics.SidebarWide
	local contentWidth = width - sidebarWidth
	local columns = 2
	if contentWidth * Library.Scale < 440 or contentWidth < 470 then
		columns = 1
	end
	self:_setColumns(columns)
	self:_placeLauncher()
end

function Window:_setCompact(compact)
	if self.Compact == compact then
		return
	end
	self.Compact = compact
	local width = compact and Metrics.SidebarCompact or Metrics.SidebarWide
	self.Sidebar.Size = UDim2.new(0, width, 1, 0)
	self.Content.Position = UDim2.fromOffset(width, 0)
	self.Content.Size = UDim2.new(1, -width, 1, 0)
	if compact and self._searchBox.Text ~= "" then
		self._searchBox.Text = ""
	end
	self:_applyCompactVisuals()
	for _, category in self.Categories do
		category:_applyCompact(compact)
	end
	for _, tab in self.Tabs do
		tab:_applyCompact(compact)
	end
end

function Window:_applyCompactVisuals()
	local compact = self.Compact == true
	local hasLogo = self._logo.Image ~= ""
	local hasMark = self._mark.Image ~= ""
	self._logo.Visible = not compact and hasLogo
	self._logoText.Visible = not compact and not hasLogo
	self._caption.Visible = not compact
	self._mark.Visible = compact and hasMark
	self._markText.Visible = compact and not hasMark
	self._searchBox.Visible = not compact
	self._searchExpand.Visible = compact
	self._search.Size = compact and UDim2.fromOffset(40, Metrics.Field + 4) or UDim2.new(1, -24, 0, Metrics.Field + 4)
	local glyph = self._search:FindFirstChild("Glyph")
	if glyph then
		glyph.Position = compact and UDim2.new(0.5, -8, 0.5, -8) or UDim2.new(0, 12, 0.5, -8)
	end
	self._avatar.Visible = not compact
	self._displayName.Visible = not compact
	self._gear.AnchorPoint = compact and Vector2.new(0.5, 0.5) or Vector2.new(1, 0.5)
	self._gear.Position = compact and UDim2.fromScale(0.5, 0.5) or UDim2.new(1, -12, 0.5, 0)
	if compact then
		self.Results.Visible = false
		self.Nav.Visible = true
	end
end

function Window:_setColumns(count)
	if self.ColumnCount == count then
		return
	end
	self.ColumnCount = count
	for _, tab in self.Tabs do
		tab:_applyColumns(count)
	end
end

function Window:SetOpen(open)
	open = open and true or false
	if self.Open == open then
		return
	end
	self.Open = open
	Library:_closePopup()
	Library:_hideTooltip()
	if open then
		self.Frame.Visible = true
		self._openScale.Scale = 0.96
		Util.tween(self._openScale, { Scale = 1 }, 0.22)
	else
		local closing = Util.tween(self._openScale, { Scale = 0.96 }, 0.12)
		closing.Completed:Connect(function()
			if not self.Open then
				self.Frame.Visible = false
			end
		end)
		if not self._launcher and not self._hintShown then
			self._hintShown = true
			Library:Notify("uwukai", "Press " .. Util.keyName(Library.MenuKey) .. " to open the menu again.", 4)
		end
	end
end

function Window:Toggle()
	self:SetOpen(not self.Open)
end

function Window:Center()
	self.Offset = Vector2.new(0, 0)
	self:_clampPosition()
end

function Window:SetTitle(text)
	self.Title = tostring(text)
	self._caption.Text = self.Title
	if self.Selected and not self.Selected.Category then
		self._crumb.Text = self.Title
	end
end

function Window:SetSize(width, height)
	self.Width = math.max(420, tonumber(width) or self.Width)
	self.Height = math.max(320, tonumber(height) or self.Height)
	self:_relayout()
end

function Window:Notify(...)
	return Library:Notify(...)
end

function Window:Category(name, options)
	options = Util.lowerKeys(options)
	self._navOrder += 1
	local category = setmetatable({ Window = self, Name = name and tostring(name) or nil, Tabs = {} }, Category)
	if category.Name then
		local header = Util.create("Frame", {
			Name = "Category",
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, #self.Categories == 0 and 24 or 32),
			LayoutOrder = self._navOrder,
			Parent = self.Nav,
		})
		local label = Util.label({
			Name = "Label",
			Text = string.upper(category.Name),
			TextSize = 11,
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 12, 1, -6),
			Size = UDim2.new(1, -12, 0, 14),
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = header,
		}, { TextColor3 = "Muted" })
		label.FontFace = Fonts.SemiBold
		local line = Util.create("Frame", {
			Name = "Line",
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.new(0.5, 0, 1, -8),
			Size = UDim2.fromOffset(20, 1),
			Visible = false,
			Parent = header,
		}, { BackgroundColor3 = "Stroke" })
		category.Header, category._label, category._line = header, label, line
	end
	table.insert(self.Categories, category)
	category:_applyCompact(self.Compact == true)
	return category
end

function Category:_applyCompact(compact)
	if self._label then
		self._label.Visible = not compact
		self._line.Visible = compact
	end
end

function Category:Tab(name, icon, options)
	if type(name) == "table" then
		local source = Util.lowerKeys(name)
		name, icon, options = source.name or source.title, source.icon, source
	end
	return self.Window:_createTab(self, name, icon, options, false)
end

function Window:Tab(name, icon, options)
	if not self._defaultCategory then
		self._defaultCategory = self:Category(nil)
	end
	return self._defaultCategory:Tab(name, icon, options)
end

function Window:_createTab(category, name, icon, options, hidden)
	options = Util.lowerKeys(options)
	name = tostring(name or "Tab")
	local tab = setmetatable({
		Window = self,
		Category = category,
		Name = name,
		Icon = icon,
		Hidden = hidden,
		Sections = {},
		Units = { Left = 0, Right = 0 },
		_sectionCount = 0,
	}, Tab)

	local page = Util.create("ScrollingFrame", {
		Name = "Page",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = IsTouch and 0 or 3,
		VerticalScrollBarInset = Enum.ScrollBarInset.None,
		Visible = false,
		Parent = self.Pages,
	}, { ScrollBarImageColor3 = "Track" })
	Util.padding(page, Metrics.Gap, Metrics.Gap, Metrics.Gap, Metrics.Gap)
	local columns = Util.create("Frame", {
		Name = "Columns",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = page,
	})
	Util.list(columns, Metrics.Gap, Enum.FillDirection.Horizontal)
	local left = Util.create("Frame", {
		Name = "Left",
		BackgroundTransparency = 1,
		Size = UDim2.new(0.5, -Metrics.Gap / 2, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 1,
		Parent = columns,
	})
	Util.list(left, Metrics.Gap)
	local right = left:Clone()
	right.Name = "Right"
	right.LayoutOrder = 2
	right.Parent = columns
	tab.Page, tab.Left, tab.Right = page, left, right
	Util.connect(page:GetPropertyChangedSignal("CanvasPosition"), function()
		if Library._popup and Library._popup.Owner == tab then
			Library:_closePopup()
		end
	end)

	if not hidden then
		self._navOrder += 1
		local button = Util.button({
			Name = "Tab",
			Size = UDim2.new(1, 0, 0, Metrics.Nav),
			BackgroundTransparency = 1,
			LayoutOrder = self._navOrder,
			Parent = self.Nav,
		}, { BackgroundColor3 = "Element" })
		Util.corner(button, 10)
		local glyph = Util.icon(icon or "layout-grid", {
			Name = "Glyph",
			Position = UDim2.new(0, 12, 0.5, -8),
			Size = UDim2.fromOffset(16, 16),
			Parent = button,
		}, "Muted")
		local label = Util.label({
			Name = "Label",
			Text = name,
			TextSize = 14,
			Position = UDim2.fromOffset(40, 0),
			Size = UDim2.new(1, -48, 1, 0),
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = button,
		}, { TextColor3 = "SubText" })
		label.FontFace = Fonts.Medium
		local indicator = Util.create("Frame", {
			Name = "Indicator",
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, -10, 0.5, 0),
			Size = UDim2.fromOffset(3, 0),
			Parent = button,
		}, { BackgroundColor3 = "Accent" })
		Util.pill(indicator)
		tab.Button, tab._glyph, tab._label, tab._indicator = button, glyph, label, indicator
		Util.connect(button.Activated, function()
			self:SelectTab(tab)
		end)
		if not IsTouch then
			Util.connect(button.MouseEnter, function()
				if self.Selected ~= tab then
					Util.tween(button, { BackgroundTransparency = 0.5 }, 0.14)
				end
			end)
			Util.connect(button.MouseLeave, function()
				if self.Selected ~= tab then
					Util.tween(button, { BackgroundTransparency = 1 }, 0.14)
				end
			end)
		end
		Library:_attachTooltip(button, options.tooltip)
		tab:_applyCompact(self.Compact == true)
		table.insert(category.Tabs, tab)
	end
	table.insert(self.Tabs, tab)
	tab:_applyColumns(self.ColumnCount)
	if not hidden and (not self.Selected or self.Selected.Hidden and not self._userPicked) then
		self:SelectTab(tab, true)
	end
	return tab
end

function Tab:_applyCompact(compact)
	if self._label then
		self._label.Visible = not compact
	end
end

function Tab:_applyColumns(count)
	if count == 1 then
		self.Left.Size = UDim2.new(1, 0, 0, 0)
		self.Right.Visible = false
		for _, section in self.Sections do
			section.Holder.Parent = self.Left
		end
	else
		self.Left.Size = UDim2.new(0.5, -Metrics.Gap / 2, 0, 0)
		self.Right.Visible = true
		for _, section in self.Sections do
			section.Holder.Parent = section.Side == "Right" and self.Right or self.Left
		end
	end
end

function Tab:_setSelected(selected)
	if not self.Button then
		return
	end
	Util.tween(self.Button, { BackgroundTransparency = selected and 0 or 1 }, 0.16)
	Util.setThemed(self._label, "TextColor3", selected and "Text" or "SubText", true)
	Util.setThemed(self._glyph, "ImageColor3", selected and "Text" or "Muted", true)
	Util.tween(self._indicator, { Size = UDim2.fromOffset(3, selected and 16 or 0) }, 0.2)
end

function Tab:Select()
	self.Window:SelectTab(self)
end

function Window:SelectTab(tab, automatic)
	if not automatic then
		self._userPicked = true
	end
	if self.Selected == tab then
		return
	end
	local previous = self.Selected
	if previous then
		previous.Page.Visible = false
		previous:_setSelected(false)
	end
	self.Selected = tab
	tab.Page.Visible = true
	tab:_setSelected(true)
	if self._gear then
		Util.tween(self._gear, { BackgroundTransparency = tab == self.SettingsTab and 0 or 1 }, 0.14)
	end
	self._pageTitle.Text = tab.Name
	self._crumb.Text = tab == self.SettingsTab and "uwukai" or (tab.Category and tab.Category.Name) or self.Title
	tab.Page.Position = UDim2.fromOffset(0, 8)
	Util.tween(tab.Page, { Position = UDim2.fromOffset(0, 0) }, 0.24)
	Library:_closePopup()
end

function Window:_runSearch(query)
	query = string.lower(query or "")
	local results = self.Results
	for _, child in results:GetChildren() do
		if child:IsA("GuiObject") then
			child:Destroy()
		end
	end
	if query == "" then
		results.Visible = false
		self.Nav.Visible = true
		return
	end
	results.Visible = true
	self.Nav.Visible = false
	local count = 0
	for _, entry in Library._search do
		if entry.Window == self and entry.Row.Parent and string.find(string.lower(entry.Label), query, 1, true) then
			count += 1
			local item = Util.button({
				Name = "Result",
				Size = UDim2.new(1, 0, 0, IsTouch and 48 or 44),
				BackgroundTransparency = 1,
				LayoutOrder = count,
				Parent = results,
			}, { BackgroundColor3 = "Element" })
			Util.corner(item, 10)
			Util.label({
				Text = entry.Label,
				TextSize = 14,
				Position = UDim2.fromOffset(12, 6),
				Size = UDim2.new(1, -24, 0, 18),
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = item,
			})
			Util.label(
				{
					Text = entry.Path,
					TextSize = 11,
					Position = UDim2.fromOffset(12, 24),
					Size = UDim2.new(1, -24, 0, 14),
					TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = item,
				},
				{ TextColor3 = "Muted" }
			)
			if not IsTouch then
				Util.connect(item.MouseEnter, function()
					Util.tween(item, { BackgroundTransparency = 0.5 }, 0.12)
				end)
				Util.connect(item.MouseLeave, function()
					Util.tween(item, { BackgroundTransparency = 1 }, 0.12)
				end)
			end
			Util.connect(item.Activated, function()
				self:Reveal(entry)
			end)
			if count >= 40 then
				break
			end
		end
	end
	if count == 0 then
		Util.label(
			{
				Text = "No results",
				TextSize = 13,
				Size = UDim2.new(1, 0, 0, 36),
				TextXAlignment = Enum.TextXAlignment.Center,
				Parent = results,
			},
			{ TextColor3 = "Muted" }
		)
	end
end

function Window:Reveal(entry)
	self:SelectTab(entry.Tab)
	task.defer(function()
		local page = entry.Tab.Page
		local row = entry.Row
		if not row.Parent then
			return
		end
		local offset = (row.AbsolutePosition.Y - page.AbsolutePosition.Y) / Library.Scale
			+ page.CanvasPosition.Y
			- Metrics.Gap * 2
		page.CanvasPosition = Vector2.new(0, math.max(0, offset))
		local flash = Util.create("Frame", {
			Name = "Flash",
			BackgroundTransparency = 0.82,
			Position = UDim2.fromOffset(-Metrics.Inset, 0),
			Size = UDim2.new(1, Metrics.Inset * 2, 1, 0),
			ZIndex = 0,
			Parent = row,
		}, { BackgroundColor3 = "Accent" })
		local fade = Util.tween(flash, { BackgroundTransparency = 1 }, 1.2)
		fade.Completed:Connect(function()
			flash:Destroy()
		end)
	end)
end

function Window:Destroy()
	if self.Destroyed then
		return
	end
	self.Destroyed = true
	Library:_closePopup()
	for flag, option in Library.Options do
		if option.Window == self then
			Library.Options[flag] = nil
			Library.Flags[flag] = nil
		end
	end
	for index = #Library._binds, 1, -1 do
		if Library._binds[index].Window == self then
			table.remove(Library._binds, index)
		end
	end
	for index = #Library._search, 1, -1 do
		if Library._search[index].Window == self then
			table.remove(Library._search, index)
		end
	end
	local position = table.find(Library.Windows, self)
	if position then
		table.remove(Library.Windows, position)
	end
	for _, list in { Library._brandListeners, Library._themeListeners } do
		local index = table.find(list, self._refreshBrand)
		if index then
			table.remove(list, index)
		end
	end
	if self._launcher then
		self._launcher:Destroy()
	end
	self.Frame:Destroy()
	Library:_refreshKeybindList()
end

function Tab:Section(name, options)
	if type(name) == "table" then
		options = name
		name = Util.lowerKeys(name).name
	end
	options = Util.lowerKeys(options)
	local requested = type(options.side) == "string" and string.lower(options.side) or nil
	local side
	if requested == "right" then
		side = "Right"
	elseif requested == "left" then
		side = "Left"
	else
		side = self.Units.Right < self.Units.Left and "Right" or "Left"
	end
	self._sectionCount += 1
	local holder = Util.create("Frame", {
		Name = "Section",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = self._sectionCount,
	})
	Util.list(holder, 8)
	if name and name ~= "" then
		local title = Util.label({
			Name = "Title",
			Text = tostring(name),
			TextSize = 13,
			Size = UDim2.new(1, 0, 0, 16),
			TextTruncate = Enum.TextTruncate.AtEnd,
			LayoutOrder = 1,
			Parent = holder,
		}, { TextColor3 = "SubText" })
		title.FontFace = Fonts.SemiBold
		Util.padding(title, 0, 0, 0, 4)
	end
	local card = Util.create("Frame", {
		Name = "Card",
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 2,
		Parent = holder,
	}, { BackgroundColor3 = "Surface" })
	Util.corner(card, Metrics.CardRadius)
	Util.stroke(card, "Stroke")
	Util.list(card, 0)
	Util.padding(card, 4, 0, 4, 0)
	local section = setmetatable({
		Tab = self,
		Window = self.Window,
		Name = name,
		Side = side,
		Holder = holder,
		Card = card,
		Rows = 0,
		Index = self._sectionCount,
	}, Section)
	table.insert(self.Sections, section)
	self.Units[side] += 1.2
	if self.Window.ColumnCount == 1 then
		holder.Parent = self.Left
	else
		holder.Parent = side == "Right" and self.Right or self.Left
	end
	return section
end

function Section:_row(height, automatic)
	self.Rows += 1
	local row = Util.create("Frame", {
		Name = "Row",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, height),
		AutomaticSize = automatic and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,
		LayoutOrder = self.Rows,
		Parent = self.Card,
	})
	Util.padding(row, 0, Metrics.Inset, 0, Metrics.Inset)
	if self.Rows > 1 then
		Util.create(
			"Frame",
			{ Name = "Divider", Size = UDim2.new(1, 0, 0, 1), Parent = row },
			{ BackgroundColor3 = "Divider" }
		)
	end
	self.Tab.Units[self.Side] += height / Metrics.Row
	return row
end

function Section:_register(label, row)
	local path = {}
	if self.Tab.Category and self.Tab.Category.Name then
		table.insert(path, self.Tab.Category.Name)
	end
	table.insert(path, self.Tab.Name)
	if self.Name and self.Name ~= "" then
		table.insert(path, self.Name)
	end
	table.insert(Library._search, {
		Label = tostring(label),
		Path = table.concat(path, "  /  "),
		Tab = self.Tab,
		Row = row,
		Window = self.Window,
	})
end
local Option = {}
Option.__index = Option

function Option:Get()
	local value = self.Value
	if typeof(value) == "table" then
		return table.clone(value)
	end
	return value
end

function Option:SetVisible(visible)
	self.Row.Visible = visible and true or false
end

function Option:SetLabel(text)
	self.Label = tostring(text)
	if self._labelInstance then
		self._labelInstance.Text = self.Label
	end
end

function Option:OnChanged(fn)
	self._listeners = self._listeners or {}
	table.insert(self._listeners, fn)
	return self
end

function Option:Reset()
	if self.Default ~= nil or self.Type == "Dropdown" or self.Type == "Keybind" then
		self:Set(typeof(self.Default) == "table" and table.clone(self.Default) or self.Default)
	end
end

function Option:_fire(...)
	Util.safeCall(self.Callback, ...)
	if self._listeners then
		for _, listener in self._listeners do
			Util.safeCall(listener, ...)
		end
	end
end

local function deriveFlag(section, label, explicit)
	if type(explicit) == "string" and explicit ~= "" then
		if Library.Options[explicit] then
			warn("[uwukai] duplicate flag '" .. explicit .. "', the newest option replaces it")
		end
		return explicit
	end
	label = tostring(label or "Option")
	local candidates = { label, section.Tab.Name .. " " .. label }
	if section.Name and section.Name ~= "" then
		table.insert(candidates, section.Tab.Name .. " " .. section.Name .. " " .. label)
	end
	for _, candidate in candidates do
		if Library.Options[candidate] == nil then
			return candidate
		end
	end
	local index = 2
	while Library.Options[label .. " " .. index] do
		index += 1
	end
	return label .. " " .. index
end

local function registerOption(section, option, options)
	setmetatable(option, Option)
	option.Section = section
	option.Window = section.Window
	option.Flag = deriveFlag(section, option.Label, options.flag)
	option.NoSave = options.nosave == true or options.save == false
	Library.Options[option.Flag] = option
	Library.Flags[option.Flag] = option:Get()
	if option.Label and option.Label ~= "" then
		section:_register(option.Label, option.Row)
	end
	Library:_attachTooltip(option.Row, options.tooltip or options.description)
	return option
end

local function rowLabel(row, text, properties)
	properties = properties or {}
	properties.Name = "Label"
	properties.Text = tostring(text or "")
	properties.TextSize = properties.TextSize or 14
	properties.TextTruncate = Enum.TextTruncate.AtEnd
	properties.Parent = row
	local label = Util.label(properties, { TextColor3 = properties.ColorKey or "Text" })
	label.FontFace = Fonts.Regular
	return label
end

local function newBind(name, key, mode, window)
	local bind = {
		Name = name,
		Key = key,
		Mode = mode or "Toggle",
		ShowInList = true,
		Active = false,
		Window = window,
	}
	function bind:Press() end
	function bind:Release() end
	function bind:State()
		return false
	end
	table.insert(Library._binds, bind)
	return bind
end

local function keyPill(row, rightOffset)
	local pill = Util.button({
		Name = "Key",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -(rightOffset or 0), 0.5, 0),
		Size = UDim2.fromOffset(0, IsTouch and 28 or 24),
		AutomaticSize = Enum.AutomaticSize.X,
		TextSize = 12,
		Parent = row,
	}, { BackgroundColor3 = "Element", TextColor3 = "SubText" })
	pill.FontFace = Fonts.Medium
	Util.corner(pill, 6)
	Util.padding(pill, 0, 10, 0, 10)
	Util.create("UISizeConstraint", { MinSize = Vector2.new(36, 0), Parent = pill })
	Util.hover(pill, pill, "BackgroundColor3", "Element", "ElementHover")
	return pill
end

local function attachKeyEditing(pill, bind, onChanged)
	local function render()
		pill.Text = Util.keyName(bind.Key)
	end
	render()
	Util.connect(pill.Activated, function()
		if IsTouch and not UserInputService.KeyboardEnabled then
			return
		end
		pill.Text = "..."
		Library:_captureKey(function(changed, key)
			if changed then
				bind.Key = key
				if onChanged then
					onChanged(key)
				end
			end
			render()
			Library:_refreshKeybindList()
		end)
	end)
	if not IsTouch then
		Util.connect(pill.MouseButton2Click, function()
			bind.Mode = bind.Mode == "Hold" and "Toggle" or "Hold"
			if onChanged then
				onChanged(bind.Key)
			end
			Library:Notify(bind.Name, "Keybind mode: " .. bind.Mode, 2)
		end)
	end
	return render
end

local function keybindOption(section, label, bind, render, options)
	local option = {
		Type = "Keybind",
		Label = label,
		Value = bind.Key,
		Default = bind.Key,
		Row = options.row,
		Bind = bind,
	}
	function option:Set(key, silent)
		if type(key) == "string" then
			key = Util.keyFromData({ key = key, type = "KeyCode" })
				or Util.keyFromData({ key = key, type = "UserInputType" })
		end
		local changed = key ~= self.Value
		self.Value = key
		bind.Key = key
		Library.Flags[self.Flag] = key
		render()
		Library:_refreshKeybindList()
		if changed and not silent and options.onchanged then
			Util.safeCall(options.onchanged, key)
		end
	end
	function option:SetMode(mode)
		bind.Mode = mode == "Hold" and "Hold" or (mode == "Press" and "Press" or "Toggle")
	end
	function option:GetKey()
		return bind.Key
	end
	function option:SetKey(key)
		self:Set(key)
	end
	function option:_save()
		return { key = bind.Key and bind.Key.Name or "None", type = Util.keyType(bind.Key), mode = bind.Mode }
	end
	function option:_load(data)
		if type(data) == "table" then
			local normalized = {
				key = data.key or data.Key,
				type = data.type or data.KeyType,
				mode = data.mode or data.Mode,
			}
			if type(normalized.type) == "string" then
				normalized.type = string.gsub(normalized.type, "^Enum%.", "")
			end
			if normalized.mode then
				self:SetMode(normalized.mode)
			end
			self:Set(Util.keyFromData(normalized))
		end
	end
	return option
end

function Section:Toggle(label, default, callback, options)
	if type(label) == "table" then
		options = Util.lowerKeys(label)
		label, default, callback = options.name or options.title, options.default, options.callback
	elseif type(default) == "function" then
		options, callback, default = callback, default, nil
	end
	options = Util.lowerKeys(options)
	if default == nil then
		default = options.default
	end
	label = tostring(label or "Toggle")
	local row = self:_row(Metrics.Row)
	local hit = Util.button({
		Name = "Hit",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(-Metrics.Inset, 0),
		Size = UDim2.new(1, Metrics.Inset * 2, 1, 0),
		ZIndex = 0,
		Parent = row,
	})
	local text = rowLabel(row, label, { Size = UDim2.new(1, -(Metrics.SwitchWidth + 64), 1, 0) })
	local track = Util.create("Frame", {
		Name = "Switch",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(Metrics.SwitchWidth, Metrics.SwitchHeight),
		Parent = row,
	}, { BackgroundColor3 = "Track" })
	Util.pill(track)
	local knobSize = Metrics.SwitchHeight - 4
	local knob = Util.create("Frame", {
		Name = "Knob",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 2, 0.5, 0),
		Size = UDim2.fromOffset(knobSize, knobSize),
		Parent = track,
	}, { BackgroundColor3 = "Knob" })
	Util.pill(knob)
	local toggle = {
		Type = "Toggle",
		Label = label,
		Value = default == true,
		Default = default == true,
		Callback = callback,
		Row = row,
		_labelInstance = text,
	}
	local function render(instant)
		local on = toggle.Value
		Util.setThemed(track, "BackgroundColor3", on and "Primary" or "Track", not instant)
		Util.setThemed(knob, "BackgroundColor3", on and "OnPrimary" or "Knob", not instant)
		Util.setThemed(text, "TextColor3", on and "Text" or "SubText", not instant)
		local target = on and UDim2.new(1, -(knobSize + 2), 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
		if instant then
			knob.Position = target
		else
			Util.tween(knob, { Position = target }, 0.22)
		end
	end
	function toggle:Set(value, silent)
		value = value and true or false
		local changed = value ~= self.Value
		self.Value = value
		Library.Flags[self.Flag] = value
		render(false)
		if self.Bind then
			Library:_refreshKeybindList()
		end
		if changed and not silent then
			self:_fire(value)
		end
	end
	function toggle:Toggle()
		self:Set(not self.Value)
	end
	function toggle:_save()
		return self.Value
	end
	function toggle:_load(data)
		if type(data) == "boolean" then
			self:Set(data)
		end
	end
	function toggle:Keybind(key, mode, bindOptions)
		if typeof(key) == "table" then
			bindOptions = key
			key = nil
		end
		if typeof(mode) == "table" then
			bindOptions = mode
			mode = nil
		end
		bindOptions = Util.lowerKeys(bindOptions)
		key = key or bindOptions.key or bindOptions.default
		mode = mode or bindOptions.mode or "Toggle"
		if self.Bind then
			self.BindOption:Set(key)
			self.BindOption:SetMode(mode)
			return self.BindOption
		end
		local bind = newBind(self.Label, key, mode, self.Window)
		bind.ShowInList = bindOptions.list ~= false
		function bind.Press()
			if bind.Mode == "Hold" then
				toggle:Set(true)
			else
				toggle:Set(not toggle.Value)
			end
		end
		function bind.Release()
			if bind.Mode == "Hold" then
				toggle:Set(false)
			end
		end
		function bind.State()
			return toggle.Value
		end
		local pill = keyPill(row, Metrics.SwitchWidth + 8)
		text.Size = UDim2.new(1, -(Metrics.SwitchWidth + 64), 1, 0)
		local bindOption
		local renderKey = attachKeyEditing(pill, bind, function(newKey)
			if bindOption then
				bindOption.Value = newKey
				Library.Flags[bindOption.Flag] = newKey
			end
		end)
		bindOption = keybindOption(self.Section, self.Label .. " Key", bind, renderKey, { row = row })
		bindOption.Section = self.Section
		setmetatable(bindOption, Option)
		bindOption.Window = self.Window
		bindOption.Flag = deriveFlag(self.Section, self.Label .. " Key", bindOptions.flag or (self.Flag .. " Key"))
		bindOption.NoSave = self.NoSave
		Library.Options[bindOption.Flag] = bindOption
		Library.Flags[bindOption.Flag] = key
		self.Bind = bind
		self.BindOption = bindOption
		Library:_refreshKeybindList()
		return bindOption
	end
	Util.connect(hit.Activated, function()
		toggle:Set(not toggle.Value)
	end)
	registerOption(self, toggle, options)
	render(true)
	local bindKey = options.keybind or options.key
	if typeof(bindKey) == "EnumItem" then
		toggle:Keybind(bindKey, options.mode)
	end
	return toggle
end

local function sliderVisual(row, rowHeight)
	local hit = Util.create("Frame", {
		Name = "Hit",
		BackgroundTransparency = 1,
		Active = true,
		Position = UDim2.new(0, 0, 0, rowHeight - (IsTouch and 34 or 28)),
		Size = UDim2.new(1, 0, 0, IsTouch and 30 or 24),
		Parent = row,
	})
	local track = Util.create("Frame", {
		Name = "Track",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.new(1, 0, 0, Metrics.TrackHeight),
		Parent = hit,
	}, { BackgroundColor3 = "Track" })
	Util.pill(track)
	local fill = Util.create("Frame", {
		Name = "Fill",
		Size = UDim2.fromScale(0, 1),
		Parent = track,
	}, { BackgroundColor3 = "Primary" })
	Util.pill(fill)
	return hit, track, fill
end

local function sliderKnob(track)
	local knob = Util.create("Frame", {
		Name = "Knob",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.fromOffset(Metrics.Knob, Metrics.Knob),
		ZIndex = 2,
		Parent = track,
	}, { BackgroundColor3 = "Primary" })
	Util.pill(knob)
	Util.stroke(knob, "Surface", 2)
	return knob
end

local function sliderValueBox(row)
	local box = Util.create("TextBox", {
		Name = "Value",
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 10),
		Size = UDim2.fromOffset(110, 18),
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Right,
		ClearTextOnFocus = false,
		Text = "",
		Parent = row,
	}, { TextColor3 = "SubText" })
	box.FontFace = Fonts.Medium
	return box
end

local function fractionAt(track, x)
	local width = track.AbsoluteSize.X
	if width <= 0 then
		return 0
	end
	return math.clamp((x - track.AbsolutePosition.X) / width, 0, 1)
end

function Section:Slider(label, minimum, maximum, default, callback, options)
	if type(label) == "table" then
		options = Util.lowerKeys(label)
		label, minimum, maximum, default, callback =
			options.name or options.title, options.min, options.max, options.default, options.callback
	elseif type(default) == "function" then
		options, callback, default = callback, default, nil
	end
	options = Util.lowerKeys(options)
	minimum = tonumber(minimum) or 0
	maximum = tonumber(maximum) or 100
	if maximum < minimum then
		minimum, maximum = maximum, minimum
	end
	local step = tonumber(options.step or options.increment or options.float) or 1
	local suffix = options.suffix and tostring(options.suffix) or ""
	local function normalize(value)
		value = tonumber(value) or minimum
		return math.clamp(Util.round(value, step), minimum, maximum)
	end
	label = tostring(label or "Slider")
	local rowHeight = IsTouch and 66 or 58
	local row = self:_row(rowHeight)
	local text = rowLabel(row, label, { Position = UDim2.fromOffset(0, 10), Size = UDim2.new(1, -110, 0, 18) })
	local valueBox = sliderValueBox(row)
	local hit, track, fill = sliderVisual(row, rowHeight)
	local knob = sliderKnob(track)
	local initial = normalize(default == nil and options.default or default)
	local slider = {
		Type = "Slider",
		Label = label,
		Value = initial,
		Default = initial,
		Min = minimum,
		Max = maximum,
		Step = step,
		Callback = callback,
		Row = row,
		_labelInstance = text,
	}
	local function render(fast)
		local range = maximum - minimum
		local fraction = range > 0 and (slider.Value - minimum) / range or 0
		local duration = fast and 0.06 or 0.16
		Util.tween(fill, { Size = UDim2.fromScale(fraction, 1) }, duration)
		Util.tween(knob, { Position = UDim2.fromScale(fraction, 0.5) }, duration)
		valueBox.Text = Util.formatNumber(slider.Value, step) .. suffix
	end
	function slider:Set(value, silent, fast)
		value = normalize(value)
		local changed = value ~= self.Value
		self.Value = value
		Library.Flags[self.Flag] = value
		render(fast)
		if changed and not silent then
			self:_fire(value)
		end
	end
	function slider:SetRange(newMin, newMax)
		minimum, maximum = tonumber(newMin) or minimum, tonumber(newMax) or maximum
		self.Min, self.Max = minimum, maximum
		self:Set(self.Value)
	end
	function slider:_save()
		return self.Value
	end
	function slider:_load(data)
		if type(data) == "number" then
			self:Set(data)
		end
	end
	local releaseOnly = options.release == true
	local dragStartValue
	local function update(position)
		local value = minimum + fractionAt(track, position.X) * (maximum - minimum)
		slider:Set(value, releaseOnly, true)
	end
	Util.drag(
		hit,
		function(position)
			dragStartValue = slider.Value
			self.Tab.Page.ScrollingEnabled = false
			Util.tween(knob, { Size = UDim2.fromOffset(Metrics.Knob + 4, Metrics.Knob + 4) }, 0.12)
			update(position)
		end,
		update,
		function()
			self.Tab.Page.ScrollingEnabled = true
			Util.tween(knob, { Size = UDim2.fromOffset(Metrics.Knob, Metrics.Knob) }, 0.12)
			if releaseOnly and slider.Value ~= dragStartValue then
				slider:_fire(slider.Value)
			end
		end
	)
	Util.connect(valueBox.FocusLost, function()
		local number = tonumber((string.gsub(valueBox.Text, "[^%d%.%-]", "")))
		if number then
			slider:Set(number)
		end
		render(false)
	end)
	registerOption(self, slider, options)
	render(false)
	return slider
end

function Section:RangeSlider(label, minimum, maximum, low, high, callback, options)
	if type(label) == "table" then
		options = Util.lowerKeys(label)
		label, minimum, maximum = options.name or options.title, options.min, options.max
		low, high, callback = options.defaultmin or options.low, options.defaultmax or options.high, options.callback
	elseif type(low) == "table" then
		local pair = low
		options = callback
		callback = high
		low, high = pair[1] or pair.Min or pair.min, pair[2] or pair.Max or pair.max
	elseif type(low) == "function" then
		callback, options, low, high = low, high, nil, nil
	end
	options = Util.lowerKeys(options)
	minimum = tonumber(minimum) or 0
	maximum = tonumber(maximum) or 100
	if maximum < minimum then
		minimum, maximum = maximum, minimum
	end
	local step = tonumber(options.step or options.increment or options.float) or 1
	local suffix = options.suffix and tostring(options.suffix) or ""
	local gap = tonumber(options.mingap or options.gap) or 0
	local function normalize(value, fallback)
		value = tonumber(value) or fallback
		return math.clamp(Util.round(value, step), minimum, maximum)
	end
	label = tostring(label or "Range")
	local rowHeight = IsTouch and 66 or 58
	local row = self:_row(rowHeight)
	local text = rowLabel(row, label, { Position = UDim2.fromOffset(0, 10), Size = UDim2.new(1, -110, 0, 18) })
	local valueLabel = sliderValueBox(row)
	valueLabel.TextEditable = false
	local hit, track, fill = sliderVisual(row, rowHeight)
	local lowKnob = sliderKnob(track)
	local highKnob = sliderKnob(track)
	local startLow = normalize(low, minimum)
	local startHigh = normalize(high, maximum)
	if startHigh < startLow then
		startLow, startHigh = startHigh, startLow
	end
	local range = {
		Type = "Range",
		Label = label,
		Value = { Min = startLow, Max = startHigh },
		Default = { Min = startLow, Max = startHigh },
		Callback = callback,
		Row = row,
		_labelInstance = text,
	}
	local function render(fast)
		local span = maximum - minimum
		local a = span > 0 and (range.Value.Min - minimum) / span or 0
		local b = span > 0 and (range.Value.Max - minimum) / span or 1
		local duration = fast and 0.06 or 0.16
		Util.tween(fill, { Position = UDim2.fromScale(a, 0), Size = UDim2.fromScale(b - a, 1) }, duration)
		Util.tween(lowKnob, { Position = UDim2.fromScale(a, 0.5) }, duration)
		Util.tween(highKnob, { Position = UDim2.fromScale(b, 0.5) }, duration)
		valueLabel.Text = Util.formatNumber(range.Value.Min, step)
			.. " - "
			.. Util.formatNumber(range.Value.Max, step)
			.. suffix
	end
	function range:Set(newLow, newHigh, silent, fast)
		if type(newLow) == "table" then
			silent, fast = newHigh, silent
			newLow, newHigh = newLow[1] or newLow.Min or newLow.min, newLow[2] or newLow.Max or newLow.max
		end
		local a = normalize(newLow, self.Value.Min)
		local b = normalize(newHigh, self.Value.Max)
		if b < a then
			a, b = b, a
		end
		if b - a < gap then
			b = math.min(maximum, a + gap)
			a = math.max(minimum, b - gap)
		end
		local changed = a ~= self.Value.Min or b ~= self.Value.Max
		self.Value = { Min = a, Max = b }
		Library.Flags[self.Flag] = { Min = a, Max = b }
		render(fast)
		if changed and not silent then
			self:_fire(a, b)
		end
	end
	function range:Get()
		return self.Value.Min, self.Value.Max
	end
	function range:_save()
		return { min = self.Value.Min, max = self.Value.Max }
	end
	function range:_load(data)
		if type(data) == "table" then
			self:Set(data.min or data.Min, data.max or data.Max)
		end
	end
	local active
	local function update(position)
		local value = minimum + fractionAt(track, position.X) * (maximum - minimum)
		if active == "Min" then
			range:Set(math.min(value, range.Value.Max - gap), range.Value.Max, false, true)
		else
			range:Set(range.Value.Min, math.max(value, range.Value.Min + gap), false, true)
		end
	end
	Util.drag(
		hit,
		function(position)
			local value = minimum + fractionAt(track, position.X) * (maximum - minimum)
			active = math.abs(value - range.Value.Min) <= math.abs(value - range.Value.Max) and "Min" or "Max"
			if range.Value.Min == range.Value.Max then
				active = value < range.Value.Min and "Min" or "Max"
			end
			self.Tab.Page.ScrollingEnabled = false
			update(position)
		end,
		update,
		function()
			self.Tab.Page.ScrollingEnabled = true
		end
	)
	registerOption(self, range, options)
	Library.Flags[range.Flag] = { Min = startLow, Max = startHigh }
	render(false)
	return range
end

function Section:Range(...)
	return self:RangeSlider(...)
end

local function sameValue(a, b)
	return a == b or (a ~= nil and b ~= nil and tostring(a) == tostring(b))
end

local function findIn(list, value)
	for index, item in list do
		if sameValue(item, value) then
			return index, item
		end
	end
	return nil
end

function Section:Dropdown(label, list, a, b, c)
	local options, default, callback = nil, nil, nil
	if type(label) == "table" then
		options = Util.lowerKeys(label)
		label = options.name or options.title
		list = options.options or options.values or options.list
		default = options.default
		callback = options.callback
	else
		for _, argument in { a, b, c } do
			if type(argument) == "function" then
				callback = argument
			elseif type(argument) == "table" then
				if Util.isArray(argument) then
					default = argument
				else
					options = argument
				end
			elseif argument ~= nil then
				default = argument
			end
		end
	end
	options = Util.lowerKeys(options)
	if default == nil then
		default = options.default
	end
	local multi = options.multi == true or options.multiselect == true
	local allowNone = options.allownone == true or multi
	list = type(list) == "table" and table.clone(list) or {}
	label = tostring(label or "Dropdown")
	local hasLabel = label ~= ""
	local fieldTop = hasLabel and 34 or 6
	local rowHeight = fieldTop + Metrics.Field + 8
	local row = self:_row(rowHeight)
	local text
	if hasLabel then
		text = rowLabel(row, label, { Position = UDim2.fromOffset(0, 10), Size = UDim2.new(1, 0, 0, 18) })
	end
	local field = Util.button({
		Name = "Field",
		Position = UDim2.fromOffset(0, fieldTop),
		Size = UDim2.new(1, 0, 0, Metrics.Field),
		Parent = row,
	}, { BackgroundColor3 = "Element" })
	Util.corner(field, Metrics.ControlRadius)
	local valueLabel = Util.label({
		Name = "Value",
		TextSize = 13,
		Position = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -40, 1, 0),
		TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = field,
	}, { TextColor3 = "Text" })
	local chevron = Util.icon("chevron-down", {
		Name = "Chevron",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		Size = UDim2.fromOffset(16, 16),
		Parent = field,
	}, "Muted")
	Util.hover(field, field, "BackgroundColor3", "Element", "ElementHover")

	local dropdown = {
		Type = "Dropdown",
		Label = label,
		Multi = multi,
		List = list,
		Callback = callback,
		Row = row,
		_labelInstance = text,
	}
	local function clean(value)
		if multi then
			local result = {}
			local source = value
			if type(value) ~= "table" then
				source = value ~= nil and { value } or {}
			elseif not Util.isArray(value) then
				source = {}
				for key, enabled in value do
					if enabled then
						table.insert(source, key)
					end
				end
			end
			for _, item in list do
				if findIn(source, item) then
					table.insert(result, item)
				end
			end
			return result
		end
		if value == nil or value == false then
			return nil
		end
		local _, item = findIn(list, value)
		return item
	end
	local function equal(x, y)
		if multi then
			if #x ~= #y then
				return false
			end
			for index = 1, #x do
				if not sameValue(x[index], y[index]) then
					return false
				end
			end
			return true
		end
		return sameValue(x, y)
	end
	local function display()
		if multi then
			if #dropdown.Value == 0 then
				return "None", false
			end
			local names = {}
			for _, item in dropdown.Value do
				table.insert(names, tostring(item))
			end
			return table.concat(names, ", "), true
		end
		if dropdown.Value == nil then
			return "None", false
		end
		return tostring(dropdown.Value), true
	end
	local popupRefresh
	local function render()
		local shown, hasValue = display()
		valueLabel.Text = shown
		Util.setThemed(valueLabel, "TextColor3", hasValue and "Text" or "Muted")
		if popupRefresh then
			popupRefresh()
		end
	end
	dropdown.Value = clean(default)
	dropdown.Default = multi and table.clone(dropdown.Value) or dropdown.Value
	function dropdown:Set(value, silent)
		local cleaned = clean(value)
		local changed = not equal(cleaned, self.Value)
		self.Value = cleaned
		Library.Flags[self.Flag] = multi and table.clone(cleaned) or cleaned
		render()
		if changed and not silent then
			self:_fire(multi and table.clone(cleaned) or cleaned)
		end
	end
	function dropdown:Refresh(newList, keepSelection)
		list = type(newList) == "table" and table.clone(newList) or {}
		self.List = list
		local previous = self.Value
		local nextValue
		if keepSelection == false then
			nextValue = clean(self.Default)
		else
			nextValue = clean(previous)
			local empty = (multi and #nextValue == 0) or (not multi and nextValue == nil)
			if empty then
				nextValue = clean(self.Default)
			end
		end
		self:Set(nextValue)
		if Library._popup and Library._popup.Owner == self then
			Library:_closePopup()
		end
	end
	function dropdown:SetValues(newList)
		self:Refresh(newList)
	end
	function dropdown:Add(item)
		local copy = table.clone(list)
		table.insert(copy, item)
		self:Refresh(copy)
	end
	function dropdown:Remove(item)
		local copy = table.clone(list)
		local index = findIn(copy, item)
		if index then
			table.remove(copy, index)
		end
		self:Refresh(copy)
	end
	function dropdown:IsSelected(item)
		if multi then
			return findIn(self.Value, item) ~= nil
		end
		return sameValue(self.Value, item)
	end
	function dropdown:_save()
		if multi then
			local result = {}
			for _, item in self.Value do
				table.insert(result, item)
			end
			return result
		end
		if self.Value == nil then
			return false
		end
		return self.Value
	end
	function dropdown:_load(data)
		if multi then
			if type(data) == "table" then
				self:Set(data)
			end
		else
			self:Set(data)
		end
	end
	function dropdown:Open()
		local width = math.max(180, math.floor(field.AbsoluteSize.X / Library.Scale))
		Library:_openPopup(field, width, function(panel, popup)
			popup.Owner = dropdown
			Util.list(panel, 6)
			Util.padding(panel, 6, 6, 6, 6)
			local searchBox
			if #list > 8 or options.search then
				local holder = Util.create(
					"Frame",
					{ Name = "Search", Size = UDim2.new(1, 0, 0, Metrics.Field), LayoutOrder = 1, Parent = panel },
					{ BackgroundColor3 = "Element" }
				)
				Util.corner(holder, Metrics.ControlRadius)
				Util.icon(
					"search",
					{ Position = UDim2.new(0, 10, 0.5, -7), Size = UDim2.fromOffset(14, 14), Parent = holder },
					"Muted"
				)
				searchBox = Util.create("TextBox", {
					Name = "Input",
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(32, 0),
					Size = UDim2.new(1, -40, 1, 0),
					Text = "",
					PlaceholderText = "Search",
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					ClearTextOnFocus = false,
					Parent = holder,
				}, { TextColor3 = "Text", PlaceholderColor3 = "Muted" })
			end
			local height = math.min(#list * (Metrics.Option + 2) + 2, IsTouch and 280 or 240)
			local scroller = Util.create("ScrollingFrame", {
				Name = "Options",
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, math.max(height, Metrics.Option)),
				CanvasSize = UDim2.new(),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				ScrollingDirection = Enum.ScrollingDirection.Y,
				ScrollBarThickness = IsTouch and 0 or 3,
				LayoutOrder = 2,
				Parent = panel,
			}, { ScrollBarImageColor3 = "Track" })
			Util.list(scroller, 2)
			local entries = {}
			for index, item in list do
				local option = Util.button({
					Name = "Option",
					Size = UDim2.new(1, 0, 0, Metrics.Option),
					BackgroundTransparency = 1,
					LayoutOrder = index,
					Parent = scroller,
				}, { BackgroundColor3 = "Element" })
				Util.corner(option, 6)
				local optionLabel = Util.label(
					{
						Text = tostring(item),
						TextSize = 13,
						Position = UDim2.fromOffset(10, 0),
						Size = UDim2.new(1, -40, 1, 0),
						TextTruncate = Enum.TextTruncate.AtEnd,
						Parent = option,
					},
					{ TextColor3 = "SubText" }
				)
				local check = Util.icon(
					"check",
					{
						AnchorPoint = Vector2.new(1, 0.5),
						Position = UDim2.new(1, -10, 0.5, 0),
						Size = UDim2.fromOffset(14, 14),
						Parent = option,
					},
					"Primary"
				)
				entries[index] = { Button = option, Label = optionLabel, Check = check, Item = item }
				if not IsTouch then
					Util.connect(option.MouseEnter, function()
						Util.tween(option, { BackgroundTransparency = 0 }, 0.1)
					end)
					Util.connect(option.MouseLeave, function()
						Util.tween(option, { BackgroundTransparency = 1 }, 0.1)
					end)
				end
				option.Activated:Connect(function()
					if multi then
						local current = table.clone(dropdown.Value)
						local found = findIn(current, item)
						if found then
							table.remove(current, found)
						else
							table.insert(current, item)
						end
						dropdown:Set(current)
					else
						if sameValue(dropdown.Value, item) and allowNone then
							dropdown:Set(nil)
						else
							dropdown:Set(item)
						end
						Library:_closePopup()
					end
				end)
			end
			popupRefresh = function()
				for _, entry in entries do
					local selected = dropdown:IsSelected(entry.Item)
					entry.Check.Visible = selected
					Util.setThemed(entry.Label, "TextColor3", selected and "Text" or "SubText")
					entry.Label.FontFace = selected and Fonts.Medium or Fonts.Regular
				end
			end
			popupRefresh()
			if searchBox then
				searchBox:GetPropertyChangedSignal("Text"):Connect(function()
					local query = string.lower(searchBox.Text)
					for _, entry in entries do
						entry.Button.Visible = query == ""
							or string.find(string.lower(tostring(entry.Item)), query, 1, true) ~= nil
					end
				end)
			end
			Util.tween(chevron, { Rotation = 180 }, 0.18)
			popup.OnClose = function()
				popupRefresh = nil
				Util.tween(chevron, { Rotation = 0 }, 0.18)
			end
		end)
	end
	Util.connect(field.Activated, function()
		if Library._popup and Library._popup.Owner == dropdown then
			Library:_closePopup()
		else
			dropdown:Open()
		end
	end)
	registerOption(self, dropdown, options)
	render()
	return dropdown
end

function Section:Button(label, callback, options)
	if type(label) == "table" then
		options = Util.lowerKeys(label)
		label, callback = options.name or options.title, options.callback
	end
	options = Util.lowerKeys(options)
	label = tostring(label or "Button")
	local row = self:_row(Metrics.Row + 4)
	local primary = options.primary == true or options.style == "primary"
	local danger = options.danger == true
	local button = Util.button({
		Name = "Button",
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.new(1, 0, 0, Metrics.Field),
		Text = label,
		TextSize = 14,
		Parent = row,
	}, { BackgroundColor3 = primary and "Primary" or "Element", TextColor3 = primary and "OnPrimary" or "Text" })
	button.FontFace = Fonts.Medium
	Util.corner(button, Metrics.ControlRadius)
	local pressScale = Util.create("UIScale", { Parent = button })
	if not primary then
		Util.hover(button, button, "BackgroundColor3", "Element", "ElementHover")
	end
	local object = { Type = "Button", Label = label, Callback = callback, Row = row, _labelInstance = button }
	setmetatable(object, Option)
	local armed = false
	function object:Press()
		if options.confirm and not armed then
			armed = true
			button.Text = "Tap again to confirm"
			Util.setThemed(button, "TextColor3", danger and "Accent" or "SubText")
			task.delay(2.5, function()
				if armed then
					armed = false
					button.Text = self.Label
					Util.setThemed(button, "TextColor3", primary and "OnPrimary" or "Text")
				end
			end)
			return
		end
		if armed then
			armed = false
			button.Text = self.Label
			Util.setThemed(button, "TextColor3", primary and "OnPrimary" or "Text")
		end
		Util.tween(pressScale, { Scale = 0.98 }, 0.06).Completed:Connect(function()
			Util.tween(pressScale, { Scale = 1 }, 0.14)
		end)
		Util.safeCall(self.Callback)
	end
	function object:SetText(text)
		self:SetLabel(text)
	end
	function object:Get()
		return nil
	end
	function object:Set() end
	Util.connect(button.Activated, function()
		object:Press()
	end)
	object.Section = self
	object.Window = self.Window
	self:_register(label, row)
	Library:_attachTooltip(button, options.tooltip or options.description)
	return object
end

function Section:Textbox(label, default, callback, options)
	if type(label) == "table" then
		options = Util.lowerKeys(label)
		label, default, callback = options.name or options.title, options.default, options.callback
	elseif type(default) == "function" then
		options, callback, default = callback, default, nil
	end
	options = Util.lowerKeys(options)
	if default == nil then
		default = options.default
	end
	default = default ~= nil and tostring(default) or ""
	label = label and tostring(label) or ""
	local numeric = options.numeric == true
	local row = self:_row(Metrics.Row + 4)
	local text
	local box = Util.create("Frame", {
		Name = "Box",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = label ~= "" and UDim2.new(0.5, 0, 0, Metrics.Field) or UDim2.new(1, 0, 0, Metrics.Field),
		Parent = row,
	}, { BackgroundColor3 = "Element" })
	Util.corner(box, Metrics.ControlRadius)
	local focusStroke = Util.stroke(box, "Accent")
	focusStroke.Transparency = 1
	if label ~= "" then
		text = rowLabel(row, label, { Size = UDim2.new(0.5, -12, 1, 0) })
	end
	local input = Util.create("TextBox", {
		Name = "Input",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(10, 0),
		Size = UDim2.new(1, -20, 1, 0),
		Text = default,
		PlaceholderText = tostring(options.placeholder or ""),
		TextSize = 13,
		TextXAlignment = label ~= "" and Enum.TextXAlignment.Left or Enum.TextXAlignment.Left,
		ClearTextOnFocus = options.clearonfocus == true,
		ClipsDescendants = true,
		Parent = box,
	}, { TextColor3 = "Text", PlaceholderColor3 = "Muted" })
	local textbox = {
		Type = "Textbox",
		Label = label,
		Value = default,
		Default = default,
		Callback = callback,
		Row = row,
		Input = input,
		_labelInstance = text,
	}
	local function output(value)
		if numeric then
			return tonumber(value) or 0
		end
		return value
	end
	function textbox:Set(value, silent)
		value = tostring(value == nil and "" or value)
		if numeric then
			value = string.gsub(value, "[^%d%.%-]", "")
		end
		local changed = value ~= self.Value
		self.Value = value
		Library.Flags[self.Flag] = value
		if input.Text ~= value then
			input.Text = value
		end
		if changed and not silent then
			self:_fire(output(value))
		end
	end
	function textbox:Get()
		return output(self.Value)
	end
	function textbox:Focus()
		input:CaptureFocus()
	end
	function textbox:_save()
		return self.Value
	end
	function textbox:_load(data)
		if type(data) == "string" or type(data) == "number" then
			self:Set(tostring(data))
		end
	end
	Util.connect(input:GetPropertyChangedSignal("Text"), function()
		if numeric then
			local filtered = string.gsub(input.Text, "[^%d%.%-]", "")
			if filtered ~= input.Text then
				input.Text = filtered
				return
			end
		end
		if options.live then
			textbox:Set(input.Text)
		end
	end)
	Util.connect(input.Focused, function()
		Util.tween(focusStroke, { Transparency = 0.2 }, 0.14)
	end)
	Util.connect(input.FocusLost, function()
		Util.tween(focusStroke, { Transparency = 1 }, 0.14)
		textbox:Set(input.Text)
	end)
	Util.connect(box.InputBegan, function(inputObject)
		if inputObject.UserInputType == Enum.UserInputType.Touch then
			input:CaptureFocus()
		end
	end)
	registerOption(self, textbox, options)
	if label == "" and options.placeholder then
		self:_register(tostring(options.placeholder), row)
	end
	return textbox
end

function Section:Input(...)
	return self:Textbox(...)
end

function Section:Keybind(label, default, callback, options)
	if type(label) == "table" then
		options = Util.lowerKeys(label)
		label, default, callback = options.name or options.title, options.default, options.callback
	elseif type(default) == "function" then
		options, callback, default = callback, default, nil
	end
	options = Util.lowerKeys(options)
	if default == nil then
		default = options.default
	end
	if type(default) == "string" then
		default = Util.keyFromData({ key = default, type = "KeyCode" })
	end
	label = tostring(label or "Keybind")
	local row = self:_row(Metrics.Row)
	local text = rowLabel(row, label, { Size = UDim2.new(1, -96, 1, 0) })
	local pill = keyPill(row, 0)
	local bind = newBind(label, default, options.mode or "Toggle", self.Window)
	bind.ShowInList = options.list == true
	local state = false
	function bind.Press()
		if bind.Mode == "Hold" then
			state = true
			Util.safeCall(callback, true)
		elseif bind.Mode == "Press" then
			Util.safeCall(callback, bind.Key)
		else
			state = not state
			Util.safeCall(callback, state)
		end
		Library:_refreshKeybindList()
	end
	function bind.Release()
		if bind.Mode == "Hold" then
			state = false
			Util.safeCall(callback, false)
			Library:_refreshKeybindList()
		end
	end
	function bind.State()
		return state
	end
	if options.passive then
		local index = table.find(Library._binds, bind)
		if index then
			table.remove(Library._binds, index)
		end
	end
	local option
	local render = attachKeyEditing(pill, bind, function(key)
		if option then
			option.Value = key
			Library.Flags[option.Flag] = key
			if options.onchanged then
				Util.safeCall(options.onchanged, key)
			end
		end
	end)
	option = keybindOption(self, label, bind, render, { row = row, onchanged = options.onchanged })
	option.Callback = callback
	option._labelInstance = text
	registerOption(self, option, options)
	Library:_refreshKeybindList()
	return option
end

local HUE_SEQUENCE = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)),
	ColorSequenceKeypoint.new(1 / 6, Color3.fromHSV(1 / 6, 1, 1)),
	ColorSequenceKeypoint.new(2 / 6, Color3.fromHSV(2 / 6, 1, 1)),
	ColorSequenceKeypoint.new(3 / 6, Color3.fromHSV(3 / 6, 1, 1)),
	ColorSequenceKeypoint.new(4 / 6, Color3.fromHSV(4 / 6, 1, 1)),
	ColorSequenceKeypoint.new(5 / 6, Color3.fromHSV(5 / 6, 1, 1)),
	ColorSequenceKeypoint.new(1, Color3.fromHSV(1, 1, 1)),
})

local function parseColor(value)
	if typeof(value) == "Color3" then
		return value
	end
	if type(value) == "string" then
		local ok, color = pcall(Color3.fromHex, (string.gsub(value, "#", "")))
		if ok then
			return color
		end
	end
	return nil
end

function Section:Colorpicker(label, default, callback, options)
	if type(label) == "table" then
		options = Util.lowerKeys(label)
		label, default, callback = options.name or options.title, options.default, options.callback
	elseif type(default) == "function" then
		options, callback, default = callback, default, nil
	end
	options = Util.lowerKeys(options)
	label = tostring(label or "Color")
	local color = parseColor(default) or parseColor(options.default) or Library.Theme.Accent
	local useAlpha = type(options.alpha) == "number" or options.transparency ~= nil
	local alpha = math.clamp(tonumber(options.alpha or options.transparency) or 0, 0, 1)
	local row = self:_row(Metrics.Row)
	local hit = Util.button({
		Name = "Hit",
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(-Metrics.Inset, 0),
		Size = UDim2.new(1, Metrics.Inset * 2, 1, 0),
		ZIndex = 0,
		Parent = row,
	})
	local text = rowLabel(row, label, { Size = UDim2.new(1, -48, 1, 0) })
	local swatchSize = IsTouch and 28 or 22
	local swatch = Util.button({
		Name = "Swatch",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(swatchSize, swatchSize),
		BackgroundColor3 = color,
		Parent = row,
	})
	Util.pill(swatch)
	Util.stroke(swatch, "Stroke", 2)
	local hue, saturation, brightness = color:ToHSV()
	local picker = {
		Type = "Color",
		Label = label,
		Value = color,
		Alpha = alpha,
		Default = color,
		DefaultAlpha = alpha,
		Callback = callback,
		Row = row,
		_labelInstance = text,
	}
	local popupParts
	local function renderPopup()
		if not popupParts then
			return
		end
		popupParts.Field.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
		popupParts.FieldCursor.Position = UDim2.fromScale(saturation, 1 - brightness)
		popupParts.HueCursor.Position = UDim2.fromScale(hue, 0.5)
		popupParts.Preview.BackgroundColor3 = picker.Value
		popupParts.Preview.BackgroundTransparency = picker.Alpha
		if popupParts.AlphaBar then
			popupParts.AlphaBar.BackgroundColor3 = picker.Value
			popupParts.AlphaCursor.Position = UDim2.fromScale(picker.Alpha, 0.5)
		end
		if not popupParts.Hex:IsFocused() then
			popupParts.Hex.Text = "#" .. string.upper(picker.Value:ToHex())
		end
	end
	local function render()
		swatch.BackgroundColor3 = picker.Value
		swatch.BackgroundTransparency = picker.Alpha * 0.85
		renderPopup()
	end
	local function commit()
		local newColor = Color3.fromHSV(hue, saturation, brightness)
		local changed = newColor:ToHex() ~= picker.Value:ToHex()
		picker.Value = newColor
		Library.Flags[picker.Flag] = newColor
		render()
		return changed
	end
	function picker:Set(value, newAlpha, silent)
		local parsed = parseColor(value) or self.Value
		local previousHex, previousAlpha = self.Value:ToHex(), self.Alpha
		hue, saturation, brightness = parsed:ToHSV()
		self.Value = parsed
		if type(newAlpha) == "number" then
			self.Alpha = math.clamp(newAlpha, 0, 1)
		end
		Library.Flags[self.Flag] = parsed
		render()
		if not silent and (parsed:ToHex() ~= previousHex or self.Alpha ~= previousAlpha) then
			self:_fire(parsed, self.Alpha)
		end
	end
	function picker:Reset()
		self:Set(self.Default, self.DefaultAlpha)
	end
	function picker:GetHex()
		return "#" .. string.upper(self.Value:ToHex())
	end
	function picker:_save()
		return { hex = self.Value:ToHex(), alpha = self.Alpha }
	end
	function picker:_load(data)
		if type(data) == "table" then
			self:Set(data.hex or data.__color, tonumber(data.alpha or data.__alpha))
		elseif type(data) == "string" then
			self:Set(data)
		end
	end
	local function open()
		Library:_openPopup(swatch, 240, function(panel, popup)
			popup.Owner = picker
			popup.AlignRight = true
			Util.list(panel, 10)
			Util.padding(panel, 12, 12, 12, 12)
			local field = Util.create(
				"Frame",
				{ Name = "Field", Active = true, Size = UDim2.new(1, 0, 0, 140), LayoutOrder = 1, Parent = panel }
			)
			Util.corner(field, Metrics.ControlRadius)
			local white = Util.create(
				"Frame",
				{ Name = "White", BackgroundColor3 = Color3.new(1, 1, 1), Size = UDim2.fromScale(1, 1), Parent = field }
			)
			Util.corner(white, Metrics.ControlRadius)
			Util.create(
				"UIGradient",
				{
					Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0),
						NumberSequenceKeypoint.new(1, 1),
					}),
					Parent = white,
				}
			)
			local black = Util.create(
				"Frame",
				{ Name = "Black", BackgroundColor3 = Color3.new(0, 0, 0), Size = UDim2.fromScale(1, 1), Parent = field }
			)
			Util.corner(black, Metrics.ControlRadius)
			Util.create(
				"UIGradient",
				{
					Rotation = 90,
					Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 1),
						NumberSequenceKeypoint.new(1, 0),
					}),
					Parent = black,
				}
			)
			local fieldCursor = Util.create(
				"Frame",
				{
					Name = "Cursor",
					AnchorPoint = Vector2.new(0.5, 0.5),
					BackgroundTransparency = 1,
					Size = UDim2.fromOffset(14, 14),
					ZIndex = 3,
					Parent = field,
				}
			)
			Util.pill(fieldCursor)
			Util.create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 2, Parent = fieldCursor })
			local hueBar = Util.create(
				"Frame",
				{
					Name = "Hue",
					Active = true,
					BackgroundColor3 = Color3.new(1, 1, 1),
					Size = UDim2.new(1, 0, 0, IsTouch and 16 or 12),
					LayoutOrder = 2,
					Parent = panel,
				}
			)
			Util.pill(hueBar)
			Util.create("UIGradient", { Color = HUE_SEQUENCE, Parent = hueBar })
			local hueCursor = Util.create(
				"Frame",
				{
					Name = "Cursor",
					AnchorPoint = Vector2.new(0.5, 0.5),
					BackgroundColor3 = Color3.new(1, 1, 1),
					Size = UDim2.new(0, 6, 1, 6),
					Parent = hueBar,
				}
			)
			Util.pill(hueCursor)
			Util.stroke(hueCursor, "Shadow", 1)
			local alphaBar, alphaCursor
			if useAlpha then
				alphaBar = Util.create(
					"Frame",
					{
						Name = "Alpha",
						Active = true,
						Size = UDim2.new(1, 0, 0, IsTouch and 16 or 12),
						LayoutOrder = 3,
						Parent = panel,
					}
				)
				Util.pill(alphaBar)
				Util.stroke(alphaBar, "Stroke")
				Util.create(
					"UIGradient",
					{
						Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 0),
							NumberSequenceKeypoint.new(1, 1),
						}),
						Parent = alphaBar,
					}
				)
				alphaCursor = Util.create(
					"Frame",
					{
						Name = "Cursor",
						AnchorPoint = Vector2.new(0.5, 0.5),
						BackgroundColor3 = Color3.new(1, 1, 1),
						Size = UDim2.new(0, 6, 1, 6),
						Parent = alphaBar,
					}
				)
				Util.pill(alphaCursor)
				Util.stroke(alphaCursor, "Shadow", 1)
			end
			local bottom = Util.create(
				"Frame",
				{
					Name = "Bottom",
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, Metrics.Field),
					LayoutOrder = 4,
					Parent = panel,
				}
			)
			local hexHolder = Util.create(
				"Frame",
				{ Name = "HexBox", Size = UDim2.new(1, -(Metrics.Field + 8), 1, 0), Parent = bottom },
				{ BackgroundColor3 = "Element" }
			)
			Util.corner(hexHolder, Metrics.ControlRadius)
			local hex = Util.create("TextBox", {
				Name = "Hex",
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(10, 0),
				Size = UDim2.new(1, -20, 1, 0),
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left,
				ClearTextOnFocus = false,
				Text = "",
				Parent = hexHolder,
			}, { TextColor3 = "Text", PlaceholderColor3 = "Muted" })
			hex.FontFace = Fonts.Medium
			local preview = Util.create(
				"Frame",
				{
					Name = "Preview",
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.fromScale(1, 0),
					Size = UDim2.fromOffset(Metrics.Field, Metrics.Field),
					Parent = bottom,
				}
			)
			Util.corner(preview, Metrics.ControlRadius)
			Util.stroke(preview, "Stroke")
			popupParts = {
				Field = field,
				FieldCursor = fieldCursor,
				HueCursor = hueCursor,
				Hex = hex,
				Preview = preview,
				AlphaBar = alphaBar,
				AlphaCursor = alphaCursor,
			}
			local function fieldAt(position)
				saturation = fractionAt(field, position.X)
				local heightPx = field.AbsoluteSize.Y
				brightness = heightPx > 0 and 1 - math.clamp((position.Y - field.AbsolutePosition.Y) / heightPx, 0, 1)
					or brightness
				if commit() then
					picker:_fire(picker.Value, picker.Alpha)
				end
			end
			local function hueAt(position)
				hue = math.clamp(fractionAt(hueBar, position.X), 0, 0.9999)
				if commit() then
					picker:_fire(picker.Value, picker.Alpha)
				end
			end
			Util.drag(field, fieldAt, fieldAt)
			Util.drag(hueBar, hueAt, hueAt)
			if alphaBar then
				local function alphaAt(position)
					local newAlpha = Util.round(fractionAt(alphaBar, position.X), 0.01)
					if newAlpha ~= picker.Alpha then
						picker.Alpha = newAlpha
						render()
						picker:_fire(picker.Value, picker.Alpha)
					end
				end
				Util.drag(alphaBar, alphaAt, alphaAt)
			end
			hex.FocusLost:Connect(function()
				local parsed = parseColor(hex.Text)
				if parsed then
					picker:Set(parsed)
				else
					renderPopup()
				end
			end)
			renderPopup()
			popup.OnClose = function()
				popupParts = nil
			end
		end)
	end
	Util.connect(swatch.Activated, open)
	Util.connect(hit.Activated, open)
	registerOption(self, picker, options)
	render()
	return picker
end

function Section:ColorPicker(...)
	return self:Colorpicker(...)
end

function Section:Label(text, options)
	options = Util.lowerKeys(options)
	local row = self:_row(0, true)
	local label = Util.label({
		Name = "Text",
		Text = tostring(text or ""),
		TextSize = 13,
		TextWrapped = true,
		RichText = options.rich == true,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextYAlignment = Enum.TextYAlignment.Top,
		Parent = row,
	}, { TextColor3 = "SubText" })
	Util.padding(label, 10, 0, 10, 0)
	local object = setmetatable({ Type = "Label", Label = tostring(text or ""), Row = row }, Option)
	function object:Set(value)
		self.Label = tostring(value)
		label.Text = self.Label
	end
	function object:Get()
		return self.Label
	end
	return object
end

function Section:Paragraph(title, body, options)
	if type(title) == "table" then
		local source = Util.lowerKeys(title)
		title, body, options = source.title or source.name, source.content or source.body or source.text, source
	end
	local row = self:_row(0, true)
	local column = Util.create("Frame", {
		Name = "Paragraph",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = row,
	})
	Util.list(column, 4)
	Util.padding(column, 10, 0, 12, 0)
	local titleLabel = Util.label({
		Name = "Title",
		Text = tostring(title or ""),
		TextSize = 14,
		Size = UDim2.new(1, 0, 0, 18),
		LayoutOrder = 1,
		Parent = column,
	})
	titleLabel.FontFace = Fonts.SemiBold
	local bodyLabel = Util.label({
		Name = "Body",
		Text = tostring(body or ""),
		TextSize = 13,
		TextWrapped = true,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextYAlignment = Enum.TextYAlignment.Top,
		LayoutOrder = 2,
		Parent = column,
	}, { TextColor3 = "SubText" })
	local object = setmetatable({ Type = "Paragraph", Label = tostring(title or ""), Row = row }, Option)
	function object:SetTitle(value)
		titleLabel.Text = tostring(value)
	end
	function object:SetContent(value)
		bodyLabel.Text = tostring(value)
	end
	function object:Set(newTitle, newBody)
		if newTitle ~= nil then
			self:SetTitle(newTitle)
		end
		if newBody ~= nil then
			self:SetContent(newBody)
		end
	end
	function object:Get()
		return titleLabel.Text, bodyLabel.Text
	end
	if title and title ~= "" then
		self:_register(tostring(title), row)
	end
	return object
end

function Section:Divider()
	local row = self:_row(9)
	return setmetatable({ Type = "Divider", Row = row }, Option)
end
local function sanitizeName(name)
	name = string.gsub(tostring(name or ""), "[^%w _%-]", "")
	name = string.gsub(name, "^%s+", "")
	name = string.gsub(name, "%s+$", "")
	return name
end

function Library:_configPath(name)
	return self.Folder .. "/configs/" .. name .. ".json"
end

function Library:GetConfig()
	local flags = {}
	for flag, option in self.Options do
		if not option.NoSave and option._save then
			local ok, value = pcall(option._save, option)
			if ok and value ~= nil then
				flags[flag] = value
			end
		end
	end
	return HttpService:JSONEncode({
		version = 1,
		theme = self.ThemeName,
		created = os.date("%Y-%m-%d %H:%M"),
		flags = flags,
	})
end

function Library:ApplyConfig(source)
	local ok, data = pcall(function()
		return HttpService:JSONDecode(source)
	end)
	if not ok or type(data) ~= "table" then
		return false, "invalid config"
	end
	local flags = data.flags
	if type(flags) ~= "table" then
		flags = data
	end
	self._loading = true
	local theme = data.theme or data.__theme
	if type(theme) == "string" and Themes[theme] then
		self:SetTheme(theme)
		for _, window in self.Windows do
			if window._themeDropdown then
				window._themeDropdown:Set(theme, true)
			end
		end
	end
	local applied = 0
	for flag, value in flags do
		local option = self.Options[flag]
		if option and not option.NoSave and option._load then
			local loaded, err = pcall(option._load, option, value)
			if loaded then
				applied += 1
			else
				warn("[uwukai] could not load flag '" .. tostring(flag) .. "': " .. tostring(err))
			end
		end
	end
	self._loading = false
	self:_refreshKeybindList()
	return true, applied
end

function Library:LoadConfig(name)
	if type(name) == "string" and string.find(name, "^%s*{") then
		return self:ApplyConfig(name)
	end
	name = sanitizeName(name)
	if name == "" or not (isfile and readfile) then
		return false, "no config"
	end
	local path = self:_configPath(name)
	local exists = pcall(function()
		assert(isfile(path))
	end)
	if not exists then
		return false, "missing"
	end
	local ok, source = pcall(readfile, path)
	if not ok then
		return false, "unreadable"
	end
	return self:ApplyConfig(source)
end

function Library:SaveConfig(name)
	name = sanitizeName(name)
	if name == "" or not writefile then
		return false
	end
	Util.ensureFolders()
	return (pcall(writefile, self:_configPath(name), self:GetConfig()))
end

function Library:DeleteConfig(name)
	name = sanitizeName(name)
	if name == "" or not delfile then
		return false
	end
	return (pcall(delfile, self:_configPath(name)))
end

function Library:ListConfigs()
	local names = {}
	if not listfiles then
		return names
	end
	local ok, files = pcall(listfiles, self.Folder .. "/configs")
	if not ok or type(files) ~= "table" then
		return names
	end
	for _, path in files do
		local file = string.match(path, "([^/\\]+)%.json$")
		if file then
			table.insert(names, file)
		end
	end
	table.sort(names)
	return names
end

function Library:SetAutoload(name)
	if not writefile then
		return false
	end
	Util.ensureFolders()
	return (pcall(writefile, self.Folder .. "/configs/autoload.txt", sanitizeName(name)))
end

function Library:GetAutoload()
	if not (isfile and readfile) then
		return nil
	end
	local path = self.Folder .. "/configs/autoload.txt"
	local ok, name = pcall(function()
		if isfile(path) then
			return readfile(path)
		end
		return nil
	end)
	if ok and type(name) == "string" and sanitizeName(name) ~= "" then
		return sanitizeName(name)
	end
	return nil
end

function Library:LoadAutoload()
	local name = self:GetAutoload()
	if not name then
		return false
	end
	local ok = self:LoadConfig(name)
	if ok then
		self:Notify("Configs", "Autoloaded " .. name, 3)
	end
	return ok
end

function Library:ResetToDefaults()
	self._loading = true
	for _, option in self.Options do
		if not option.NoSave then
			pcall(option.Reset, option)
		end
	end
	self._loading = false
	self:_refreshKeybindList()
end

function Library:SetMenuKey(key)
	self.MenuKey = key
	for _, window in self.Windows do
		if window._menuKeyOption then
			window._menuKeyOption:Set(key, true)
		end
		if window._aboutParagraph then
			window._aboutParagraph:SetContent(window:_aboutText())
		end
	end
end

function Library:Toggle()
	for _, window in self.Windows do
		window:Toggle()
	end
end

function Library:OnUnload(fn)
	table.insert(self._onUnload, fn)
end

function Window:_aboutText()
	local key = Library.IsTouch and "Tap the uwukai button" or ("Press " .. Util.keyName(Library.MenuKey))
	return "Version " .. Library.Version .. ". " .. key .. " to show or hide the menu."
end

function Window:_buildSettings()
	local tab = self:_createTab(nil, "Settings", "settings", {}, true)
	self.SettingsTab = tab
	local interface = tab:Section("Interface", { side = "left" })
	self._themeDropdown = interface:Dropdown("Theme", ThemeOrder, Library.ThemeName, function(name)
		if name then
			Library:SetTheme(name)
		end
	end, { flag = "__uwukai_theme", nosave = true })
	interface:Slider("UI Scale", 50, 150, math.floor(Library.UserScale * 100 + 0.5), function(value)
		Library:SetScale(value / 100)
	end, { flag = "__uwukai_scale", nosave = true, step = 5, suffix = "%", release = true })
	if not IsTouch or UserInputService.KeyboardEnabled then
		self._menuKeyOption = interface:Keybind("Menu Key", Library.MenuKey, nil, {
			flag = "__uwukai_menukey",
			nosave = true,
			passive = true,
			onchanged = function(key)
				Library.MenuKey = key
				if self._aboutParagraph then
					self._aboutParagraph:SetContent(self:_aboutText())
				end
			end,
		})
	end
	if not IsTouch then
		interface:Toggle("Keybind List", Library.KeybindListEnabled, function(value)
			Library.KeybindListEnabled = value
			Library:_refreshKeybindList()
		end, { flag = "__uwukai_keybindlist", nosave = true })
	end
	interface:Toggle("Notifications", Library.NotificationsEnabled, function(value)
		Library.NotificationsEnabled = value
	end, { flag = "__uwukai_notifications", nosave = true })

	local about = tab:Section("uwukai", { side = "left" })
	self._aboutParagraph = about:Paragraph(self.Title, self:_aboutText())
	about:Button("Unload", function()
		Library:Unload()
	end, { confirm = true, danger = true })

	local configs = tab:Section("Configs", { side = "right" })
	local nameBox =
		configs:Textbox("Name", "", nil, { flag = "__uwukai_config_name", nosave = true, placeholder = "my config" })
	local list =
		configs:Dropdown("Config", Library:ListConfigs(), nil, nil, { flag = "__uwukai_config_list", nosave = true })
	local function selected()
		return list.Value
	end
	local function refresh(select)
		list:Refresh(Library:ListConfigs())
		if select then
			list:Set(select, true)
		end
	end
	configs:Button("Save as new", function()
		local name = sanitizeName(nameBox.Value)
		if name == "" then
			return Library:Notify("Configs", "Type a name first.", 3)
		end
		if Library:SaveConfig(name) then
			refresh(name)
			Library:Notify("Configs", "Saved " .. name, 3)
		else
			Library:Notify("Configs", "Could not save " .. name, 3)
		end
	end, { primary = true })
	configs:Button("Load", function()
		local name = selected()
		if not name then
			return Library:Notify("Configs", "Pick a config to load.", 3)
		end
		local ok = Library:LoadConfig(name)
		Library:Notify("Configs", ok and ("Loaded " .. name) or ("Could not load " .. name), 3)
	end)
	configs:Button("Overwrite", function()
		local name = selected()
		if not name then
			return Library:Notify("Configs", "Pick a config to overwrite.", 3)
		end
		if Library:SaveConfig(name) then
			Library:Notify("Configs", "Overwrote " .. name .. " with your current settings", 3)
		end
	end, { confirm = true })
	configs:Button("Delete", function()
		local name = selected()
		if not name then
			return Library:Notify("Configs", "Pick a config to delete.", 3)
		end
		Library:DeleteConfig(name)
		if Library:GetAutoload() == name then
			Library:SetAutoload("")
		end
		refresh()
		Library:Notify("Configs", "Deleted " .. name, 3)
	end, { confirm = true, danger = true })
	configs:Button("Set as autoload", function()
		local name = selected()
		if not name then
			return Library:Notify("Configs", "Pick a config first.", 3)
		end
		Library:SetAutoload(name)
		Library:Notify("Configs", name .. " will load automatically next time", 3)
	end)
	configs:Button("Refresh list", function()
		refresh(selected())
	end)
	configs:Button("Reset to defaults", function()
		Library:ResetToDefaults()
		Library:Notify("Configs", "Every option is back to its default", 3)
	end, { confirm = true, danger = true })
end

function Library:Unload()
	if self.Unloaded then
		return
	end
	self.Unloaded = true
	for _, fn in self._onUnload do
		pcall(fn)
	end
	for _, bind in self._binds do
		if bind.Active then
			bind.Active = false
			pcall(bind.Release, bind)
		end
	end
	for _, connection in self._connections do
		pcall(function()
			connection:Disconnect()
		end)
	end
	for _, thread in self._threads do
		pcall(task.cancel, thread)
	end
	table.clear(self._connections)
	table.clear(self._threads)
	table.clear(self._binds)
	table.clear(self._search)
	table.clear(self._brandListeners)
	table.clear(self._themeListeners)
	self._popup = nil
	self._drag = nil
	if self._gui then
		self._gui:Destroy()
		self._gui = nil
	end
	table.clear(self.Windows)
	if Env.uwukai == self then
		Env.uwukai = nil
	end
end

Env.uwukai = Library
return Library
