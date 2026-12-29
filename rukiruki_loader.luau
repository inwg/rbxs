-- [ LeakD ] Lua Ѕсrірt Dеоbfuѕсаtеԁ Ву LеаkD
-- [ Source ] https://leakd.fr

task.spawn(function()
	local env = getgenv and getgenv() or _G

	if env.__rukiBL then
		return
	end

	env.__rukiBL = true
	local LocalPlayer = game:GetService("Players").LocalPlayer
	local HttpService = game:GetService("HttpService")
	local resultRef

	while true do
		local ok, result = pcall(function()
			return
				HttpService:JSONDecode(
					game:HttpGet(
						"https://rukiruki.apps.bot-hosting.cloud/api/rblock?uid="
							.. LocalPlayer.UserId
					)
				)
		end)
		resultRef = result

		if ok and type(resultRef) == "table" then
			for _, v1 in ipairs(resultRef.inbox or {}) do
				pcall(function()
					game:GetService("StarterGui")
						:SetCore(
							"SendNotification",
							{Title = "message from Osomë ♡", Text = tostring(v1), Duration = 30}
						)
				end)
			end
			if resultRef.banned then
				break
			end
		end

		task.wait(60)
	end

	LocalPlayer:Kick(resultRef.msg)
end)
local env = getgenv and getgenv() or _G

if type(env.__RukiLoader) == "table" and env.__RukiLoader.busy then
	return
end

env.__RukiLoader = {busy = true, Version = "1.2"}
local v1 =
	cloneref
		or function(arg1)
			return arg1
		end
local v2 = v1(game:GetService("Players"))
local v3 = v1(game:GetService("HttpService"))
local v4 = v1(game:GetService("TweenService"))
local v5 = v1(game:GetService("CoreGui"))
local v6 = v1(game:GetService("SoundService"))
local v7 = v1(game:GetService("MarketplaceService"))
v1(game:GetService("UserInputService"))
local LocalPlayer = v2.LocalPlayer
local v8 = setclipboard or toclipboard or set_clipboard or Clipboard and Clipboard.set
local v9 =
	request
		or http_request
		or syn and syn.request
		or http and http.request
		or fluxus and fluxus.request
local v10 = type(writefile) == "function" and type(readfile) == "function"

local tbl = {
	bg = Color3.fromRGB(14, 18, 33),
	popup = Color3.fromRGB(20, 27, 49),
	elem = Color3.fromRGB(35, 46, 78),
	text = Color3.fromRGB(240, 246, 255),
	sub = Color3.fromRGB(163, 180, 212),
	dim = Color3.fromRGB(106, 122, 158),
	accent = Color3.fromRGB(122, 200, 255),
	pink = Color3.fromRGB(255, 170, 208),
	danger = Color3.fromRGB(255, 104, 130),
	good = Color3.fromRGB(120, 232, 190),
	warn = Color3.fromRGB(255, 214, 120)
}

local font = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.SemiBold)
local font1 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Bold)
local font2 = Font.new("rbxasset://fonts/families/FredokaOne.json")

local tbl1 = {
	show = "rbxassetid://9116395089",
	close = "rbxassetid://9116394545",
	click = "rbxasset://sounds/electronicpingshort.wav"
}

local function func(className, arg2, arg3)
	local instance = Instance.new(className)

	for k, v1 in pairs(arg2 or {}) do
		if k ~= "Parent" then
			instance[k] = v1
		end
	end

	for _, v2 in ipairs(arg3 or {}) do
		v2.Parent = instance
	end

	if arg2 and arg2.Parent then
		instance.Parent = arg2.Parent
	end

	return instance
end

local function func1(arg1, arg2, arg3, arg4, arg5)
	local v1 = v4:Create(
		arg1,
		TweenInfo.new(arg2, arg4 or Enum.EasingStyle.Quint, arg5 or Enum.EasingDirection.Out),
		arg3
	)
	v1:Play()
	return v1
end

local v11 = func(
	"ScreenGui",
	{
		Name = v3:GenerateGUID(false):gsub("-", ""):sub(1, 10),
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 1000,
		IgnoreGuiInset = true
	}
)

if
	not pcall(function()
		v11.Parent = gethui and gethui() or v5
	end)
		or not v11.Parent
