 if getgenv().Uwukai and getgenv().Uwukai.Unload then
	getgenv().Uwukai:Unload()
end

local Library = {}
local Players = cloneref(game:GetService("Players"))
local UserInputService = cloneref(game:GetService("UserInputService"))
local RunService = cloneref(game:GetService("RunService"))
local HttpService = cloneref(game:GetService("HttpService"))
local TweenService = cloneref(game:GetService("TweenService"))
local GuiService = cloneref(game:GetService("GuiService"))
local MarketplaceService = cloneref(game:GetService("MarketplaceService"))
local Stats = cloneref(game:GetService("Stats"))
local TextService = cloneref(game:GetService("TextService"))
local LocalPlayer = Players.LocalPlayer
local InsetY = GuiService:GetGuiInset().Y
local IsMobile = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
local Icons = {
	["alert-triangle"] = 125920361880643, ["axe"] = 132405197863294, ["bell"] = 97392696311902, ["bell-off"] = 78560046118930,
	["bone"] = 111242153474115, ["bot"] = 80451686744860, ["box"] = 101768155599700, ["bug"] = 83626408925438,
	["car"] = 121065933462582, ["cat"] = 124252153404931, ["check"] = 93898873302694, ["chevron-down"] = 134243273101015,
	["chevron-left"] = 73780377692148, ["chevron-right"] = 92473583511724, ["chevron-up"] = 122444883127455, ["chevrons-up-down"] = 131833120209646,
	["circle-alert"] = 83898160590116, ["circle-check"] = 85262178816537, ["circle-plus"] = 113157136350384, ["clock"] = 121808839832144,
	["coins"] = 116510979641930, ["copy"] = 78979572434545, ["crosshair"] = 134242818164054, ["crown"] = 127843403295538,
	["dog"] = 71920105558570, ["dollar-sign"] = 127320961224019, ["download"] = 134814648082393, ["egg"] = 117851493400222,
	["eye"] = 100033680381365, ["eye-off"] = 135928786788378, ["fish"] = 124360663785796, ["flame"] = 98218034436456,
	["folder"] = 80846616596607, ["footprints"] = 139192589041315, ["gamepad-2"] = 92483947987410, ["gauge"] = 110273524101447,
	["gem"] = 112904952151156, ["ghost"] = 113822048130017, ["gift"] = 109855212076373, ["globe"] = 114238209622913,
	["grip-vertical"] = 137183678565296, ["hammer"] = 83545120140895, ["heart"] = 116559368303288, ["house"] = 98755624629571,
	["info"] = 124560466474914, ["keyboard"] = 121474456068237, ["layers"] = 81973586053257, ["layout-grid"] = 81344910161871,
	["list-checks"] = 99809353635593, ["lock"] = 134724289526879, ["log-out"] = 84895399304975, ["magnet"] = 135162361226972,
	["map"] = 95107167260947, ["map-pin"] = 84279202219901, ["menu"] = 77021539815611, ["message-square"] = 83881670383280,
	["minus"] = 118026365011536, ["moon"] = 83380517901735, ["mouse-pointer"] = 72322454962935, ["move"] = 116138709011735,
	["package"] = 97261141732706, ["paintbrush"] = 125572663700289, ["palette"] = 86350350950064, ["panel-left"] = 97419752870313,
	["paw-print"] = 112218825427601, ["person-standing"] = 125020872044147, ["pickaxe"] = 105888023317688, ["pin"] = 120978111007514,
	["plus"] = 111774323017047, ["power"] = 96479131758775, ["refresh-cw"] = 138133190015277, ["rocket"] = 87412317685854,
	["rotate-ccw"] = 110116685948665, ["save"] = 126116963775616, ["scan-eye"] = 99244790601968, ["search"] = 121018724060431,
	["settings"] = 80758916183665, ["settings-2"] = 135684703553372, ["shield"] = 110987169760162, ["shield-check"] = 87354736164608,
	["shopping-cart"] = 128420521375441, ["skull"] = 137726256442333, ["sliders-horizontal"] = 85538382643347, ["sparkles"] = 138635884129147,
	["sprout"] = 100091687832508, ["star"] = 136141469398409, ["sun"] = 110150589884127, ["sword"] = 124448418211665,
	["swords"] = 81872698913435, ["target"] = 87563802520297, ["terminal"] = 106783148545356, ["trash-2"] = 109843431391323,
	["tree-pine"] = 124662547202594, ["triangle-alert"] = 125920361880643, ["trophy"] = 131545003268773, ["upload"] = 138212042425501,
	["user"] = 81589895647169, ["users"] = 115398113982385, ["wand-sparkles"] = 82546429942392, ["wrench"] = 112148279212860,
	["x"] = 110786993356448, ["zap"] = 130551565616516,
}

local Positional = {
	Window = { "Name", "Icon" },
	Tab = { "Name", "Icon", "Category" },
	SubSection = { "Name" },
	Section = { "Name", "Side" },
	Toggle = { "Name", "Default", "Callback", "Flag" },
	Slider = { "Name", "Min", "Max", "Default", "Callback", "Float", "Suffix", "Flag" },
	RangeSlider = { "Name", "Min", "Max", "DefaultMin", "DefaultMax", "Callback", "Float", "Flag" },
	Dropdown = { "Name", "Options", "Default", "Callback", "Multi", "Flag" },
	Textbox = { "Name", "Placeholder", "Callback", "Default", "Flag" },
	Button = { "Name", "Callback" },
	Colorpicker = { "Name", "Default", "Callback", "Flag" },
	Paragraph = { "Title", "Content" },
	Keybind = { "Default", "Mode", "Name", "Flag" }
}
local Flagged = {
	Toggle = true,
	Slider = true,
	RangeSlider = true,
	Dropdown = true,
	Textbox = true,
	Colorpicker = true
}

local function readArgs(kind, first, ...)
	if typeof(first) == "table" then
		return first
	end

	if first == nil and select("#", ...) == 0 then
		return {}
	end

	local values = { first, ... }
	local options = {
		Positional = true
	}

	for index, key in Positional[kind] do
		options[key] = values[index]
	end

	if Flagged[kind] and options.Flag == nil and options.Name then
		options.Flag = options.Name
	end

	return options
end

local function resolveImage(value)
	if type(value) == "number" then
		return "rbxassetid://" .. value
	end

	if type(value) == "string" then
		if string.match(value, "^rbx") then
			return value
		end

		if string.match(value, "^%d+$") then
			return "rbxassetid://" .. value
		end

		local id = Icons[value] or Icons[string.lower(value)]

		if id then
			return "rbxassetid://" .. id
		end
	end

	return "rbxassetid://0"
end
local function applyIcon(image, icon)
	if not icon then
		return
	end

	image.Image = resolveImage(icon)
	image.ImageRectOffset = Vector2.new(0, 0)
	image.ImageRectSize = Vector2.new(0, 0)
end

local boundsCache = {}
local boundsCount = 0

local function getTextBounds(text, size, width, font)
	local key = tostring(font) .. "|" .. size .. "|" .. width .. "|" .. text
	local cached = boundsCache[key]

	if cached then
		return cached
	end

	local ok, result = pcall(function()
		local params = Instance.new("GetTextBoundsParams")

		params.Text = text
		params.Font = font
		params.Size = size
		params.Width = width

		return TextService:GetTextBoundsAsync(params)
	end)

	if not (ok and typeof(result) == "Vector2") then
		ok, result = pcall(function()
			return TextService:GetTextSize(text, size, Enum.Font.GothamBold, Vector2.new(width, math.huge))
		end)
	end

	if not (ok and typeof(result) == "Vector2") then
		local perLine = math.max(1, math.floor(width / (size * 0.55)))
		local lines = 0
		local widest = 0

		for line in (text .. "\n"):gmatch("(.-)\n") do
			local used = 0
			local count = 1

			for word in line:gmatch("%S+") do
				local length = #word

				if used > 0 and used + 1 + length > perLine then
					count += 1
					used = 0
				end

				if used > 0 then
					used += 1
				end

				used += length

				while used > perLine do
					count += 1
					used -= perLine
				end
			end

			lines += count
			widest = math.max(widest, math.min(width, #line * size * 0.55))
		end

		result = Vector2.new(widest, math.max(1, lines) * size * 1.2)
	end

	if boundsCount >= 256 then
		table.clear(boundsCache)
		boundsCount = 0
	end

	boundsCount += 1
	boundsCache[key] = result

	return result
end

Library.__index = Library
Library.WindowWidth = 800
Library.WindowHeight = 500
Library.SidebarWidth = 210
Library.Theme = {
	Background = Color3.fromRGB(19, 19, 19),
	Sidebar = Color3.fromRGB(20, 20, 20),
	Section = Color3.fromRGB(24, 24, 24),
	Element = Color3.fromRGB(32, 32, 32),
	ElementAlt = Color3.fromRGB(28, 28, 28),
	Selected = Color3.fromRGB(25, 25, 25),
	Line = Color3.fromRGB(31, 31, 31),
	Text = Color3.fromRGB(255, 255, 255),
	DimText = Color3.fromRGB(90, 90, 90),
	Accent = Color3.fromRGB(244, 244, 244),
	Ripple = Color3.fromRGB(255, 255, 255)
}
Library.Presets = {
	Uwukai = {
		Background = Color3.fromRGB(19, 19, 19),
		Sidebar = Color3.fromRGB(20, 20, 20),
		Section = Color3.fromRGB(24, 24, 24),
		Element = Color3.fromRGB(32, 32, 32),
		ElementAlt = Color3.fromRGB(28, 28, 28),
		Selected = Color3.fromRGB(25, 25, 25),
		Line = Color3.fromRGB(31, 31, 31),
		Text = Color3.fromRGB(255, 255, 255),
		DimText = Color3.fromRGB(90, 90, 90),
		Accent = Color3.fromRGB(244, 244, 244),
		Ripple = Color3.fromRGB(255, 255, 255)
	},
	Crimson = {
		Background = Color3.fromRGB(20, 17, 18),
		Sidebar = Color3.fromRGB(21, 18, 19),
		Section = Color3.fromRGB(26, 22, 24),
		Element = Color3.fromRGB(36, 29, 32),
		ElementAlt = Color3.fromRGB(32, 26, 29),
		Selected = Color3.fromRGB(28, 23, 25),
		Line = Color3.fromRGB(37, 29, 33),
		Text = Color3.fromRGB(255, 245, 247),
		DimText = Color3.fromRGB(120, 92, 100),
		Accent = Color3.fromRGB(245, 93, 97),
		Ripple = Color3.fromRGB(255, 120, 124)
	},
	Ocean = {
		Background = Color3.fromRGB(15, 18, 23),
		Sidebar = Color3.fromRGB(16, 19, 24),
		Section = Color3.fromRGB(19, 24, 31),
		Element = Color3.fromRGB(26, 33, 43),
		ElementAlt = Color3.fromRGB(23, 29, 38),
		Selected = Color3.fromRGB(21, 26, 34),
		Line = Color3.fromRGB(28, 35, 46),
		Text = Color3.fromRGB(235, 242, 255),
		DimText = Color3.fromRGB(92, 106, 128),
		Accent = Color3.fromRGB(64, 156, 255),
		Ripple = Color3.fromRGB(96, 176, 255)
	},
	Emerald = {
		Background = Color3.fromRGB(15, 20, 17),
		Sidebar = Color3.fromRGB(16, 21, 18),
		Section = Color3.fromRGB(19, 26, 22),
		Element = Color3.fromRGB(26, 36, 30),
		ElementAlt = Color3.fromRGB(23, 32, 27),
		Selected = Color3.fromRGB(21, 28, 24),
		Line = Color3.fromRGB(28, 40, 34),
		Text = Color3.fromRGB(236, 248, 242),
		DimText = Color3.fromRGB(94, 118, 105),
		Accent = Color3.fromRGB(60, 220, 140),
		Ripple = Color3.fromRGB(100, 235, 165)
	},
	Gold = {
		Background = Color3.fromRGB(21, 19, 15),
		Sidebar = Color3.fromRGB(22, 20, 16),
		Section = Color3.fromRGB(27, 24, 19),
		Element = Color3.fromRGB(37, 33, 25),
		ElementAlt = Color3.fromRGB(33, 29, 22),
		Selected = Color3.fromRGB(29, 26, 20),
		Line = Color3.fromRGB(43, 38, 29),
		Text = Color3.fromRGB(255, 248, 235),
		DimText = Color3.fromRGB(126, 114, 92),
		Accent = Color3.fromRGB(240, 180, 60),
		Ripple = Color3.fromRGB(250, 200, 95)
	}
}
Library.PresetList = {
	"Uwukai",
	"Crimson",
	"Ocean",
	"Emerald",
	"Gold"
}
Library.ThemeKeys = {
	"Background",
	"Sidebar",
	"Section",
	"Element",
	"ElementAlt",
	"Selected",
	"Line",
	"Text",
	"DimText"
}

local function refreshDerivedColors()
	local theme = Library.Theme

	theme.AccentDark = theme.Accent
	theme.CheckColor = Color3.new(0, 0, 0)
end

refreshDerivedColors()
Library.Flags = {}
Library.SetFlags = {}
Library.Connections = {}
Library.Threads = {}
Library.ThemeMap = {}
Library.AccentGradients = {}
Library.OpenFrames = {}
Library.Windows = {}
Library.Notifs = {}
Library.TouchButtons = {}
Library.TouchShields = {}
Library.SearchIndex = {}
Library.Keybinds = {}
Library.MenuKeybind = Enum.KeyCode.Insert
Library.UserScale = 1
Library.Silent = false
Library.NotifsHidden = false
Library.WatermarkHidden = false
Library.KeybindsHidden = false
Library.KeybindPinned = true
Library.MobileButtonHidden = false
Library.MobileButtons = {}
Library.SelectedConfig = nil
Library.ThemeDirty = false
Library.Directory = "uwukai"
Library.ConfigFolder = "uwukai/Configs"
Library.AssetsFolder = "uwukai/Assets"
Library.IconBase = "https://raw.githubusercontent.com/8azl/uwukai/main/assets/icons/"
Library.IconVersion = "v1"
Library.IconFolder = "uwukai/icons/" .. Library.IconVersion
Library.IconAlias = {
	["sprout"] = "farm", ["swords"] = "combat", ["sword"] = "combat", ["gauge"] = "stats",
	["gem"] = "fruits", ["settings"] = "settings", ["sliders-horizontal"] = "system", ["map"] = "travel",
	["map-pin"] = "teleport", ["compass"] = "world", ["user"] = "player", ["users"] = "roster",
	["gift"] = "rewards", ["shopping-cart"] = "shop", ["tag"] = "sell", ["route"] = "progress",
	["rocket"] = "progress", ["sparkles"] = "summon", ["wand-sparkles"] = "traits", ["crosshair"] = "hunt",
	["list-checks"] = "story", ["bell"] = "alerts", ["eye"] = "visuals", ["scan-eye"] = "visuals",
	["pickaxe"] = "mining", ["hammer"] = "build", ["coins"] = "money", ["shield"] = "gear",
	["shield-half"] = "gear", ["refresh-cw"] = "cycle", ["footprints"] = "run", ["layers"] = "macro",
	["clock"] = "clock", ["triangle-alert"] = "risky", ["palette"] = "skins", ["zap"] = "abilities",
	["house"] = "lobby"
}
Library.OwnIcons = {
	farm = true, combat = true, stats = true, fruits = true, raids = true, misc = true,
	settings = true, system = true, travel = true, teleport = true, world = true, player = true,
	roster = true, shop = true, sell = true, progress = true, rewards = true, summon = true,
	traits = true, hunt = true, story = true, alerts = true, visuals = true, mining = true,
	forge = true, gear = true, cycle = true, reroll = true, lobby = true, run = true,
	macro = true, queue = true, clock = true, parry = true, abilities = true, skins = true,
	risky = true, money = true, build = true
}
Library.LoadedIcons = {}
Library.IconWaiters = {}

if isfolder and not isfolder(Library.Directory) then
	makefolder(Library.Directory)
end

if isfolder and not isfolder(Library.ConfigFolder) then
	makefolder(Library.ConfigFolder)
end

if isfolder and not isfolder(Library.AssetsFolder) then
	makefolder(Library.AssetsFolder)
end

if isfolder and not isfolder("uwukai/icons") then
	makefolder("uwukai/icons")
end

if isfolder and not isfolder(Library.IconFolder) then
	makefolder(Library.IconFolder)
end

Library.Animation = {
	Time = 0.25,
	Style = Enum.EasingStyle.Quart,
	Direction = Enum.EasingDirection.Out
}
function Library:Create(className, properties)
	local object = {
		Class = className,
		Instance = Instance.new(className)
	}

	for k, v in properties do
		if k == "FontFace" then
			object.Instance.FontFace = Library.Font
		elseif k == "Name" then
			object.Instance.Name = "\0"
		else
			object.Instance[k] = v
		end
	end

	return setmetatable(object, Library)
end
function Library:Connect(signal, callback)
	local instance = self.Instance

	if type(signal) ~= "string" or not instance then
		local connection = signal:Connect(callback)
		local connections = Library.Connections

		if #connections >= 128 and #connections % 64 == 0 then
			for i = #connections, 1, -1 do
				if not connections[i].Connected then
					table.remove(connections, i)
				end
			end
		end

		table.insert(connections, connection)

		return connection
	end

	if IsMobile and (signal == "MouseButton1Down" or signal == "MouseButton1Click") and instance:IsA("GuiButton") then
		local lastFire = 0

		local function fire(input)
			local now = os.clock()

			if now - lastFire >= 0.25 then
				lastFire = now
				callback(input)
			end
		end

		if not Library.TouchButtons[instance] then
			Library.TouchButtons[instance] = fire
		end

		return instance.Activated:Connect(fire)
	end

	return instance[signal]:Connect(callback)
end
function Library:Thread(fn)
	local threads = Library.Threads

	if #threads >= 64 then
		for index = #threads, 1, -1 do
			if coroutine.status(threads[index]) == "dead" then
				table.remove(threads, index)
			end
		end
	end

	local thread = coroutine.create(fn)
	local ok, err = coroutine.resume(thread)

	if not ok then
		warn(err)
	end

	table.insert(threads, thread)

	return thread
end
function Library:SafeCall(fn, ...)
	if type(fn) ~= "function" then
		return
	end

	local ok, result = pcall(fn, ...)

	if not ok then
		warn(result)
	end

	return ok, result
end
function Library:Round(value, step)
	local increment = step or 1
	local rounded = math.floor(value / increment + 0.5) * increment

	return tonumber(string.format("%." .. math.max(0, math.ceil(-math.log(increment, 10))) .. "f", rounded))
end
function Library:Tween(properties, info, target)
	local tween = TweenService:Create(target or self.Instance, info or TweenInfo.new(Library.Animation.Time, Library.Animation.Style, Library.Animation.Direction), properties)

	tween:Play()

	return tween
end
local FadeProperties = {
	Frame = { "BackgroundTransparency" },
	ScrollingFrame = { "BackgroundTransparency" },
	TextLabel = { "TextTransparency", "BackgroundTransparency" },
	TextButton = { "TextTransparency", "BackgroundTransparency" },
	TextBox = { "TextTransparency", "BackgroundTransparency" },
	ImageLabel = { "BackgroundTransparency", "ImageTransparency" },
	ImageButton = { "BackgroundTransparency", "ImageTransparency" },
	UIStroke = { "Transparency" }
}

function Library:GetTweenProperty(target)
	return FadeProperties[(target or self.Instance).ClassName]
end
Library.RestingValues = setmetatable({}, {
	__mode = "k"
})
Library.FadeTokens = setmetatable({}, {
	__mode = "k"
})
Library.FadeOwners = setmetatable({}, {
	__mode = "k"
})
Library.FadeTweens = setmetatable({}, {
	__mode = "k"
})
function Library:CaptureResting(target, property)
	local values = Library.RestingValues[target]

	if not values then
		values = {}
		Library.RestingValues[target] = values
	end

	if values[property] == nil then
		values[property] = target[property]
	end

	return values[property]
end
function Library:ReleaseResting(target, property)
	local values = Library.RestingValues[target]

	if values then
		local value = values[property]

		values[property] = nil

		return value
	end

	return nil
end
function Library:StampResting(target, property, value)
	local values = Library.RestingValues[target]

	if not values then
		values = {}
		Library.RestingValues[target] = values
	end

	values[property] = value
end
function Library:FadeBusy(target, property, owner)
	local owners = Library.FadeOwners[target]
	local current = owners and owners[property]

	return current ~= nil and current ~= owner and Library.FadeTokens[current.Root] == current.Token
end
function Library:SettleFade(target, property)
	local tweens = Library.FadeTweens[target]
	local tween = tweens and tweens[property]

	if tween then
		tweens[property] = nil
		tween:Cancel()
	end
end
function Library:Fade(property, visible, target, owner)
	local instance = target or self.Instance
	local resting = Library:CaptureResting(instance, property)
	local tween

	if owner then
		local owners = Library.FadeOwners[instance]

		if not owners then
			owners = {}
			Library.FadeOwners[instance] = owners
		end

		owners[property] = owner
	end

	if visible then
		instance[property] = 1
		tween = Library:Tween({
			[property] = resting
		}, nil, instance)
	else
		tween = Library:Tween({
			[property] = 1
		}, nil, instance)
	end

	if owner then
		local tweens = Library.FadeTweens[instance]

		if not tweens then
			tweens = {}
			Library.FadeTweens[instance] = tweens
		end

		tweens[property] = tween
	end

	return tween
end
function Library:FadeDescendants(visible, onDone)
	local instance = self.Instance

	Library.FadeTokens[instance] = (Library.FadeTokens[instance] or 0) + 1

	local token = Library.FadeTokens[instance]
	local owner = {
		Root = instance,
		Token = token
	}

	if visible then
		instance.Visible = true
	end

	local descendants = instance:GetDescendants()

	table.insert(descendants, instance)

	for _, v in descendants do
		local tweenProperty = Library:GetTweenProperty(v)

		if tweenProperty then
			for _, item in tweenProperty do
				Library:Fade(item, visible, v, owner)
			end
		end
	end

	task.delay(Library.Animation.Time + 0.03, function()
		if Library.FadeTokens[instance] == token then
			instance.Visible = visible

			for _, v in descendants do
				local tweenProperty = Library:GetTweenProperty(v)

				if tweenProperty then
					for _, item in tweenProperty do
						if not Library:FadeBusy(v, item, owner) then
							local resting = Library:ReleaseResting(v, item)
							local owners = Library.FadeOwners[v]

							if owners then
								owners[item] = nil
							end

							Library:SettleFade(v, item)

							if resting ~= nil then
								v[item] = resting
							end
						end
					end
				end
			end
		end

		if onDone then
			onDone()
		end
	end)
end
function Library:CancelFade()
	local instance = self.Instance

	Library.FadeTokens[instance] = (Library.FadeTokens[instance] or 0) + 1
end
function Library:ResetFade()
	local instance = self.Instance

	Library.FadeTokens[instance] = (Library.FadeTokens[instance] or 0) + 1

	local descendants = instance:GetDescendants()

	table.insert(descendants, instance)

	for _, v in descendants do
		local tweenProperty = Library:GetTweenProperty(v)

		if tweenProperty then
			for _, item in tweenProperty do
				if not Library:FadeBusy(v, item) then
					local resting = Library:ReleaseResting(v, item)

					Library:SettleFade(v, item)

					if resting ~= nil then
						v[item] = resting
					end
				end
			end
		end
	end
end
local themeAdds = 0

local function accentSequence()
	return ColorSequence.new({
		ColorSequenceKeypoint.new(0, Library.Theme.Accent),
		ColorSequenceKeypoint.new(1, Library.Theme.AccentDark)
	})
end

local function sweepTheme()
	for instance in Library.ThemeMap do
		if not instance.Parent then
			Library.ThemeMap[instance] = nil
		end
	end

	for gradient in Library.AccentGradients do
		if not gradient.Parent then
			Library.AccentGradients[gradient] = nil
		end
	end
end

local function paint(instance, properties)
	for k, v in properties do
		if type(v) == "string" then
			instance[k] = Library.Theme[v]
		elseif type(v) == "function" then
			instance[k] = v()
		end
	end
end

function Library:AddToTheme(properties)
	local instance = self.Instance

	paint(instance, properties)
	Library.ThemeMap[instance] = properties
	themeAdds += 1

	if themeAdds % 512 == 0 then
		sweepTheme()
	end

	return self
end
function Library:ChangeItemTheme(properties)
	local instance = self.Instance

	if Library.ThemeMap[instance] then
		Library.ThemeMap[instance] = properties
	end
end
function Library:RegisterGradient(gradient)
	gradient.Color = accentSequence()
	Library.AccentGradients[gradient] = true
end
function Library.ApplyThemeInstant()
	sweepTheme()

	for instance, properties in Library.ThemeMap do
		paint(instance, properties)
	end

	local sequence = accentSequence()

	for gradient in Library.AccentGradients do
		gradient.Color = sequence
	end
end
function Library:SetAccent(color)
	Library.Theme.Accent = color
	Library.Theme.Ripple = color:Lerp(Color3.new(1, 1, 1), 0.1)
	refreshDerivedColors()
	Library.ThemeDirty = true
end
local PresetMarkers = {}

function Library:SetPreset(name)
	local preset = Library.Presets[name]

	if not preset then
		return
	end

	for k, v in preset do
		Library.Theme[k] = v
	end

	refreshDerivedColors()
	Library.ThemeDirty = true

	for _, mark in PresetMarkers do
		mark(name)
	end
end
function Library:SetThemeColor(key, color)
	Library.Theme[key] = color
	refreshDerivedColors()
	Library.ThemeDirty = true
end
function Library:OnHover(onEnter, onLeave)
	self:Connect("MouseEnter", onEnter)
	self:Connect("MouseLeave", onLeave)
end
function Library.GetScreenScale()
	return Library.UIScale and Library.UIScale.Instance and Library.UIScale.Instance.Scale or 1
end

local MouseButton1 = Enum.UserInputType.MouseButton1
local MouseMovement = Enum.UserInputType.MouseMovement
local Touch = Enum.UserInputType.Touch

local function isPress(input)
	return input.UserInputType == MouseButton1 or input.UserInputType == Touch
end

local function pointerPosition(input)
	if input and input.UserInputType == Touch then
		return Vector2.new(input.Position.X, input.Position.Y)
	end

	return UserInputService:GetMouseLocation() - Vector2.new(0, InsetY)
end

local function isOver(gui, point)
	local position = gui.AbsolutePosition
	local size = gui.AbsoluteSize

	return point.X >= position.X and point.X <= position.X + size.X and point.Y >= position.Y and point.Y <= position.Y + size.Y
end

local function isMouseOver(gui, input)
	return isOver(gui, pointerPosition(input))
end

function Library:IsMouseOverFrame(input)
	return isMouseOver(self.Instance, input)
end

local function isMouseOverPopup(input)
	for _, v in Library.OpenFrames do
		if v.IsOpen and v.Frame and v.Frame.Instance and isMouseOver(v.Frame.Instance, input) then
			return true
		end
	end

	return false
end

local Drags = {}

local function beginDrag(owner, input, onMove, onEnd)
	Drags[owner] = {
		Input = input,
		Move = onMove,
		End = onEnd
	}
end

local function pumpDrags(input, ended)
	for owner, drag in Drags do
		local tracked = drag.Input

		if tracked ~= input and (input.UserInputType == Touch or tracked and tracked.UserInputType == Touch) then
			continue
		end

		if ended then
			if input.UserInputType == Touch or input.UserInputType == MouseButton1 then
				Drags[owner] = nil

				if drag.End then
					drag.End(input)
				end
			end
		elseif drag.Move then
			drag.Move(input)
		end
	end
end

function Library:MakeDraggable(frame, handle)
	local dragHandle = handle or frame
	local dragStart
	local startPosition
	local travelled = 0

	dragHandle.Active = true

	local function updateDrag(input)
		local screenScale = Library:GetScreenScale()
		local delta = (input.Position - dragStart) / screenScale
		local parentSize = frame.Parent.AbsoluteSize / screenScale
		local frameSize = frame.AbsoluteSize / screenScale
		local anchorPoint = frame.AnchorPoint
		local x = math.clamp(startPosition.X + delta.X, frameSize.X * anchorPoint.X, parentSize.X - frameSize.X * (1 - anchorPoint.X))
		local y = math.clamp(startPosition.Y + delta.Y, frameSize.Y * anchorPoint.Y, parentSize.Y - frameSize.Y * (1 - anchorPoint.Y))

		travelled = math.max(travelled, math.abs(input.Position.X - dragStart.X), math.abs(input.Position.Y - dragStart.Y))
		Library:Tween({
			Position = UDim2.fromOffset(x, y)
		}, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), frame)
	end

	dragHandle.InputBegan:Connect(function(input)
		if not isPress(input) or isMouseOverPopup(input) then
			return
		end

		local parentSize = frame.Parent.AbsoluteSize / Library:GetScreenScale()

		travelled = 0
		dragStart = input.Position
		startPosition = Vector2.new(frame.Position.X.Scale * parentSize.X + frame.Position.X.Offset, frame.Position.Y.Scale * parentSize.Y + frame.Position.Y.Offset)
		beginDrag(frame, input, updateDrag)
	end)

	return function()
		return travelled > 12
	end
end
function Library.Unload()
	Library.Unloaded = true
	Library.ThemeDirty = false
	table.clear(Drags)

	for _, v in Library.Connections do
		v:Disconnect()
	end

	for _, v in Library.Threads do
		pcall(coroutine.close, v)
	end

	if Library.Holder then
		Library.Holder.Instance:Destroy()
	end

	if Library.UnusedHolder then
		Library.UnusedHolder.Instance:Destroy()
	end

	getgenv().Uwukai = nil
end

Library.Font = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
Library.TitleFont = Library.Font
Library.Assets = {
	Wordmark = "https://raw.githubusercontent.com/8azl/uwukai/main/assets/uwukai_wordmark_white.png",
	WordmarkDark = "https://raw.githubusercontent.com/8azl/uwukai/main/assets/uwukai_wordmark_dark.png",
	Icon = "https://raw.githubusercontent.com/8azl/uwukai/main/assets/uwukai_icon_white.png",
	IconSolid = "https://raw.githubusercontent.com/8azl/uwukai/main/assets/uwukai_icon_solid.png"
}
Library.LoadedAssets = {}

local function loadAsset(key)
	if Library.LoadedAssets[key] ~= nil then
		return Library.LoadedAssets[key] or nil
	end

	local url = Library.Assets[key]
	local path = Library.AssetsFolder .. "/" .. key .. ".png"
	local ok, result = pcall(function()
		if not (isfile and isfile(path)) then
			local data = game:HttpGet(url)

			if type(data) ~= "string" or string.sub(data, 2, 4) ~= "PNG" then
				error("invalid image")
			end

			writefile(path, data)
		end

		return getcustomasset(path)
	end)

	if ok and type(result) == "string" and result ~= "" then
		Library.LoadedAssets[key] = result

		return result
	end

	Library.LoadedAssets[key] = false

	return nil
end
local function applyOwnAsset(image, asset)
	image.Image = asset
	image.ImageRectOffset = Vector2.new(0, 0)
	image.ImageRectSize = Vector2.new(0, 0)
end
local function ownIcon(icon, image)
	if type(icon) ~= "string" or not image then
		return
	end

	local name = Library.IconAlias[icon] or Library.IconAlias[string.lower(icon)] or string.lower(icon)

	if not Library.OwnIcons[name] then
		return
	end

	local cached = Library.LoadedIcons[name]

	if cached then
		applyOwnAsset(image, cached)

		return
	end

	if cached == false then
		return
	end

	if Library.IconWaiters[name] then
		table.insert(Library.IconWaiters[name], image)

		return
	end

	Library.IconWaiters[name] = { image }

	task.spawn(function()
		local ok, result = pcall(function()
			local path = Library.IconFolder .. "/" .. name .. ".png"

			if not (isfile and isfile(path)) then
				local data = game:HttpGet(Library.IconBase .. name .. ".png")

				if type(data) ~= "string" or string.sub(data, 2, 4) ~= "PNG" then
					error("invalid image")
				end

				if makefolder then
					if isfolder then
						if not isfolder(Library.Directory) then
							makefolder(Library.Directory)
						end

						if not isfolder("uwukai/icons") then
							makefolder("uwukai/icons")
						end

						if not isfolder(Library.IconFolder) then
							makefolder(Library.IconFolder)
						end
					else
						makefolder(Library.IconFolder)
					end
				end

				writefile(path, data)
			end

			local loader = getcustomasset or getsynasset

			if not loader then
				error("no custom asset")
			end

			return loader(path)
		end)

		if ok and type(result) == "string" and result ~= "" then
			Library.LoadedIcons[name] = result

			for _, img in Library.IconWaiters[name] do
				applyOwnAsset(img, result)
			end
		else
			Library.LoadedIcons[name] = false
		end

		Library.IconWaiters[name] = nil
	end)
end
Library.Holder = Library:Create("ScreenGui", {
	Parent = gethui(),
	Name = "\0",
	ZIndexBehavior = Enum.ZIndexBehavior.Global,
	ResetOnSpawn = false,
	IgnoreGuiInset = true
})
Library.UnusedHolder = Library:Create("ScreenGui", {
	Parent = gethui(),
	Name = "\0",
	Enabled = false,
	ResetOnSpawn = false
})

local insetProbe = Library:Create("Frame", {
	Parent = Library.Holder.Instance,
	Name = "\0",
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(0, 0),
	Size = UDim2.new(0, 1, 0, 1),
	BorderSizePixel = 0
})

task.defer(function()
	InsetY = -insetProbe.Instance.AbsolutePosition.Y
	insetProbe.Instance:Destroy()
end)
Library.UIScale = Library:Create("UIScale", {
	Parent = Library.Holder.Instance,
	Scale = 1
})
Library.DimCount = 0
Library.Dim = Library:Create("Frame", {
	Parent = Library.UnusedHolder.Instance,
	Name = "\0",
	BackgroundColor3 = Color3.new(0, 0, 0),
	BackgroundTransparency = 1,
	Visible = false,
	Size = UDim2.new(1, 0, 1, 0),
	ZIndex = 30,
	BorderSizePixel = 0
})
Library:Create("UICorner", {
	Parent = Library.Dim.Instance,
	CornerRadius = UDim.new(0, 15)
})
function Library:SetDim(enabled)
	Library.DimCount = math.max(0, Library.DimCount + (enabled and 1 or -1))

	local window = Library.Windows[1]

	if not window then
		return
	end

	if Library.DimCount > 0 then
		Library:StampResting(Library.Dim.Instance, "BackgroundTransparency", 0.65)
		Library.Dim.Instance.Parent = window.Items.MainFrame.Instance
		Library.Dim.Instance.Visible = true
		Library:Tween({
			BackgroundTransparency = 0.65
		}, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), Library.Dim.Instance)
	else
		Library:StampResting(Library.Dim.Instance, "BackgroundTransparency", 1)
		Library:Tween({
			BackgroundTransparency = 1
		}, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), Library.Dim.Instance)
		task.delay(0.3, function()
			if Library.DimCount == 0 then
				Library.Dim.Instance.Visible = false
				Library.Dim.Instance.Parent = Library.UnusedHolder.Instance
			end
		end)
	end
