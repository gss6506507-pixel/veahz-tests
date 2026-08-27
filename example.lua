local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/gss6506507-pixel/veahz-tests/refs/heads/main/VaehzUI.lua"))()

local Window = Library:CreateWindow({
	Title = "GROSS HUB | Painel de Exemplo",
	Accent = Color3.fromRGB(100, 160, 255),
	Theme = "Blood Red",
	Size = Vector2.new(640, 480),
	BackgroundImages = true,
	LibraryKeybind = "RightShift",
	DiscordInvite = "https://discord.gg/grosshub",
	DiscordCode = "grosshub",
})

Library:Notify({
	Title = "GROSS HUB",
	Content = "Carregado com sucesso! Use o botão flutuante para abrir/fechar.",
	Duration = 4,
})

local CombatTab = Window:CreateTab({
	Name = "Combat",
	Icon = "swords",
})

local AimbotSub = CombatTab:CreateSubTab({ Name = "Aimbot" })
AimbotSub:CreateToggle({
	Name = "Enabled",
	Default = false,
	Keybind = "F",
})
AimbotSub:CreateSlider({
	Name = "FOV Radius",
	Min = 0, Max = 800, Default = 100,
})

local HitboxSub = CombatTab:CreateSubTab({ Name = "Hitbox" })
HitboxSub:CreateToggle({
	Name = "Extend Hitbox",
	Default = false,
})
HitboxSub:CreateDropdown({
	Name = "Target Part",
	Options = {"Head", "HumanoidRootPart", "Torso"},
	Default = "Head",
})

local VisualsTab = Window:CreateTab({
	Name = "Visuals",
	Icon = "eye",
})

local EspSub = VisualsTab:CreateSubTab({ Name = "ESP" })
EspSub:CreateToggle({ Name = "Box ESP", Default = true })
EspSub:CreateColorPicker({
	Name = "ESP Color",
	Default = Color3.fromRGB(255, 255, 255),
})

local WorldSub = VisualsTab:CreateSubTab({ Name = "World" })
WorldSub:CreateSlider({ Name = "Brightness", Min = 0, Max = 10, Default = 2 })

local CustomTab = Window:CreateTab({
	Name = "Custom",
	Image = 120694317945692,
})
CustomTab:CreateLabel("Esta aba usa uma imagem personalizada ao lado do nome.")

local MiscTab = Window:CreateTab({
	Name = "Misc",
	Icon = "box",
})

MiscTab:CreateButton({
	Name = "Rejoin Server",
})

MiscTab:CreateTextbox({
	Name = "Custom Message",
	Placeholder = "Type here...",
})