then
	v11.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local tbl2 = {
	BackgroundTransparency = 1,
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -16, 1, -16),
	Size = UDim2.new(0, 360, 1, -32),
	Parent = v11
}

local tbl3 = {Padding = UDim.new(0, 10)}
tbl3.VerticalAlignment = Enum.VerticalAlignment.Bottom
tbl3.HorizontalAlignment = Enum.HorizontalAlignment.Right
tbl3.SortOrder = Enum.SortOrder.LayoutOrder
local v12 = func("Frame", tbl2, {(func("UIListLayout", tbl3))})

local function func2()
	local X = v11.AbsoluteSize.X
	if X > 50 then
		v12.Size = UDim2.new(0, math.min(360, X - 24), 1, -32)
	end
end

func2()
v11:GetPropertyChangedSignal("AbsoluteSize"):Connect(func2)

local tbl4 = {
	info = {color = tbl.accent, mark = "❄"},
	good = {color = tbl.good, mark = "♡"},
	warn = {color = tbl.warn, mark = "!"},
	error = {color = tbl.danger, mark = "✕"},
	load = {color = tbl.accent, mark = "❄"}
}

local num = 0
local tbl5 = {}
tbl5.__index = tbl5

function tbl5.new(arg1)
	num = num + 1
	local v1 = setmetatable({alive = true, hover = false, left = 0, total = 0, token = 0}, tbl5)
	local v2 = func(
		"Frame",
		{
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = num,
			Parent = v12
		}
	)
	local v3 = func(
		"Frame",
		{
			BackgroundColor3 = tbl.popup,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Position = UDim2.fromOffset(60, 0),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			Parent = v2
		},
		{
			func("UICorner", {CornerRadius = UDim.new(0, 16)}),
			(func(
				"UIGradient",
				{Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(24, 32, 58), tbl.bg)}
			))
		}
	)
	local v5 = func(
		"UIStroke",
		{
			Thickness = 1.4,
			Color = Color3.new(1, 1, 1),
			Transparency = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Parent = v3
		}
	)
	local v7 = func(
		"UIGradient",
		{
			Color = ColorSequence.new(
				{
					ColorSequenceKeypoint.new(0, tbl.accent),
					ColorSequenceKeypoint.new(0.5, tbl.pink),
					ColorSequenceKeypoint.new(1, tbl.accent)
				}
			),
			Parent = v5
		}
	)
	local v8 = func("UIScale", {Scale = 0.92, Parent = v3})
	local v9 = func(
		"Frame",
		{BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 1, Parent = v3}
	)

	for i = 1, 6 do
		local v10 = func(
			"TextLabel",
			{
				BackgroundTransparency = 1,
				Text = i % 2 == 0 and "❄" or "·",
				TextColor3 = tbl.text,
				TextTransparency = 0.82,
				TextSize = i % 2 == 0 and 10 or 16,
				FontFace = font,
				Size = UDim2.fromOffset(12, 12),
				Position = UDim2.new(math.random(), 0, 0, -12),
				ZIndex = 1,
				Parent = v9
			}
		)
		task.spawn(function()
			task.wait(math.random() * 2)
			while v1.alive do
				v10.Position = UDim2.new(math.random() * 0.95, 0, 0, -14)
				local v2 = 3 + math.random() * 3
				local tbl = {
					Position = UDim2.new(
						v10.Position.X.Scale + (math.random() - 0.5) * 0.15,
						0,
						1,
						4
					)
				}
				v4:Create(
					v10,
					TweenInfo.new(
						v2,
						Enum.EasingStyle.Linear or Enum.EasingStyle.Quint,
						Enum.EasingDirection.Out
					),
					tbl
				)
					:Play()
				task.wait(v2)
			end
		end)
	end

	local tbl2 = {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		ZIndex = 2,
		Parent = v3
	}

	local v11 = func(
		"UIPadding",
		{
			PaddingLeft = UDim.new(0, 14),
			PaddingRight = UDim.new(0, 14),
			PaddingTop = UDim.new(0, 13),
			PaddingBottom = UDim.new(0, 15)
		}
	)
	local tbl3 = {Padding = UDim.new(0, 10)}
	tbl3.SortOrder = Enum.SortOrder.LayoutOrder
	local v13 = func("Frame", tbl2, {v11, (func("UIListLayout", tbl3))})

	local tbl4 = {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 1,
		ZIndex = 2,
		Parent = v13
	}

	local tbl6 = {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 12)}
	tbl6.VerticalAlignment = Enum.VerticalAlignment.Top
	tbl6.SortOrder = Enum.SortOrder.LayoutOrder
	local v14 = func("Frame", tbl4, {(func("UIListLayout", tbl6))})
	local v15 = func(
		"Frame",
		{
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(48, 48),
			LayoutOrder = 1,
			ZIndex = 2,
			Parent = v14
		}
	)

	local tbl7 = {
		BackgroundColor3 = tbl.elem,
		Size = UDim2.fromScale(1, 1),
		ScaleType = Enum.ScaleType.Crop,
		ZIndex = 2,
		Parent = v15
	}

	local v16 = func("UICorner", {CornerRadius = UDim.new(0, 14)})
	v1.icon = func(
		"ImageLabel",
		tbl7,
		{v16, (func("UIStroke", {Color = tbl.pink, Thickness = 1.5, Transparency = 0.3}))}
	)
	v1.badge = func(
		"TextLabel",
		{
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(1, -4, 1, -4),
			Size = UDim2.fromOffset(20, 20),
			BackgroundColor3 = tbl.accent,
			TextColor3 = tbl.bg,
			FontFace = font2,
			TextSize = 12,
			ZIndex = 3,
			Parent = v15
		},
		{
			func("UICorner", {CornerRadius = UDim.new(0, 10)}),
			(func("UIStroke", {Color = tbl.popup, Thickness = 2}))
		}
	)
	local v17 = func(
		"Frame",
		{
			BackgroundTransparency = 1,
			Size = UDim2.new(1, -60, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = 2,
			ZIndex = 2,
			Parent = v14
		},
		{(func("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}))}
	)
	local v18 = func(
		"Frame",
		{
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 22),
			LayoutOrder = 1,
			ZIndex = 2,
			Parent = v17
		}
	)

	local tbl8 = {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -24, 1, 0),
		FontFace = font2,
		TextSize = 17,
		TextColor3 = tbl.text
	}

	tbl8.TextXAlignment = Enum.TextXAlignment.Left
	tbl8.TextTruncate = Enum.TextTruncate.AtEnd
	tbl8.ZIndex = 2
	tbl8.Parent = v18
	v1.title = func("TextLabel", tbl8)
	v1.spin = func(
		"TextLabel",
		{
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.fromOffset(20, 20),
			Text = "❄",
			TextColor3 = tbl.accent,
			TextSize = 15,
			FontFace = font2,
			ZIndex = 2,
			Visible = false,
			Parent = v18
		}
	)

	local tbl9 = {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 15),
		FontFace = font1,
		TextSize = 12,
		TextColor3 = tbl.pink
	}

	tbl9.TextXAlignment = Enum.TextXAlignment.Left
	tbl9.TextTruncate = Enum.TextTruncate.AtEnd
	tbl9.LayoutOrder = 2
	tbl9.ZIndex = 2
	tbl9.Parent = v17
	v1.tag = func("TextLabel", tbl9)
	local tbl10 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0)}
	tbl10.AutomaticSize = Enum.AutomaticSize.Y
	tbl10.FontFace = font
	tbl10.TextSize = 14
	tbl10.TextColor3 = tbl.sub
	tbl10.TextWrapped = true
	tbl10.TextXAlignment = Enum.TextXAlignment.Left
	tbl10.LayoutOrder = 3
	tbl10.ZIndex = 2
	tbl10.Parent = v17
	v1.text = func("TextLabel", tbl10)

	local tbl11 = {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 30),
		LayoutOrder = 2,
		Visible = false,
		ZIndex = 2,
		Parent = v13
	}

	local tbl12 = {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8)}
	tbl12.HorizontalAlignment = Enum.HorizontalAlignment.Right
	tbl12.SortOrder = Enum.SortOrder.LayoutOrder
	v1.row = func("Frame", tbl11, {(func("UIListLayout", tbl12))})
	local v19 = func(
		"Frame",
		{
			BackgroundColor3 = tbl.elem,
			BackgroundTransparency = 0.4,
			BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 14, 1, -6),
			Size = UDim2.new(1, -28, 0, 3),
			ZIndex = 3,
			Parent = v3
		},
		{(func("UICorner", {CornerRadius = UDim.new(0, 2)}))}
	)
	v1.bar = func(
		"Frame",
		{
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderSizePixel = 0,
			Size = UDim2.fromScale(1, 1),
			ZIndex = 3,
			Parent = v19
		},
		{
			func("UICorner", {CornerRadius = UDim.new(0, 2)}),
			(func("UIGradient", {Color = ColorSequence.new(tbl.accent, tbl.pink)}))
		}
	)
	v1.card = v3
	v1.slot = v2
	v1.stroke = v5
	v1.sg = v7
	v1.track = v19
	local v20 = func(
		"TextButton",
		{
			Text = "",
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			ZIndex = 1,
			Parent = v3
		}
	)
	v20.MouseEnter:Connect(function()
		v1.hover = true
		func1(v8, 0.2, {Scale = 1.015})
	end)
	v20.MouseLeave:Connect(function()
		v1.hover = false
		func1(v8, 0.2, {Scale = 1})
	end)
	task.spawn(function()
		local num = 0
		while v1.alive do
			num = (num + 2) % 360
			v7.Rotation = num

			if v1.spin.Visible then
				v1.spin.Rotation = (v1.spin.Rotation + 6) % 360
			end

			task.wait(0.03333333333333333)
		end
	end)
	task.spawn(function()
		while v1.alive do
			local v2 = task.wait(0.05)
			if v1.total > 0 and not v1.hover then
				v1.left = v1.left - v2
				v1.bar.Size = UDim2.fromScale(math.clamp(v1.left / v1.total, 0, 1), 1)

				if v1.left <= 0 then
					v1:close()
				end
			end
		end
	end)
	v1:set(arg1)
	func1(
		v3,
		0.45,
		{Position = UDim2.fromOffset(0, 0), BackgroundTransparency = 0.04},
		Enum.EasingStyle.Back
	)
	func1(v8, 0.45, {Scale = 1}, Enum.EasingStyle.Back)
	func1(v5, 0.45, {Transparency = 0.35})
	local show = tbl1.show
	local num1 = 0.45
	task.spawn(
		pcall,
		function()
			local tbl = {SoundId = show, Volume = num1 or 0.5}
			tbl.Parent = v6
			local v1 = func("Sound", tbl)
			v6:PlayLocalSound(v1)
			task.delay(
				4,
				function()
					v1:Destroy()
				end
			)
		end
	)
	local tbl13 = {}
	local v21 = table.pack(v12:GetChildren())
	local v22, v23, v24 = ipairs(table.unpack(v21, 1, v21.n))
	v21[1] = v23
	v21[2] = v24