end

local touchStart
local KeybindHooks = {}

local function isShownInHolder(gui)
	local holder = Library.Holder.Instance

	if not gui:IsDescendantOf(holder) then
		return false
	end

	local ancestor = gui

	while ancestor and ancestor ~= holder do
		if ancestor:IsA("GuiObject") and not ancestor.Visible then
			return false
		end

		ancestor = ancestor.Parent
	end

	return true
end

local function dispatchTap(input)
	local point = Vector2.new(input.Position.X, input.Position.Y)
	local holder = Library.Holder.Instance
	local shieldZIndex = 0

	for shield, zIndex in Library.TouchShields do
		if shield:IsDescendantOf(holder) and isOver(shield, point) then
			shieldZIndex = math.max(shieldZIndex, zIndex)
		end
	end

	local target
	local targetFire

	for instance, fire in Library.TouchButtons do
		if not instance.Parent then
			Library.TouchButtons[instance] = nil
		elseif instance.ZIndex >= shieldZIndex and isOver(instance, point) and isShownInHolder(instance) then
			local better = not target or instance.ZIndex > target.ZIndex

			if not better and instance.ZIndex == target.ZIndex then
				better = instance.AbsoluteSize.X * instance.AbsoluteSize.Y < target.AbsoluteSize.X * target.AbsoluteSize.Y
			end

			if better then
				target = instance
				targetFire = fire
			end
		end
	end

	if targetFire then
		targetFire(input)
	end
end

local function hasOpenChild(popup)
	for v in Library.OpenFrames do
		if v.Host == popup and v.IsOpen then
			return true
		end
	end

	return false
end

local function closeOutsidePopups(input)
	local closing = {}

	for popup in Library.OpenFrames do
		if popup.IsOpen and not isMouseOver(popup.Frame.Instance, input) then
			local anchor = popup.GetAnchor and popup.GetAnchor()

			if not (anchor and isMouseOver(anchor, input)) and not hasOpenChild(popup) then
				table.insert(closing, popup)
			end
		end
	end

	for _, popup in closing do
		popup:SetOpen(false)
	end
end

Library:Connect(UserInputService.InputBegan, function(input, processed)
	if input.UserInputType == Touch then
		touchStart = input.Position
	end

	if isPress(input) then
		closeOutsidePopups(input)
	end

	for _, hook in KeybindHooks do
		hook.Began(input, processed)
	end
end)
Library:Connect(UserInputService.InputChanged, function(input)
	if input.UserInputType == MouseMovement or input.UserInputType == Touch then
		pumpDrags(input, false)
	end
end)
Library:Connect(UserInputService.InputEnded, function(input)
	pumpDrags(input, true)

	for _, hook in KeybindHooks do
		hook.Ended(input)
	end

	if IsMobile and input.UserInputType == Touch and touchStart then
		local delta = input.Position - touchStart

		if math.abs(delta.X) <= 12 and math.abs(delta.Y) <= 12 then
			dispatchTap(input)
		end
	end
end)

local function updateScale()
	local userScale = Library.UserScale

	if IsMobile and workspace.CurrentCamera then
		local viewport = workspace.CurrentCamera.ViewportSize

		userScale *= math.clamp(math.min(viewport.X * 0.7 / Library.WindowWidth, viewport.Y * 0.7 / Library.WindowHeight), 0.3, 0.72)
	end

	Library.UIScale.Instance.Scale = userScale

	for _, v in Library.Windows do
		if v.Center then
			v:Center()
		end
	end
end

function Library.CloseAllPopups()
	for _, v in Library.OpenFrames do
		if v.SetOpen then
			v:SetOpen(false)
		end
	end
end
local ScaleMarkers = {}

function Library:SetUIScale(scale)
	Library.UserScale = scale
	Library:CloseAllPopups()
	updateScale()

	for _, mark in ScaleMarkers do
		mark(scale)
	end
end
updateScale()
Library:Connect(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), function()
	task.wait()
	updateScale()
end)

local function addCorner(object, radius)
	Library:Create("UICorner", {
		Parent = object.Instance,
		CornerRadius = radius and UDim.new(0, radius) or UDim.new(1, 0)
	})
end
local function newFrame(options)
	local object = Library:Create("Frame", {
		Parent = options.Parent,
		Name = "\0",
		BackgroundTransparency = options.Transparency or 0,
		Position = options.Pos or UDim2.fromOffset(0, 0),
		Size = options.Size or UDim2.new(0, 0, 0, 0),
		AnchorPoint = options.Anchor or Vector2.new(0, 0),
		Visible = options.Visible ~= false,
		ClipsDescendants = options.Clips or false,
		ZIndex = options.Z or 1,
		BorderSizePixel = 0,
		BackgroundColor3 = options.Color and Library.Theme[options.Color] or options.RawColor or Color3.new(1, 1, 1)
	})

	if options.Color then
		object:AddToTheme({
			BackgroundColor3 = options.Color
		})
	end

	if options.Round then
		addCorner(object, options.Round ~= true and options.Round or nil)
	end

	return object
end
local function newLabel(options)
	return Library:Create("TextLabel", {
		Parent = options.Parent,
		Name = "\0",
		FontFace = Library.Font,
		Text = options.Text or "",
		TextSize = options.TextSize or 14,
		BackgroundTransparency = 1,
		Position = options.Pos or UDim2.fromOffset(0, 0),
		Size = options.Size,
		TextXAlignment = options.Align or Enum.TextXAlignment.Left,
		TextYAlignment = options.YAlign or Enum.TextYAlignment.Center,
		TextWrapped = options.Wrapped or false,
		TextTruncate = options.Truncate and Enum.TextTruncate.AtEnd or Enum.TextTruncate.None,
		TextTransparency = options.Transparency or 0,
		ZIndex = options.Z or 1,
		BorderSizePixel = 0,
		TextColor3 = Library.Theme[options.Color or "Text"]
	}):AddToTheme({
		TextColor3 = options.Color or "Text"
	})
end
local function newImage(options)
	local image = Library:Create("ImageLabel", {
		Parent = options.Parent,
		Name = "\0",
		BackgroundTransparency = 1,
		Position = options.Pos or UDim2.fromOffset(0, 0),
		Size = options.Size,
		AnchorPoint = options.Anchor or Vector2.new(0, 0),
		Rotation = options.Rotation or 0,
		ImageTransparency = options.Transparency or 0,
		ZIndex = options.Z or 1,
		BorderSizePixel = 0,
		ImageColor3 = options.Color and Library.Theme[options.Color] or Color3.new(1, 1, 1)
	})

	if options.Color then
		image:AddToTheme({
			ImageColor3 = options.Color
		})
	end

	applyIcon(image.Instance, options.Icon)

	return image
end
local function newHitbox(parent, zIndex)
	return Library:Create("TextButton", {
		Parent = parent,
		Name = "\0",
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, 0),
		ZIndex = zIndex,
		BorderSizePixel = 0
	})
end
local LockDim = 0.4
local GuardedMethods = {
	"Set",
	"Press",
	"Refresh",
	"SetKey",
	"SetMode",
	"OpenEditor"
}

local function lockLabelWidth(text)
	local bounds = getTextBounds(text, 12, 240, Library.Font)

	return math.max(36 + bounds.X, 90)
end

local function wrapGuarded(target)
	if target.__LockWrapped then
		return
	end

	target.__LockWrapped = true

	for _, name in GuardedMethods do
		local fn = target[name]

		if type(fn) == "function" then
			target[name] = function(self, ...)
				if target.Locked then
					return
				end

				return fn(self, ...)
			end
		end
	end
end

local function wrapFlag(flag, target)
	if not flag then
		return
	end

	local setter = Library.SetFlags[flag]

	if type(setter) == "function" then
		Library.SetFlags[flag] = function(...)
			if target.Locked then
				return
			end

			return setter(...)
		end
	end
end

local function bindLockChild(host, child, cover)
	child.Host = host
	host.Items = host.Items or {}
	table.insert(host.Items, child)

	if host.Locked and child.__LockFromHost then
		child:__LockFromHost(host.LockText, cover)
	end

	return child
end

local function collectLockChildren(node)
	local children = {}
	local seen = {}

	local function add(item)
		if item and not seen[item] then
			seen[item] = true
			table.insert(children, item)
		end
	end

	if node.Items then
		for _, item in node.Items do
			add(item)
		end
	end

	if node.SubSections then
		for _, sub in node.SubSections do
			add(sub)
		end
	end

	if node.Columns then
		for _, column in node.Columns do
			for _, section in column.Sections do
				add(section)
			end
		end
	end

	return children
end

local function newLockLayer(parent, zIndex)
	local overlay = newFrame({
		Parent = parent,
		Visible = false,
		Size = UDim2.new(1, 0, 1, 0),
		Color = "Background",
		Transparency = LockDim,
		Z = zIndex
	})

	overlay.Instance.Active = true
	Library:StampResting(overlay.Instance, "BackgroundTransparency", LockDim)

	local hit = newHitbox(overlay.Instance, zIndex + 2)

	hit:Connect("MouseButton1Down", function() end)

	local pill = newFrame({
		Parent = overlay.Instance,
		Anchor = Vector2.new(0.5, 0.5),
		Pos = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(108, 22),
		Color = "ElementAlt",
		Round = true,
		Z = zIndex + 3
	})

	Library:Create("UIStroke", {
		Parent = pill.Instance,
		Color = Library.Theme.Line,
		Thickness = 1
	}):AddToTheme({
		Color = "Line"
	})

	newImage({
		Parent = pill.Instance,
		Icon = "lock",
		Pos = UDim2.fromOffset(8, 5),
		Size = UDim2.fromOffset(12, 12),
		Color = "Accent",
		Z = zIndex + 4
	})

	local label = newLabel({
		Parent = pill.Instance,
		Text = "Coming Soon",
		TextSize = 12,
		Pos = UDim2.fromOffset(24, 0),
		Size = UDim2.new(1, -32, 1, 0),
		Color = "DimText",
		Truncate = true,
		Z = zIndex + 4
	})

	local function setText(text)
		label.Instance.Text = text
		pill.Instance.Size = UDim2.fromOffset(lockLabelWidth(text), 22)
	end

	return overlay, setText
end

local function attachLock(target, parent, zIndex, hooks)
	hooks = hooks or {}
	target.Locked = false
	target.LockText = "Coming Soon"
	target.LockState = nil
	target.Items = target.Items or {}

	local overlay, setText

	if parent then
		overlay, setText = newLockLayer(parent, zIndex or 20)
	end

	local function setInputs(locked)
		if hooks.Inputs then
			for _, box in hooks.Inputs do
				if box then
					if locked then
						if box.ReleaseFocus then
							box:ReleaseFocus()
						end

						box.TextEditable = false
					else
						box.TextEditable = true
					end
				end
			end
		end
	end

	local function apply(locked, state, cover)
		target.Locked = locked and true or false
		target.LockState = locked and state or nil
		setInputs(target.Locked)

		if target.Locked then
			if hooks.Close then
				hooks.Close()
			end

			if hooks.OnLock then
				hooks.OnLock()
			end
		elseif hooks.OnUnlock then
			hooks.OnUnlock()
		end

		if overlay then
			local visible = target.Locked and cover == true

			overlay.Instance.Visible = visible
			overlay.Instance.BackgroundTransparency = LockDim
			Library:StampResting(overlay.Instance, "BackgroundTransparency", LockDim)

			if visible then
				Library.TouchShields[overlay.Instance] = overlay.Instance.ZIndex
			else
				Library.TouchShields[overlay.Instance] = nil
			end
		end
	end

	local function walk(text, unlocking, coverDirect)
		for _, child in collectLockChildren(target) do
			if unlocking then
				if child.LockState == "host" and child.Unlock then
					child:Unlock()
				end
			elseif child.__LockFromHost then
				child:__LockFromHost(text, coverDirect)
			end
		end
	end

	wrapGuarded(target)

	if hooks.Flags then
		for _, flag in hooks.Flags do
			wrapFlag(flag, target)
		end
	end

	target.Lock = function(self, text)
		if type(text) == "string" and text ~= "" then
			target.LockText = text
		elseif type(target.LockText) ~= "string" or target.LockText == "" then
			target.LockText = "Coming Soon"
		end

		if setText then
			setText(target.LockText)
		end

		Library:CloseAllPopups()
		apply(true, "own", true)
		walk(target.LockText, false, hooks.CoverChildren and true or false)
	end
	target.Unlock = function(self)
		if target.Host and target.Host.Locked then
			target.LockText = target.Host.LockText or target.LockText or "Coming Soon"

			if setText then
				setText(target.LockText)
			end

			apply(true, "host", target.HostCover == true)
			walk(target.LockText, false, false)

			return
		end

		apply(false)
		walk(nil, true, false)
	end
	target.__LockFromHost = function(self, text, cover)
		if type(text) == "string" and text ~= "" then
			target.LockText = text
		end

		target.HostCover = cover == true

		if target.LockState == "own" then
			target.Locked = true
			walk(target.LockText, false, false)

			return
		end

		if setText then
			setText(target.LockText or "Coming Soon")
		end

		apply(true, "host", cover == true)
		walk(target.LockText, false, false)
	end

	return target
end

local function attachGroupLock(host, frame, zIndex, hooks)
	hooks = hooks or {}
	host.Items = host.Items or {}

	local parent = frame

	if type(frame) == "table" and frame.Instance then
		parent = frame.Instance
	end

	attachLock(host, parent, zIndex or 40, hooks)

	return host
end

local function finishWidget(host, item, parent, zIndex, options, hooks)
	hooks = hooks or {}
	options = options or {}
	item.Host = host

	if host then
		host.Items = host.Items or {}
		table.insert(host.Items, item)
	end

	if options.Flag then
		hooks.Flags = hooks.Flags or {}
		table.insert(hooks.Flags, options.Flag)
	end

	attachLock(item, parent, zIndex, hooks)

	local text = options.LockText

	if host and host.Locked then
		item:__LockFromHost(type(text) == "string" and text ~= "" and text or host.LockText, false)
	elseif options.Locked then
		item:Lock(type(text) == "string" and text or nil)
	end

	return item
end

local function newTextBox(options)
	local textBox = Library:Create("TextBox", {
		Parent = options.Parent,
		Name = "\0",
		FontFace = Library.Font,
		Text = options.Text or "",
		PlaceholderText = options.Placeholder or "",
		TextSize = options.TextSize or 14,
		ClearTextOnFocus = false,
		BackgroundTransparency = 1,
		Position = options.Pos,
		Size = options.Size,
		TextXAlignment = options.Align or Enum.TextXAlignment.Left,
		ZIndex = options.Z or 1,
		BorderSizePixel = 0,
		TextColor3 = Library.Theme.Text,
		PlaceholderColor3 = Library.Theme.DimText
	}):AddToTheme({
		TextColor3 = "Text",
		PlaceholderColor3 = "DimText"
	})

	if IsMobile then
		newHitbox(options.Parent, (options.Z or 1) + 2):Connect("MouseButton1Down", function()
			textBox.Instance:CaptureFocus()
		end)
	end

	return textBox
end
local function newScroll(options)
	return Library:Create("ScrollingFrame", {
		Parent = options.Parent,
		Name = "\0",
		BackgroundTransparency = 1,
		ScrollBarThickness = 0,
		Selectable = false,
		Active = true,
		AutomaticCanvasSize = options.AutoCanvas and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		Position = options.Pos or UDim2.fromOffset(0, 0),
		Size = options.Size,
		ZIndex = options.Z or 1,
		BorderSizePixel = 0
	})
end
local function ripple(gui)
	gui.ClipsDescendants = true

	local screenScale = Library:GetScreenScale()
	local absolutePosition = gui.AbsolutePosition
	local absoluteSize = gui.AbsoluteSize
	local mouse = UserInputService:GetMouseLocation() - Vector2.new(0, InsetY)
	local x = math.clamp((mouse.X - absolutePosition.X) / screenScale, 0, absoluteSize.X / screenScale)
	local y = math.clamp((mouse.Y - absolutePosition.Y) / screenScale, 0, absoluteSize.Y / screenScale)
	local circle = Library:Create("Frame", {
		Parent = gui,
		Name = "\0",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(x, y),
		Size = UDim2.fromOffset(0, 0),
		BackgroundColor3 = Library.Theme.Ripple,
		BackgroundTransparency = 0.5,
		ZIndex = gui.ZIndex + 1,
		BorderSizePixel = 0
	})

	addCorner(circle)

	local size = math.max(absoluteSize.X, absoluteSize.Y) / screenScale * 1.35

	Library:Tween({
		Size = UDim2.fromOffset(size, size),
		BackgroundTransparency = 1
	}, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), circle.Instance)
	task.delay(0.5, function()
		circle.Instance:Destroy()
	end)