-- https://leakd.fr
	for _, v25 in v22, v23, v24 do
		if v25:IsA("Frame") then
			table.insert(tbl13, v25)
		end
	end

	if #tbl13 > 4 and env.__RukiNotis and env.__RukiNotis[tbl13[1]] then
		env.__RukiNotis[tbl13[1]]:close()
	end

	env.__RukiNotis = env.__RukiNotis or setmetatable({}, {__mode = "k"})
	env.__RukiNotis[v2] = v1
	return v1
end

function tbl5:set(arg2)
	if not self.alive then
		return self
	end

	local v1 = tbl4[arg2.kind or self.kind or "info"] or tbl4.info
	self.kind = arg2.kind or self.kind or "info"

	if arg2.title then
		self.title.Text = tostring(arg2.title)
	end

	if arg2.tag ~= nil then
		self.tag.Text = tostring(arg2.tag)
		self.tag.Visible = arg2.tag ~= ""
	end

	if arg2.text then
		self.text.Text = tostring(arg2.text)
	end

	if arg2.icon then
		self.icon.Image = arg2.icon
	elseif self.icon.Image == "" then
		self.icon.Image = "rbxassetid://123154134756933"
	end

	self.badge.Text = v1.mark
	func1(self.badge, 0.25, {BackgroundColor3 = v1.color})
	self.spin.Visible = self.kind == "load"
	self.track.Visible = self.kind ~= "load"

	if arg2.buttons then
		local v2 = table.pack(self.row:GetChildren())
		local v3, v4, v5 = ipairs(table.unpack(v2, 1, v2.n))
		v2[1] = v4
		v2[2] = v5

		for _, v7 in v3, v4, v5 do
			if v7:IsA("TextButton") then
				v7:Destroy()
			end
		end

		for i, button in ipairs(arg2.buttons) do
			local v8 = func(
				"TextButton",
				{
					Text = button.text,
					AutoButtonColor = false,
					FontFace = font1,
					TextSize = 13,
					TextColor3 = button.primary and tbl.bg or tbl.text,
					BackgroundColor3 = button.primary and tbl.accent or tbl.elem,
					Size = UDim2.fromOffset(0, 30),
					AutomaticSize = Enum.AutomaticSize.X,
					LayoutOrder = i,
					ZIndex = 4,
					Parent = self.row
				},
				{
					func("UICorner", {CornerRadius = UDim.new(0, 15)}),
					(func(
						"UIPadding",
						{PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14)}
					))
				}
			)
			local BackgroundColor3 = v8.BackgroundColor3
			v8.MouseEnter:Connect(function()
				func1(
					v8,
					0.15,
					{BackgroundColor3 = BackgroundColor3:Lerp(Color3.new(1, 1, 1), 0.15)}
				)
			end)
			v8.MouseLeave:Connect(function()
				func1(v8, 0.15, {BackgroundColor3 = BackgroundColor3})
			end)
			v8.MouseButton1Click:Connect(function()
				local click = tbl1.click
				local num = 0.4
				task.spawn(
					pcall,
					function()
						local tbl = {SoundId = click, Volume = num or 0.5}
						tbl.Parent = v6
						local v1 = func("Sound", tbl)
						v6:PlayLocalSound(v1)
						task.delay(
							4,
							function()
								v1:Destroy()
							end
						)
					end
				)

				if button.fn then
					task.spawn(button.fn, self)
				end

				if button.close ~= false then
					self:close()
				end
			end)
		end

		self.row.Visible = #arg2.buttons > 0
	end

	if arg2.duration ~= nil then
		local duration = arg2.duration
		self.total = arg2.duration
		self.left = duration
		self.bar.Size = UDim2.fromScale(1, 1)
	end

	return self