end

Library.Ripple = ripple

local function newCheckbox(parent, position, zIndex)
	local box = newFrame({
		Parent = parent,
		Pos = position,
		Size = UDim2.fromOffset(17, 17),
		Color = "Element",
		Round = 3,
		Clips = true,
		Z = zIndex
	})
	local check = newImage({
		Parent = box.Instance,
		Icon = "10709790644",
		Pos = UDim2.fromOffset(2, 10),
		Size = UDim2.fromOffset(14, 14),
		Transparency = 1,
		Z = zIndex + 1
	})

	check.Instance.ImageColor3 = Library.Theme.CheckColor

	local checkbox

	checkbox = {
		Box = box,
		Check = check,
		State = nil,
		SetVisual = function(self, state, instant)
			state = state and true or false

			if checkbox.State == state then
				return
			end

			checkbox.State = state

			local tweenInfo = instant and TweenInfo.new(0) or TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

			Library:StampResting(check.Instance, "ImageTransparency", state and 0 or 1)

			if state then
				box:ChangeItemTheme({
					BackgroundColor3 = "Accent"
				})
				Library:Tween({
					BackgroundColor3 = Library.Theme.Accent
				}, tweenInfo, box.Instance)

				if not instant then
					check.Instance.Position = UDim2.fromOffset(2, 10)
				end

				Library:Tween({
					ImageTransparency = 0,
					Position = UDim2.fromOffset(2, 2)
				}, tweenInfo, check.Instance)
			else
				box:ChangeItemTheme({
					BackgroundColor3 = "Element"
				})
				Library:Tween({
					BackgroundColor3 = Library.Theme.Element
				}, tweenInfo, box.Instance)
				Library:Tween({
					ImageTransparency = 1,
					Position = UDim2.fromOffset(2, 10)
				}, tweenInfo, check.Instance)
			end
		end
	}

	return checkbox
end
local SwitchWidth = IsMobile and 44 or 36
local SwitchHeight = IsMobile and 26 or 20
local SwitchOff = Color3.fromRGB(48, 48, 48)
local SwitchOn = Color3.fromRGB(244, 244, 244)
local KnobOff = Color3.fromRGB(176, 176, 176)
local KnobOn = Color3.fromRGB(14, 14, 14)

local function newSwitch(parent, position, zIndex)
	local knobSize = SwitchHeight - 4
	local track = newFrame({
		Parent = parent,
		Anchor = Vector2.new(1, 0.5),
		Pos = position,
		Size = UDim2.fromOffset(SwitchWidth, SwitchHeight),
		RawColor = SwitchOff,
		Round = true,
		Z = zIndex
	})
	local knob = newFrame({
		Parent = track.Instance,
		Anchor = Vector2.new(0, 0.5),
		Pos = UDim2.new(0, 2, 0.5, 0),
		Size = UDim2.fromOffset(knobSize, knobSize),
		RawColor = KnobOff,
		Round = true,
		Z = zIndex + 1
	})
	local switch

	switch = {
		Track = track,
		Knob = knob,
		State = nil,
		SetVisual = function(self, state, instant)
			state = state and true or false

			if switch.State == state then
				return
			end

			switch.State = state

			local tweenInfo = instant and TweenInfo.new(0) or TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

			Library:Tween({
				BackgroundColor3 = state and SwitchOn or SwitchOff
			}, tweenInfo, track.Instance)
			Library:Tween({
				BackgroundColor3 = state and KnobOn or KnobOff,
				Position = state and UDim2.new(1, -(knobSize + 2), 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
			}, tweenInfo, knob.Instance)
		end
	}

	return switch
end
local function newPopup(frame, zIndex, getPosition, getAnchor)
	local popup

	local function settle()
		popup.Debounce = false

		if popup.Wanted ~= popup.IsOpen then
			popup:SetOpen(popup.Wanted)
		end
	end

	local function show()
		if popup.OnOpen then
			popup.OnOpen()
		end

		frame.Instance.Parent = Library.Holder.Instance
		frame.Instance.Position = getPosition(-6)
		frame.Instance.Visible = true
		Library.TouchShields[frame.Instance] = zIndex
		popup.DidDim = not popup.NoDim

		if popup.DidDim then
			Library:SetDim(true)
		end

		frame:Tween({
			Position = getPosition(8)
		})

		for v in Library.OpenFrames do
			if v ~= popup and v ~= popup.Host and v.Host ~= popup then
				v:SetOpen(false)
			end
		end

		Library.OpenFrames[popup] = popup

		if popup.Host and popup.Host.OnChildState then
			popup.Host.OnChildState()
		end

		frame:FadeDescendants(true, settle)
	end

	local function hide()
		for v in Library.OpenFrames do
			if v.Host == popup then
				v:SetOpen(false)
			end
		end

		Library.OpenFrames[popup] = nil

		if popup.Host and popup.Host.OnChildState then
			popup.Host.OnChildState()
		end

		if popup.DidDim then
			popup.DidDim = false
			Library:SetDim(false)
		end

		local restPosition = frame.Instance.Position

		frame:Tween({
			Position = UDim2.fromOffset(restPosition.X.Offset, restPosition.Y.Offset - 8)
		})
		frame:FadeDescendants(false, function()
			if not popup.IsOpen then
				Library.TouchShields[frame.Instance] = nil
				frame.Instance.Parent = Library.UnusedHolder.Instance
			end

			settle()
		end)
	end

	popup = {
		IsOpen = false,
		Wanted = false,
		Debounce = false,
		Host = nil,
		Frame = frame,
		GetAnchor = getAnchor,
		SetOpen = function(self, open)
			open = open and true or false
			popup.Wanted = open

			if popup.Debounce or popup.IsOpen == open then
				return
			end

			popup.IsOpen = open
			popup.Debounce = true

			if popup.OnState then
				popup.OnState(open)
			end

			if open then
				show()
			else
				hide()
			end
		end
	}

	return popup
end
local function belowAnchor(getAnchor, offset, alignRight, width)
	local anchor = getAnchor()
	local screenScale = Library:GetScreenScale()
	local x = anchor.AbsolutePosition.X / screenScale

	if alignRight then
		x = (anchor.AbsolutePosition.X + anchor.AbsoluteSize.X) / screenScale - width
	end

	return UDim2.fromOffset(x, (anchor.AbsolutePosition.Y + anchor.AbsoluteSize.Y + InsetY) / screenScale + (offset or 0))
end
local function besideAnchor(getAnchor, offset)
	local anchor = getAnchor()
	local screenScale = Library:GetScreenScale()

	return UDim2.fromOffset((anchor.AbsolutePosition.X + anchor.AbsoluteSize.X) / screenScale + 6 + (offset or 0), (anchor.AbsolutePosition.Y + InsetY) / screenScale)
end
local function newListPopup(getAnchor, zIndex, getPosition)
	local z = zIndex or 40
	local items = {
		Frame = newFrame({
			Parent = Library.UnusedHolder.Instance,
			Visible = false,
			Clips = true,
			Size = UDim2.fromOffset(140, 0),
			Color = "Section",
			Round = 6,
			Z = z
		})
	}

	items.SearchContainer = newFrame({
		Parent = items.Frame.Instance,
		Visible = false,
		Size = UDim2.new(1, 0, 0, 32),
		Color = "Section",
		Z = z + 5
	})
	newImage({
		Parent = items.SearchContainer.Instance,
		Icon = "10734943674",
		Pos = UDim2.fromOffset(10, 9),
		Size = UDim2.fromOffset(14, 14),
		Color = "DimText",
		Z = z + 6
	})
	items.Search = newTextBox({
		Parent = items.SearchContainer.Instance,
		Placeholder = "Search...",
		Pos = UDim2.fromOffset(30, 0),
		Size = UDim2.new(1, -34, 1, 0),
		Z = z + 6
	})
	newFrame({
		Parent = items.SearchContainer.Instance,
		Pos = UDim2.new(0, 6, 1, -1),
		Size = UDim2.new(1, -12, 0, 1),
		Color = "Line",
		Z = z + 6
	})
	items.Scroll = newScroll({
		Parent = items.Frame.Instance,
		AutoCanvas = true,
		Size = UDim2.new(1, 0, 1, 0),
		Z = z + 4
	})
	Library:Create("UIListLayout", {
		Parent = items.Scroll.Instance,
		SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		Padding = UDim.new(0, 4)
	})
	Library:Create("UIPadding", {
		Parent = items.Scroll.Instance,
		PaddingTop = UDim.new(0, 6),
		PaddingBottom = UDim.new(0, 6)
	})

	local popup

	local function currentAnchor()
		return popup and popup.AnchorOverride or getAnchor()
	end

	popup = newPopup(items.Frame, z, getPosition or function(offset)
		return belowAnchor(currentAnchor, offset)
	end, currentAnchor)
	popup.Items = items
	popup.Order = {}
	popup.OnPick = function()
	end

	local function applyFilter(query)
		local needle = string.lower(query)

		for _, v in popup.Order do
			v.Row.Instance.Visible = needle == "" or string.find(string.lower(v.Name), needle, 1, true) ~= nil
		end
	end

	Library:Connect(items.Search.Instance:GetPropertyChangedSignal("Text"), function()
		applyFilter(items.Search.Instance.Text)
	end)
	popup.AddRow = function(self, name)
		local row = newFrame({
			Parent = items.Scroll.Instance,
			Transparency = 1,
			Size = UDim2.new(1, -8, 0, 30),
			Color = "ElementAlt",
			Round = 4,
			Z = z + 1
		})

		row.Instance.BackgroundTransparency = 1

		local check = newImage({
			Parent = row.Instance,
			Icon = "10709790644",
			Pos = UDim2.fromOffset(9, 8),
			Size = UDim2.fromOffset(14, 14),
			Color = "Accent",
			Transparency = 1,
			Z = z + 2
		})
		local label = newLabel({
			Parent = row.Instance,
			Text = name,
			Pos = UDim2.fromOffset(12, 0),
			Size = UDim2.new(1, -42, 1, 0),
			Color = "DimText",
			Truncate = true,
			Z = z + 2
		})
		local hitbox = newHitbox(row.Instance, z + 3)
		local option

		option = {
			Name = name,
			Selected = false,
			Row = row,
			Set = function(self, selected, instant)
				option.Selected = selected

				local tweenInfo = instant and TweenInfo.new(0) or nil

				Library:StampResting(row.Instance, "BackgroundTransparency", selected and 0 or 1)
				Library:StampResting(check.Instance, "ImageTransparency", selected and 0 or 1)
				label:ChangeItemTheme({
					TextColor3 = selected and "Text" or "DimText"
				})
				Library:Tween({
					BackgroundTransparency = selected and 0 or 1
				}, tweenInfo, row.Instance)
				Library:Tween({
					ImageTransparency = selected and 0 or 1
				}, tweenInfo, check.Instance)
				Library:Tween({
					TextColor3 = selected and Library.Theme.Text or Library.Theme.DimText,
					Position = selected and UDim2.fromOffset(30, 0) or UDim2.fromOffset(12, 0)
				}, tweenInfo, label.Instance)
			end
		}
		hitbox:OnHover(function()
			if option.Selected then
				return
			end

			Library:Tween({
				TextColor3 = Library.Theme.Text
			}, nil, label.Instance)
		end, function()
			if option.Selected then
				return
			end

			Library:Tween({
				TextColor3 = Library.Theme.DimText
			}, nil, label.Instance)
		end)
		hitbox:Connect("MouseButton1Down", function()
			popup.OnPick(option)
		end)
		table.insert(popup.Order, option)

		return option
	end
	popup.Clear = function()
		for _, v in popup.Order do
			v.Row.Instance:Destroy()
		end

		popup.Order = {}
	end
	popup.OnOpen = function()
		local anchor = currentAnchor()
		local screenScale = Library:GetScreenScale()
		local searchable = #popup.Order > 10

		items.Search.Instance.Text = ""
		applyFilter("")

		local fixedWidth = popup.FixedWidth or anchor.AbsoluteSize.X / screenScale
		local listHeight = math.min(#popup.Order * 34 - 4, 166) + 12

		if searchable then
			items.SearchContainer.Instance.Visible = true
			items.Scroll.Instance.Position = UDim2.fromOffset(0, 32)
			items.Scroll.Instance.Size = UDim2.new(1, 0, 1, -32)
			items.Frame.Instance.Size = UDim2.fromOffset(fixedWidth, listHeight + 32)
		else
			items.SearchContainer.Instance.Visible = false
			items.Scroll.Instance.Position = UDim2.fromOffset(0, 0)
			items.Scroll.Instance.Size = UDim2.new(1, 0, 1, 0)
			items.Frame.Instance.Size = UDim2.fromOffset(fixedWidth, listHeight)
		end
	end

	return popup
end
local function newContextMenu(entries, zIndex)
	local z = zIndex or 55
	local frame = newFrame({
		Parent = Library.UnusedHolder.Instance,
		Visible = false,
		Size = UDim2.fromOffset(170, #entries * 32),
		Color = "Section",
		Round = 6,
		Z = z
	})
	local menu

	for k, v in entries do
		local row = newFrame({
			Parent = frame.Instance,
			Transparency = 1,
			Pos = UDim2.fromOffset(0, (k - 1) * 32),
			Size = UDim2.new(1, 0, 0, 32),
			Z = z + 1
		})

		if k > 1 then
			newFrame({
				Parent = frame.Instance,
				Pos = UDim2.fromOffset(10, (k - 1) * 32),
				Size = UDim2.new(1, -20, 0, 1),
				Color = "Line",
				Z = z + 2
			})
		end

		local icon = newImage({
			Parent = row.Instance,
			Icon = v.Icon,
			Pos = UDim2.fromOffset(12, 9),
			Size = UDim2.fromOffset(14, 14),
			Color = not v.Red and "Text" or nil,
			Z = z + 2
		})
		local label = newLabel({
			Parent = row.Instance,
			Text = v.Text,
			Pos = UDim2.fromOffset(34, 0),
			Size = UDim2.new(1, -40, 1, 0),
			Color = not v.Red and "Text" or nil,
			Z = z + 2
		})

		if v.Red then
			icon.Instance.ImageColor3 = Color3.fromRGB(255, 80, 80)
			label.Instance.TextColor3 = Color3.fromRGB(255, 80, 80)
		end

		newHitbox(row.Instance, z + 3):Connect("MouseButton1Down", function()
			menu:SetOpen(false)
			Library:SafeCall(v.Callback)
		end)
	end

	menu = newPopup(frame, z, function(offset)
		return besideAnchor(function()
			return menu.Anchor
		end, offset)
	end, function()
		return menu.Anchor
	end)

	return menu
end
local function newColorDot(parent, position, zIndex)
	local halo = newFrame({
		Parent = parent,
		Pos = position,
		Size = UDim2.fromOffset(20, 20),
		Transparency = 0.7,
		Round = true,
		Z = zIndex
	})
	local core = newFrame({
		Parent = halo.Instance,
		Anchor = Vector2.new(0.5, 0.5),
		Pos = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.fromOffset(12, 12),
		Round = true,
		Z = zIndex + 1
	})

	return {
		Halo = halo,
		Core = core,
		SetColor = function(self, color, transparency)
			local coreTransparency = transparency or 0

			Library:StampResting(core.Instance, "BackgroundTransparency", coreTransparency)
			Library:Tween({
				BackgroundColor3 = color
			}, nil, halo.Instance)
			Library:Tween({
				BackgroundColor3 = color,
				BackgroundTransparency = coreTransparency
			}, nil, core.Instance)
		end
	}
end
local function newColorPopup(getAnchor, title, zIndex)
	local z = zIndex or 50
	local hue = 0
	local saturation = 0
	local brightness = 1
	local items = {
		Frame = newFrame({
			Parent = Library.UnusedHolder.Instance,
			Visible = false,
			Size = UDim2.fromOffset(186, 242),
			Color = "Section",
			Round = 8,
			Z = z
		})
	}

	items.Preview = newFrame({
		Parent = items.Frame.Instance,
		Pos = UDim2.fromOffset(12, 9),
		Size = UDim2.fromOffset(15, 15),
		Round = true,
		Z = z + 1
	})
	Library:Create("UIStroke", {
		Parent = items.Preview.Instance,
		Color = Color3.new(0, 0, 0),
		Thickness = 1,
		Transparency = 0.55
	})

	newLabel({
		Parent = items.Frame.Instance,
		Text = title or "Color",
		TextSize = 13,
		Pos = UDim2.fromOffset(34, 6),
		Size = UDim2.new(1, -46, 0, 18),
		Truncate = true,
		Z = z + 1
	})
	items.SVBox = newFrame({
		Parent = items.Frame.Instance,
		Pos = UDim2.fromOffset(12, 34),
		Size = UDim2.fromOffset(140, 140),
		Round = 6,
		Z = z + 1
	})
	items.SVBox.Instance.BackgroundColor3 = Color3.fromHSV(0, 1, 1)
	Library:Create("UIGradient", {
		Parent = newFrame({
			Parent = items.SVBox.Instance,
			Size = UDim2.new(1, 0, 1, 0),
			Round = 6,
			Z = z + 2
		}).Instance,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 1)
		})
	})
	Library:Create("UIGradient", {
		Parent = newFrame({
			Parent = items.SVBox.Instance,
			Size = UDim2.new(1, 0, 1, 0),
			RawColor = Color3.new(0, 0, 0),
			Round = 6,
			Z = z + 3
		}).Instance,
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(1, 0)
		})
	})
	items.SVCursor = newFrame({
		Parent = items.SVBox.Instance,
		Anchor = Vector2.new(0.5, 0.5),
		Pos = UDim2.fromOffset(140, 0),
		Size = UDim2.fromOffset(12, 12),
		Round = true,
		Z = z + 4
	})
	Library:Create("UIStroke", {
		Parent = items.SVCursor.Instance,
		Color = Color3.new(0, 0, 0),
		Thickness = 1
	})
	items.HueBar = newFrame({
		Parent = items.Frame.Instance,
		Pos = UDim2.fromOffset(160, 34),
		Size = UDim2.fromOffset(14, 140),
		Round = 6,
		Z = z + 1
	})
	Library:Create("UIGradient", {
		Parent = items.HueBar.Instance,
		Rotation = 90,
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)),
			ColorSequenceKeypoint.new(0.17, Color3.fromHSV(0.17, 1, 1)),
			ColorSequenceKeypoint.new(0.33, Color3.fromHSV(0.33, 1, 1)),
			ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.5, 1, 1)),
			ColorSequenceKeypoint.new(0.67, Color3.fromHSV(0.67, 1, 1)),
			ColorSequenceKeypoint.new(0.83, Color3.fromHSV(0.83, 1, 1)),
			ColorSequenceKeypoint.new(1, Color3.fromHSV(1, 1, 1))
		})
	})
	items.HueCursor = newFrame({
		Parent = items.HueBar.Instance,
		Anchor = Vector2.new(0.5, 0.5),
		Pos = UDim2.new(0.5, 0, 0, 0),
		Size = UDim2.fromOffset(10, 10),
		Round = true,
		Z = z + 2
	})
	Library:Create("UIStroke", {
		Parent = items.HueCursor.Instance,
		Color = Color3.new(0, 0, 0),
		Thickness = 1
	})
	items.AlphaBar = newFrame({
		Parent = items.Frame.Instance,
		Pos = UDim2.fromOffset(12, 182),
		Size = UDim2.fromOffset(162, 12),
		Round = true,
		Z = z + 1
	})

	local alphaGradient = Library:Create("UIGradient", {
		Parent = items.AlphaBar.Instance,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(1, 1)
		})
	})

	items.AlphaCursor = newFrame({
		Parent = items.AlphaBar.Instance,
		Anchor = Vector2.new(0.5, 0.5),
		Pos = UDim2.new(0, 5, 0.5, 0),
		Size = UDim2.fromOffset(10, 10),
		Round = true,
		Z = z + 2
	})
	Library:Create("UIStroke", {
		Parent = items.AlphaCursor.Instance,
		Color = Color3.new(0, 0, 0),
		Thickness = 1
	})
	items.HexBox = newFrame({
		Parent = items.Frame.Instance,
		Pos = UDim2.fromOffset(12, 204),
		Size = UDim2.fromOffset(162, 28),
		Color = "Element",
		Round = 5,
		Clips = true,
		Z = z + 1
	})
	items.HexInput = newTextBox({
		Parent = items.HexBox.Instance,
		Text = "#FFFFFF",
		Pos = UDim2.fromOffset(10, 0),
		Size = UDim2.new(1, -34, 1, 0),
		Z = z + 2
	})
	newImage({
		Parent = items.HexBox.Instance,
		Icon = "10734919691",
		Pos = UDim2.new(1, -22, 0, 7),
		Size = UDim2.fromOffset(14, 14),
		Color = "DimText",
		Z = z + 2
	})

	local popup

	local function currentAnchor()
		return popup and popup.AnchorOverride or getAnchor()
	end

	popup = newPopup(items.Frame, z, function(offset)
		return besideAnchor(currentAnchor, offset)
	end, currentAnchor)
	popup.Color = Color3.new(1, 1, 1)
	popup.Alpha = 0
	popup.Callback = function()
	end

	local function refresh(silent, instant)
		popup.Color = Color3.fromHSV(hue, saturation, brightness)
		items.SVBox.Instance.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
		items.Preview.Instance.BackgroundColor3 = popup.Color

		local tweenInfo = instant and TweenInfo.new(0) or TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

		Library:Tween({
			Position = UDim2.fromOffset(saturation * 140, (1 - brightness) * 140)
		}, tweenInfo, items.SVCursor.Instance)
		Library:Tween({
			Position = UDim2.new(0.5, 0, 0, hue * 140)
		}, tweenInfo, items.HueCursor.Instance)
		Library:Tween({
			Position = UDim2.new(0, math.clamp(popup.Alpha * 162, 5, 157), 0.5, 0)
		}, tweenInfo, items.AlphaCursor.Instance)
		alphaGradient.Instance.Color = ColorSequence.new(popup.Color)
		items.HexInput.Instance.Text = "#" .. popup.Color:ToHex():upper()

		if not silent then
			popup.Callback(popup.Color, popup.Alpha)
		end
	end

	popup.Set = function(self, color, alpha, silent)
		local h, s, v = color:ToHSV()

		hue = h
		saturation = s
		brightness = v
		popup.Alpha = alpha or 0
		refresh(silent, true)
	end

	local dragTarget

	local function updateDrag(input)
		local mouse = pointerPosition(input)

		if dragTarget == "SV" then
			local instance = items.SVBox.Instance

			saturation = math.clamp((mouse.X - instance.AbsolutePosition.X) / instance.AbsoluteSize.X, 0, 1)
			brightness = 1 - math.clamp((mouse.Y - instance.AbsolutePosition.Y) / instance.AbsoluteSize.Y, 0, 1)
		elseif dragTarget == "Hue" then
			local instance = items.HueBar.Instance

			hue = math.clamp((mouse.Y - instance.AbsolutePosition.Y) / instance.AbsoluteSize.Y, 0, 0.999)
		else
			if dragTarget ~= "Alpha" then
				return
			end

			local instance = items.AlphaBar.Instance

			popup.Alpha = math.clamp((mouse.X - instance.AbsolutePosition.X) / instance.AbsoluteSize.X, 0, 1)
		end

		refresh()
	end
	local function endDrag()
		dragTarget = nil
	end

	local function bindDrag(gui, target)
		gui.InputBegan:Connect(function(input)
			if isPress(input) then
				dragTarget = target
				updateDrag(input)
				beginDrag(popup, input, updateDrag, endDrag)
			end
		end)
	end

	bindDrag(items.SVBox.Instance, "SV")
	bindDrag(items.HueBar.Instance, "Hue")
	bindDrag(items.AlphaBar.Instance, "Alpha")
	items.HexInput.Instance.FocusLost:Connect(function()
		local hex = string.gsub(items.HexInput.Instance.Text, "#", "")
		local ok, parsed = pcall(Color3.fromHex, hex)

		if ok then
			popup:Set(parsed, popup.Alpha)
		else
			refresh(true, true)
		end
	end)
	refresh(true, true)

	return popup
end

function Library:GetConfig(createdDate)
	local data = {}

	for k, v in Library.Flags do
		if typeof(v) == "Color3" then
			data[k] = {
				__color = v:ToHex()
			}
		else
			data[k] = v
		end
	end

	local themeData = {}

	for _, v in Library.ThemeKeys do
		themeData[v] = Library.Theme[v]:ToHex()
	end

	themeData.Accent = Library.Theme.Accent:ToHex()
	data.__theme = themeData
	data.__created = createdDate or os.date("%d.%m.%Y")

	return HttpService:JSONEncode(data)
end
local function sameValue(a, b)
	if typeof(a) == "Color3" and type(b) == "table" and b.__color then
		return a:ToHex() == b.__color
	end

	if type(a) ~= "table" or type(b) ~= "table" then
		if type(a) == "number" and type(b) == "number" then
			return math.abs(a - b) < 1e-9
		end

		return a == b
	end

	for k, v in a do
		if not sameValue(v, b[k]) then
			return false
		end
	end

	for k in b do
		if a[k] == nil then
			return false
		end
	end

	return true
end

function Library:LoadConfig(source)
	local data = HttpService:JSONDecode(source)

	if type(data) ~= "table" then
		error("config is not an object", 2)
	end

	local wasSilent = Library.Silent

	Library.Silent = true

	for k, v in data do
		local setter = Library.SetFlags[k]

		if setter and not sameValue(Library.Flags[k], v) then
			local ok, err = pcall(function()
				if type(v) == "table" and v.__color then
					setter(Color3.fromHex(v.__color), v.__alpha)
				else
					setter(v)
				end
			end)

			if not ok then
				warn(err)
			end
		end
	end

	if type(data.__theme) == "table" then
		for k, v in data.__theme do
			local ok, parsed = pcall(Color3.fromHex, v)

			if ok and Library.Theme[k] ~= nil then
				Library.Theme[k] = parsed
			end
		end

		refreshDerivedColors()
		Library.ThemeDirty = true
	end

	Library.Silent = wasSilent
end
function Library:Notification(options)
	if Library.Silent or Library.NotifsHidden then
		return
	end

	options = options or {}
	local name = options.Name or options.Title or "Message"
	local description = options.Description or options.Content or ""
	local duration = options.Duration or 5
	local bounds = description ~= "" and getTextBounds(description, 14, 302, Library.Font) or Vector2.new(0, 0)
	local height = 38 + (description ~= "" and bounds.Y + 6 or 0) + 20
	local card = newFrame({
		Parent = Library.Holder.Instance,
		Anchor = Vector2.new(1, 0),
		Pos = UDim2.new(1, 360, 0, 15),
		Size = UDim2.fromOffset(330, height),
		Color = "Background",
		Round = 10,
		Z = 80
	})

	newImage({
		Parent = card.Instance,
		Icon = options.Icon or "message-square",
		Pos = UDim2.fromOffset(14, 11),
		Size = UDim2.fromOffset(18, 18),
		Color = "Accent",
		Z = 81
	})
	newLabel({
		Parent = card.Instance,
		Text = name,
		TextSize = 16,
		Pos = UDim2.fromOffset(42, 10),
		Size = UDim2.new(1, -70, 0, 20),
		Z = 81
	})

	local closeButton = Library:Create("ImageButton", {
		Parent = card.Instance,
		Name = "\0",
		AutoButtonColor = false,
		ImageColor3 = Library.Theme.DimText,
		BackgroundTransparency = 1,
		Position = UDim2.new(1, -26, 0, 12),
		Size = UDim2.fromOffset(14, 14),
		ZIndex = 82,
		BorderSizePixel = 0
	}):AddToTheme({
		ImageColor3 = "DimText"
	})

	applyIcon(closeButton.Instance, "10747384394")

	local descriptionLabel

	if description ~= "" then
		descriptionLabel = newLabel({
			Parent = card.Instance,
			Text = description,
			Wrapped = true,
			Pos = UDim2.fromOffset(14, 36),
			Size = UDim2.new(1, -28, 0, bounds.Y),
			Color = "DimText",
			YAlign = Enum.TextYAlignment.Top,
			Z = 81
		})
	end

	local progress = newFrame({
		Parent = newFrame({
			Parent = card.Instance,
			Pos = UDim2.new(0, 14, 1, -13),
			Size = UDim2.new(1, -28, 0, 6),
			Color = "Element",
			Round = true,
			Z = 81
		}).Instance,
		Size = UDim2.new(1, 0, 1, 0),
		Round = true,
		Z = 82
	})

	Library:RegisterGradient(Library:Create("UIGradient", {
		Parent = progress.Instance
	}).Instance)

	local notification = {
		Card = card,
		Dead = false,
		Height = height
	}

	table.insert(Library.Notifs, notification)

	local function restack()
		local offsetY = 15

		for _, v in Library.Notifs do
			if not v.Dead then
				Library:Tween({
					Position = UDim2.new(1, -15, 0, offsetY)
				}, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v.Card.Instance)
				offsetY += v.Height + 10
			end
		end
	end

	local startY = 15

	for _, v in Library.Notifs do
		if v ~= notification and not v.Dead then
			startY += v.Height + 10
		end
	end

	card.Instance.Position = UDim2.new(1, 360, 0, startY)
	card:Tween({
		Position = UDim2.new(1, -15, 0, startY)
	}, TweenInfo.new(0.45, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out))

	local function dismiss()
		if notification.Dead then
			return
		end

		notification.Dead = true
		Library:Tween({
			Position = UDim2.new(1, -15, 0, card.Instance.Position.Y.Offset - 14)
		}, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), card.Instance)
		card:FadeDescendants(false)
		task.delay(0.3, function()
			local index = table.find(Library.Notifs, notification)

			if index then
				table.remove(Library.Notifs, index)
			end

			card.Instance:Destroy()
			restack()
		end)
	end

	if descriptionLabel then
		local function fitDescription()
			local label = descriptionLabel.Instance
			local real = label.TextBounds.Y

			if not notification.Dead and real > label.Size.Y.Offset + 0.5 then
				notification.Height += real - label.Size.Y.Offset
				label.Size = UDim2.new(1, -28, 0, real)
				card.Instance.Size = UDim2.fromOffset(330, notification.Height)
				restack()
			end
		end

		descriptionLabel:Connect(descriptionLabel.Instance:GetPropertyChangedSignal("TextBounds"), fitDescription)
		fitDescription()
	end

	closeButton:Connect("MouseButton1Down", dismiss)
	Library:Tween({
		Size = UDim2.new(0, 0, 1, 0)
	}, TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), progress.Instance)
	task.delay(duration, dismiss)
end

local function initRowHost(host, frame, width, onResize)
	host.Width = width
	host.Frame = frame
	host.Rows = {}
	host.Dividers = {}
	host.NextY = 0
	host.RowCount = 0
	host.PrevNoDivider = false
	host.AddRow = function(self, height, noDivider)
		local zIndex = frame.Instance.ZIndex
		local divider

		if host.RowCount > 0 and not host.PrevNoDivider then
			divider = newFrame({
				Parent = frame.Instance,
				Pos = UDim2.fromOffset(15, host.NextY),
				Size = UDim2.fromOffset(width - 30, 1),
				Color = "Line",
				Z = zIndex + 2
			})

			table.insert(host.Dividers, divider)
		end

		local row = newFrame({
			Parent = frame.Instance,
			Transparency = 1,
			Pos = UDim2.fromOffset(0, host.NextY),
			Size = UDim2.new(1, 0, 0, height),
			Z = zIndex + 1
		})

		table.insert(host.Rows, {
			Object = row,
			Y = host.NextY,
			Height = height,
			Divider = divider
		})
		host.NextY += height
		host.RowCount += 1
		host.PrevNoDivider = noDivider or false
		onResize(host.NextY)

		return row
	end
	host.ResizeRow = function(self, row, height)
		local y = 0
		local changed = false

		for _, entry in host.Rows do
			if entry.Object == row and entry.Height ~= height then
				entry.Height = height
				entry.Object.Instance.Size = UDim2.new(1, 0, 0, height)
				changed = true
			end

			if changed then
				if entry.Divider then
					entry.Divider.Instance.Position = UDim2.fromOffset(15, y)
				end

				entry.Y = y
				entry.Object.Instance.Position = UDim2.fromOffset(0, y)
			end

			y += entry.Height
		end

		if changed then
			host.NextY = y
			onResize(y)
		end
	end
	attachGroupLock(host, frame, (frame.Instance and frame.Instance.ZIndex or 3) + 40)
end
local function registerSearch(section, kind, name, reference)
	if not section.NoSearch and section.SubSection then
		table.insert(Library.SearchIndex, {
			Name = name,
			SectionName = section.NameText,
			SubSection = section.SubSection,
			Kind = kind,
			Ref = reference
		})

		return
	end
end
local function newExtra(section, row, offsetY, rightOffset)
	local right = rightOffset or 27
	local zIndex = row.Instance.ZIndex
	local arrow = Library:Create("ImageButton", {
		Parent = row.Instance,
		Name = "\0",
		AutoButtonColor = false,
		ImageColor3 = Library.Theme.DimText,
		Rotation = 270,
		BackgroundTransparency = 1,
		Position = UDim2.new(1, -right, 0, offsetY),
		Size = UDim2.fromOffset(13, 9),
		ZIndex = zIndex + 5,
		BorderSizePixel = 0
	}):AddToTheme({
		ImageColor3 = "DimText"
	})

	applyIcon(arrow.Instance, "115907894584787")

	local z = math.max(45, zIndex + 16)
	local frame = newFrame({
		Parent = Library.UnusedHolder.Instance,
		Visible = false,
		Size = UDim2.fromOffset(240, 20),
		Color = "Section",
		Round = 10,
		Z = z
	})
	local popup = newPopup(frame, z, function(offset)
		return besideAnchor(function()
			return arrow.Instance
		end, offset)
	end, function()
		return arrow.Instance
	end)

	popup.Host = section.HostPopup
	popup.OnState = function(open)
		Library:Tween({
			Rotation = open and 90 or 270
		}, nil, arrow.Instance)
	end
	arrow:Connect("MouseButton1Down", function()
		popup:SetOpen(not popup.IsOpen)
	end)

	local extra = setmetatable({
		SubSection = nil,
		NameText = section.NameText,
		HostPopup = popup,
		NoSearch = true
	}, Library)

	initRowHost(extra, frame, 240, function(height)
		frame.Instance.Size = UDim2.fromOffset(240, math.max(height, 20))
	end)
	extra.Popup = popup

	return extra
end

local cachedKeybindList

local function getKeybindList()
	if cachedKeybindList then
		return cachedKeybindList
	end

	local keybindList = {
		Rows = {}
	}
	local frame = newFrame({
		Parent = Library.Holder.Instance,
		Visible = false,
		Pos = UDim2.new(0, 15, 0.4, 0),
		Size = UDim2.fromOffset(360, 90),
		Color = "Background",
		Round = 10,
		Z = 20
	})

	Library:Create("UIStroke", {
		Parent = frame.Instance,
		Color = Library.Theme.Line,
		Thickness = 1
	}):AddToTheme({
		Color = "Line"
	})
	newImage({
		Parent = frame.Instance,
		Icon = "10723433811",
		Pos = UDim2.fromOffset(13, 13),
		Size = UDim2.fromOffset(18, 18),
		Color = "Accent",
		Z = 21
	})
	newLabel({
		Parent = frame.Instance,
		Text = "Keybind list",
		TextSize = 16,
		Pos = UDim2.fromOffset(39, 11),
		Size = UDim2.fromOffset(220, 22),
		Align = Enum.TextXAlignment.Left,
		Z = 21
	})

	local pinButton = Library:Create("ImageButton", {
		Parent = frame.Instance,
		Name = "\0",
		AutoButtonColor = false,
		ImageColor3 = Library.Theme.Text,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(330, 13),
		Size = UDim2.fromOffset(18, 18),
		ZIndex = 21,
		BorderSizePixel = 0
	}):AddToTheme({
		ImageColor3 = "Text"
	})

	applyIcon(pinButton.Instance, "125910158111031")
	newFrame({
		Parent = frame.Instance,
		Pos = UDim2.fromOffset(10, 44),
		Size = UDim2.fromOffset(340, 1),
		Color = "Line",
		Z = 21
	})
	newLabel({
		Parent = frame.Instance,
		Text = "Function",
		Pos = UDim2.fromOffset(10, 52),
		Size = UDim2.fromOffset(100, 24),
		Align = Enum.TextXAlignment.Left,
		Color = "DimText",
		Z = 21
	})
	newLabel({
		Parent = frame.Instance,
		Text = "Hotkey",
		Pos = UDim2.fromOffset(115, 52),
		Size = UDim2.fromOffset(90, 24),
		Align = Enum.TextXAlignment.Center,
		Color = "DimText",
		Z = 21
	})
	newLabel({
		Parent = frame.Instance,
		Text = "Status",
		Pos = UDim2.fromOffset(250, 52),
		Size = UDim2.fromOffset(65, 24),
		Align = Enum.TextXAlignment.Center,
		Color = "DimText",
		Z = 21
	})
	keybindList.Frame = frame

	local function shouldShowList()
		if IsMobile then
			return false
		end

		if Library.KeybindsHidden then
			return false
		end

		if not Library.KeybindPinned then
			local window = Library.Windows[1]

			if window and not window.IsOpen then
				return false
			end
		end

		return true
	end

	keybindList.Reflow = function(self, instant)
		local offsetY = 80
		local anyVisible = false

		for _, v in keybindList.Rows do
			if v.ShouldShow then
				anyVisible = true
				v.Frame.Instance.Visible = true
				Library:Tween({
					Position = UDim2.fromOffset(0, offsetY)
				}, instant and TweenInfo.new(0) or TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v.Frame.Instance)
				offsetY += 34
			end
		end

		local height = offsetY + 2
		local visible = anyVisible and shouldShowList()

		if instant then
			frame.Instance.Size = UDim2.fromOffset(360, height)
			frame.Instance.Visible = visible
		else
			if visible then
				frame.Instance.Visible = true
			end

			Library:Tween({
				Size = UDim2.fromOffset(360, height)
			}, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), frame.Instance)

			if not visible then
				task.delay(0.28, function()
					frame.Instance.Visible = anyVisible and shouldShowList()
				end)
			end
		end
	end
	keybindList.ApplyState = function()
		if shouldShowList() then
			keybindList:Reflow()

			if frame.Instance.Visible then
				frame:FadeDescendants(true)
			end
		else
			frame:FadeDescendants(false)
		end
	end

	local function refreshPin(instant)
		local tweenInfo = instant and TweenInfo.new(0) or TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

		if Library.KeybindPinned then
			pinButton:ChangeItemTheme({
				ImageColor3 = "Text"
			})
			Library:Tween({
				ImageColor3 = Library.Theme.Text
			}, tweenInfo, pinButton.Instance)
		else
			pinButton:ChangeItemTheme({
				ImageColor3 = "DimText"
			})
			Library:Tween({
				ImageColor3 = Library.Theme.DimText
			}, tweenInfo, pinButton.Instance)
		end
	end

	refreshPin(true)
	pinButton:Connect("MouseButton1Down", function()
		Library.KeybindPinned = not Library.KeybindPinned
		refreshPin()

		local window = Library.Windows[1]

		if window and not window.IsOpen then
			keybindList:ApplyState()
		end
	end)
	keybindList.AddRow = function(self, keybind)
		local row = {
			ShouldShow = false,
			Frame = newFrame({
				Parent = frame.Instance,
				Visible = false,
				Pos = UDim2.fromOffset(0, 80),
				Size = UDim2.new(1, 0, 0, 30),
				Color = "ElementAlt",
				Z = 21
			})
		}

		row.Frame.Instance.BackgroundTransparency = 1
		Library:StampResting(row.Frame.Instance, "BackgroundTransparency", 1)
		row.NameLabel = newLabel({
			Parent = row.Frame.Instance,
			Text = "",
			Pos = UDim2.fromOffset(10, 0),
			Size = UDim2.fromOffset(100, 30),
			Align = Enum.TextXAlignment.Left,
			Truncate = true,
			Z = 22
		})
		row.KeyLabel = newLabel({
			Parent = row.Frame.Instance,
			Text = "",
			Pos = UDim2.fromOffset(115, 0),
			Size = UDim2.fromOffset(90, 30),
			Align = Enum.TextXAlignment.Center,
			Truncate = true,
			Z = 22
		})
		row.ModeLabel = newLabel({
			Parent = row.Frame.Instance,
			Text = "",
			Pos = UDim2.fromOffset(250, 0),
			Size = UDim2.fromOffset(65, 30),
			Align = Enum.TextXAlignment.Center,
			Truncate = true,
			Z = 22
		})

		local editButton = Library:Create("TextButton", {
			Parent = row.Frame.Instance,
			Name = "\0",
			FontFace = Library.Font,
			TextColor3 = Library.Theme.Text,
			Text = "...",
			TextSize = 24,
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			Position = UDim2.new(1, -44, 0, -6),
			Size = UDim2.fromOffset(42, 34),
			ZIndex = 23,
			BorderSizePixel = 0
		}):AddToTheme({
			TextColor3 = "Text"
		})

		editButton:Connect("MouseButton1Down", function()
			keybind:OpenEditor(editButton.Instance, true)
		end)
		row.Update = function()
			row.NameLabel.Instance.Text = keybind.Name
			row.KeyLabel.Instance.Text = keybind:KeyName()
			row.ModeLabel.Instance.Text = keybind.Mode

			local rowTransparency = keybind.Toggle and keybind.Toggle.Value and 0 or 1

			Library:StampResting(row.Frame.Instance, "BackgroundTransparency", rowTransparency)
			Library:Tween({
				BackgroundTransparency = rowTransparency
			}, nil, row.Frame.Instance)
		end
		row.SetVisible = function(self, visible)
			if row.ShouldShow == visible then
				return
			end

			row.ShouldShow = visible

			if visible then
				row.Frame.Instance.Visible = true
				row.Frame:FadeDescendants(true)
				keybindList:Reflow()
			else
				row.Frame:FadeDescendants(false)
				keybindList:Reflow()
			end
		end
		table.insert(keybindList.Rows, row)
		keybindList:Reflow(true)

		return row
	end
	Library:MakeDraggable(frame.Instance)
	cachedKeybindList = keybindList
	Library.KeybindListObj = keybindList

	return keybindList
end
local function newKeybind(section, toggle, row, options, rightOffset)
	options = options or {}
	local zIndex = row.Instance.ZIndex
	local gear = Library:Create("ImageButton", {
		Parent = row.Instance,
		Name = "\0",
		AutoButtonColor = false,
		ImageColor3 = Library.Theme.DimText,
		BackgroundTransparency = 1,
		Position = UDim2.new(1, -rightOffset - 2, 0, 11),
		Size = UDim2.fromOffset(15, 15),
		ZIndex = zIndex + 5,
		BorderSizePixel = 0
	}):AddToTheme({
		ImageColor3 = "DimText"
	})

	applyIcon(gear.Instance, "10734950309")

	local keybind = {
		Name = options.Name or toggle.Name or "Keybind",
		Key = nil,
		Mode = "Toggle",
		ShowInBinds = options.ShowInBinds ~= false,
		Listening = false,
		ListenStamp = 0,
		Toggle = toggle,
		FromList = false,
		AnchorInstance = gear.Instance
	}
	local editor = newFrame({
		Parent = Library.UnusedHolder.Instance,
		Visible = false,
		Size = UDim2.fromOffset(200, 160),
		Color = "Section",
		Round = 10,
		Z = 70
	})
	local keyBox = newFrame({
		Parent = editor.Instance,
		Pos = UDim2.fromOffset(10, 10),
		Size = UDim2.fromOffset(180, 32),
		Color = "Element",
		Round = 6,
		Clips = true,
		Z = 71
	})

	newImage({
		Parent = keyBox.Instance,
		Icon = "circle-plus",
		Pos = UDim2.fromOffset(10, 9),
		Size = UDim2.fromOffset(14, 14),
		Color = "Text",
		Z = 72
	})

	local keyLabel = newLabel({
		Parent = keyBox.Instance,
		Text = "None",
		Pos = UDim2.fromOffset(32, 0),
		Size = UDim2.new(1, -40, 1, 0),
		Truncate = true,
		Z = 72
	})
	local keyHitbox = newHitbox(keyBox.Instance, 73)
	local modeSwitch = newFrame({
		Parent = editor.Instance,
		Pos = UDim2.fromOffset(10, 50),
		Size = UDim2.fromOffset(180, 28),
		Color = "Element",
		Round = 6,
		Z = 71
	})
	local modeKnob = newFrame({
		Parent = modeSwitch.Instance,
		Pos = UDim2.fromOffset(2, 2),
		Size = UDim2.fromOffset(86, 24),
		Color = "Accent",
		Round = 5,
		Z = 72
	})
	local toggleLabel = newLabel({
		Parent = modeSwitch.Instance,
		Text = "Toggle",
		Pos = UDim2.fromOffset(0, 0),
		Size = UDim2.fromOffset(90, 28),
		Align = Enum.TextXAlignment.Center,
		Z = 73
	})
	local holdLabel = newLabel({
		Parent = modeSwitch.Instance,
		Text = "Hold",
		Pos = UDim2.fromOffset(90, 0),
		Size = UDim2.fromOffset(90, 28),
		Align = Enum.TextXAlignment.Center,
		Z = 73
	})
	local modeToggleHit = Library:Create("TextButton", {
		Parent = modeSwitch.Instance,
		Name = "\0",
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.fromOffset(90, 28),
		ZIndex = 74,
		BorderSizePixel = 0
	})
	local modeHoldHit = Library:Create("TextButton", {
		Parent = modeSwitch.Instance,
		Name = "\0",
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(90, 0),
		Size = UDim2.fromOffset(90, 28),
		ZIndex = 74,
		BorderSizePixel = 0
	})

	newFrame({
		Parent = editor.Instance,
		Pos = UDim2.fromOffset(10, 86),
		Size = UDim2.fromOffset(180, 1),
		Color = "Line",
		Z = 71
	})

	local valueRow = newFrame({
		Parent = editor.Instance,
		Transparency = 1,
		Pos = UDim2.fromOffset(10, 92),
		Size = UDim2.fromOffset(180, 28),
		Z = 71
	})
	local valueLabel = newLabel({
		Parent = valueRow.Instance,
		Text = "Value",
		Pos = UDim2.fromOffset(2, 0),
		Size = UDim2.fromOffset(120, 28),
		Color = "DimText",
		Z = 72
	})
	local valueCheckbox = newCheckbox(valueRow.Instance, UDim2.fromOffset(161, 5), 72)
	local valueHitbox = newHitbox(valueRow.Instance, 73)
	local bindsRow = newFrame({
		Parent = editor.Instance,
		Transparency = 1,
		Pos = UDim2.fromOffset(10, 124),
		Size = UDim2.fromOffset(180, 28),
		Z = 71
	})
	local bindsLabel = newLabel({
		Parent = bindsRow.Instance,
		Text = "Show in binds",
		Pos = UDim2.fromOffset(2, 0),
		Size = UDim2.fromOffset(140, 28),
		Color = "DimText",
		Z = 72
	})
	local bindsCheckbox = newCheckbox(bindsRow.Instance, UDim2.fromOffset(161, 5), 72)
	local bindsHitbox = newHitbox(bindsRow.Instance, 73)
	local editorPopup = newPopup(editor, 70, function(offset)
		return besideAnchor(function()
			return keybind.AnchorInstance
		end, offset)
	end, function()
		return keybind.AnchorInstance
	end)

	editorPopup.Host = section.HostPopup
	keybind.KeyName = function()
		if not keybind.Key then
			return "None"
		end

		if keybind.Key.EnumType == Enum.UserInputType then
			return string.gsub(keybind.Key.Name, "MouseButton", "Mouse")
		end

		return keybind.Key.Name
	end

	local listRow = getKeybindList():AddRow(keybind)

	local function storeFlag()
		if options.Flag then
			Library.Flags[options.Flag] = {
				Key = keybind.Key and keybind.Key.Name or "None",
				KeyType = keybind.Key and (keybind.Key.EnumType == Enum.UserInputType and "UserInputType" or "KeyCode") or "None",
				Mode = keybind.Mode,
				Binds = keybind.ShowInBinds
			}
		end
	end
	local function setModeLabelColor(label, active, info)
		if active then
			label:ChangeItemTheme({
				TextColor3 = function()
					return Color3.new(0, 0, 0)
				end
			})
			Library:Tween({
				TextColor3 = Color3.new(0, 0, 0)
			}, info, label.Instance)
		else
			label:ChangeItemTheme({
				TextColor3 = "Text"
			})
			Library:Tween({
				TextColor3 = Library.Theme.Text
			}, info, label.Instance)
		end
	end

	local lastModeIsToggle

	local function refreshMode(instant)
		local isToggle = keybind.Mode == "Toggle"

		if lastModeIsToggle == isToggle then
			return
		end

		lastModeIsToggle = isToggle

		local tweenInfo = instant and TweenInfo.new(0) or nil
		Library:Tween({
			Position = UDim2.fromOffset(isToggle and 2 or 92, 2)
		}, tweenInfo, modeKnob.Instance)
		setModeLabelColor(toggleLabel, isToggle, tweenInfo)
		setModeLabelColor(holdLabel, not isToggle, tweenInfo)
	end
	local function sync(self, instant)
		keyLabel.Instance.Text = keybind.Listening and "..." or keybind:KeyName()
		refreshMode(instant)
		valueCheckbox:SetVisual(toggle.Value, instant)
		valueLabel:ChangeItemTheme({
			TextColor3 = toggle.Value and "Text" or "DimText"
		})
		Library:Tween({
			TextColor3 = toggle.Value and Library.Theme.Text or Library.Theme.DimText
		}, instant and TweenInfo.new(0) or nil, valueLabel.Instance)
		bindsCheckbox:SetVisual(keybind.ShowInBinds, instant)
		bindsLabel:ChangeItemTheme({
			TextColor3 = keybind.ShowInBinds and "Text" or "DimText"
		})
		Library:Tween({
			TextColor3 = keybind.ShowInBinds and Library.Theme.Text or Library.Theme.DimText
		}, instant and TweenInfo.new(0) or nil, bindsLabel.Instance)
		listRow:Update()
	end

	keybind.Sync = sync
	keybind.SetKey = function(self, key)
		keybind.Key = key
		storeFlag()
		keybind:Sync(true)
	end
	keybind.SetMode = function(self, mode)
		keybind.Mode = mode
		storeFlag()
		keybind:Sync()
	end
	keybind.OpenEditor = function(self, anchor, fromList)
		keybind.AnchorInstance = anchor or gear.Instance
		keybind.FromList = fromList or false
		editorPopup.NoDim = keybind.FromList
		editorPopup:SetOpen(true)
	end
	gear:Connect("MouseButton1Down", function()
		if keybind.Locked then
			return
		end

		if editorPopup.IsOpen then
			editorPopup:SetOpen(false)

			return
		end

		keybind.AnchorInstance = gear.Instance
		keybind.FromList = false
		editorPopup.NoDim = false
		editorPopup:SetOpen(true)
	end)
	keyHitbox:Connect("MouseButton1Down", function()
		if keybind.Locked then
			return
		end

		keybind.Listening = true
		keybind.ListenStamp = os.clock()
		keyLabel.Instance.Text = "..."
	end)
	modeToggleHit:Connect("MouseButton1Down", function()
		if keybind.Locked then
			return
		end

		keybind:SetMode("Toggle")
	end)
	modeHoldHit:Connect("MouseButton1Down", function()
		if keybind.Locked then
			return
		end

		keybind:SetMode("Hold")
	end)
	valueHitbox:Connect("MouseButton1Down", function()
		if keybind.Locked then
			return
		end

		toggle:Set(not toggle.Value)
	end)
	bindsHitbox:Connect("MouseButton1Down", function()
		if keybind.Locked then
			return
		end

		keybind.ShowInBinds = not keybind.ShowInBinds
		storeFlag()
		keybind:Sync()
		listRow:SetVisible(keybind.ShowInBinds)
	end)
	local function matches(input)
		local key = keybind.Key

		if key.EnumType == Enum.KeyCode then
			return input.KeyCode == key
		end

		return key.EnumType == Enum.UserInputType and input.UserInputType == key
	end

	local function onBegan(input, processed)
		if keybind.Locked then
			return
		end

		if keybind.Listening then
			if os.clock() - keybind.ListenStamp < 0.1 then
				return
			end

			keybind.Listening = false

			if input.UserInputType ~= Enum.UserInputType.Keyboard then
				if input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.MouseButton3 then
					keybind:SetKey(input.UserInputType)
				else
					keybind:Sync(true)
				end
			elseif input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then
				keybind:SetKey(nil)
			else
				keybind:SetKey(input.KeyCode)
			end

			return
		end

		if processed then
			return
		end

		if not keybind.Key then
			return
		end

		if UserInputService:GetFocusedTextBox() or not matches(input) then
			return
		end

		if keybind.Mode == "Toggle" then
			toggle:Set(not toggle.Value)
		else
			toggle:Set(true)
		end
	end

	local function onEnded(input)
		if keybind.Locked or not keybind.Key or keybind.Mode ~= "Hold" then
			return
		end

		if matches(input) then
			toggle:Set(false)
		end
	end

	table.insert(KeybindHooks, {
		Began = onBegan,
		Ended = onEnded
	})

	local originalSet = toggle.Set

	toggle.Set = function(self, value, instant)
		originalSet(self, value, instant)
		keybind:Sync(instant)
	end

	if options.Flag then
		Library.SetFlags[options.Flag] = function(data)
			if type(data) ~= "table" then
				return
			end

			local key
			local keyType = string.gsub(tostring(data.KeyType or ""), "^Enum%.", "")

			if keyType == "KeyCode" then
				pcall(function()
					key = Enum.KeyCode[data.Key]
				end)
			elseif keyType == "UserInputType" then
				pcall(function()
					key = Enum.UserInputType[data.Key]
				end)
			end

			keybind.Key = key
			keybind.Mode = data.Mode or "Toggle"

			if data.Binds ~= nil then
				keybind.ShowInBinds = data.Binds
				listRow:SetVisible(keybind.ShowInBinds)
			end

			storeFlag()
			keybind:Sync(true)
		end
	end

	if options.Default then
		keybind.Key = options.Default
	end

	if options.Mode then
		keybind.Mode = options.Mode
	end

	listRow:SetVisible(keybind.ShowInBinds)
	storeFlag()
	keybind:Sync(true)
	table.insert(Library.Keybinds, keybind)
	attachLock(keybind, nil, nil, {
		Flags = options.Flag and { options.Flag } or nil,
		Close = function()
			keybind.Listening = false

			if editorPopup.IsOpen then
				editorPopup:SetOpen(false)
			end
		end,
		OnLock = function()
			applyIcon(gear.Instance, "lock")
		end,
		OnUnlock = function()
			applyIcon(gear.Instance, "10734950309")
		end
	})

	if options.Locked then
		keybind:Lock(options.LockText)
	end

	return keybind