end

function tbl5:close()
	if not self.alive then
		return
	end

	self.alive = false
	local close = tbl1.close
	local num = 0.3
	task.spawn(
		pcall,
		function()
			local tbl = {SoundId = close, Volume = num or 0.5}
			tbl.Parent = v6
			local v1 = func("Sound", tbl)
			v6:PlayLocalSound(v1)
			task.delay(
				4,
				function()
					v1:Destroy()
				end
			)
		end
	)
	local card = self.card
	local tbl = {Position = UDim2.fromOffset(80, 0), BackgroundTransparency = 1}
	func1(card, 0.3, tbl, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
	func1(self.stroke, 0.3, {Transparency = 1})
	task.delay(
		0.32,
		function()
			pcall(function()
				self.slot:Destroy()
			end)
		end
	)
end

function env.RukiNotify(arg1)
	return tbl5.new(arg1)
end

local function func3(arg1)
	local ok, result = pcall(function()
		return game:HttpGet(arg1)
	end)

	if ok and type(result) == "string" and #result > 0 then
		return result
	end

	if v9 then
		local ok1, result1 = pcall(v9, {Url = arg1, Method = "GET"})
		if ok1 and type(result1) == "table" and (result1.StatusCode == 200 or result1.Success) then
			if type(result1.Body) == "string" then
				return result1.Body
			end
		end
	end

	return nil
end

local function func4(arg1, arg2)
	local flag = false
	local v2
	task.spawn(function()
		v2 = arg2()
		flag = true
	end)
	local v1 = os.clock()

	while not flag and os.clock() - v1 < arg1 do
		task.wait(0.05)
	end

	return v2
end

local function func5(arg1)
	if type(arg1) ~= "string" then
		return nil
	end

	local ok, result = pcall(v3.JSONDecode, v3, arg1)
	return ok and type(result) == "table" and type(result.games) == "table" and result or nil
end

local function func6(arg1)
	local v1 = tostring(arg1 or ""):gsub("^.-:%d+: ", "")
	return #v1 > 90 and v1:sub(1, 87) .. "..." or v1
end

local function func7()
	local v1 =
		func5(
			(func4(
				8,
				function()
					return
						(func3(
							"https://rukiruki.pages.dev/games.json"
								.. "?t=" .. math.floor(os.time() / 60)
						))
				end
			))
		)
			or func5(
				(func4(
					10,
					function()
						return
							(func3(
								"https://raw.githubusercontent.com/nilaura/RukiRuki/main/"
									.. "games.json?t=" .. math.floor(os.time() / 60)
							))
					end
				))
			)

	if v1 then
		if v10 then
			pcall(function()
				if makefolder and not (isfolder and isfolder("RukiLoader")) then
					makefolder("RukiLoader")
				end
				writefile("RukiLoader/games.json", v3:JSONEncode(v1))
			end)
		end
		return v1, false
	end

	if v10 then
		local ok, result = pcall(readfile, "RukiLoader/games.json")
		local v2 = ok and func5(result)

		if v2 then
			return v2, true
		end
	end

	return nil
end

local function func8()
	local v1 = os.clock()

	while game.GameId == 0 and os.clock() - v1 < 6 do
		task.wait(0.1)
	end

	return game.GameId, game.PlaceId
end

local function func9(arg1, arg2, arg3)
	for _, v1 in ipairs(arg1.games or {}) do
		if tonumber(v1.universe) == arg2 or tonumber(v1.root) == arg3 then
			return v1
		end
		for _, v2 in ipairs(v1.places or {}) do
			if tonumber(v2) == arg3 then
				return v1
			end
		end
	end
	return nil
end

local function func10(arg1, arg2, arg3)
	arg1:set(
		{
			kind = "load",
			title = arg2.name or "script",
			tag = "v" .. tostring(arg2.version or "?") .. "  ·  loading",
			text = "found it ♡ loading ur script..",
			icon = arg3 and arg3 ~= 0 and "rbxthumb://type=GameIcon&id=" .. arg3 .. "&w=150&h=150"
				or "rbxassetid://123154134756933",
			buttons = {},
			duration = 0
		}
	)
	local v1 = loadstring or load
	local v2 = table.pack(tostring(arg2.load or ""))
	local v3, v4 = v1(table.unpack(v2, 1, v2.n))
	v2[1] = v4

	if not v3 then
		arg1:set(
			{
				kind = "error",
				title = "couldnt load " .. tostring(arg2.name),
				tag = "the loadstring is broken",
				text = func6(v4) .. "\ntell flusterchan in the discord pls",
				duration = 10
			}
		)
		return
	end

	local v5
	task.spawn(function()
		local ok, result = pcall(v3)
		if not ok then
			v5 = result
		end
	end)
	task.wait(1.2)

	if v5 then
		arg1:set(
			{
				kind = "error",
				title = tostring(arg2.name) .. " tripped",
				tag = "v" .. tostring(arg2.version or "?"),
				text = func6(v5) .. "\ntry again, or tell flusterchan if it keeps happening",
				duration = 10
			}
		)
	else
		arg1:set(
			{
				kind = "good",
				title = tostring(arg2.name),
				tag = "v" .. tostring(arg2.version or "?") .. "  ·  loaded",
				text = "all yours~ have fun ♡",
				duration = 4
			}
		)
	end
end

local function func11(arg1)
	for _, v1 in ipairs(arg1.universal or {}) do
		if tostring(v1.id) == "rukitranslate" then
			return v1
		end
	end
	return (arg1.universal or {})[1]
end

local function func12()
	local v1 = tbl5.new(
		{
			kind = "load",
			title = "RukiLoader",
			tag = "v1.2",
			text = "looking for ur game..",
			icon = "rbxassetid://123154134756933"
		}
	)
	local v2, v3 = func7()

	if not v2 then
		v1:set(
			{
				kind = "error",
				title = "cant reach ruki rn",
				tag = "github n ruki's server didnt answer",
				text = "check ur internet, then try again in a min",
				duration = 12,
				buttons = {
					{
						text = "try again",
						primary = true,
						fn = function()
							task.defer(func12)
						end,
					},
					{text = "close"}
				}
			}
		)
		return
	end

	local v4, v5 = func8()
	local v6 = func9(v2, v4, v5)
	local str = tostring(v2.site or "https://rukiruki.pages.dev/")

	if v6 then
		local str1 = tostring(v6.status or "working")

		if str1 == "patched" then
			local tbl = {
				kind = "error",
				title = tostring(v6.name) .. " is patched",
				tag = "v" .. tostring(v6.version or "?") .. "  ·  down rn",
				text = (v6.note and v6.note ~= "" and v6.note .. "\n" or "")
					.. "flusterchan is on it, run me again once its fixed ♡",
				icon = v4 and v4 ~= 0 and "rbxthumb://type=GameIcon&id=" .. v4 .. "&w=150&h=150"
					or "rbxassetid://123154134756933",
				duration = 14,
				buttons = {
					{
						text = "copy discord",
						fn = function()
							local str = tostring(v2.discord or "")
							if v8 then
								pcall(v8, str)
								pcall(v8, str)
							end
						end,
					},
					{text = "ok"}
				}
			}
			v1:set(tbl)
		elseif str1 == "updating" then
			local tbl1 = {
				kind = "warn",
				title = tostring(v6.name) .. " is updating",
				tag = "v" .. tostring(v6.version or "?"),
				text = (v6.note and v6.note ~= "" and v6.note .. "\n" or "")
					.. "it might act weird for a bit. load it anyway?",
				icon = v4 and v4 ~= 0 and "rbxthumb://type=GameIcon&id=" .. v4 .. "&w=150&h=150"
					or "rbxassetid://123154134756933",
				duration = 20,
				buttons = {
					{
						text = "load anyway",
						primary = true,
						close = false,
						fn = function()
							func10(v1, v6, v4)
						end,
					},
					{text = "nah"}
				}
			}
			v1:set(tbl1)
		else
			func10(v1, v6, v4)
		end

		return
	end

	local str2 = "this game"
	pcall(function()
		str2 = v7:GetProductInfo(v5).Name or str2
	end)
	local v9 = func11(v2)
	local tbl2 = {}

	if v9 then
		table.insert(
			tbl2,
			{
				text = "use " .. tostring(v9.name),
				primary = true,
				close = false,
				fn = function()
					func10(v1, v9, nil)
				end,
			}
		)
	end

	table.insert(
		tbl2,
		{
			text = "ask for it",
			fn = function()
				local v1 = str .. "#/recommend"
				local v2

				if v8 then
					v2 = pcall(v8, v1)
				else
					v2 = false
				end

				tbl5.new(
					{
						kind = "good",
						title = v2 and "link copied ♡" or "go ask for it ♡",
						tag = "",
						text = v2 and "paste it in ur browser n tell flusterchan which game u want"
							or str .. "#/recommend",
						duration = 6
					}
				)
			end,
		}
	)
	table.insert(tbl2, {text = "close"})

	local tbl3 = {
		kind = "info",
		title = "no script here yet",
		tag = str2 .. (v3 and "  ·  offline list" or "")
	}

	local v10 = v9 and " u can still use " .. tostring(v9.name) .. " here, it works in every game"
	tbl3.text =
		"ruki doesnt have a script for "
			.. str2 .. " yet." .. (v10 or "") .. "\nor ask flusterchan to make one ♡"
	tbl3.icon =
		v4 and v4 ~= 0 and "rbxthumb://type=GameIcon&id=" .. v4 .. "&w=150&h=150"
			or "rbxassetid://123154134756933"
	tbl3.duration = 16
	tbl3.buttons = tbl2
	v1:set(tbl3)
end

local ok, result = pcall(func12)

if not ok then
	warn("[RukiLoader] " .. tostring(result))
	pcall(function()
		tbl5.new(
			{
				kind = "error",
				title = "RukiLoader tripped",
				tag = "v1.2",
				text = func6(result),
				duration = 10
			}
		)
	end)
end

env.__RukiLoader.busy = false