end

function Library:Toggle(options, ...)
	options = readArgs("Toggle", options, ...)
	local row = self:AddRow(37, options.NoDivider)
	local zIndex = row.Instance.ZIndex
	local checkbox = newSwitch(row.Instance, UDim2.new(1, -15, 0.5, 0), zIndex + 1)
	local label = newLabel({
		Parent = row.Instance,
		Text = options.Name or "Toggle",
		Pos = UDim2.fromOffset(15, 0),
		Size = UDim2.new(1, -100, 1, 0),
		Color = "DimText",
		Truncate = true,
		Z = zIndex + 1
	})
	local hitbox = newHitbox(row.Instance, zIndex + 3)
	local toggle = {
		Value = options.Default or false,
		Name = options.Name or "Toggle"
	}
	local extraOffset = 14 + SwitchWidth

	local function nextExtraOffset()
		extraOffset += 22

		return extraOffset
	end

	toggle.Set = function(self, value, instant)
		value = value and true

		toggle.Value = value or false

		if options.Flag then
			Library.Flags[options.Flag] = toggle.Value
		end

		checkbox:SetVisual(toggle.Value, instant)
		label:ChangeItemTheme({
			TextColor3 = toggle.Value and "Text" or "DimText"
		})
		Library:Tween({
			TextColor3 = toggle.Value and Library.Theme.Text or Library.Theme.DimText
		}, instant and TweenInfo.new(0) or nil, label.Instance)
		Library:SafeCall(options.Callback, toggle.Value)
	end
	hitbox:Connect("MouseButton1Down", function()
		toggle:Set(not toggle.Value)
	end)

	if options.Flag then
		Library.SetFlags[options.Flag] = function(value)
			toggle:Set(value)
		end
	end

	registerSearch(self, "Toggle", options.Name or "Toggle", toggle)
	toggle.Extra = function()
		return newExtra(self, row, 14, nextExtraOffset())
	end
	toggle.Keybind = function(_, keybindOptions, ...)
		keybindOptions = readArgs("Keybind", keybindOptions, ...)

		if keybindOptions.Flag == nil and keybindOptions.Positional and options.Flag then
			keybindOptions.Flag = options.Flag .. " Keybind"
		end

		return newKeybind(self, toggle, row, keybindOptions, nextExtraOffset())
	end
	toggle:Set(toggle.Value, true)
	finishWidget(self, toggle, row.Instance, zIndex + 20, options)
	local makeExtra = toggle.Extra
	toggle.Extra = function()
		return bindLockChild(toggle, makeExtra(), true)
	end
	local makeKeybind = toggle.Keybind
	toggle.Keybind = function(_, keybindOptions, ...)
		return bindLockChild(toggle, makeKeybind(_, keybindOptions, ...), false)
	end

	return toggle
end

local SliderDrag = setmetatable({}, {
	__mode = "k"
})

local function newSliderTrack(row, zIndex, width)
	local track = newFrame({
		Parent = row.Instance,
		Pos = UDim2.fromOffset(15, 31),
		Size = UDim2.fromOffset(width - 30, 7),
		Color = "Element",
		Round = true,
		Z = zIndex + 1
	})
	local fill = newFrame({
		Parent = track.Instance,
		Size = UDim2.fromOffset(6, 7),
		Round = true,
		Z = zIndex + 2
	})

	Library:RegisterGradient(Library:Create("UIGradient", {
		Parent = fill.Instance
	}).Instance)

	return track, fill
end
local function newSliderKnob(parent, position, zIndex)
	local knob = newFrame({
		Parent = parent,
		Anchor = Vector2.new(0.5, 0.5),
		Pos = position,
		Size = UDim2.fromOffset(11, 11),
		Transparency = 1,
		Round = true,
		Z = zIndex + 4
	})
	local bubble = newFrame({
		Parent = knob.Instance,
		Anchor = Vector2.new(0.5, 1),
		Pos = UDim2.new(0.5, 0, 0, -8),
		Size = UDim2.fromOffset(48, 21),
		Color = "ElementAlt",
		Transparency = 1,
		Round = 50,
		Z = zIndex + 5
	})
	local bubbleLabel = newLabel({
		Parent = bubble.Instance,
		Text = "0",
		TextSize = 13,
		Size = UDim2.new(1, 0, 1, 0),
		Align = Enum.TextXAlignment.Center,
		Transparency = 1,
		Z = zIndex + 6
	})

	return knob, bubbleLabel, function(visible)
		Library:StampResting(knob.Instance, "BackgroundTransparency", visible and 0 or 1)
		Library:StampResting(bubble.Instance, "BackgroundTransparency", visible and 0 or 1)
		Library:StampResting(bubbleLabel.Instance, "TextTransparency", visible and 0 or 1)

		local tweenInfo = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

		Library:Tween({
			BackgroundTransparency = visible and 0 or 1
		}, tweenInfo, knob.Instance)
		Library:Tween({
			BackgroundTransparency = visible and 0 or 1
		}, tweenInfo, bubble.Instance)
		Library:Tween({
			TextTransparency = visible and 0 or 1
		}, tweenInfo, bubbleLabel.Instance)
	end
end

function Library:Slider(options, ...)
	options = readArgs("Slider", options, ...)
	local minimum = options.Min or 0
	local maximum = options.Max or 100
	local step = options.Float or 1
	local suffix = options.Suffix or ""
	local row = self:AddRow(48, options.NoDivider)
	local zIndex = row.Instance.ZIndex
	local width = self.Width

	newLabel({
		Parent = row.Instance,
		Text = options.Name or "Slider",
		Pos = UDim2.fromOffset(15, 4),
		Size = UDim2.new(1, -130, 0, 17),
		Color = "DimText",
		Truncate = true,
		Z = zIndex + 1
	})

	local valueLabel = newLabel({
		Parent = row.Instance,
		Text = "",
		Pos = UDim2.new(1, -115, 0, 4),
		Size = UDim2.fromOffset(100, 17),
		Align = Enum.TextXAlignment.Right,
		Z = zIndex + 1
	})
	local track, fill = newSliderTrack(row, zIndex, width)
	local _, bubbleLabel, setBubbleVisible = newSliderKnob(fill.Instance, UDim2.new(1, 0, 0.5, 0), zIndex)
	local dragArea = Library:Create("TextButton", {
		Parent = row.Instance,
		Name = "\0",
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(15, 22),
		Size = UDim2.fromOffset(width - 30, 22),
		ZIndex = zIndex + 3,
		BorderSizePixel = 0
	})
	local slider = {
		Value = options.Default or minimum,
		MinValue = minimum,
		MaxValue = maximum
	}
	local function snap(value)
		return math.clamp(Library:Round(math.clamp(value, minimum, maximum), step), minimum, maximum)
	end

	slider.Set = function(self, value, instant)
		local rounded = snap(value)

		slider.Value = rounded

		if options.Flag then
			Library.Flags[options.Flag] = rounded
		end

		local fraction = (rounded - minimum) / math.max(maximum - minimum, 0.0001)
		local tweenInfo = instant and TweenInfo.new(0) or nil

		Library:Tween({
			Size = UDim2.fromOffset(math.max(fraction * (width - 30), 6), 7)
		}, tweenInfo, fill.Instance)
		valueLabel.Instance.Text = tostring(rounded) .. suffix
		bubbleLabel.Instance.Text = tostring(rounded)
		Library:SafeCall(options.Callback, rounded)
	end

	local function slideTo(value, force)
		if slider.Locked then
			return
		end

		if force or snap(value) ~= slider.Value then
			slider:Set(value)
		end
	end

	local function updateFromPointer(input, force)
		local fraction = math.clamp((pointerPosition(input).X - track.Instance.AbsolutePosition.X) / track.Instance.AbsoluteSize.X, 0, 1)

		slideTo(minimum + (maximum - minimum) * fraction, force)
	end

	local function endDrag()
		setBubbleVisible(false)
	end

	dragArea.Instance.InputBegan:Connect(function(input)
		if isPress(input) then
			setBubbleVisible(true)
			updateFromPointer(input, true)
			beginDrag(slider, input, updateFromPointer, endDrag)
		end
	end)
	SliderDrag[slider] = slideTo

	if options.Flag then
		Library.SetFlags[options.Flag] = function(value)
			slider:Set(value, true)
		end
	end

	registerSearch(self, "Slider", options.Name or "Slider", slider)
	slider.Extra = function()
		valueLabel.Instance.Position = UDim2.new(1, -135, 0, 4)

		return newExtra(self, row, 8)
	end
	slider:Set(slider.Value, true)
	finishWidget(self, slider, row.Instance, zIndex + 20, options)
	local makeExtra = slider.Extra
	slider.Extra = function()
		return bindLockChild(slider, makeExtra(), true)
	end

	return slider
end
function Library:RangeSlider(options, ...)
	options = readArgs("RangeSlider", options, ...)
	local minimum = options.Min or 0
	local maximum = options.Max or 100
	local step = options.Float or 1
	local suffix = options.Suffix or ""
	local minGap = options.MinGap or 0
	local row = self:AddRow(48, options.NoDivider)
	local zIndex = row.Instance.ZIndex
	local width = self.Width

	newLabel({
		Parent = row.Instance,
		Text = options.Name or "Range",
		Pos = UDim2.fromOffset(15, 4),
		Size = UDim2.new(1, -160, 0, 17),
		Color = "DimText",
		Truncate = true,
		Z = zIndex + 1
	})

	local valueLabel = newLabel({
		Parent = row.Instance,
		Text = "",
		Pos = UDim2.new(1, -145, 0, 4),
		Size = UDim2.fromOffset(130, 17),
		Align = Enum.TextXAlignment.Right,
		Z = zIndex + 1
	})
	local track, fill = newSliderTrack(row, zIndex, width)

	fill.Instance.Position = UDim2.fromOffset(0, 0)

	local _, minBubbleLabel, setMinBubbleVisible = newSliderKnob(fill.Instance, UDim2.new(0, 0, 0.5, 0), zIndex)
	local _, maxBubbleLabel, setMaxBubbleVisible = newSliderKnob(fill.Instance, UDim2.new(1, 0, 0.5, 0), zIndex)
	local dragArea = Library:Create("TextButton", {
		Parent = row.Instance,
		Name = "\0",
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(15, 22),
		Size = UDim2.fromOffset(width - 30, 22),
		ZIndex = zIndex + 3,
		BorderSizePixel = 0
	})
	local range = {
		Min = options.DefaultMin or minimum,
		Max = options.DefaultMax or maximum,
		MinValue = minimum,
		MaxValue = maximum
	}
	local activeHandle = "Max"

	local function resolve(low, high, changedHandle)
		local min = math.clamp(Library:Round(math.clamp(low, minimum, maximum), step), minimum, maximum)
		local max = math.clamp(Library:Round(math.clamp(high, minimum, maximum), step), minimum, maximum)

		if max - min < minGap then
			if changedHandle == "Min" then
				min = math.max(minimum, max - minGap)
			else
				max = math.min(maximum, min + minGap)
			end

			if max - min < minGap then
				min = math.max(minimum, max - minGap)
			end
		end

		if max < min then
			min, max = max, min
		end

		return min, max
	end

	range.Set = function(self, low, high, instant, changedHandle)
		local min, max = resolve(low, high, changedHandle)

		range.Min = min
		range.Max = max

		if options.Flag then
			Library.Flags[options.Flag] = {
				Min = min,
				Max = max
			}
		end

		local trackWidth = width - 30
		local lowFraction = (min - minimum) / math.max(maximum - minimum, 0.0001)
		local highFraction = (max - minimum) / math.max(maximum - minimum, 0.0001)
		local tweenInfo = instant and TweenInfo.new(0) or nil

		Library:Tween({
			Position = UDim2.fromOffset(lowFraction * trackWidth, 0),
			Size = UDim2.fromOffset(math.max((highFraction - lowFraction) * trackWidth, 2), 7)
		}, tweenInfo, fill.Instance)

		valueLabel.Instance.Text = tostring(min) .. suffix .. " - " .. tostring(max) .. suffix
		minBubbleLabel.Instance.Text = tostring(min)
		maxBubbleLabel.Instance.Text = tostring(max)
		Library:SafeCall(options.Callback, min, max)
	end

	local function slideTo(handle, value, force)
		if range.Locked then
			return
		end

		local low = handle == "Min" and value or range.Min
		local high = handle == "Min" and range.Max or value
		local min, max = resolve(low, high, handle)

		if force or min ~= range.Min or max ~= range.Max then
			range:Set(low, high, false, handle)
		end
	end

	local function updateFromPointer(input, force)
		local fraction = math.clamp((pointerPosition(input).X - track.Instance.AbsolutePosition.X) / track.Instance.AbsoluteSize.X, 0, 1)

		slideTo(activeHandle, minimum + (maximum - minimum) * fraction, force)
	end

	local function endDrag()
		setMinBubbleVisible(false)
		setMaxBubbleVisible(false)
	end

	dragArea.Instance.InputBegan:Connect(function(input)
		if isPress(input) then
			local pointer = pointerPosition(input)
			local absolutePosition = fill.Instance.AbsolutePosition
			local absoluteSize = fill.Instance.AbsoluteSize

			activeHandle = math.abs(pointer.X - absolutePosition.X) < math.abs(pointer.X - (absolutePosition.X + absoluteSize.X)) and "Min" or "Max"

			if activeHandle == "Min" then
				setMinBubbleVisible(true)
			else
				setMaxBubbleVisible(true)
			end

			updateFromPointer(input, true)
			beginDrag(range, input, updateFromPointer, endDrag)
		end
	end)
	SliderDrag[range] = slideTo

	if options.Flag then
		Library.SetFlags[options.Flag] = function(data)
			if type(data) == "table" and data.Min ~= nil then
				range:Set(data.Min, data.Max, true)
			end
		end
	end

	registerSearch(self, "RangeSlider", options.Name or "Range", range)
	range.Extra = function()
		valueLabel.Instance.Position = UDim2.new(1, -165, 0, 4)

		return newExtra(self, row, 8)
	end
	range:Set(range.Min, range.Max, true)
	finishWidget(self, range, row.Instance, zIndex + 20, options)
	local makeExtra = range.Extra
	range.Extra = function()
		return bindLockChild(range, makeExtra(), true)
	end

	return range
end
local function joinValues(list)
	if #list == 0 then
		return "None"
	end

	local names = table.create(#list)

	for index, value in list do
		names[index] = tostring(value)
	end

	return table.concat(names, ", ")
end

function Library:Dropdown(options, ...)
	options = readArgs("Dropdown", options, ...)
	local optionList = options.Options or {}
	local multi = options.Multi or options.MultiSelect or false
	local row = self:AddRow(64, options.NoDivider)
	local zIndex = row.Instance.ZIndex
	local width = self.Width

	newLabel({
		Parent = row.Instance,
		Text = options.Name or "Dropdown",
		Pos = UDim2.fromOffset(15, 4),
		Size = UDim2.new(1, -60, 0, 17),
		Color = "DimText",
		Truncate = true,
		Z = zIndex + 1
	})

	local box = newFrame({
		Parent = row.Instance,
		Pos = UDim2.fromOffset(15, 27),
		Size = UDim2.fromOffset(width - 30, 30),
		Color = "Element",
		Round = 6,
		Clips = true,
		Z = zIndex + 1
	})
	local valueLabel = newLabel({
		Parent = box.Instance,
		Text = "None",
		Pos = UDim2.fromOffset(12, 0),
		Size = UDim2.new(1, -44, 1, 0),
		Truncate = true,
		Z = zIndex + 2
	})
	local arrow = newImage({
		Parent = box.Instance,
		Icon = "115907894584787",
		Pos = UDim2.new(1, -25, 0, 11),
		Size = UDim2.fromOffset(13, 9),
		Color = "DimText",
		Z = zIndex + 2
	})
	local hitbox = newHitbox(box.Instance, zIndex + 3)
	local popup = newListPopup(function()
		return box.Instance
	end, math.max(72, zIndex + 12))

	popup.Host = self.HostPopup
	popup.OnState = function(open)
		Library:Tween({
			Rotation = open and 180 or 0
		}, nil, arrow.Instance)
	end

	local dropdown = {
		Value = multi and {} or nil,
		Multi = multi,
		Popup = popup
	}

	local function commit(silent)
		if multi then
			local value = {}

			for _, v in popup.Order do
				if v.Selected then
					table.insert(value, v.Option)
				end
			end

			dropdown.Value = value
			valueLabel.Instance.Text = joinValues(value)

			if options.Flag then
				Library.Flags[options.Flag] = value
			end
		else
			valueLabel.Instance.Text = dropdown.Value ~= nil and tostring(dropdown.Value) or "None"

			if options.Flag then
				Library.Flags[options.Flag] = dropdown.Value
			end
		end

		if dropdown.SearchMini then
			dropdown.SearchMini.Text = valueLabel.Instance.Text
		end

		if not silent then
			Library:SafeCall(options.Callback, dropdown.Value)
		end
	end

	for _, v in optionList do
		popup:AddRow(tostring(v)).Option = v
	end

	popup.OnPick = function(option)
		if multi then
			option:Set(not option.Selected)
		else
			for _, v in popup.Order do
				v:Set(v == option)
			end

			dropdown.Value = option.Option
		end

		commit()
	end
	dropdown.Set = function(self, value, silent)
		if multi then
			local wanted = {}

			if type(value) == "table" then
				for _, v in value do
					wanted[tostring(v)] = true
				end
			end

			for _, v in popup.Order do
				v:Set(wanted[tostring(v.Option)] == true, silent)
			end
		else
			dropdown.Value = nil

			for _, v in popup.Order do
				local selected = tostring(v.Option) == tostring(value)

				v:Set(selected, silent)

				if selected then
					dropdown.Value = v.Option
				end
			end
		end

		commit(silent)
	end
	dropdown.Refresh = function(self, options)
		popup:Clear()

		for _, v in options do
			popup:AddRow(tostring(v)).Option = v
		end

		dropdown.Value = multi and {} or nil
		commit(true)
	end
	hitbox:Connect("MouseButton1Down", function()
		popup.AnchorOverride = nil
		popup.Host = self.HostPopup
		popup:SetOpen(not popup.IsOpen)
	end)

	if options.Flag then
		Library.SetFlags[options.Flag] = function(value)
			dropdown:Set(value, true)
		end
	end

	registerSearch(self, "Dropdown", options.Name or "Dropdown", dropdown)
	dropdown.Extra = function()
		return newExtra(self, row, 8)
	end

	if options.Default == nil then
		commit(true)
	else
		dropdown:Set(options.Default, true)
	end

	finishWidget(self, dropdown, row.Instance, zIndex + 20, options, {
		Close = function()
			popup:SetOpen(false)
		end
	})
	local makeExtra = dropdown.Extra
	dropdown.Extra = function()
		return bindLockChild(dropdown, makeExtra(), true)
	end

	return dropdown
end
function Library:Textbox(options, ...)
	options = readArgs("Textbox", options, ...)
	local inputs = options.Inputs or { {
		Placeholder = options.Placeholder,
		Default = options.Default,
		Flag = options.Flag
	} }
	local hasName = options.Name ~= nil
	local row = self:AddRow(hasName and 58 or 40, options.NoDivider)
	local zIndex = row.Instance.ZIndex
	local width = self.Width
	local boxY = hasName and 27 or 5

	if hasName then
		newLabel({
			Parent = row.Instance,
			Text = options.Name,
			Pos = UDim2.fromOffset(15, 4),
			Size = UDim2.new(1, -60, 0, 17),
			Color = "DimText",
			Truncate = true,
			Z = zIndex + 1
		})
	end

	local count = #inputs
	local boxWidth = math.floor((width - 30 - (count - 1) * 8) / count)
	local textbox = {
		Values = {}
	}
	local boxes = {}

	local function fire()
		Library:SafeCall(options.Callback, table.unpack(textbox.Values, 1, count))
	end

	for k, v in inputs do
		local input = newTextBox({
			Parent = newFrame({
				Parent = row.Instance,
				Pos = UDim2.fromOffset(15 + (k - 1) * (boxWidth + 8), boxY),
				Size = UDim2.fromOffset(boxWidth, 30),
				Color = "Element",
				Round = 6,
				Clips = true,
				Z = zIndex + 1
			}).Instance,
			Text = v.Default and tostring(v.Default) or "",
			Placeholder = v.Placeholder or "",
			Pos = UDim2.fromOffset(6, 0),
			Size = UDim2.new(1, -12, 1, 0),
			Align = Enum.TextXAlignment.Center,
			Z = zIndex + 2
		})

		boxes[k] = input
		textbox.Values[k] = v.Default and tostring(v.Default) or ""

		if v.Flag and textbox.Values[k] ~= "" then
			Library.Flags[v.Flag] = textbox.Values[k]
		end

		local function store(shouldFire)
			textbox.Values[k] = input.Instance.Text

			if v.Flag then
				Library.Flags[v.Flag] = input.Instance.Text
			end

			if shouldFire then
				fire()
			end
		end

		Library:Connect(input.Instance.FocusLost, function()
			store(true)
		end)
		Library:Connect(input.Instance:GetPropertyChangedSignal("Text"), function()
			store(false)
		end)

		if v.Flag then
			Library.SetFlags[v.Flag] = function(value)
				input.Instance.Text = tostring(value)
				store(false)
			end
		end
	end

	textbox.Set = function(self, index, value)
		if boxes[index] then
			boxes[index].Instance.Text = tostring(value)
			textbox.Values[index] = tostring(value)
		end
	end
	textbox.Get = function(self, index)
		return textbox.Values[index]
	end
	registerSearch(self, "Textbox", options.Name or inputs[1] and inputs[1].Placeholder or "Textbox", textbox)
	textbox.Extra = function()
		return newExtra(self, row, hasName and 8 or 15)
	end
	local inputFlags = {}
	local inputBoxes = {}

	for k, v in inputs do
		table.insert(inputBoxes, boxes[k].Instance)

		if v.Flag then
			table.insert(inputFlags, v.Flag)
		end
	end

	finishWidget(self, textbox, row.Instance, zIndex + 20, options, {
		Inputs = inputBoxes,
		Flags = inputFlags
	})
	local makeExtra = textbox.Extra
	textbox.Extra = function()
		return bindLockChild(textbox, makeExtra(), true)
	end

	return textbox
end
function Library:Button(options, ...)
	options = readArgs("Button", options, ...)
	local row = self:AddRow(46, options.NoDivider)
	local zIndex = row.Instance.ZIndex
	local width = self.Width
	local box = newFrame({
		Parent = row.Instance,
		Pos = UDim2.fromOffset(15, 8),
		Size = UDim2.fromOffset(width - 30, 30),
		Clips = true,
		Color = "Element",
		Round = 6,
		Z = zIndex + 1
	})
	local label = newLabel({
		Parent = box.Instance,
		Text = options.Name or "Button",
		Size = UDim2.new(1, 0, 1, 0),
		Align = Enum.TextXAlignment.Center,
		Z = zIndex + 3
	})
	local button = {
		Press = function()
			ripple(box.Instance)
			Library:SafeCall(options.Callback)
		end,
		SetText = function(self, text)
			label.Instance.Text = text
		end
	}

	newHitbox(box.Instance, zIndex + 4):Connect("MouseButton1Down", function()
		button:Press()
	end)
	registerSearch(self, "Button", options.Name or "Button", button)
	button.Extra = function()
		box.Instance.Size = UDim2.fromOffset(width - 52, 30)

		return newExtra(self, row, 18)
	end
	finishWidget(self, button, row.Instance, zIndex + 20, options)
	local makeExtra = button.Extra
	button.Extra = function()
		return bindLockChild(button, makeExtra(), true)
	end

	return button
end
function Library:Colorpicker(options, ...)
	options = readArgs("Colorpicker", options, ...)
	local row = self:AddRow(37, options.NoDivider)
	local zIndex = row.Instance.ZIndex

	newLabel({
		Parent = row.Instance,
		Text = options.Name or "Color",
		Pos = UDim2.fromOffset(15, 0),
		Size = UDim2.new(1, -80, 1, 0),
		Truncate = true,
		Z = zIndex + 1
	})

	local dot = newColorDot(row.Instance, UDim2.new(1, -35, 0, 8), zIndex + 2)
	local hitArea = Library:Create("TextButton", {
		Parent = row.Instance,
		Name = "\0",
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Position = UDim2.new(1, -45, 0, 0),
		Size = UDim2.new(0, 45, 1, 0),
		ZIndex = zIndex + 4,
		BorderSizePixel = 0
	})
	local popup = newColorPopup(function()
		return dot.Halo.Instance
	end, options.Name, math.max(73, zIndex + 14))

	popup.Host = self.HostPopup

	local colorpicker = {
		Value = options.Default or Library.Theme.Accent,
		Alpha = options.Alpha or 0,
		Popup = popup
	}

	local function apply(color, alpha, silent)
		colorpicker.Value = color
		colorpicker.Alpha = alpha or 0
		dot:SetColor(color, colorpicker.Alpha)

		if options.Flag then
			Library.Flags[options.Flag] = {
				__color = color:ToHex(),
				__alpha = colorpicker.Alpha
			}
		end

		if not silent then
			Library:SafeCall(options.Callback, color, colorpicker.Alpha)
		end
	end

	popup.Callback = function(color, alpha)
		apply(color, alpha, false)
	end
	colorpicker.Set = function(self, color, alpha, silent)
		popup:Set(color, alpha or 0, true)
		apply(color, alpha, silent)
	end
	hitArea:Connect("MouseButton1Down", function()
		popup.AnchorOverride = nil
		popup.Host = self.HostPopup
		popup:SetOpen(not popup.IsOpen)
	end)

	if options.Flag then
		Library.SetFlags[options.Flag] = function(color, alpha)
			colorpicker:Set(color, alpha, true)
		end
	end

	registerSearch(self, "Colorpicker", options.Name or "Color", colorpicker)
	colorpicker:Set(colorpicker.Value, colorpicker.Alpha, true)
	finishWidget(self, colorpicker, row.Instance, zIndex + 20, options, {
		Close = function()
			popup:SetOpen(false)
		end
	})

	return colorpicker
end
function Library:Paragraph(options, ...)
	options = readArgs("Paragraph", options, ...)
	local host = self
	local width = self.Width
	local content = options.Content or ""

	local function measure(text)
		return text ~= "" and getTextBounds(text, 13, width - 30, Library.Font) or Vector2.new(0, 0)
	end

	local function rowHeight(text, bounds)
		return 28 + (text ~= "" and bounds.Y + 8 or 4)
	end

	local bounds = measure(content)
	local row = self:AddRow(rowHeight(content, bounds), options.NoDivider)
	local zIndex = row.Instance.ZIndex
	local titleLabel = newLabel({
		Parent = row.Instance,
		Text = options.Title or "Paragraph",
		Pos = UDim2.fromOffset(15, 6),
		Size = UDim2.new(1, -30, 0, 17),
		Z = zIndex + 1
	})
	local contentLabel

	local function fitContent()
		local label = contentLabel.Instance
		local real = label.TextBounds.Y

		if real > label.Size.Y.Offset + 0.5 then
			label.Size = UDim2.new(1, -30, 0, real)
			host:ResizeRow(row, rowHeight(label.Text, Vector2.new(0, real)))
		end
	end

	local function makeContent(text, size)
		contentLabel = newLabel({
			Parent = row.Instance,
			Text = text,
			TextSize = 13,
			Wrapped = true,
			Pos = UDim2.fromOffset(15, 27),
			Size = UDim2.new(1, -30, 0, size.Y),
			Color = "DimText",
			YAlign = Enum.TextYAlignment.Top,
			Z = zIndex + 1
		})

		contentLabel:Connect(contentLabel.Instance:GetPropertyChangedSignal("TextBounds"), fitContent)
		fitContent()
	end

	if content ~= "" then
		makeContent(content, bounds)
	end

	local paragraph = {
		SetTitle = function(self, text)
			titleLabel.Instance.Text = text
		end,
		SetContent = function(self, text)
			text = tostring(text or "")

			local size = measure(text)

			if contentLabel then
				contentLabel.Instance.Text = text
				contentLabel.Instance.Size = UDim2.new(1, -30, 0, size.Y)
			elseif text ~= "" then
				makeContent(text, size)
			end

			host:ResizeRow(row, rowHeight(text, size))

			if contentLabel then
				fitContent()
			end
		end
	}

	finishWidget(self, paragraph, row.Instance, zIndex + 20, options)

	return paragraph
end
local placeName
local placeWaiters

local function getPlaceName()
	if placeName ~= nil then
		return placeName or nil
	end

	if placeWaiters then
		table.insert(placeWaiters, coroutine.running())

		return coroutine.yield()
	end

	placeWaiters = {}

	local ok, info = pcall(function()
		return MarketplaceService:GetProductInfo(game.PlaceId)
	end)

	placeName = ok and type(info) == "table" and type(info.Name) == "string" and info.Name ~= "" and info.Name or false

	local waiting = placeWaiters

	placeWaiters = nil

	for _, thread in waiting do
		task.spawn(thread, placeName or nil)
	end

	return placeName or nil
end

function Library:Window(options, ...)
	options = readArgs("Window", options, ...)
	local window = {
		Name = options.Name or "uwukai",
		Icon = options.Icon or loadAsset("Icon"),
		Tabs = {},
		SelectedTab = nil,
		CurrentSub = nil,
		SidebarOrder = {},
		TabCount = 0,
		SidebarY = 0,
		CurrentCategory = nil,
		IsOpen = true,
		Wanted = true,
		Debounce = false,
		IntroPlayed = false
	}
	local items = {}

	window.Items = items

	local contentWidth = Library.WindowWidth - Library.SidebarWidth
	local contentHeight = Library.WindowHeight - 90

	items.MainFrame = newFrame({
		Parent = Library.Holder.Instance,
		Anchor = Vector2.new(0.5, 0.5),
		Pos = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.fromOffset(Library.WindowWidth, Library.WindowHeight),
		Visible = false,
		Transparency = 1,
		Clips = true,
		Color = "Background",
		Round = 15,
		Z = 1
	})
	items.TabsHolder = newFrame({
		Parent = items.MainFrame.Instance,
		Size = UDim2.new(0, Library.SidebarWidth, 1, 0),
		Transparency = 1,
		Clips = true,
		Color = "Sidebar",
		Round = 15,
		Z = 2
	})
	items.HolderPatch = newFrame({
		Parent = items.TabsHolder.Instance,
		Pos = UDim2.new(1, -15, 0, 0),
		Size = UDim2.new(0, 15, 1, 0),
		Transparency = 1,
		Color = "Sidebar",
		Z = 2
	})
	local logo = options.Logo ~= false and loadAsset("Wordmark")

	if logo then
		items.HubIcon = newImage({
			Parent = items.TabsHolder.Instance,
			Pos = UDim2.fromOffset(15, 12),
			Size = UDim2.fromOffset(101, 28),
			Transparency = 1,
			Z = 3
		})
		items.HubIcon.Instance.Image = logo
		items.HubIcon.Instance.ScaleType = Enum.ScaleType.Fit
	else
		if options.Icon then
			items.HubIcon = newImage({
				Parent = items.TabsHolder.Instance,
				Icon = options.Icon,
				Pos = UDim2.fromOffset(15, 12),
				Size = UDim2.fromOffset(26, 26),
				Transparency = 1,
				Z = 3
			})
		end

		items.HubName = newLabel({
			Parent = items.TabsHolder.Instance,
			Text = window.Name,
			TextSize = 21,
			Pos = UDim2.fromOffset(options.Icon and 51 or 15, 15),
			Size = UDim2.fromOffset(options.Icon and 144 or 180, 26),
			Transparency = 1,
			Z = 3
		})
		items.HubName.Instance.FontFace = Library.TitleFont
		Library:Create("UIPadding", {
			Parent = items.HubName.Instance,
			PaddingTop = UDim.new(0, 6)
		})
	end
	items.SearchBar = newFrame({
		Parent = items.TabsHolder.Instance,
		Visible = false,
		Pos = UDim2.fromOffset(0, 52),
		Size = UDim2.new(1, 0, 0, 31),
		Color = "Selected",
		Z = 3
	})
	newImage({
		Parent = items.SearchBar.Instance,
		Icon = "10734943674",
		Pos = UDim2.fromOffset(15, 8),
		Size = UDim2.fromOffset(14, 14),
		Color = "DimText",
		Z = 4
	})
	items.SearchInput = newTextBox({
		Parent = items.SearchBar.Instance,
		Placeholder = "Search",
		Pos = UDim2.fromOffset(38, 0),
		Size = UDim2.new(1, -50, 1, 0),
		Z = 4
	})
	items.SidebarDivider = newFrame({
		Parent = items.TabsHolder.Instance,
		Visible = false,
		Pos = UDim2.fromOffset(0, 97),
		Size = UDim2.new(1, 0, 0, 1),
		Color = "Line",
		Z = 3
	})
	table.insert(window.SidebarOrder, {
		Object = items.SearchBar,
		X = 0,
		Y = 52
	})
	table.insert(window.SidebarOrder, {
		Object = items.SidebarDivider,
		X = 0,
		Y = 97
	})

	local footerY = Library.WindowHeight - 58

	items.Profile = newFrame({
		Parent = items.TabsHolder.Instance,
		Visible = false,
		Transparency = 1,
		Pos = UDim2.fromOffset(0, footerY),
		Size = UDim2.new(1, 0, 0, 58),
		Z = 3
	})
	newFrame({
		Parent = items.Profile.Instance,
		Size = UDim2.new(1, 0, 0, 1),
		Color = "Line",
		Z = 4
	})
	items.ProfileAvatar = Library:Create("ImageLabel", {
		Parent = items.Profile.Instance,
		Name = "\0",
		BackgroundColor3 = Library.Theme.Element,
		ImageTransparency = 0,
		Position = UDim2.fromOffset(15, 13),
		Size = UDim2.fromOffset(32, 32),
		ZIndex = 4,
		BorderSizePixel = 0,
		Image = "rbxthumb://type=AvatarHeadShot&id=" .. LocalPlayer.UserId .. "&w=48&h=48"
	}):AddToTheme({
		BackgroundColor3 = "Element"
	})
	addCorner(items.ProfileAvatar)
	items.ProfileName = newLabel({
		Parent = items.Profile.Instance,
		Text = LocalPlayer.DisplayName,
		TextSize = 14,
		Pos = UDim2.fromOffset(57, 13),
		Size = UDim2.new(1, -72, 0, 16),
		Truncate = true,
		Z = 4
	})
	items.ProfileGame = newLabel({
		Parent = items.Profile.Instance,
		Text = "Roblox",
		TextSize = 12,
		Pos = UDim2.fromOffset(57, 31),
		Size = UDim2.new(1, -72, 0, 14),
		Color = "DimText",
		Truncate = true,
		Z = 4
	})
	Library:Thread(function()
		local name = getPlaceName()

		if name then
			items.ProfileGame.Instance.Text = name
		end
	end)
	items.ProfileHit = newHitbox(items.Profile.Instance, 6)
	table.insert(window.SidebarOrder, {
		Object = items.Profile,
		X = 0,
		Y = footerY
	})

	local tabListTop = 112

	items.TabList = newScroll({
		Parent = items.TabsHolder.Instance,
		Pos = UDim2.fromOffset(0, tabListTop),
		Size = UDim2.new(1, 0, 0, footerY - tabListTop),
		Z = 3
	})
	items.TabList.Instance.ScrollingDirection = Enum.ScrollingDirection.Y
	items.TabList.Instance.ScrollBarThickness = 2
	items.TabList.Instance.ScrollBarImageColor3 = Library.Theme.Line
	items.TabList:AddToTheme({
		ScrollBarImageColor3 = "Line"
	})

	local function layoutSidebar()
		local height = items.MainFrame.Instance.Size.Y.Offset

		if height <= 0 then
			height = Library.WindowHeight
		end

		local nextFooterY = height - 58

		items.Profile.Instance.Position = UDim2.fromOffset(0, nextFooterY)

		for _, v in window.SidebarOrder do
			if v.Object == items.Profile then
				v.Y = nextFooterY
			end
		end

		local view = math.max(0, nextFooterY - tabListTop)

		items.TabList.Instance.Position = UDim2.fromOffset(0, tabListTop)
		items.TabList.Instance.Size = UDim2.new(1, 0, 0, view)
		items.TabList.Instance.CanvasSize = UDim2.fromOffset(0, window.SidebarY)

		local maxScroll = math.max(0, window.SidebarY - view)
		local current = items.TabList.Instance.CanvasPosition

		if current.Y > maxScroll then
			items.TabList.Instance.CanvasPosition = Vector2.new(current.X, maxScroll)
		end
	end

	Library:Connect(items.MainFrame.Instance:GetPropertyChangedSignal("Size"), layoutSidebar)

	local function newHeaderButton(x, icon)
		local button = newFrame({
			Parent = items.MainFrame.Instance,
			Visible = false,
			Pos = UDim2.fromOffset(x, 15),
			Size = UDim2.fromOffset(35, 35),
			Color = "Selected",
			Round = 8,
			Z = 3
		})

		newImage({
			Parent = button.Instance,
			Icon = icon,
			Anchor = Vector2.new(0.5, 0.5),
			Pos = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.fromOffset(16, 16),
			Color = "DimText",
			Z = 4
		})

		return button, newHitbox(button.Instance, 5)
	end

	local configsButton, configsHit = newHeaderButton(225, "99910508437174")

	items.ConfigsButton = configsButton
	items.ConfigsHit = configsHit

	if IsMobile then
		local closeButton, closeHit = newHeaderButton(Library.WindowWidth - 50, "10747384394")

		items.CloseButton = closeButton
		items.CloseHit = closeHit
		items.CloseHit:Connect("MouseButton1Down", function()
			window:SetOpen(false)
		end)
	end

	items.Changer = newFrame({
		Parent = items.MainFrame.Instance,
		Visible = false,
		Pos = UDim2.fromOffset(270, 15),
		Size = UDim2.fromOffset(190, 35),
		Color = "Selected",
		Round = 8,
		Z = 3
	})
	items.ChangerName = newLabel({
		Parent = items.Changer.Instance,
		Text = "...",
		Pos = UDim2.fromOffset(14, 0),
		Size = UDim2.new(1, -46, 1, 0),
		Color = "DimText",
		Truncate = true,
		Z = 4
	})
	items.ChangerArrow = newImage({
		Parent = items.Changer.Instance,
		Icon = "115907894584787",
		Pos = UDim2.new(1, -26, 0, 13),
		Size = UDim2.fromOffset(13, 9),
		Color = "DimText",
		Z = 4
	})
	items.ChangerHit = newHitbox(items.Changer.Instance, 5)
	items.TabInfo = newLabel({
		Parent = items.MainFrame.Instance,
		Text = "",
		TextSize = 15,
		Pos = UDim2.fromOffset(225, 60),
		Size = UDim2.fromOffset(240, 18),
		Z = 3
	})
	items.HeaderArrow = newImage({
		Parent = items.MainFrame.Instance,
		Icon = "115907894584787",
		Rotation = 270,
		Pos = UDim2.fromOffset(280, 65),
		Size = UDim2.fromOffset(11, 8),
		Color = "DimText",
		Z = 3
	})
	items.SubInfo = newLabel({
		Parent = items.MainFrame.Instance,
		Text = "",
		TextSize = 15,
		Pos = UDim2.fromOffset(300, 60),
		Size = UDim2.fromOffset(240, 18),
		Color = "DimText",
		Z = 3
	})
	items.ContentArea = newFrame({
		Parent = items.MainFrame.Instance,
		Transparency = 1,
		Clips = true,
		Pos = UDim2.fromOffset(Library.SidebarWidth, 90),
		Size = UDim2.fromOffset(contentWidth, contentHeight),
		Z = 2
	})
	Library:MakeDraggable(items.MainFrame.Instance)
	table.insert(Library.Windows, window)

	local lastHeaderUpdate = 0

	local function layoutHeader()
		local textWidth = items.TabInfo.Instance.TextBounds.X

		items.HeaderArrow.Instance.Position = UDim2.fromOffset(225 + textWidth + 12, 65)
		items.SubInfo.Instance.Position = UDim2.fromOffset(225 + textWidth + 32, 60)
	end

	Library:Connect(items.TabInfo.Instance:GetPropertyChangedSignal("TextBounds"), function()
		if os.clock() - lastHeaderUpdate > 0.6 then
			layoutHeader()
		end
	end)
	window.UpdateHeader = function(self, animate)
		items.TabInfo.Instance.Text = window.SelectedTab and window.SelectedTab.Name or ""
		items.SubInfo.Instance.Text = window.CurrentSub and window.CurrentSub.Name or ""
		items.ChangerName.Instance.Text = window.CurrentSub and window.CurrentSub.Name or "..."

		if not animate then
			layoutHeader()

			return
		end

		lastHeaderUpdate = os.clock()
		Library:StampResting(items.TabInfo.Instance, "TextTransparency", 0)
		Library:StampResting(items.SubInfo.Instance, "TextTransparency", 0)
		Library:StampResting(items.HeaderArrow.Instance, "ImageTransparency", 0)
		items.TabInfo.Instance.TextTransparency = 1
		items.SubInfo.Instance.TextTransparency = 1
		items.HeaderArrow.Instance.ImageTransparency = 1
		task.delay(0.05, function()
			layoutHeader()

			local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

			items.TabInfo.Instance.Position = UDim2.fromOffset(210, 60)
			Library:Tween({
				Position = UDim2.fromOffset(225, 60),
				TextTransparency = 0
			}, tweenInfo, items.TabInfo.Instance)

			local restPosition = items.HeaderArrow.Instance.Position

			items.HeaderArrow.Instance.Position = restPosition - UDim2.fromOffset(15, 0)
			Library:Tween({
				Position = restPosition,
				ImageTransparency = 0
			}, tweenInfo, items.HeaderArrow.Instance)

			local subPosition = items.SubInfo.Instance.Position

			items.SubInfo.Instance.Position = subPosition - UDim2.fromOffset(15, 0)
			Library:Tween({
				Position = subPosition,
				TextTransparency = 0
			}, tweenInfo, items.SubInfo.Instance)
		end)
	end
	window.Center = function()
		items.MainFrame.Instance.Position = UDim2.new(0.5, 0, 0.5, 0)
	end
	window.SetOpen = function(self, open)
		open = open and true or false
		window.Wanted = open

		if window.Debounce or window.IsOpen == open then
			return
		end

		window.Debounce = true
		window.IsOpen = open

		if not open then
			Library:CloseAllPopups()
		end

		items.MainFrame:FadeDescendants(open, function()
			window.Debounce = false

			if window.Wanted ~= window.IsOpen then
				window:SetOpen(window.Wanted)
			end
		end)

		if Library.KeybindListObj and not Library.KeybindPinned then
			Library.KeybindListObj:ApplyState()
		end
	end
	Library:Connect(UserInputService.InputBegan, function(input, processed)
		if processed then
			return
		end

		if UserInputService:GetFocusedTextBox() then
			return
		end

		if input.KeyCode == Library.MenuKeybind and not Library.MenuKeyListening then
			window:SetOpen(not window.IsOpen)
		end
	end)

	do
		local function defaultMobileButtonPosition()
			local viewport = workspace.CurrentCamera.ViewportSize / Library:GetScreenScale()
			local x = math.clamp(viewport.X * 0.62 - 22, 0, viewport.X - 44)
			local y = math.clamp(viewport.Y * 0.46 - 22, 0, viewport.Y - 44)

			return UDim2.fromOffset(x, y)
		end

		local solidIcon = loadAsset("IconSolid")
		local mobileButton = Library:Create("ImageButton", {
			Parent = Library.Holder.Instance,
			Name = "\0",
			AutoButtonColor = false,
			Position = defaultMobileButtonPosition(),
			Size = UDim2.fromOffset(44, 44),
			ZIndex = 95,
			BorderSizePixel = 0,
			BackgroundColor3 = Library.Theme.Background
		})

		if solidIcon then
			mobileButton.Instance.BackgroundTransparency = 1
			mobileButton.Instance.Image = solidIcon
			mobileButton.Instance.ScaleType = Enum.ScaleType.Fit
		else
			mobileButton:AddToTheme({
				BackgroundColor3 = "Background"
			})
			addCorner(mobileButton)
			Library:Create("UIStroke", {
				Parent = mobileButton.Instance,
				Color = Library.Theme.Line,
				Thickness = 1
			}):AddToTheme({
				Color = "Line"
			})
			newImage({
				Parent = mobileButton.Instance,
				Icon = "menu",
				Anchor = Vector2.new(0.5, 0.5),
				Pos = UDim2.new(0.5, 0, 0.5, 0),
				Size = UDim2.fromOffset(18, 18),
				Color = "Accent",
				Z = 96
			})
		end
		local wasDragged = Library:MakeDraggable(mobileButton.Instance)

		mobileButton:Connect("MouseButton1Click", function()
			if not wasDragged() then
				window:SetOpen(not window.IsOpen)
			end
		end)

		mobileButton.Instance.Visible = IsMobile or not Library.MobileButtonHidden
		table.insert(Library.MobileButtons, mobileButton.Instance)
	end

	local searchFrame = newFrame({
		Parent = Library.UnusedHolder.Instance,
		Visible = false,
		Size = UDim2.fromOffset(380, 45),
		Color = "Section",
		Round = 8,
		Z = 60
	})
	local searchList = newScroll({
		Parent = searchFrame.Instance,
		AutoCanvas = true,
		Bar = 4,
		Pos = UDim2.fromOffset(0, 4),
		Size = UDim2.new(1, -6, 1, -8),
		Z = 61
	})

	Library:Create("UIListLayout", {
		Parent = searchList.Instance,
		SortOrder = Enum.SortOrder.LayoutOrder
	})

	local searchPopup = newPopup(searchFrame, 60, function(offset)
		local screenScale = Library:GetScreenScale()
		local instance = items.SearchBar.Instance

		return UDim2.fromOffset((instance.AbsolutePosition.X + instance.AbsoluteSize.X) / screenScale + (offset or 0) + 2, (instance.AbsolutePosition.Y + InsetY) / screenScale)
	end, function()
		return items.SearchBar.Instance
	end)
	local searchDim = newFrame({
		Parent = searchFrame.Instance,
		RawColor = Color3.new(0, 0, 0),
		Transparency = 1,
		Visible = false,
		Size = UDim2.new(1, 0, 1, 0),
		Round = 8,
		Z = 69
	})

	Library:StampResting(searchDim.Instance, "BackgroundTransparency", 1)
	searchPopup.OnChildState = function()
		if hasOpenChild(searchPopup) then
			Library:StampResting(searchDim.Instance, "BackgroundTransparency", 0.5)
			searchDim.Instance.Visible = true
			Library:Tween({
				BackgroundTransparency = 0.5
			}, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), searchDim.Instance)
		else
			Library:StampResting(searchDim.Instance, "BackgroundTransparency", 1)
			Library:Tween({
				BackgroundTransparency = 1
			}, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), searchDim.Instance)
			task.delay(0.28, function()
				if not hasOpenChild(searchPopup) then
					searchDim.Instance.Visible = false
				end
			end)
		end
	end

	local searchRows = {}

	local function runSearch(query)
		for _, v in searchRows do
			v.Instance:Destroy()
		end

		searchRows = {}

		local matches = {}

		for _, v in Library.SearchIndex do
			if string.find(string.lower(v.Name), query, 1, true) or v.SectionName and string.find(string.lower(v.SectionName), query, 1, true) then
				table.insert(matches, v)
			end
		end

		local totalHeight = 0

		for k, v in matches do
			local rowHeight = (v.Kind == "Slider" or v.Kind == "RangeSlider") and 48 or 37

			totalHeight += rowHeight

			local resultRow = newFrame({
				Parent = searchList.Instance,
				Transparency = 1,
				Size = UDim2.new(1, 0, 0, rowHeight),
				Z = 62
			})

			resultRow.Instance.LayoutOrder = k

			if k > 1 then
				newFrame({
					Parent = resultRow.Instance,
					Pos = UDim2.fromOffset(15, 0),
					Size = UDim2.new(1, -30, 0, 1),
					Color = "Line",
					Z = 63
				})
			end

			newLabel({
				Parent = resultRow.Instance,
				Text = v.Name,
				Pos = UDim2.fromOffset(15, 0),
				Size = UDim2.new(1, -150, 1, 0),
				Truncate = true,
				Z = 63
			})

			local resultCheckbox
			local resultExtra
			local resultHitbox

			if v.Kind == "Toggle" then
				resultCheckbox = newSwitch(resultRow.Instance, UDim2.new(1, -15, 0.5, 0), 63)
				resultCheckbox:SetVisual(v.Ref.Value, true)
			elseif v.Kind == "Slider" or v.Kind == "RangeSlider" then
				local isRange = v.Kind == "RangeSlider"
				local miniTrack = newFrame({
					Parent = resultRow.Instance,
					Pos = UDim2.new(1, -125, 0, 30),
					Size = UDim2.fromOffset(110, 7),
					Color = "Element",
					Round = true,
					Z = 63
				})
				local miniFill = newFrame({
					Parent = miniTrack.Instance,
					Size = UDim2.fromOffset(4, 7),
					Round = true,
					Z = 64
				})

				Library:RegisterGradient(Library:Create("UIGradient", {
					Parent = miniFill.Instance
				}).Instance)

				if isRange then
					miniFill.Instance.Position = UDim2.fromOffset(0, 0)
				end

				local _, miniMinLabel, setMiniMinVisible = newSliderKnob(miniFill.Instance, UDim2.new(0, 0, 0.5, 0), 63)
				local _, miniMaxLabel, setMiniMaxVisible = newSliderKnob(miniFill.Instance, UDim2.new(1, 0, 0.5, 0), 63)

				local function refreshMini(instant)
					local span = math.max(v.Ref.MaxValue - v.Ref.MinValue, 0.0001)
					local tweenInfo = instant and TweenInfo.new(0) or nil

					if isRange then
						local lowFraction = (v.Ref.Min - v.Ref.MinValue) / span
						local highFraction = (v.Ref.Max - v.Ref.MinValue) / span

						Library:Tween({
							Position = UDim2.fromOffset(lowFraction * 110, 0),
							Size = UDim2.fromOffset(math.max((highFraction - lowFraction) * 110, 2), 7)
						}, tweenInfo, miniFill.Instance)
						miniMinLabel.Instance.Text = tostring(v.Ref.Min)
						miniMaxLabel.Instance.Text = tostring(v.Ref.Max)
					else
						Library:Tween({
							Size = UDim2.fromOffset(math.max((v.Ref.Value - v.Ref.MinValue) / span * 110, 4), 7)
						}, tweenInfo, miniFill.Instance)
						miniMaxLabel.Instance.Text = tostring(v.Ref.Value)
					end
				end

				refreshMini(true)

				local miniHandle = "Max"
				local slideTo = SliderDrag[v.Ref]

				local function updateMini(input, force)
					if not miniTrack.Instance.Parent then
						return
					end

					local value = v.Ref.MinValue + (v.Ref.MaxValue - v.Ref.MinValue) * math.clamp((pointerPosition(input).X - miniTrack.Instance.AbsolutePosition.X) / miniTrack.Instance.AbsoluteSize.X, 0, 1)

					if isRange then
						slideTo(miniHandle, value, force)
					else
						slideTo(value, force)
					end

					refreshMini()
				end

				local function endMini()
					setMiniMinVisible(false)
					setMiniMaxVisible(false)
				end

				Library:Create("TextButton", {
					Parent = resultRow.Instance,
					Name = "\0",
					Text = "",
					AutoButtonColor = false,
					BackgroundTransparency = 1,
					Position = UDim2.new(1, -130, 0, 24),
					Size = UDim2.fromOffset(120, 20),
					ZIndex = 70,
					BorderSizePixel = 0
				}).Instance.InputBegan:Connect(function(input)
					if isPress(input) then
						if isRange then
							local fraction = math.clamp((pointerPosition(input).X - miniTrack.Instance.AbsolutePosition.X) / miniTrack.Instance.AbsoluteSize.X, 0, 1)
							local span = math.max(v.Ref.MaxValue - v.Ref.MinValue, 0.0001)
							local highFraction = (v.Ref.Max - v.Ref.MinValue) / span

							miniHandle = math.abs(fraction - (v.Ref.Min - v.Ref.MinValue) / span) < math.abs(fraction - highFraction) and "Min" or "Max"

							if miniHandle == "Min" then
								setMiniMinVisible(true)
							else
								setMiniMaxVisible(true)
							end
						else
							miniHandle = "Max"
							setMiniMaxVisible(true)
						end

						updateMini(input, true)
						beginDrag(miniTrack, input, updateMini, endMini)
					end
				end)
			elseif v.Kind == "Textbox" then
				local miniInput = newTextBox({
					Parent = newFrame({
						Parent = resultRow.Instance,
						Pos = UDim2.new(1, -130, 0, 6),
						Size = UDim2.fromOffset(115, 26),
						Color = "Element",
						Round = 5,
						Clips = true,
						Z = 66
					}).Instance,
					Text = tostring(v.Ref.Values[1] or ""),
					TextSize = 13,
					Pos = UDim2.fromOffset(6, 0),
					Size = UDim2.new(1, -12, 1, 0),
					Align = Enum.TextXAlignment.Center,
					Z = 67
				})

				miniInput.Instance.FocusLost:Connect(function()
					v.Ref:Set(1, miniInput.Instance.Text)
				end)
			elseif v.Kind == "Button" then
				resultExtra = newFrame({
					Parent = resultRow.Instance,
					Pos = UDim2.new(1, -130, 0, 6),
					Size = UDim2.fromOffset(115, 26),
					Clips = true,
					Color = "Element",
					Round = 5,
					Z = 63
				})
				newLabel({
					Parent = resultExtra.Instance,
					Text = "Press",
					TextSize = 13,
					Size = UDim2.new(1, 0, 1, 0),
					Align = Enum.TextXAlignment.Center,
					Z = 64
				})
			elseif v.Kind == "Dropdown" then
				resultHitbox = newFrame({
					Parent = resultRow.Instance,
					Pos = UDim2.new(1, -145, 0, 6),
					Size = UDim2.fromOffset(130, 26),
					Color = "Element",
					Round = 5,
					Clips = true,
					Z = 63
				})

				local miniLabel = newLabel({
					Parent = resultHitbox.Instance,
					Text = "None",
					TextSize = 13,
					Pos = UDim2.fromOffset(8, 0),
					Size = UDim2.new(1, -28, 1, 0),
					Truncate = true,
					Z = 64
				})

				newImage({
					Parent = resultHitbox.Instance,
					Icon = "115907894584787",
					Pos = UDim2.new(1, -19, 0, 9),
					Size = UDim2.fromOffset(11, 8),
					Color = "DimText",
					Z = 64
				})

				if v.Ref.Multi then
					miniLabel.Instance.Text = joinValues(v.Ref.Value)
				else
					miniLabel.Instance.Text = v.Ref.Value ~= nil and tostring(v.Ref.Value) or "None"
				end

				v.Ref.SearchMini = miniLabel.Instance
			elseif v.Kind == "Colorpicker" then
				newColorDot(resultRow.Instance, UDim2.new(1, -35, 0, 9), 63):SetColor(v.Ref.Value, v.Ref.Alpha)
			else
				newLabel({
					Parent = resultRow.Instance,
					Text = v.SectionName or "",
					TextSize = 12,
					Pos = UDim2.new(1, -125, 0, 0),
					Size = UDim2.new(0, 110, 1, 0),
					Align = Enum.TextXAlignment.Right,
					Color = "DimText",
					Truncate = true,
					Z = 63
				})
			end

			newHitbox(resultRow.Instance, 65):Connect("MouseButton1Down", function()
				if v.Kind == "Toggle" then
					v.Ref:Set(not v.Ref.Value)
					resultCheckbox:SetVisual(v.Ref.Value)
				elseif v.Kind == "Button" then
					ripple(resultExtra.Instance)
					v.Ref:Press()
				else
					if v.Kind == "Slider" or v.Kind == "RangeSlider" or v.Kind == "Textbox" then
						return
					end

					if v.Kind == "Dropdown" then
						v.Ref.Popup.Host = searchPopup
						v.Ref.Popup.AnchorOverride = resultHitbox.Instance
						v.Ref.Popup:SetOpen(not v.Ref.Popup.IsOpen)
					elseif v.Kind == "Colorpicker" then
						v.Ref.Popup.Host = searchPopup
						v.Ref.Popup.AnchorOverride = resultRow.Instance
						v.Ref.Popup:SetOpen(not v.Ref.Popup.IsOpen)
					else
						v.SubSection.Tab:Select()
						v.SubSection.Tab:ShowSub(v.SubSection)
						searchPopup:SetOpen(false)
						items.SearchInput.Instance.Text = ""
					end
				end
			end)
			table.insert(searchRows, resultRow)
		end

		if #matches == 0 then
			totalHeight = 37

			local emptyLabel = newLabel({
				Parent = searchList.Instance,
				Text = "No results",
				Size = UDim2.new(1, 0, 0, 37),
				Align = Enum.TextXAlignment.Center,
				Color = "DimText",
				Z = 62
			})

			table.insert(searchRows, emptyLabel)
		end

		Library:Tween({
			Size = UDim2.fromOffset(380, math.clamp(totalHeight, 37, 260) + 8)
		}, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), searchFrame.Instance)
	end

	Library:Connect(items.SearchInput.Instance:GetPropertyChangedSignal("Text"), function()
		local query = string.lower(items.SearchInput.Instance.Text)

		if query ~= "" then
			runSearch(query)
			searchPopup:SetOpen(true)

			return
		end

		searchPopup:SetOpen(false)
	end)

	local configsFrame = newFrame({
		Parent = Library.UnusedHolder.Instance,
		Visible = false,
		Size = UDim2.fromOffset(230, 153),
		Color = "Section",
		Round = 10,
		Z = 45
	})
	local configsPopup = newPopup(configsFrame, 45, function(offset)
		return belowAnchor(function()
			return items.ConfigsButton.Instance
		end, offset)
	end, function()
		return items.ConfigsButton.Instance
	end)
	local configRows = {}
	local presetsButton = newFrame({
		Parent = configsFrame.Instance,
		Pos = UDim2.fromOffset(10, 10),
		Size = UDim2.fromOffset(90, 30),
		Color = "Element",
		Round = 5,
		Z = 46
	})

	newImage({
		Parent = presetsButton.Instance,
		Icon = "88303705242749",
		Pos = UDim2.fromOffset(7, 9),
		Size = UDim2.fromOffset(16, 12),
		Color = "DimText",
		Z = 47
	})
	newLabel({
		Parent = presetsButton.Instance,
		Text = "Presets",
		TextSize = 13,
		Pos = UDim2.fromOffset(28, 0),
		Size = UDim2.fromOffset(58, 30),
		Z = 47
	})

	local presetsHit = newHitbox(presetsButton.Instance, 48)
	local createButton = newFrame({
		Parent = configsFrame.Instance,
		Clips = true,
		Pos = UDim2.fromOffset(190, 10),
		Size = UDim2.fromOffset(30, 30),
		Color = "Element",
		Round = 5,
		Z = 46
	})

	newImage({
		Parent = createButton.Instance,
		Icon = "10734924532",
		Anchor = Vector2.new(0.5, 0.5),
		Pos = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.fromOffset(14, 14),
		Color = "Text",
		Z = 48
	})

	local createHit = newHitbox(createButton.Instance, 49)

	newFrame({
		Parent = configsFrame.Instance,
		Pos = UDim2.fromOffset(10, 50),
		Size = UDim2.fromOffset(210, 1),
		Color = "Line",
		Z = 46
	})

	local configSearchBox = newFrame({
		Parent = configsFrame.Instance,
		Pos = UDim2.fromOffset(10, 60),
		Size = UDim2.fromOffset(175, 35),
		Color = "Element",
		Round = 6,
		Clips = true,
		Z = 46
	})

	newImage({
		Parent = configSearchBox.Instance,
		Icon = "10734943674",
		Pos = UDim2.fromOffset(10, 10),
		Size = UDim2.fromOffset(14, 14),
		Color = "DimText",
		Z = 47
	})

	local configSearchInput = newTextBox({
		Parent = configSearchBox.Instance,
		Placeholder = "Search",
		Pos = UDim2.fromOffset(32, 0),
		Size = UDim2.new(1, -40, 1, 0),
		Z = 47
	})

	newImage({
		Parent = configsFrame.Instance,
		Icon = "10734965287",
		Pos = UDim2.fromOffset(193, 68),
		Size = UDim2.fromOffset(20, 20),
		Color = "DimText",
		Z = 46
	})

	local configList = newScroll({
		Parent = configsFrame.Instance,
		AutoCanvas = true,
		Pos = UDim2.fromOffset(0, 105),
		Size = UDim2.new(1, 0, 1, -113),
		Z = 46
	})

	Library:Create("UIListLayout", {
		Parent = configList.Instance,
		SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = Enum.HorizontalAlignment.Center,
		Padding = UDim.new(0, 8)
	})
	Library:Create("UIPadding", {
		Parent = configList.Instance,
		PaddingTop = UDim.new(0, 2),
		PaddingBottom = UDim.new(0, 6)
	})

	local function configPath(name)
		return Library.ConfigFolder .. "/" .. name .. ".json"
	end
	local function loadConfigFile(name, icon)
		local ok, err = pcall(function()
			Library:LoadConfig(readfile(configPath(name)))
		end)

		if not ok then
			warn(err)
		end

		Library:Notification({
			Name = "Configs",
			Description = ok and "Loaded \"" .. name .. "\"." or "Couldn't load \"" .. name .. "\".",
			Icon = ok and icon or "alert-triangle"
		})
	end
	local function resizeConfigs()
		local size = UDim2.fromOffset(230, 105 + math.clamp(#configRows * 38 + 8, 46, 202))

		if configsPopup.IsOpen then
			Library:Tween({
				Size = size
			}, TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), configsFrame.Instance)
		else
			configsFrame.Instance.Size = size
		end
	end
	local function refreshSelected()
		for _, v in configRows do
			local strokeTransparency = v.Name == Library.SelectedConfig and 0 or 1

			Library:StampResting(v.Stroke.Instance, "Transparency", strokeTransparency)
			Library:Tween({
				Transparency = strokeTransparency
			}, nil, v.Stroke.Instance)
		end
	end
	local function filterConfigs()
		local needle = string.lower(configSearchInput.Instance.Text)

		for _, v in configRows do
			v.Row.Instance.Visible = needle == "" or string.find(string.lower(v.Name), needle, 1, true) ~= nil
		end
	end

	Library:Connect(configSearchInput.Instance:GetPropertyChangedSignal("Text"), filterConfigs)

	local menuTarget
	local configMenu
	local menu = newContextMenu({
		{
			Icon = "10734933222",
			Text = "Load config",
			Callback = function()
				if not menuTarget then
					return
				end

				if isfile(configPath(menuTarget)) then
					loadConfigFile(menuTarget, "rotate-ccw")
				end
			end
		},
		{
			Icon = "10723344270",
			Text = "Save config",
			Callback = function()
				if not menuTarget then
					return
				end

				local path = configPath(menuTarget)
				local created

				pcall(function()
					created = HttpService:JSONDecode(readfile(path)).__created
				end)
				writefile(path, Library:GetConfig(created))
				Library:Notification({
					Name = "Configs",
					Description = "Saved current values into \"" .. menuTarget .. "\".",
					Icon = "download"
				})
			end
		},
		{
			Icon = "10747362241",
			Text = "Delete config",
			Red = true,
			Callback = function()
				if not menuTarget then
					return
				end

				local path = configPath(menuTarget)

				if isfile(path) then
					delfile(path)
				end

				if Library.SelectedConfig == menuTarget then
					Library.SelectedConfig = nil
				end

				Library:Notification({
					Name = "Configs",
					Description = "Deleted \"" .. menuTarget .. "\".",
					Icon = "trash-2"
				})
				configMenu()
			end
		}
	}, 55)

	menu.Host = configsPopup

	local createFrame = newFrame({
		Parent = Library.UnusedHolder.Instance,
		Visible = false,
		Size = UDim2.fromOffset(220, 98),
		Color = "Section",
		Round = 10,
		Z = 55
	})
	local createPopup = newPopup(createFrame, 55, function(offset)
		local function getCreateAnchor()
			return createButton.Instance
		end

		return besideAnchor(getCreateAnchor, offset)
	end, function()
		return createButton.Instance
	end)

	createPopup.Host = configsPopup

	local nameBox = newFrame({
		Parent = createFrame.Instance,
		Pos = UDim2.fromOffset(10, 10),
		Size = UDim2.fromOffset(200, 32),
		Color = "Element",
		Round = 6,
		Clips = true,
		Z = 56
	})

	newImage({
		Parent = nameBox.Instance,
		Icon = "circle-plus",
		Pos = UDim2.fromOffset(10, 9),
		Size = UDim2.fromOffset(14, 14),
		Color = "DimText",
		Z = 57
	})

	local nameInput = newTextBox({
		Parent = nameBox.Instance,
		Placeholder = "Create a new config...",
		Pos = UDim2.fromOffset(32, 0),
		Size = UDim2.new(1, -38, 1, 0),
		Z = 57
	})

	newFrame({
		Parent = createFrame.Instance,
		Pos = UDim2.fromOffset(10, 50),
		Size = UDim2.fromOffset(200, 1),
		Color = "Line",
		Z = 56
	})

	local createConfirm = newFrame({
		Parent = createFrame.Instance,
		Pos = UDim2.fromOffset(10, 58),
		Size = UDim2.fromOffset(200, 30),
		Color = "Accent",
		Round = 6,
		Clips = true,
		Z = 56
	})
	local createLabel = newLabel({
		Parent = createConfirm.Instance,
		Text = "Create",
		Size = UDim2.new(1, 0, 1, 0),
		Align = Enum.TextXAlignment.Center,
		Z = 57
	})

	createLabel:ChangeItemTheme({
		TextColor3 = function()
			return Color3.new(0, 0, 0)
		end
	})
	createLabel.Instance.TextColor3 = Color3.new(0, 0, 0)
	newHitbox(createConfirm.Instance, 58):Connect("MouseButton1Down", function()
		ripple(createConfirm.Instance)

		local configName = string.gsub(nameInput.Instance.Text, "[^%w _%-]", "")

		if configName == "" then
			Library:Notification({
				Name = "Configs",
				Description = "Enter a config name first.",
				Icon = "alert-triangle"
			})

			return
		end

		local path = configPath(configName)

		if isfile(path) then
			Library:Notification({
				Name = "Configs",
				Description = "\"" .. configName .. "\" already exists.",
				Icon = "alert-triangle"
			})

			return
		end

		writefile(path, Library:GetConfig())
		nameInput.Instance.Text = ""
		configMenu()
		Library:Notification({
			Name = "Configs",
			Description = "Created \"" .. configName .. "\".",
			Icon = "plus"
		})
	end)
	createHit:Connect("MouseButton1Down", function()
		createPopup:SetOpen(not createPopup.IsOpen)
	end)

	local function addConfigRow(name)
		local configRow = newFrame({
			Parent = configList.Instance,
			Size = UDim2.fromOffset(210, 30),
			Color = "Element",
			Round = 5,
			Z = 47
		})
		local configStroke = Library:Create("UIStroke", {
			Parent = configRow.Instance,
			Color = Library.Theme.Accent,
			Thickness = 1,
			Transparency = 1
		}):AddToTheme({
			Color = "Accent"
		})

		Library:StampResting(configStroke.Instance, "Transparency", 1)
		newLabel({
			Parent = configRow.Instance,
			Text = name,
			Pos = UDim2.fromOffset(10, 0),
			Size = UDim2.new(1, -44, 1, 0),
			Truncate = true,
			Z = 48
		})

		local configHit = newHitbox(configRow.Instance, 49)
		local moreButton = Library:Create("TextButton", {
			Parent = configRow.Instance,
			Name = "\0",
			FontFace = Library.Font,
			TextColor3 = Library.Theme.DimText,
			Text = "...",
			TextSize = 16,
			AutoButtonColor = false,
			BackgroundTransparency = 1,
			Position = UDim2.new(1, -28, 0, -3),
			Size = UDim2.fromOffset(28, 30),
			ZIndex = 50,
			BorderSizePixel = 0
		}):AddToTheme({
			TextColor3 = "DimText"
		})

		configHit:Connect("MouseButton1Down", function()
			local path = configPath(name)

			if not isfile(path) then
				return
			end

			Library.SelectedConfig = name
			refreshSelected()
			loadConfigFile(name, "check")
		end)
		moreButton:Connect("MouseButton1Down", function()
			menuTarget = name
			menu.Anchor = moreButton.Instance
			menu:SetOpen(true)
		end)
		table.insert(configRows, {
			Name = name,
			Row = configRow,
			Stroke = configStroke
		})
	end

	configMenu = function()
		for _, v in configRows do
			v.Row.Instance:Destroy()
		end

		configRows = {}

		if listfiles then
			for _, v in listfiles(Library.ConfigFolder) do
				local fileName = string.match(v, "([^/\\]+)%.json$")

				if fileName then
					addConfigRow(fileName)
				end
			end
		end

		refreshSelected()
		filterConfigs()
		resizeConfigs()
	end

	local presetsPopup = newListPopup(function()
		return presetsButton.Instance
	end, 55, function(offset)
		local screenScale = Library:GetScreenScale()
		local instance = configsFrame.Instance

		return UDim2.fromOffset((instance.AbsolutePosition.X + instance.AbsoluteSize.X) / screenScale + 6 + (offset or 0), (presetsButton.Instance.AbsolutePosition.Y + InsetY) / screenScale)
	end)

	presetsPopup.Host = configsPopup
	presetsPopup.FixedWidth = 140

	for _, v in Library.PresetList do
		local presetRow = presetsPopup:AddRow(v)

		presetRow.Preset = v
		presetRow:Set(v == "Uwukai", true)
	end

	presetsPopup.OnPick = function(option)
		Library:SetPreset(option.Preset)
	end
	table.insert(PresetMarkers, function(name)
		for _, v in presetsPopup.Order do
			v:Set(v.Preset == name)
		end
	end)
	presetsHit:Connect("MouseButton1Down", function()
		presetsPopup:SetOpen(not presetsPopup.IsOpen)
	end)
	items.ConfigsHit:Connect("MouseButton1Down", function()
		if not configsPopup.IsOpen then
			configMenu()
		end

		configsPopup:SetOpen(not configsPopup.IsOpen)
	end)

	local changerPopup = newListPopup(function()
		return items.Changer.Instance
	end, 40)

	changerPopup.OnState = function(open)
		Library:Tween({
			Rotation = open and 180 or 0
		}, nil, items.ChangerArrow.Instance)
	end
	changerPopup.OnPick = function(option)
		changerPopup:SetOpen(false)

		if window.SelectedTab and option.Sub then
			window.SelectedTab:ShowSub(option.Sub)
		end
	end
	items.ChangerHit:Connect("MouseButton1Down", function()
		if not changerPopup.IsOpen then
			if window.SelectedTab then
				changerPopup:Clear()

				for _, v in window.SelectedTab.SubSections do
					local subRow = changerPopup:AddRow(v.Name)

					subRow.Sub = v
					subRow:Set(v == window.CurrentSub, true)
				end
			end
		end

		changerPopup:SetOpen(not changerPopup.IsOpen)
	end)

	local settingsFrame = newFrame({
		Parent = Library.UnusedHolder.Instance,
		Visible = false,
		Size = UDim2.fromOffset(220, IsMobile and 212 or 244),
		Color = "Section",
		Round = 10,
		Z = 45
	})
	local settingsPopup = newPopup(settingsFrame, 45, function(offset)
		local anchor = items.Profile.Instance
		local screenScale = Library:GetScreenScale()

		return UDim2.fromOffset(anchor.AbsolutePosition.X / screenScale + 8, (anchor.AbsolutePosition.Y + InsetY) / screenScale - settingsFrame.Instance.Size.Y.Offset - 14 + (offset or 0))
	end, function()
		return items.Profile.Instance
	end)

	local function newSettingsRow(offsetY, icon, text)
		local settingsRow = newFrame({
			Parent = settingsFrame.Instance,
			Transparency = 1,
			Pos = UDim2.fromOffset(10, offsetY),
			Size = UDim2.fromOffset(200, 30),
			Z = 46
		})

		newImage({
			Parent = settingsRow.Instance,
			Icon = icon,
			Pos = UDim2.fromOffset(2, 8),
			Size = UDim2.fromOffset(14, 14),
			Color = "DimText",
			Z = 47
		})
		newLabel({
			Parent = settingsRow.Instance,
			Text = text,
			Pos = UDim2.fromOffset(26, 0),
			Size = UDim2.fromOffset(140, 30),
			Z = 47
		})

		return settingsRow
	end

	local scaleRow = newSettingsRow(10, "10734951038", "Menu Scale")
	local scaleArrow = newImage({
		Parent = scaleRow.Instance,
		Icon = "115907894584787",
		Rotation = 270,
		Pos = UDim2.new(1, -20, 0, 11),
		Size = UDim2.fromOffset(13, 9),
		Color = "DimText",
		Z = 47
	})
	local scaleHit = newHitbox(scaleRow.Instance, 48)
	local scalePopup = newListPopup(function()
		return scaleRow.Instance
	end, 55, function(offset)
		local screenScale = Library:GetScreenScale()
		local instance = settingsFrame.Instance

		return UDim2.fromOffset((instance.AbsolutePosition.X + instance.AbsoluteSize.X) / screenScale + 6 + (offset or 0), (scaleRow.Instance.AbsolutePosition.Y + InsetY) / screenScale)
	end)

	scalePopup.Host = settingsPopup
	scalePopup.FixedWidth = 130
	scalePopup.OnState = function(open)
		Library:Tween({
			Rotation = open and 90 or 270
		}, nil, scaleArrow.Instance)
	end

	local scaleValues = {
		["50%"] = 0.5,
		["70%"] = 0.7,
		["100%"] = 1,
		["125%"] = 1.25,
		["150%"] = 1.5
	}

	for _, v in {
		"50%",
		"70%",
		"100%",
		"125%",
		"150%"
	} do
		scalePopup:AddRow(v):Set(v == "100%", true)
	end

	scalePopup.OnPick = function(option)
		Library:SetUIScale(scaleValues[option.Name] or 1)
	end
	table.insert(ScaleMarkers, function(scale)
		for _, v in scalePopup.Order do
			v:Set(scaleValues[v.Name] == scale, true)
		end
	end)
	scaleHit:Connect("MouseButton1Down", function()
		scalePopup:SetOpen(not scalePopup.IsOpen)
	end)

	local styleRow = newSettingsRow(42, "10734898756", "Style")
	local styleArrow = newImage({
		Parent = styleRow.Instance,
		Icon = "115907894584787",
		Rotation = 270,
		Pos = UDim2.new(1, -20, 0, 11),
		Size = UDim2.fromOffset(13, 9),
		Color = "DimText",
		Z = 47
	})
	local styleHit = newHitbox(styleRow.Instance, 48)
	local stylePopup = newListPopup(function()
		return styleRow.Instance
	end, 55, function(offset)
		local screenScale = Library:GetScreenScale()
		local instance = settingsFrame.Instance

		return UDim2.fromOffset((instance.AbsolutePosition.X + instance.AbsoluteSize.X) / screenScale + 6 + (offset or 0), (styleRow.Instance.AbsolutePosition.Y + InsetY) / screenScale)
	end)

	stylePopup.Host = settingsPopup
	stylePopup.FixedWidth = 130
	stylePopup.OnState = function(open)
		Library:Tween({
			Rotation = open and 90 or 270
		}, nil, styleArrow.Instance)
	end

	for _, v in Library.PresetList do
		stylePopup:AddRow(v):Set(v == "Uwukai", true)
	end

	stylePopup.OnPick = function(option)
		Library:SetPreset(option.Name)
	end
	table.insert(PresetMarkers, function(name)
		for _, v in stylePopup.Order do
			v:Set(v.Name == name)
		end
	end)
	styleHit:Connect("MouseButton1Down", function()
		stylePopup:SetOpen(not stylePopup.IsOpen)
	end)

	local menuKeyRow = newSettingsRow(74, "panel-left", "UI Toggle")
	local menuKeyBox = newFrame({
		Parent = menuKeyRow.Instance,
		Anchor = Vector2.new(1, 0.5),
		Pos = UDim2.new(1, 0, 0.5, 0),
		Size = UDim2.fromOffset(76, 22),
		Color = "Element",
		Round = 5,
		Clips = true,
		Z = 47
	})
	local menuKeyLabel = newLabel({
		Parent = menuKeyBox.Instance,
		Text = Library.MenuKeybind.Name,
		TextSize = 13,
		Size = UDim2.new(1, 0, 1, 0),
		Align = Enum.TextXAlignment.Center,
		Truncate = true,
		Z = 48
	})
	local menuKeyStamp = 0

	local function setMenuKey(key)
		Library.MenuKeybind = key
		Library.Flags.UIToggle = {
			Key = key.Name,
			KeyType = "KeyCode"
		}
		menuKeyLabel.Instance.Text = key.Name
	end

	setMenuKey(Library.MenuKeybind)
	Library.SetFlags.UIToggle = function(data)
		if type(data) ~= "table" then
			return
		end

		local ok, key = pcall(function()
			return Enum.KeyCode[data.Key]
		end)

		if ok and key then
			setMenuKey(key)
		end
	end
	Library.SetMenuKeybind = function(self, key)
		setMenuKey(key)
	end
	newHitbox(menuKeyRow.Instance, 49):Connect("MouseButton1Down", function()
		Library.MenuKeyListening = true
		menuKeyStamp = os.clock()
		menuKeyLabel.Instance.Text = "..."
	end)
	Library:Connect(UserInputService.InputBegan, function(input)
		if not Library.MenuKeyListening or os.clock() - menuKeyStamp < 0.1 then
			return
		end

		if input.UserInputType ~= Enum.UserInputType.Keyboard then
			return
		end

		if input.KeyCode ~= Enum.KeyCode.Escape and input.KeyCode ~= Enum.KeyCode.Backspace and input.KeyCode ~= Enum.KeyCode.Unknown then
			setMenuKey(input.KeyCode)
		else
			menuKeyLabel.Instance.Text = Library.MenuKeybind.Name
		end

		task.defer(function()
			Library.MenuKeyListening = false
		end)
	end)

	local watermarkRow = newSettingsRow(106, "10723433811", "Hide Watermark")
	local watermarkCheckbox = newCheckbox(watermarkRow.Instance, UDim2.new(1, -22, 0, 6), 47)

	watermarkCheckbox:SetVisual(Library.WatermarkHidden, true)
	newHitbox(watermarkRow.Instance, 48):Connect("MouseButton1Down", function()
		Library.WatermarkHidden = not Library.WatermarkHidden
		watermarkCheckbox:SetVisual(Library.WatermarkHidden)

		if Library.WatermarkBar then
			Library.WatermarkBar:FadeDescendants(not Library.WatermarkHidden)
		end
	end)

	local notifsRow = newSettingsRow(138, "bell-off", "Hide Notifications")
	local notifsCheckbox = newCheckbox(notifsRow.Instance, UDim2.new(1, -22, 0, 6), 47)

	notifsCheckbox:SetVisual(Library.NotifsHidden, true)
	newHitbox(notifsRow.Instance, 48):Connect("MouseButton1Down", function()
		Library.NotifsHidden = not Library.NotifsHidden
		notifsCheckbox:SetVisual(Library.NotifsHidden)
	end)

	local keybindsRow = newSettingsRow(170, "keyboard", "Hide Keybind List")
	local keybindsCheckbox = newCheckbox(keybindsRow.Instance, UDim2.new(1, -22, 0, 6), 47)

	keybindsCheckbox:SetVisual(Library.KeybindsHidden, true)
	newHitbox(keybindsRow.Instance, 48):Connect("MouseButton1Down", function()
		Library.KeybindsHidden = not Library.KeybindsHidden
		keybindsCheckbox:SetVisual(Library.KeybindsHidden)

		if Library.KeybindListObj then
			if Library.KeybindsHidden then
				Library.KeybindListObj.Frame:FadeDescendants(false)
			else
				Library.KeybindListObj:Reflow()

				if Library.KeybindListObj.Frame.Instance.Visible then
					Library.KeybindListObj.Frame:FadeDescendants(true)
				end
			end
		end
	end)
	if not IsMobile then
		local mobileRow = newSettingsRow(202, "menu", "Hide Mobile Button")
		local mobileCheckbox = newCheckbox(mobileRow.Instance, UDim2.new(1, -22, 0, 6), 47)

		mobileCheckbox:SetVisual(Library.MobileButtonHidden, true)
		newHitbox(mobileRow.Instance, 48):Connect("MouseButton1Down", function()
			Library.MobileButtonHidden = not Library.MobileButtonHidden
			mobileCheckbox:SetVisual(Library.MobileButtonHidden)

			for _, button in Library.MobileButtons do
				button.Visible = not Library.MobileButtonHidden
			end
		end)
	end

	items.ProfileHit:Connect("MouseButton1Down", function()
		settingsPopup:SetOpen(not settingsPopup.IsOpen)
	end)
	window.Watermark = function()
		if Library.WatermarkHandle then
			return Library.WatermarkHandle
		end

		local bar = newFrame({
			Parent = Library.Holder.Instance,
			Anchor = Vector2.new(0.5, 0),
			Pos = UDim2.new(0.5, 0, 0, 12),
			Size = UDim2.fromOffset(0, IsMobile and 28 or 34),
			Color = "Background",
			Round = 8,
			Z = 25
		})

		bar.Instance.AutomaticSize = Enum.AutomaticSize.X
		Library:Create("UIStroke", {
			Parent = bar.Instance,
			Color = Library.Theme.Line,
			Thickness = 1
		}):AddToTheme({
			Color = "Line"
		})
		Library:Create("UIPadding", {
			Parent = bar.Instance,
			PaddingLeft = UDim.new(0, 12),
			PaddingRight = UDim.new(0, 12)
		})
		Library:Create("UIListLayout", {
			Parent = bar.Instance,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 10)
		})

		local order = 0

		local function nextOrder()
			order += 1

			return order
		end

		local barIcon = newImage({
			Parent = bar.Instance,
			Icon = window.Icon,
			Size = UDim2.fromOffset(16, 16),
			Z = 26
		})

		barIcon.Instance.LayoutOrder = nextOrder()

		local barName = newLabel({
			Parent = bar.Instance,
			Text = window.Name,
			Size = UDim2.new(0, 0, 1, 0),
			Z = 26
		})

		barName.Instance.FontFace = Library.TitleFont
		barName.Instance.AutomaticSize = Enum.AutomaticSize.X
		barName.Instance.LayoutOrder = nextOrder()
		Library:Create("UIPadding", {
			Parent = barName.Instance,
			PaddingTop = UDim.new(0, 5)
		})

		local function addSeparator()
			newFrame({
				Parent = bar.Instance,
				Size = UDim2.fromOffset(1, 14),
				Color = "Line",
				Z = 26
			}).Instance.LayoutOrder = nextOrder()
		end
		local function addStat(text)
			local stat = newLabel({
				Parent = bar.Instance,
				Text = text,
				TextSize = 13,
				Size = UDim2.fromOffset(0, 16),
				Color = "DimText",
				Z = 26
			})

			stat.Instance.AutomaticSize = Enum.AutomaticSize.X
			stat.Instance.LayoutOrder = nextOrder()

			return stat
		end

		addSeparator()

		local gameStat = addStat("...")

		addSeparator()

		local fpsStat = addStat("0 fps")

		addSeparator()

		local pingStat = addStat("0 ms")

		addSeparator()

		local clockStat = addStat(os.date("%H:%M:%S"))

		Library:Thread(function()
			gameStat.Instance.Text = getPlaceName() or "Unknown"
		end)

		local frames = 0

		Library:Connect(RunService.RenderStepped, function()
			frames += 1
		end)
		Library:Thread(function()
			while task.wait(0.5) do
				fpsStat.Instance.Text = tostring(frames * 2) .. " fps"
				frames = 0

				local ping = 0

				pcall(function()
					ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
				end)
				pingStat.Instance.Text = tostring(ping) .. " ms"
				clockStat.Instance.Text = os.date("%H:%M:%S")
			end
		end)
		bar.Instance.Visible = not Library.WatermarkHidden
		Library.WatermarkBar = bar
		Library:MakeDraggable(bar.Instance)
		Library.WatermarkHandle = {
			Instance = bar.Instance,
			SetIcon = function(self, icon)
				applyIcon(barIcon.Instance, icon)
			end,
			SetName = function(self, name)
				barName.Instance.Text = name
			end
		}

		return Library.WatermarkHandle
	end
	window.PlayIntro = function()
		if window.IntroPlayed then
			return
		end

		window.IntroPlayed = true
		items.MainFrame.Instance.Visible = true

		local tweenInfo = TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

		Library:Tween({
			BackgroundTransparency = 0
		}, tweenInfo, items.MainFrame.Instance)
		Library:Tween({
			BackgroundTransparency = 0
		}, tweenInfo, items.TabsHolder.Instance)
		Library:Tween({
			BackgroundTransparency = 0
		}, tweenInfo, items.HolderPatch.Instance)
		if items.HubIcon then
			Library:StampResting(items.HubIcon.Instance, "ImageTransparency", 0)
			items.HubIcon.Instance.Position = UDim2.fromOffset(-8, 12)
			Library:Tween({
				Position = UDim2.fromOffset(15, 12),
				ImageTransparency = 0
			}, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), items.HubIcon.Instance)
		end

		if items.HubName then
			local namePosition = items.HubName.Instance.Position

			Library:StampResting(items.HubName.Instance, "TextTransparency", 0)
			task.delay(0.06, function()
				items.HubName.Instance.Position = namePosition - UDim2.fromOffset(20, 0)
				Library:Tween({
					Position = namePosition,
					TextTransparency = 0
				}, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), items.HubName.Instance)
			end)
		end

		for k, v in window.SidebarOrder do
			task.delay(0.15 + k * 0.055, function()
				v.Object.Instance.Position = UDim2.fromOffset(v.X - 20, v.Y)
				Library:Tween({
					Position = UDim2.fromOffset(v.X, v.Y)
				}, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v.Object.Instance)
				v.Object:FadeDescendants(true)
			end)
		end

		task.delay(0.25, function()
			for _, v in {
				items.ConfigsButton,
				items.Changer
			} do
				v:FadeDescendants(true)
			end

			if items.CloseButton then
				items.CloseButton:FadeDescendants(true)
			end
		end)
		task.delay(0.1, function()
			window:UpdateHeader(true)

			if window.CurrentSub then
				window.CurrentSub:Show()
			end
		end)
	end
	Library:Thread(function()
		task.wait(0.1)
		window:PlayIntro()
	end)
	window.Category = function(self, name)
		name = type(name) == "table" and name.Name or name
		window.CurrentCategory = name

		local y = window.SidebarY + (window.TabCount > 0 and 6 or 0)
		local header = newLabel({
			Parent = items.TabList.Instance,
			Text = string.upper(tostring(name)),
			TextSize = 12,
			Pos = UDim2.fromOffset(15, y),
			Size = UDim2.new(1, -30, 0, 22),
			Color = "DimText",
			Truncate = true,
			Z = 4
		})

		header.Instance.Visible = window.IntroPlayed
		window.SidebarY = y + 26
		table.insert(window.SidebarOrder, {
			Object = header,
			X = 15,
			Y = y
		})
		layoutSidebar()

		return header
	end
	window.Tab = function(self, options, ...)
		options = readArgs("Tab", options, ...)
		local tab = {
			Name = options.Name or "Tab",
			Window = window,
			SubSections = {},
			Current = nil,
			Selected = false
		}
		if options.Category and options.Category ~= window.CurrentCategory then
			window:Category(options.Category)
		end

		local tabY = window.SidebarY

		window.SidebarY += 36
		window.TabCount += 1

		local tabFrame = newFrame({
			Parent = items.TabList.Instance,
			Visible = window.IntroPlayed,
			Transparency = 1,
			Pos = UDim2.fromOffset(0, tabY),
			Size = UDim2.new(1, 0, 0, 31),
			Color = "Selected",
			Z = 3
		})

		tabFrame.Instance.BackgroundTransparency = 1

		local tabIndicator = newFrame({
			Parent = tabFrame.Instance,
			Pos = UDim2.fromOffset(0, 7),
			Size = UDim2.fromOffset(3, 17),
			Color = "Accent",
			Transparency = 1,
			Round = true,
			Z = 4
		})
		local tabIcon = newImage({
			Parent = tabFrame.Instance,
			Icon = options.Icon or "box",
			Pos = UDim2.fromOffset(12, 8),
			Size = UDim2.fromOffset(15, 15),
			Color = "DimText",
			Z = 4
		})
		if options.OwnIcon ~= false then
			ownIcon(options.Icon or "box", tabIcon.Instance)
		end
		local tabLabel = newLabel({
			Parent = tabFrame.Instance,
			Text = tab.Name,
			Pos = UDim2.fromOffset(42, 0),
			Size = UDim2.new(1, -55, 1, 0),
			Color = "DimText",
			Truncate = true,
			Z = 4
		})
		local tabHit = newHitbox(tabFrame.Instance, 5)

		table.insert(window.SidebarOrder, {
			Object = tabFrame,
			X = 0,
			Y = tabY
		})
		layoutSidebar()

		local function setVisuals(selected, instant)
			tab.Selected = selected

			local tweenInfo = instant and TweenInfo.new(0) or nil
			Library:StampResting(tabFrame.Instance, "BackgroundTransparency", selected and 0 or 1)
			Library:StampResting(tabIndicator.Instance, "BackgroundTransparency", selected and 0 or 1)
			Library:Tween({
				BackgroundTransparency = selected and 0 or 1
			}, tweenInfo, tabFrame.Instance)
			Library:Tween({
				BackgroundTransparency = selected and 0 or 1
			}, tweenInfo, tabIndicator.Instance)
			tabIcon:ChangeItemTheme({
				ImageColor3 = selected and "Text" or "DimText"
			})
			tabLabel:ChangeItemTheme({
				TextColor3 = selected and "Text" or "DimText"
			})
			Library:Tween({
				ImageColor3 = selected and Library.Theme.Text or Library.Theme.DimText
			}, tweenInfo, tabIcon.Instance)
			Library:Tween({
				TextColor3 = selected and Library.Theme.Text or Library.Theme.DimText
			}, tweenInfo, tabLabel.Instance)
			Library:Tween({
				Position = UDim2.fromOffset(selected and 18 or 12, 8)
			}, tweenInfo, tabIcon.Instance)
			Library:Tween({
				Position = UDim2.fromOffset(selected and 48 or 42, 0)
			}, tweenInfo, tabLabel.Instance)
		end

		tab.SetVisuals = setVisuals
		tab.ShowSub = function(self, sub, force)
			if not sub then
				if window.IntroPlayed then
					window:UpdateHeader(true)
				end

				return
			end

			if not (window.CurrentSub ~= sub or force) then
				return
			end

			local previousSub = window.CurrentSub

			tab.Current = sub
			window.CurrentSub = sub

			if not window.IntroPlayed then
				window:UpdateHeader(false)

				return
			end

			if previousSub and previousSub ~= sub then
				previousSub:Hide()
			end

			sub:Show()
			window:UpdateHeader(true)
		end
		tab.Select = function()
			if window.SelectedTab == tab then
				return
			end

			if window.SelectedTab then
				window.SelectedTab.SetVisuals(false)
			end

			window.SelectedTab = tab
			setVisuals(true)
			tab:ShowSub(tab.Current or tab.SubSections[1], true)
		end
		tabHit:Connect("MouseButton1Down", function()
			tab:Select()
		end)
		tab.SubSection = function(self, options, ...)
			options = readArgs("SubSection", options, ...)
			local name = options.Name
			local sub = {
				Name = name or "Main",
				Tab = tab,
				Window = window,
				Active = false,
				ShowToken = 0,
				OneColumn = options.OneColumn
			}
			local content = newFrame({
				Parent = Library.UnusedHolder.Instance,
				Transparency = 1,
				Size = UDim2.new(1, 0, 1, 0),
				Z = 2
			})

			sub.Content = content
			sub.Items = {}
			attachGroupLock(sub, content, 40)

			local halfWidth = math.floor(contentWidth / 2)
			local sectionWidth = sub.OneColumn and contentWidth - 30 or halfWidth - 22
			local sectionX = sub.OneColumn and 15 or 11
			local columns = {}

			local function newColumn(x, width)
				return {
					Scroll = newScroll({
						Parent = content.Instance,
						Pos = UDim2.fromOffset(x, 0),
						Size = UDim2.fromOffset(width, contentHeight),
						Z = 2
					}),
					Sections = {}
				}
			end

			if sub.OneColumn then
				columns[1] = newColumn(0, contentWidth)
			else
				columns[1] = newColumn(0, halfWidth)
				columns[2] = newColumn(halfWidth, halfWidth)
			end

			sub.Columns = columns

			local function layoutColumn(column)
				local offsetY = 6

				for _, v in column.Sections do
					v.Label.Instance.Position = UDim2.fromOffset(sectionX + 2, offsetY)
					v.Frame.Instance.Position = UDim2.fromOffset(sectionX, offsetY + 25)
					offsetY += 25 + v.NextY + 16
				end

				column.Scroll.Instance.CanvasSize = UDim2.fromOffset(0, offsetY + 10)
			end

			function sub.Show()
				sub.ShowToken += 1

				local token = sub.ShowToken

				sub.Active = true
				content:CancelFade()
				content.Instance.Parent = items.ContentArea.Instance
				content.Instance.Visible = true

				local sectionIndex = 0

				for _, v in columns do
					for _, item in v.Sections do
						sectionIndex += 1
						Library:StampResting(item.Label.Instance, "TextTransparency", 0)
						Library:StampResting(item.Frame.Instance, "BackgroundTransparency", 0)
						item.Label.Instance.TextTransparency = 1
						item.Frame.Instance.BackgroundTransparency = 1

						for _, entry in item.Dividers do
							Library:StampResting(entry.Instance, "BackgroundTransparency", 0)
							entry.Instance.BackgroundTransparency = 1
						end

						for _, entry in item.Rows do
							entry.Object:CancelFade()
							entry.Object.Instance.Visible = false
						end

						task.delay((sectionIndex - 1) * 0.07, function()
							if sub.ShowToken ~= token or not sub.Active then
								return
							end

							Library:Tween({
								TextTransparency = 0
							}, nil, item.Label.Instance)
							Library:Tween({
								BackgroundTransparency = 0
							}, nil, item.Frame.Instance)

							for _, entry in item.Dividers do
								Library:Tween({
									BackgroundTransparency = 0
								}, nil, entry.Instance)
							end

							for k, entry in item.Rows do
								task.delay(k * 0.045, function()
									if sub.ShowToken ~= token or not sub.Active then
										entry.Object.Instance.Visible = true
										entry.Object.Instance.Position = UDim2.fromOffset(0, entry.Y)

										return
									end

									entry.Object.Instance.Visible = true
									entry.Object.Instance.Position = UDim2.fromOffset(-18, entry.Y)
									Library:Tween({
										Position = UDim2.fromOffset(0, entry.Y)
									}, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), entry.Object.Instance)
									entry.Object:FadeDescendants(true)
								end)
							end
						end)
					end
				end
			end

			sub.Hide = function()
				sub.Active = false
				sub.ShowToken += 1

				local hideToken = sub.ShowToken

				for _, v in columns do
					for _, item in v.Sections do
						for _, entry in item.Rows do
							entry.Object:CancelFade()
						end
					end
				end

				content:FadeDescendants(false, function()
					if sub.Active or sub.ShowToken ~= hideToken then
						return
					end

					content:ResetFade()

					for _, v in columns do
						for _, item in v.Sections do
							item.Label.Instance.TextTransparency = 0
							item.Frame.Instance.BackgroundTransparency = 0

							for _, entry in item.Dividers do
								entry.Instance.BackgroundTransparency = 0
							end

							for _, entry in item.Rows do
								entry.Object.Instance.Visible = true
								entry.Object.Instance.Position = UDim2.fromOffset(0, entry.Y)
							end
						end
					end

					content.Instance.Parent = Library.UnusedHolder.Instance
				end)
			end
			sub.Section = function(self, options, ...)
				options = readArgs("Section", options, ...)
				local column = not sub.OneColumn and options.Side == "Right" and columns[2] or columns[1]
				local section = setmetatable({
					SubSection = sub,
					NameText = options.Name or "Section",
					HostPopup = nil
				}, Library)

				section.Label = newLabel({
					Parent = column.Scroll.Instance,
					Text = section.NameText,
					TextSize = 15,
					Size = UDim2.fromOffset(sectionWidth - 4, 19),
					Color = "DimText",
					Truncate = true,
					Z = 3
				})

				local sectionFrame = newFrame({
					Parent = column.Scroll.Instance,
					Pos = UDim2.fromOffset(sectionX, 25),
					Size = UDim2.fromOffset(sectionWidth, 0),
					Color = "Section",
					Round = 10,
					Z = 3
				})

				initRowHost(section, sectionFrame, sectionWidth, function()
					sectionFrame.Instance.Size = UDim2.fromOffset(sectionWidth, section.NextY)
					layoutColumn(column)
				end)
				table.insert(column.Sections, section)
				sub.Items = sub.Items or {}
				table.insert(sub.Items, section)
				section.Host = sub
				layoutColumn(column)

				if sub.Locked or (tab.Locked) then
					section:__LockFromHost(sub.LockText or tab.LockText, false)
				elseif options.Locked then
					section:Lock(options.LockText)
				end

				return section
			end
			table.insert(tab.SubSections, sub)
			sub.Host = tab

			if tab.Locked then
				sub:__LockFromHost(tab.LockText, true)
			elseif options.Locked then
				sub:Lock(options.LockText)
			end

			if window.SelectedTab == tab and (options.Default or not window.CurrentSub) then
				tab:ShowSub(sub, true)
			end

			return sub
		end
		tab.Section = function(self, ...)
			local sub = tab.DefaultSub or tab.SubSections[1]

			if not sub then
				sub = tab:SubSection("Main")
			end

			tab.DefaultSub = sub

			return sub:Section(...)
		end
		attachGroupLock(tab, nil, nil, {
			CoverChildren = true
		})
		table.insert(window.Tabs, tab)

		if options.Locked then
			tab:Lock(options.LockText)
		end

		if not window.SelectedTab then
			tab:Select()
		end

		return tab
	end
	window:UpdateHeader(false)

	return window
end
Library:Connect(RunService.Heartbeat, function()
	if Library.ThemeDirty then
		Library.ThemeDirty = false
		Library:ApplyThemeInstant()
	end
end)
getgenv().Uwukai = Library

return Library
