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
local v1 = (function()
	local tbl = {alive = true}
	local HttpService = game:GetService("HttpService")
	local Players = game:GetService("Players")
	local TweenService = game:GetService("TweenService")
	local LocalPlayer = Players.LocalPlayer
	local env = getgenv and getgenv() or _G
	env.__RukiNetSeen = env.__RukiNetSeen or {}
	local __RukiNetSeen = env.__RukiNetSeen
	local color = Color3.fromRGB(255, 143, 190)
	local color1 = Color3.fromRGB(20, 18, 28)
	local color2 = Color3.fromRGB(32, 29, 44)
	local color3 = Color3.fromRGB(245, 240, 250)
	local color4 = Color3.fromRGB(165, 158, 182)

	local function func(arg1)
		local v1 = syn and syn.request or http and http.request or http_request or request

		if not v1 then
			return nil
		end

		local ok, result = pcall(v1, arg1)
		return ok and result or nil
	end

	local function func1(className, arg2, arg3)
		local instance = Instance.new(className)

		for k, v1 in pairs(arg2 or {}) do
			instance[k] = v1
		end

		for _, v2 in ipairs(arg3 or {}) do
			v2.Parent = instance
		end

		return instance
	end

	local function func2(arg1, ...)
		local ok, result = pcall(arg1, ...)
		if ok then
			return result
		end
	end

	local v1
	local v2

	local function func3()
		if v1 and v1.Parent then
			return v2
		end

		v1 = func1(
			"ScreenGui",
			{
				Name = "RukiNet",
				ResetOnSpawn = false,
				IgnoreGuiInset = true,
				DisplayOrder = 2147483000,
				ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			}
		)

		if
			not pcall(function()
				v1.Parent = gethui and gethui() or game:GetService("CoreGui")
			end)
		then
			v1.Parent = LocalPlayer:WaitForChild("PlayerGui")
		end

		local tbl = {
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 14),
			Size = UDim2.fromOffset(400, 600),
			Parent = v1
		}

		local tbl1 = {Padding = UDim.new(0, 8)}
		tbl1.HorizontalAlignment = Enum.HorizontalAlignment.Center
		tbl1.SortOrder = Enum.SortOrder.LayoutOrder
		v2 = func1("Frame", tbl, {(func1("UIListLayout", tbl1))})
		return v2
	end

	local v3

	local function func4(arg1)
		local v1 = arg1 or {}

		if
			type(v1.avatar) == "string"
				and v1.avatar:match("^https://")
				and getcustomasset
				and writefile
		then
			local v2 =
				"RukiRuki/av_"
					.. (v1.avatar:match("avatars/%d+/(%w+)")
						or tostring(v1.name or "x")):gsub("[^%w]", "")
						.. ".png"
			if
				pcall(function()
					if not isfile(v2) then
						local v3 = func({Url = v1.avatar, Method = "GET"})
						if v3 and v3.StatusCode == 200 and v3.Body and #v3.Body > 100 then
							writefile(v2, v3.Body)
						end
					end
				end)
					and isfile(v2)
			then
				local v4 = func2(getcustomasset, v2)
				if v4 then
					return v4
				end
			end
		end

		local v5 = tonumber(v1.id) or 0

		if v5 <= 0 then
			v3 =
				v3
					or func2(function()
						return Players:GetUserIdFromNameAsync("flusterchan")
					end)
					or 0
			v5 = v3
		end

		return "rbxthumb://type=AvatarHeadShot&id=" .. v5 .. "&w=150&h=150"
	end

	local num = 0

	local tbl1 = {
		light = {
			top = Color3.fromRGB(253, 254, 255),
			bottom = Color3.fromRGB(226, 239, 255),
			a = Color3.fromRGB(47, 134, 230),
			b = Color3.fromRGB(90, 169, 240),
			text = Color3.fromRGB(18, 48, 92),
			sub = Color3.fromRGB(74, 103, 144),
			dim = Color3.fromRGB(124, 146, 179),
			bubble = Color3.fromRGB(232, 241, 253),
			track = Color3.fromRGB(205, 219, 239),
			snow = Color3.fromRGB(150, 196, 245),
			pill = Color3.fromRGB(255, 255, 255)
		},
		dark = {
			top = Color3.fromRGB(24, 32, 57),
			bottom = Color3.fromRGB(14, 18, 33),
			a = Color3.fromRGB(122, 200, 255),
			b = Color3.fromRGB(255, 170, 208),
			text = Color3.fromRGB(240, 246, 255),
			sub = Color3.fromRGB(163, 180, 212),
			dim = Color3.fromRGB(106, 122, 158),
			bubble = Color3.fromRGB(35, 46, 78),
			track = Color3.fromRGB(52, 63, 94),
			snow = Color3.fromRGB(236, 246, 255),
			pill = Color3.fromRGB(14, 18, 33)
		},
		pink = {
			top = Color3.fromRGB(255, 244, 250),
			bottom = Color3.fromRGB(240, 228, 255),
			a = Color3.fromRGB(255, 120, 178),
			b = Color3.fromRGB(178, 140, 255),
			text = Color3.fromRGB(92, 34, 70),
			sub = Color3.fromRGB(150, 92, 128),
			dim = Color3.fromRGB(176, 130, 160),
			bubble = Color3.fromRGB(255, 232, 244),
			track = Color3.fromRGB(240, 210, 228),
			snow = Color3.fromRGB(255, 186, 218),
			pill = Color3.fromRGB(255, 255, 255)
		}
	}

	local function func5(arg1, arg2)
		for i = 1, 9 do
			local tbl = {
				Text = i % 3 == 0 and "❄" or "•",
				Font = Enum.Font.GothamBold,
				TextSize = i % 3 == 0 and 12 or 7,
				TextColor3 = arg2.snow,
				TextTransparency = 0.25,
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(12, 12),
				ZIndex = 1,
				Parent = arg1
			}

			local textLabel = Instance.new("TextLabel")

			for k, v1 in pairs(tbl or {}) do
				textLabel[k] = v1
			end

			for _, v2 in ipairs({}) do
				v2.Parent = textLabel
			end

			task.spawn(function()
				task.wait(i * 0.35)
				while arg1.Parent do
					local v1 = math.random(4, 96) / 100
					textLabel.Position = UDim2.new(v1, 0, 0, -14)
					local v2 = math.random(28, 50) / 10
					TweenService:Create(
						textLabel,
						TweenInfo.new(v2, Enum.EasingStyle.Linear),
						{Position = UDim2.new(v1 + math.random(-8, 8) / 100, 0, 1, 2)}
					)
						:Play()
					task.wait(v2)
				end
			end)
		end
	end

	function tbl.card(arg1)
		local v1 = func3()
		num = num + 1
		local v2 = tbl1[arg1.Theme or "light"] or tbl1.light
		local v3 = func1(
			"Frame",
			{
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				Size = UDim2.fromOffset(400, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = -num,
				ClipsDescendants = true,
				Parent = v1
			},
			{
				func1("UICorner", {CornerRadius = UDim.new(0, 18)}),
				func1(
					"UIStroke",
					{Thickness = 2},
					{(func1("UIGradient", {Rotation = 20, Color = ColorSequence.new(v2.a, v2.b)}))}
				),
				func1("UIGradient", {Rotation = 90, Color = ColorSequence.new(v2.top, v2.bottom)}),
				(func1(
					"UIPadding",
					{
						PaddingLeft = UDim.new(0, 14),
						PaddingRight = UDim.new(0, 14),
						PaddingTop = UDim.new(0, 12),
						PaddingBottom = UDim.new(0, 12)
					}
				))
			}
		)
		func5(v3, v2)
		local v4 = func1(
			"Frame",
			{
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				ZIndex = 2,
				Parent = v3
			},
			{
				(func1(
					"UIListLayout",
					{Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}
				))
			}
		)
		local tbl = {Text = arg1.Tag or "❄  global announcement  ❄"}
		tbl.Font = Enum.Font.FredokaOne
		tbl.TextSize = 13
		tbl.TextColor3 = v2.a
		tbl.ZIndex = 2
		tbl.BackgroundTransparency = 1
		tbl.TextXAlignment = Enum.TextXAlignment.Left
		tbl.Size = UDim2.new(1, -24, 0, 16)
		tbl.LayoutOrder = 1
		tbl.Parent = v4
		func1("TextLabel", tbl)
		local v5 = func1(
			"TextButton",
			{
				Text = "×",
				Font = Enum.Font.FredokaOne,
				TextSize = 20,
				TextColor3 = v2.dim,
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, 6, 0, -6),
				Size = UDim2.fromOffset(26, 26),
				ZIndex = 5,
				Parent = v3
			}
		)
		local v6 = func1(
			"Frame",
			{
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 48),
				LayoutOrder = 2,
				ZIndex = 2,
				Parent = v4
			}
		)
		local v7 = func1(
			"Frame",
			{
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				Size = UDim2.fromOffset(48, 48),
				ZIndex = 2,
				Parent = v6
			},
			{
				func1("UICorner", {CornerRadius = UDim.new(1, 0)}),
				(func1("UIGradient", {Rotation = 45, Color = ColorSequence.new(v2.a, v2.b)}))
			}
		)
		func1(
			"ImageLabel",
			{
				Image = arg1.Avatar or func4(arg1.By),
				BackgroundColor3 = v2.bubble,
				AnchorPoint = Vector2.new(0.5, 0.5),
				ZIndex = 3,
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(42, 42),
				Parent = v7
			},
			{(func1("UICorner", {CornerRadius = UDim.new(1, 0)}))}
		)
		local v8 = func1(
			"Frame",
			{
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(58, 4),
				Size = UDim2.new(1, -58, 0, 20),
				ZIndex = 2,
				Parent = v6
			},
			{
				(func1(
					"UIListLayout",
					{
						FillDirection = Enum.FillDirection.Horizontal,
						Padding = UDim.new(0, 6),
						VerticalAlignment = Enum.VerticalAlignment.Center
					}
				))
			}
		)
		local tbl2 = {Text = arg1.Name or "flusterchan"}
		tbl2.Font = Enum.Font.FredokaOne
		tbl2.TextSize = 17
		tbl2.TextColor3 = v2.text
		tbl2.BackgroundTransparency = 1
		tbl2.ZIndex = 2
		tbl2.AutomaticSize = Enum.AutomaticSize.X
		tbl2.Size = UDim2.fromOffset(0, 20)
		tbl2.LayoutOrder = 1
		tbl2.Parent = v8
		func1("TextLabel", tbl2)
		func1(
			"TextLabel",
			{
				Text = "❄ OWNER",
				Font = Enum.Font.FredokaOne,
				TextSize = 11,
				TextColor3 = v2.pill,
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				ZIndex = 2,
				AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.fromOffset(0, 17),
				LayoutOrder = 2,
				Parent = v8
			},
			{
				func1("UICorner", {CornerRadius = UDim.new(0, 9)}),
				func1("UIPadding", {PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7)}),
				(func1("UIGradient", {Rotation = 0, Color = ColorSequence.new(v2.a, v2.b)}))
			}
		)
		local tbl3 = {Text = arg1.Handle or "@flusterchan"}
		tbl3.Font = Enum.Font.Gotham
		tbl3.TextSize = 12
		tbl3.TextColor3 = v2.sub
		tbl3.BackgroundTransparency = 1
		tbl3.ZIndex = 2
		tbl3.TextXAlignment = Enum.TextXAlignment.Left
		tbl3.Position = UDim2.fromOffset(58, 27)
		tbl3.Size = UDim2.new(1, -58, 0, 16)
		tbl3.Parent = v6
		func1("TextLabel", tbl3)
		local v9 = func1(
			"Frame",
			{
				BackgroundColor3 = v2.bubble,
				BackgroundTransparency = 0.15,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = 3,
				ZIndex = 2,
				Parent = v4
			},
			{
				func1("UICorner", {CornerRadius = UDim.new(0, 12)}),
				func1("UIStroke", {Color = v2.a, Thickness = 1, Transparency = 0.75}),
				(func1(
					"UIPadding",
					{
						PaddingLeft = UDim.new(0, 10),
						PaddingRight = UDim.new(0, 10),
						PaddingTop = UDim.new(0, 8),
						PaddingBottom = UDim.new(0, 8)
					}
				))
			}
		)
		local tbl4 = {Text = arg1.Text or ""}
		tbl4.Font = Enum.Font.GothamMedium
		tbl4.TextSize = 14
		tbl4.TextColor3 = v2.text
		tbl4.BackgroundTransparency = 1
		tbl4.ZIndex = 2
		tbl4.TextWrapped = true
		tbl4.RichText = false
		tbl4.TextXAlignment = Enum.TextXAlignment.Left
		tbl4.TextYAlignment = Enum.TextYAlignment.Top
		tbl4.Size = UDim2.new(1, 0, 0, 0)
		tbl4.AutomaticSize = Enum.AutomaticSize.Y
		tbl4.Parent = v9
		func1("TextLabel", tbl4)
		local v10 = func1(
			"Frame",
			{
				BackgroundColor3 = v2.track,
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, 3),
				LayoutOrder = 4,
				ZIndex = 2,
				Parent = v4
			},
			{(func1("UICorner", {CornerRadius = UDim.new(0, 2)}))}
		)
		local v11 = func1(
			"Frame",
			{
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				BorderSizePixel = 0,
				Size = UDim2.fromScale(1, 1),
				ZIndex = 2,
				Parent = v10
			},
			{
				func1("UICorner", {CornerRadius = UDim.new(0, 2)}),
				(func1("UIGradient", {Color = ColorSequence.new(v2.a, v2.b)}))
			}
		)
		local v12 = arg1.Time or 14
		local flag = false

		local function func()
			if flag then
				return
			end

			flag = true
			local tweenInfo = TweenInfo.new(0.25)
			TweenService:Create(v3, tweenInfo, {BackgroundTransparency = 1}):Play()
			local v1 = table.pack(v3:GetDescendants())
			local v2, v4, v5 = ipairs(table.unpack(v1, 1, v1.n))
			v1[1] = v4
			v1[2] = v5

			for _, v6 in v2, v4, v5 do
				if v6:IsA("TextLabel") or v6:IsA("TextButton") then
					TweenService:Create(
						v6,
						tweenInfo,
						{TextTransparency = 1, BackgroundTransparency = 1}
					)
						:Play()
				elseif v6:IsA("ImageLabel") then
					TweenService:Create(
						v6,
						tweenInfo,
						{ImageTransparency = 1, BackgroundTransparency = 1}
					)
						:Play()
				elseif v6:IsA("Frame") then
					TweenService:Create(v6, tweenInfo, {BackgroundTransparency = 1}):Play()
				elseif v6:IsA("UIStroke") then
					TweenService:Create(v6, tweenInfo, {Transparency = 1}):Play()
				end
			end

			task.delay(
				0.3,
				function()
					v3:Destroy()
				end
			)
		end

		v5.MouseButton1Click:Connect(func)
		local v13 = func1("UIScale", {Scale = 0.85, Parent = v3})
		TweenService:Create(v13, TweenInfo.new(0.35, Enum.EasingStyle.Back), {Scale = 1}):Play()
		TweenService:Create(
			v11,
			TweenInfo.new(v12, Enum.EasingStyle.Linear),
			{Size = UDim2.fromScale(0, 1)}
		)
			:Play()
		task.delay(v12, func)
		return v3
	end

	local function func6(arg1, arg2)
		local v1 = arg1.by or {}
		if arg1.kind == "announce" then
			tbl.card(
				{
					Name = v1.display ~= "" and v1.display or v1.name or "flusterchan",
					Handle = v1.discord and "discord · @" .. tostring(v1.name)
						or "@" .. tostring(v1.name or "flusterchan"),
					Text = arg1.text,
					By = v1,
					Theme = arg1.theme,
					Time = tonumber(arg1.dur) or math.clamp(8 + #(arg1.text or "") / 12, 14, 30)
				}
			)
		elseif arg1.kind == "game" then
			tbl.card(
				{
					Tag = "❄  new game added  ❄",
					Name = "RukiRuki",
					Handle = "@flusterchan",
					Text = string.format(
						"%s v%s is out for %s ♡\nget it on rukiruki.pages.dev or the discord",
						tostring(arg1.name),
						tostring(arg1.v),
						arg1.game ~= "" and arg1.game or "every game"
					),
					By = {},
					Time = 16
				}
			)
		elseif arg1.kind == "update" then
			if
				not (arg2
					and (arg1.script == arg2.id
						or tostring(arg1.name):lower() == tostring(arg2.name):lower()))
			then
				return
			end

			local tbl1 = {}

			for i, v2 in ipairs(arg1.lines or {}) do
				if i <= 3 then
					table.insert(tbl1, "• " .. v2)
				end
			end

			tbl.card(
				{
					Tag = "❄  update pushed  ❄",
					Name = "RukiRuki",
					Handle = "@flusterchan",
					Text = string.format(
						"%s v%s is out, re-execute to get it ♡%s",
						tostring(arg1.name),
						tostring(arg1.v),
						#tbl1 > 0 and "\n" .. table.concat(tbl1, "\n") or ""
					),
					By = {},
					Time = 20
				}
			)
		end
	end

	function tbl.poll(arg1)
		local v5
		local num = 0

		while tbl.alive do
			local v1 =
				"https://rukiruki.apps.bot-hosting.cloud/api/announce"
					.. "?s=" .. tostring(arg1 and arg1.id or "")

			if num > 0 then
				local v2 = string.format("%d", num)
				v1 = v1 .. "&wait=1&after=" .. v2
			end

			local ok, result = pcall(function()
				return game:HttpGet(v1)
			end)
			local v3 = ok and func2(HttpService.JSONDecode, HttpService, result)

			if type(v3) == "table" and type(v3.list) == "table" then
				local v4 = v5 or (tonumber(v3.now) or 0) - 60
				v5 = v4
				num = math.max(num, 1)

				for _, v6 in ipairs(v3.list) do
					local v7 = tonumber(v6.id) or 0

					if v7 > num then
						num = v7
					end

					local v8 = tostring(v6.id) .. ":" .. tostring(v6.t)

					if not __RukiNetSeen[v8] then
						__RukiNetSeen[v8] = true
						if (tonumber(v6.t) or 0) >= v4 then
							task.spawn(func6, v6, arg1)
						end
					end
				end
			else
				task.wait(5)
			end
		end
	end

	function tbl.isOwner()
		return LocalPlayer.Name == "flusterchan"
	end

	function tbl.ownerInfo()
		v3 =
			v3
				or func2(function()
					return Players:GetUserIdFromNameAsync("flusterchan")
				end)
				or 0
		local str = "flusterchan"
		pcall(function()
			local UserInfosByUserIdsAsync = game:GetService("UserService")
				:GetUserInfosByUserIdsAsync({v3})
			str =
				UserInfosByUserIdsAsync
					and UserInfosByUserIdsAsync[1]
					and UserInfosByUserIdsAsync[1].DisplayName
					or "flusterchan"
		end)
		return {name = "flusterchan", display = str, id = v3}
	end

	function tbl.send(arg1)
		local v1 = tostring(arg1 or ""):gsub("^%s+", ""):gsub("%s+$", "")

		if v1 == "" then
			return false, "type something first"
		end

		local v2 = func2(readfile, "RukiRuki/owner.key")

		if not v2 then
			return false, "this pc cant send, use /owner announce in discord"
		end

		local v3 = func(
			{
				Url = "https://rukiruki.apps.bot-hosting.cloud/api/announce",
				Method = "POST",
				Headers = {
					["Content-Type"] = "application/json",
					Authorization = "Bearer " .. v2:gsub("%s", "")
				},
				Body = HttpService:JSONEncode({text = v1, by = tbl.ownerInfo()})
			}
		)

		if not v3 then
			return false, "ur executor cant send requests"
		end

		if v3.StatusCode == 200 then
			return true, "sent to everyone ♡"
		end

		return false, "the bot said " .. tostring(v3.StatusCode)
	end

	function tbl.ownerPanel()
		if not tbl.isOwner() then
			return
		end

		func3()
		local v2 = func1(
			"TextButton",
			{
				Text = "📢  announce",
				Font = Enum.Font.GothamBold,
				TextSize = 13,
				TextColor3 = color1,
				BackgroundColor3 = color,
				AutoButtonColor = true,
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.new(0, 14, 1, -14),
				Size = UDim2.fromOffset(118, 32),
				Parent = v1
			},
			{(func1("UICorner", {CornerRadius = UDim.new(0, 16)}))}
		)
		local v3 = func1(
			"Frame",
			{
				BackgroundColor3 = color1,
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.new(0, 14, 1, -54),
				Size = UDim2.fromOffset(330, 190),
				Visible = false,
				Parent = v1
			},
			{
				func1("UICorner", {CornerRadius = UDim.new(0, 14)}),
				(func1("UIStroke", {Color = color, Thickness = 1.6}))
			}
		)
		func1(
			"TextLabel",
			{
				Text = "global announcement  ·  OWNER",
				Font = Enum.Font.GothamBold,
				TextSize = 13,
				TextColor3 = color,
				BackgroundTransparency = 1,
				TextXAlignment = Enum.TextXAlignment.Left,
				Position = UDim2.fromOffset(12, 8),
				Size = UDim2.new(1, -24, 0, 18),
				Parent = v3
			}
		)
		local v4 = func1(
			"TextBox",
			{
				Text = "",
				PlaceholderText = "type ur announcement… everyone w a ruki script open sees it",
				MultiLine = true,
				ClearTextOnFocus = false,
				TextWrapped = true,
				Font = Enum.Font.Gotham,
				TextSize = 14,
				TextColor3 = color3,
				PlaceholderColor3 = color4,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Top,
				BackgroundColor3 = color2,
				Position = UDim2.fromOffset(12, 32),
				Size = UDim2.new(1, -24, 0, 104),
				Parent = v3
			},
			{
				func1("UICorner", {CornerRadius = UDim.new(0, 10)}),
				(func1(
					"UIPadding",
					{
						PaddingLeft = UDim.new(0, 8),
						PaddingRight = UDim.new(0, 8),
						PaddingTop = UDim.new(0, 6)
					}
				))
			}
		)
		local v5 = func1(
			"TextLabel",
			{
				Text = "0 / 500",
				Font = Enum.Font.Gotham,
				TextSize = 12,
				TextColor3 = color4,
				BackgroundTransparency = 1,
				TextXAlignment = Enum.TextXAlignment.Left,
				Position = UDim2.fromOffset(12, 146),
				Size = UDim2.new(1, -140, 0, 32),
				Parent = v3
			}
		)
		local v6 = func1(
			"TextButton",
			{
				Text = "send to everyone",
				Font = Enum.Font.GothamBold,
				TextSize = 13,
				TextColor3 = color1,
				BackgroundColor3 = color,
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -12, 0, 146),
				Size = UDim2.fromOffset(126, 32),
				Parent = v3
			},
			{(func1("UICorner", {CornerRadius = UDim.new(0, 10)}))}
		)
		v4:GetPropertyChangedSignal("Text")
			:Connect(function()
				if #v4.Text > 500 then
					v4.Text = v4.Text:sub(1, 500)
				end
				v5.Text = #v4.Text .. " / 500"
			end)
		v2.MouseButton1Click:Connect(function()
			v3.Visible = not v3.Visible
		end)
		local flag = false
		v6.MouseButton1Click:Connect(function()
			if flag then
				return
			end

			flag = true
			v5.Text = "sending…"
			local v1, v2 = tbl.send(v4.Text)
			v5.Text = v2

			if v1 then
				v4.Text = ""
				task.delay(
					1.5,
					function()
						v3.Visible = false
					end
				)
			end

			task.wait(2)
			flag = false
		end)
	end

	function tbl.checkUpdate(arg1)
		if not (isfile and writefile) then
			return
		end

		pcall(function()
			if makefolder and not isfolder("RukiRuki") then
				makefolder("RukiRuki")
			end
		end)
		local v1 = "RukiRuki/seen_" .. arg1.id .. ".txt"
		local v2 = func2(readfile, v1)

		if v2 ~= arg1.version then
			pcall(writefile, v1, arg1.version)
			task.delay(
				1.5,
				function()
					if arg1.openLogs then
						pcall(arg1.openLogs)
					end
					tbl.card(
						{
							Tag = "❄  updated  ❄",
							Name = arg1.name .. " v" .. arg1.version,
							Handle = "the update log is open in the Info tab",
							Text = v2 and "u were on v" .. v2 .. ", heres whats new ♡"
								or "welcome ♡ the update log is open in the Info tab",
							Avatar = func4({}),
							Time = 12
						}
					)
				end
			)
		end
	end

	function tbl.start(me)
		tbl.me = me
		env.__RukiNet = tbl
		task.spawn(tbl.checkUpdate, me)
		task.spawn(tbl.ownerPanel)
		task.spawn(tbl.poll, me)
	end

	function tbl.stop()
		tbl.alive = false
		if v1 then
			pcall(function()
				v1:Destroy()
			end)
		end
	end

	return tbl
end)()
local v2 = (env.__RukiAFRun or 0) + 1
env.__RukiAFRun = v2

if type(env.__RukiAFStop) == "function" then
	pcall(env.__RukiAFStop)
end

if not game:IsLoaded() then
	game.Loaded:Wait()
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
	task.wait()
	LocalPlayer = Players.LocalPlayer
end

local function func()
	local tbl = {Version = "1.2"}
	local env = getgenv and getgenv() or _G
	local v1 =
		cloneref
			or function(arg1)
				return arg1
			end
	local v2 = v1(game:GetService("Players"))
	local v3 = v1(game:GetService("HttpService"))
	local v4 = table.pack(game:GetService("UserInputService"))
	local v5 = v1(table.unpack(v4, 1, v4.n))
	v4[1] = v1
	local v6 = v1(game:GetService("TweenService"))
	local v7 = v1(game:GetService("RunService"))
	local v8 = v1(game:GetService("CoreGui"))
	local v9 = v1(game:GetService("SoundService"))
	local v10 = v1(game:GetService("ContentProvider"))
	local LocalPlayer = v2.LocalPlayer
	local v11 = v5.TouchEnabled and not v5.KeyboardEnabled
	pcall(function()
		v11 = v5.PreferredInput == Enum.PreferredInput.Touch
	end)

	if getgenv and getgenv().__RukiPhone then
		v11 = true
	end

	local v12 = setclipboard or toclipboard or set_clipboard or Clipboard and Clipboard.set
	local v13 =
		request
			or http_request
			or syn and syn.request
			or http and http.request
			or fluxus and fluxus.request
	local v14 = getcustomasset or getsynasset
	local __RukiHttp = env.__RukiHttp

	if type(__RukiHttp) ~= "table" then
		__RukiHttp = {frames = 0, blocking = false, dt = 0.016666666666666666}
		env.__RukiHttp = __RukiHttp
		__RukiHttp.conn = v7.Heartbeat:Connect(function(deltaTime)
			local __RukiHttpRef = __RukiHttp
			__RukiHttpRef.frames = __RukiHttpRef.frames + 1
			__RukiHttpRef.dt = __RukiHttpRef.dt + (math.min(deltaTime, 2) - __RukiHttpRef.dt) * 0.1
		end)
	end

	local function func(arg1)
		local frames = __RukiHttp.frames
		local v1 = os.clock()
		local ok, result = pcall(v13, arg1)

		if
			__RukiHttp.frames == frames
				and os.clock() - v1 > math.max(0.15, (__RukiHttp.dt or 0) * 4)
		then
			__RukiHttp.blocking = true
		end

		return ok, result
	end

	tbl.IsMobile = v11
	local tbl1 = {can = type(writefile) == "function" and type(readfile) == "function"}

	function tbl1.exists(arg1)
		if type(isfile) == "function" then
			local ok, result = pcall(isfile, arg1)
			return ok and result == true
		end

		local ok1, result1 = pcall(readfile, arg1)
		return ok1 and result1 ~= nil
	end

	function tbl1.read(arg1)
		if not tbl1.can or not tbl1.exists(arg1) then
			return nil
		end

		local ok, result = pcall(readfile, arg1)
		return ok and result or nil
	end

	function tbl1.write(arg1, arg2)
		if not tbl1.can then
			return false
		end
		return (pcall(writefile, arg1, arg2))
	end

	function tbl1.folder(arg1)
		if type(makefolder) ~= "function" then
			return
		end
		pcall(function()
			if type(isfolder) == "function" and isfolder(arg1) then
				return
			end
			makefolder(arg1)
		end)
	end

	function tbl1.delete(arg1)
		if type(delfile) == "function" then
			pcall(delfile, arg1)
		end
	end

	function tbl1.list(arg1)
		if type(listfiles) ~= "function" then
			return {}
		end

		local ok, result = pcall(listfiles, arg1)
		return ok and type(result) == "table" and result or {}
	end

	local font = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.SemiBold)
	local font1 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Bold)
	local font2 = Font.new("rbxasset://fonts/families/FredokaOne.json")
	tbl.Fonts = {Normal = font, Bold = font1, Title = font2}

	tbl.Themes = {
		light = {
			bg = Color3.fromRGB(243, 248, 255),
			side = Color3.fromRGB(230, 241, 255),
			card = Color3.fromRGB(253, 254, 255),
			cardHover = Color3.fromRGB(240, 246, 255),
			elem = Color3.fromRGB(232, 241, 253),
			elemHover = Color3.fromRGB(219, 233, 251),
			popup = Color3.fromRGB(250, 252, 255),
			text = Color3.fromRGB(18, 48, 92),
			sub = Color3.fromRGB(74, 103, 144),
			dim = Color3.fromRGB(124, 146, 179),
			accent = Color3.fromRGB(47, 134, 230),
			accentDim = Color3.fromRGB(198, 223, 252),
			pink = Color3.fromRGB(90, 169, 240),
			off = Color3.fromRGB(205, 219, 239),
			danger = Color3.fromRGB(224, 70, 106),
			good = Color3.fromRGB(19, 160, 106),
			line = Color3.fromRGB(42, 118, 218),
			snow = Color3.fromRGB(150, 196, 245)
		},
		dark = {
			bg = Color3.fromRGB(14, 18, 33),
			side = Color3.fromRGB(18, 24, 44),
			card = Color3.fromRGB(24, 32, 57),
			cardHover = Color3.fromRGB(31, 41, 70),
			elem = Color3.fromRGB(35, 46, 78),
			elemHover = Color3.fromRGB(43, 56, 94),
			popup = Color3.fromRGB(20, 27, 49),
			text = Color3.fromRGB(240, 246, 255),
			sub = Color3.fromRGB(163, 180, 212),
			dim = Color3.fromRGB(106, 122, 158),
			accent = Color3.fromRGB(122, 200, 255),
			accentDim = Color3.fromRGB(56, 116, 190),
			pink = Color3.fromRGB(255, 170, 208),
			off = Color3.fromRGB(52, 63, 94),
			danger = Color3.fromRGB(255, 104, 130),
			good = Color3.fromRGB(120, 232, 190),
			line = Color3.fromRGB(254, 254, 255),
			snow = Color3.fromRGB(236, 246, 255)
		}
	}

	tbl.Theme = tbl.Themes.light

	local tbl2 = {
		icon = "rbxassetid://123154134756933",
		button = "rbxassetid://6345558092",
		spirit = "rbxassetid://35275285",
		splash = {
			"rbxassetid://2245266355",
			"rbxassetid://82713019131305",
			"rbxassetid://123154134756933",
			"rbxassetid://72298895869478"
		},
		bg = {
			"rbxassetid://2245266355",
			"rbxassetid://82713019131305",
			"rbxassetid://72298895869478"
		},
		info = {"rbxassetid://6345558092"},
		bgFps = 0,
		splashFps = 0,
		infoFps = 0,
		sound = "rbxassetid://94216172424191",
		sfx = {
			open = "rbxassetid://9116395089",
			close = "rbxassetid://9116394545",
			cmdOpen = "rbxassetid://6874964659",
			cmdClose = "rbxassetid://9116394876",
			click = "rbxasset://sounds/electronicpingshort.wav",
			toggle = "rbxasset://sounds/electronicpingshort.wav",
			notify = "rbxasset://sounds/electronicpingshort.wav"
		},
		hq = false
	}

	tbl.Assets = tbl2
	local tbl3 = {}

	local function func1()
		for i = #tbl3, 1, -1 do
			local ok, result = pcall(tbl3[i])
			if not ok or result == false then
				table.remove(tbl3, i)
			end
		end
	end

	local function func2()
		if not (v14 and tbl1.can) then
			return
		end

		tbl1.folder("RukiUI")
		tbl1.folder("RukiUI/assets")

		local function func2(arg1, arg2)
			local function func2(arg1)
				local v1 = "RukiUI/assets/" .. arg1:gsub("[/\\]", "_")

				if arg2 or not tbl1.exists(v1) then
					if not v13 then
						return nil
					end
					if __RukiHttp.blocking then
						if not tbl1.exists(v1) then
							return nil
						end
					else
						local v2, v3 = func(
							{
								Url = "https://raw.githubusercontent.com/nilaura/RukiRuki/main/"
									.. arg1,
								Method = "GET"
							}
						)

						if not v2 or type(v3) ~= "table" or v3.StatusCode ~= 200 then
							return nil
						end

						tbl1.write(v1, v3.Body)
					end
				end

				local ok, result = pcall(v14, v1)
				return ok and type(result) == "string" and result ~= "" and result or nil
			end

			local function func3(arg1)
				if type(arg1) ~= "table" or type(arg1.count) ~= "number" then
					return nil
				end

				local tbl = {}
				local count = arg1.count

				for i = 1, tonumber(arg1.count) do
					task.spawn(function()
						tbl[i] = func2(("%s%02d%s"):format(arg1.dir, i, arg1.ext or ".jpg"))
						count = count - 1
					end)
				end

				local v1 = os.clock()

				while count > 0 and os.clock() - v1 < 90 do
					task.wait(0.05)
				end

				for i1 = 1, tonumber(arg1.count) do
					if not tbl[i1] then
						return nil
					end
				end

				return tbl, arg1.fps
			end

			for _, v1 in ipairs({"icon", "button", "spirit"}) do
				local v2 = type(arg1[v1]) == "string" and func2(arg1[v1])
				if v2 then
					tbl2[v1] = v2
				end
			end

			for k, v3 in pairs(type(arg1.sfx) == "table" and arg1.sfx or {}) do
				local v4 = func2(v3)
				if v4 then
					tbl2.sfx[k] = v4
				end
			end

			if type(arg1.sound) == "string" then
				tbl2.sound = func2(arg1.sound) or tbl2.sound
			end

			func1()
			local num = 0

			for _, v5 in ipairs({"bg", "splash", "info"}) do
				if type(arg1[v5]) == "table" then
					num = num + 1
					task.spawn(function()
						local v1, v2 = func3(arg1[v5])

						if v1 then
							local v3 = v5 .. "Fps"
							tbl2[v5] = v1
							tbl2[v3] = v2
						end

						num = num - 1
					end)
				end
			end

			local v6 = os.clock()

			while num > 0 and os.clock() - v6 < 120 do
				task.wait(0.05)
			end

			tbl2.hq = true
			tbl1.write("RukiUI/assets/version.txt", tostring(arg1.version))
			func1()
		end

		local ok, result = pcall(v3.JSONDecode, v3, tbl1.read("RukiUI/assets/manifest.json") or "")
		local v1 = ok and type(result) == "table"

		if v1 then
			v1 = tbl1.read("RukiUI/assets/version.txt") == tostring(result.version)
			if v1 then
				func2(result, false)
			end
		end

		if not v13 then
			return
		end

		local v2, v4 = func(
			{
				Url = "https://raw.githubusercontent.com/nilaura/RukiRuki/main/manifest.json",
				Method = "GET"
			}
		)

		if not v2 or type(v4) ~= "table" or v4.StatusCode ~= 200 then
			return
		end

		local ok1, result1 = pcall(v3.JSONDecode, v3, v4.Body)

		if ok1 then
			if type(result1) == "table" then
				if v1 and tostring(result1.version) == tostring(result.version) then
					return
				end

				tbl1.write("RukiUI/assets/manifest.json", v4.Body)
				tbl1.write("RukiUI/assets/version.txt", "")
				func2(result1, true)
				return
			end
		end
	end

	local flag = false

	function tbl.LoadArt()
		if flag then
			return
		end

		flag = true
		task.spawn(pcall, func2)
	end

	local function func3(className, arg2, arg3)
		local instance = Instance.new(className)

		if instance:IsA("GuiBase2d") then
			instance.AutoLocalize = false
		end

		local v2

		for k, v1 in pairs(arg2 or {}) do
			if k == "Parent" then
				v2 = v1
			else
				instance[k] = v1
			end
		end

		for _, v3 in ipairs(arg3 or {}) do
			v3.Parent = instance
		end

		if v2 then
			instance.Parent = v2
		end

		return instance
	end

	local function func4(arg1)
		return (func3("UICorner", {CornerRadius = UDim.new(0, math.floor(arg1 * 1.5 + 0.5))}))
	end

	local color3 = Color3.new(1, 1, 1)

	local function func5(arg1, arg2)
		return
			(func3(
				"UIStroke",
				{
					Color = arg2 or color3,
					Transparency = arg1 or 0.9,
					Thickness = 1,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				}
			))
	end

	local function func6(arg1, arg2, arg3, arg4)
		return
			(func3(
				"UIPadding",
				{
					PaddingLeft = UDim.new(0, arg1 or 0),
					PaddingRight = UDim.new(0, arg2 or 0),
					PaddingTop = UDim.new(0, arg3 or 0),
					PaddingBottom = UDim.new(0, arg4 or 0)
				}
			))
	end

	local function func7(arg1, arg2)
		return
			(func3(
				"UIListLayout",
				{
					Padding = UDim.new(0, arg1 or 0),
					SortOrder = Enum.SortOrder.LayoutOrder,
					HorizontalAlignment = arg2 or Enum.HorizontalAlignment.Left
				}
			))
	end

	local function func8(arg1, arg2)
		local tbl = {Padding = UDim.new(0, arg1 or 0)}
		tbl.SortOrder = Enum.SortOrder.LayoutOrder
		tbl.FillDirection = Enum.FillDirection.Horizontal
		tbl.VerticalAlignment = arg2 or Enum.VerticalAlignment.Center
		return (func3("UIListLayout", tbl))
	end

	local function func9(arg1, arg2, arg3, arg4, arg5)
		local v1 = v6:Create(
			arg1,
			TweenInfo.new(arg2, arg4 or Enum.EasingStyle.Quint, arg5 or Enum.EasingDirection.Out),
			arg3
		)
		v1:Play()
		return v1
	end

	local function func10(arg1)
		if type(arg1) ~= "table" then
			return arg1
		end

		local tbl = {}

		for k, v1 in pairs(arg1) do
			tbl[k] = func10(v1)
		end

		return tbl
	end

	local function func11(arg1, arg2)
		if type(arg1) ~= "table" or type(arg2) ~= "table" then
			return arg1 == arg2
		end

		for k, v1 in pairs(arg1) do
			if not func11(v1, arg2[k]) then
				return false
			end
		end

		for k1 in pairs(arg2) do
			if arg1[k1] == nil then
				return false
			end
		end

		return true
	end

	local function func12(arg1)
		return (tostring(arg1):gsub("^%s+", ""):gsub("%s+$", ""))
	end

	local function Escape(arg1)
		return
			(tostring(arg1):gsub("&", "&amp;")
				:gsub("<", "&lt;")
				:gsub(">", "&gt;")
				:gsub('"', "&quot;")
				:gsub("'", "&apos;"))
	end

	local function func13(arg1, ...)
		local ok, result = pcall(arg1, ...)
		if not ok then
			warn("[RukiUI] callback error: " .. tostring(result))
		end
	end

	local function func14(arg1)
		if arg1 == nil then
			return nil
		end
		return type(arg1) == "table" and arg1 or {arg1}
	end

	local function func15(arg1)
		if arg1 == false then
			return {}, 0
		end

		if type(arg1) == "string" and type(tbl2[arg1]) == "table" then
			return tbl2[arg1], tbl2[arg1 .. "Fps"]
		end

		if type(arg1) == "string" then
			if type(tbl2[arg1]) == "string" then
				return {tbl2[arg1]}, 0
			end
		end

		return func14(arg1) or {}, nil
	end

	local function func16(arg1)
		if type(arg1) == "string" and type(tbl2[arg1]) == "string" then
			return tbl2[arg1]
		end

		if type(arg1) == "string" then
			if type(tbl2[arg1]) == "table" then
				return tbl2[arg1][1]
			end
		end

		return arg1
	end

	local function func17(arg1)
		local v1 = arg1

		if v11 then
			return "the button"
		end

		if arg1 == nil or arg1 == "None" then
			v1 = "RightAlt"
		end

		if v1 == "Semicolon" then
			return ";"
		end

		return (v1:gsub("(%l)(%u)", "%1 %2"):lower())
	end

	tbl.Escape = Escape

	function tbl.Window(arg1)
		local v1 = arg1 or {}
		local str = tostring(v1.Title or "RukiUI")
		local v4 = func12(tostring(v1.Folder or str):gsub('[\\/:%*%?"<>|%c]', ""))

		if v4 == "" then
			v4 = "RukiUI"
		end

		if v1.LoadArt ~= false then
			tbl.LoadArt()
		end

		env.__RukiUI = env.__RukiUI or {}
		local v14 = env.__RukiUI[v4]

		if type(v14) == "table" and type(v14.Destroy) == "function" then
			pcall(v14.Destroy, v14)
		end

		local tbl4 = {}

		for k, v15 in pairs(tbl.Theme) do
			tbl4[k] = v15
		end

		for k1, v16 in pairs(v1.Theme or {}) do
			tbl4[k1] = v16
		end

		local v17 = v1.Icon or "icon"
		local tbl5 = {Folder = v4, Theme = tbl4}
		local tbl6 = {}
		local tbl7 = {}
		local tbl8 = {}
		local tbl9 = {}
		tbl5.Flags = tbl6
		local flag = true
		local tbl10 = {}

		local function func1(arg1, arg2)
			tbl8[arg1] = tbl8[arg1] or {}
			table.insert(tbl8[arg1], arg2)
		end

		local function func2(arg1)
			for _, v1 in ipairs(tbl8[arg1] or {}) do
				task.spawn(func13, v1, tbl6[arg1])
			end
		end

		local tbl11 = {}
		tbl11.current = nil
		tbl5.Config = tbl11
		local v18 = v4 .. "/configs"
		local v19 = v4 .. "/configs.json"
		local v20 = v4 .. "/autoload.txt"
		local flag1 = false

		local function func14(arg1, arg2)
			if tbl6[arg1] == arg2 and type(arg2) ~= "table" then
				return
			end

			tbl6[arg1] = arg2
			func2(arg1)

			if arg1:sub(1, 2) ~= "__" and tbl6._autoSave and tbl11.current and not flag1 then
				flag1 = true
				task.delay(
					0.6,
					function()
						if not flag1 or not flag then
							return
						end

						flag1 = false

						if tbl6._autoSave and tbl11.current then
							tbl11.save(tbl11.current, true)
						end
					end
				)
			end
		end

		local num = 0

		local function func18(arg1, arg2)
			local v1 = arg1

			if arg1 == nil then
				num = num + 1
				v1 = "__" .. num
			end

			if tbl7[v1] == nil then
				tbl7[v1] = func10(arg2)
				local v2 = tbl9[v1]

				if v2 ~= nil and type(v2) == type(arg2) then
					tbl6[v1] = func10(v2)
				else
					tbl6[v1] = func10(arg2)
				end
			end

			return v1
		end

		function tbl5:Set(arg2, arg3)
			func14(arg2, arg3)
		end

		function tbl5.Get(_, arg2)
			return tbl6[arg2]
		end

		function tbl5:OnChanged(arg2, arg3)
			tbl8[arg2] = tbl8[arg2] or {}
			table.insert(tbl8[arg2], arg3)
		end

		function tbl11.sanitize(arg1)
			local v1 = func12(tostring(arg1 or ""):gsub('[\\/:%*%?"<>|%c]', ""))
			local v2 = v1
			local v3 = utf8.offset(v1, 41)

			if v3 then
				v2 = v1:sub(1, v3 - 1)
			end

			return (func12(v2))
		end

		local function func19()
			local v1 = tbl1.read(v19)

			if not v1 then
				return {}
			end

			local ok, result = pcall(v3.JSONDecode, v3, v1)
			return ok and type(result) == "table" and result or {}
		end

		function tbl11.list()
			local tbl = {}
			local tbl2 = {}
			local v1 = table.pack(tbl1.list(v18))
			local v2, v3, v4 = ipairs(table.unpack(v1, 1, v1.n))
			v1[1] = v3
			v1[2] = v4
			v1[1] = v3
			v1[2] = v4
			local v5, v6 = v2(v3, v4)
			v1[3] = v5
			local v7 = v6
			v1[4] = v7
			local v8 = v5
			v1[2] = v8

			if v5 ~= nil then
				repeat
					local v9 = tostring(v7):match("([^/\\]+)%.json$")

					if v9 and v9 ~= "" and not tbl[v9] then
						tbl[v9] = true
						table.insert(tbl2, v9)
					end

					local v10, v11 = v2(v3, v8)
					v7 = v11
					v8 = v10
				until v8 == nil
			end

			for _, v12 in ipairs((func19())) do
				if tbl1.exists(v18 .. "/" .. v12 .. ".json") then
					if v12 and v12 ~= "" and not tbl[v12] then
						tbl[v12] = true
						table.insert(tbl2, v12)
					end
				end
			end

			table.sort(
				tbl2,
				function(a, b)
					return a:lower() < b:lower()
				end
			)
			return tbl2
		end

		function tbl11.read(arg1)
			local v1 = tbl1.read(v18 .. "/" .. arg1 .. ".json")

			if not v1 then
				return nil, 'Config "' .. arg1 .. "\" wasn't found."
			end

			local ok, result = pcall(v3.JSONDecode, v3, v1)

			if not ok or type(result) ~= "table" then
				return nil, 'Config "' .. arg1 .. '" is corrupted.'
			end

			return result
		end

		function tbl11.save(arg1, arg2)
			local v1 = tbl11.sanitize(arg1)

			if v1 == "" then
				return false, "Type a name for the config first."
			end

			if not tbl1.can then
				return false, "This executor can't save files (no writefile)."
			end

			local tbl = {}

			for k, v2 in pairs(tbl9) do
				tbl[k] = v2
			end

			for k1 in pairs(tbl7) do
				if k1:sub(1, 2) ~= "__" then
					tbl[k1] = tbl6[k1]
				end
			end

			tbl1.folder(v4)
			tbl1.folder(v18)

			if not tbl1.write(v18 .. "/" .. v1 .. ".json", v3:JSONEncode(tbl)) then
				return false, "Couldn't write the config file."
			end

			local v5 = tbl11.list()

			if not table.find(v5, v1) then
				table.insert(v5, v1)
			end

			tbl1.write(v19, v3:JSONEncode(v5))
			tbl11.current = v1

			if not arg2 then
				func2("__configs")
			end

			return true
		end

		function tbl11.load(current)
			local v1, v2 = tbl11.read(current)

			if not v1 then
				return false, v2
			end

			tbl9 = v1
			local tbl = {}

			for k, v3 in pairs(tbl7) do
				if k:sub(1, 2) ~= "__" then
					local v4 = v1[k]

					if v4 == nil or type(v4) ~= type(v3) then
						v4 = v3
					end

					if not func11(tbl6[k], v4) then
						table.insert(tbl, k)
					end

					tbl6[k] = func10(v4)
				end
			end

			tbl11.current = current

			for _, v5 in ipairs(tbl) do
				for _, v6 in ipairs(tbl8[v5] or {}) do
					task.spawn(func13, v6, tbl6[v5])
				end
			end

			func2("__configs")
			return true
		end

		function tbl11.delete(arg1)
			tbl1.delete(v18 .. "/" .. arg1 .. ".json")
			local tbl = {}
			local v1 = table.pack(tbl11.list())
			local v2, v4, v5 = ipairs(table.unpack(v1, 1, v1.n))
			v1[1] = v4
			v1[2] = v5

			for _, v6 in v2, v4, v5 do
				if v6 ~= arg1 then
					table.insert(tbl, v6)
				end
			end

			tbl1.write(v19, v3:JSONEncode(tbl))

			if tbl11.getAutoload() == arg1 then
				tbl11.setAutoload(nil)
			end

			if tbl11.current == arg1 then
				tbl11.current = nil
			end

			func2("__configs")
		end

		function tbl11.getAutoload()
			local v1 = tbl1.read(v20)
			local v2 = v1 and func12(v1)

			if v2 and v2 ~= "" then
				return v2
			end

			return nil
		end

		function tbl11.setAutoload(arg1)
			tbl1.folder(v4)
			tbl1.write(v20, arg1 or "")
			func2("__configs")
		end

		function tbl11.reset()
			local tbl = {}

			for k, v1 in pairs(tbl7) do
				if k:sub(1, 2) ~= "__" and not func11(tbl6[k], v1) then
					tbl6[k] = func10(v1)
					table.insert(tbl, k)
				end
			end

			for _, v2 in ipairs(tbl) do
				for _, v3 in ipairs(tbl8[v2] or {}) do
					task.spawn(func13, v3, tbl6[v2])
				end
			end

			if tbl6._autoSave and tbl11.current then
				tbl11.save(tbl11.current, true)
			end
		end

		local v23
		local v21 = tbl11.getAutoload()
		local v22 = v21 and tbl11.read(v21)

		if v22 then
			tbl9 = v22
			v23 = v21
			tbl11.current = v21
		end

		if
			tbl1.can
				and not tbl11.current
				and v1.AutoConfig ~= false
				and #tbl11.list() == 0
				and not tbl1.exists(v20)
		then
			tbl11.current = "default"
			task.delay(
				1,
				function()
					if flag and tbl11.current == "default" and tbl11.save("default", true) then
						tbl11.setAutoload("default")
					end
				end
			)
		end

		func18("_autoSave", true)
		func18("_menuKey", v1.Key or "RightAlt")
		func18("_cmdKey", type(v1.CommandBar) == "table" and v1.CommandBar.Key or "Semicolon")
		func18("_showOnLoad", not v1.Hidden)
		func18("_splash", v1.Splash ~= false)
		func18("_loadSound", true)
		func18("_compact", false)
		func18("_snow", v1.Snow ~= false)
		func18("_bgAnim", true)
		func18("_sounds", v1.Sounds ~= false)
		func18("_notifPos", "Bottom Right")
		func18("_notifSound", true)
		func18("_btn", v1.FloatingButton or "Auto")
		func18("_btnSize", 64)
		func18("_btnShape", v1.ButtonShape or "No background")
		func18("_btnLocked", false)
		func18("_btnX", -1)
		func18("_btnY", -1)
		func18("_light", true)

		local function func20(arg1)
			local tbl1 = {}

			for k, v2 in pairs((tbl.Themes or {})[arg1 and "light" or "dark"] or tbl.Theme) do
				tbl1[k] = v2
			end

			for k1, v3 in pairs(v1.Theme or {}) do
				tbl1[k1] = v3
			end

			return tbl1
		end

		for k2, v24 in pairs((func20(tbl6._light))) do
			tbl4[k2] = v24
		end

		color3 = tbl4.line or color3
		local v25 = func3(
			"ScreenGui",
			{
				Name = v3:GenerateGUID(false):gsub("-", ""):sub(1, 12),
				ResetOnSpawn = false,
				ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
				DisplayOrder = v1.DisplayOrder or 999
			}
		)

		if
			not pcall(function()
				v25.Parent = gethui and gethui() or v8
			end)
				or not v25.Parent
		then
			v25.Parent = LocalPlayer:WaitForChild("PlayerGui")
		end

		tbl5.Gui = v25
		local v26 = setmetatable({}, {__mode = "k"})

		local function func21(arg1)
			local v1 = func20(arg1)
			local tbl = {}

			for k, v2 in pairs(tbl4) do
				if typeof(v2) == "Color3" and typeof(v1[k]) == "Color3" then
					tbl[v2:ToHex()] = v1[k]
				end
			end

			for k1, v3 in pairs(v1) do
				tbl4[k1] = v3
			end

			color3 = tbl4.line or color3

			local function func(arg1)
				return tbl[arg1:ToHex()]
			end

			local v4 = table.pack(v25:GetDescendants())
			local v5, v6, v7 = ipairs(table.unpack(v4, 1, v4.n))
			v4[1] = v6
			v4[2] = v7

			for _, v8 in v5, v6, v7 do
				if v8:IsA("GuiObject") then
					local v9 = v8.BackgroundColor3:ToHex()
					local v10 = tbl[v9]

					if v10 then
						v8.BackgroundColor3 = v10
					end

					if v8:IsA("TextLabel") or v8:IsA("TextButton") or v8:IsA("TextBox") then
						local v11 = v8.TextColor3:ToHex()
						local v12 = tbl[v11]

						if v12 then
							v8.TextColor3 = v12
						end

						if v8:IsA("TextBox") then
							local v13 = v8.PlaceholderColor3:ToHex()
							local v14 = tbl[v13]

							if v14 then
								v8.PlaceholderColor3 = v14
							end
						end
					elseif v8:IsA("ImageLabel") or v8:IsA("ImageButton") then
						local v15 = v8.ImageColor3:ToHex()
						local v16 = tbl[v15]

						if v16 then
							v8.ImageColor3 = v16
						end
					end

					if v8:IsA("ScrollingFrame") then
						local v17 = v8.ScrollBarImageColor3:ToHex()
						local v18 = tbl[v17]

						if v18 then
							v8.ScrollBarImageColor3 = v18
						end
					end
				elseif v8:IsA("UIStroke") then
					local v19 = v8.Color:ToHex()
					local v20 = tbl[v19]

					if v20 then
						v8.Color = v20
					end
				elseif v8:IsA("UIGradient") then
					local tbl1 = {}
					local flag = false

					for i, keypoint in ipairs(v8.Color.Keypoints) do
						local v21 = keypoint.Value:ToHex()
						local v22 = tbl[v21]

						if v22 then
							flag = true
						end

						tbl1[i] = ColorSequenceKeypoint.new(keypoint.Time, v22 or keypoint.Value)
					end

					if flag then
						v8.Color = ColorSequence.new(tbl1)
					end
				end
			end

			for _, v23 in pairs(v26) do
				pcall(v23, func)
			end
		end

		tbl8._light = tbl8._light or {}
		table.insert(tbl8._light, func21)

		local function func22(arg1)
			return type(arg1) == "string" and #arg1 > 1 and arg1:match("^[%l%d%-]+$") ~= nil
		end

		local function func23(arg1)
			return
				func22(arg1)
					and Font.new(
						"rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json",
						Enum.FontWeight.Bold
					)
					or arg1 == "✊" and Font.new("rbxasset://fonts/families/Guru.json")
					or nil
		end

		local function func24(arg1)
			local v1 =
				func22(arg1)
					and "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
					or arg1 == "✊" and "rbxasset://fonts/families/Guru.json"
			return
				v1
					and ('<font family="%s" size="%d">%s</font>'):format(
						v1,
						v1 == "rbxasset://fonts/families/Guru.json" and 30 or 22,
						arg1
					)
					or arg1
		end

		local function func25(arg1)
			arg1.BackgroundTransparency = 1
			arg1.FontFace = arg1.FontFace or font
			arg1.TextColor3 = arg1.TextColor3 or tbl4.text
			arg1.TextSize = arg1.TextSize or 14
			arg1.TextXAlignment = arg1.TextXAlignment or Enum.TextXAlignment.Left
			return (func3("TextLabel", arg1))
		end

		local function func26(arg1, arg2)
			arg1.AutoButtonColor = false
			arg1.FontFace = arg1.FontFace or font1
			arg1.TextColor3 = arg1.TextColor3 or tbl4.text
			arg1.TextSize = arg1.TextSize or 14
			arg1.BackgroundColor3 = arg1.BackgroundColor3 or tbl4.elem
			local v1 = func3("TextButton", arg1, arg2)
			local BackgroundColor3 = arg1.BackgroundColor3

			v26[v1] = function(arg1)
				BackgroundColor3 = arg1(BackgroundColor3) or BackgroundColor3
			end

			local v2 = func3("UIScale", {Parent = v1})
			local connection = v1.MouseEnter:Connect(function()
				local v3, v4, v5 = BackgroundColor3:ToHSV()
				func9(
					v1,
					0.18,
					{
						BackgroundColor3 = Color3.fromHSV(
							v3,
							v4,
							v5 > 0.85 and v5 - 0.05 or math.min(1, v5 + 0.08)
						)
					}
				)
				func9(v2, 0.25, {Scale = 1.03}, Enum.EasingStyle.Back)
			end)
			table.insert(tbl10, connection)
			local connection1 = v1.MouseLeave:Connect(function()
				func9(v1, 0.18, {BackgroundColor3 = BackgroundColor3})
				func9(v2, 0.25, {Scale = 1}, Enum.EasingStyle.Back)
			end)
			table.insert(tbl10, connection1)
			local connection2 = v1.MouseButton1Down:Connect(function()
				func9(v2, 0.08, {Scale = 0.94})
			end)
			table.insert(tbl10, connection2)
			local connection3 = v1.MouseButton1Up:Connect(function()
				func9(v2, 0.35, {Scale = 1.03}, Enum.EasingStyle.Back)
			end)
			table.insert(tbl10, connection3)

			return
				v1,
				function(backgroundColor3)
					BackgroundColor3 = backgroundColor3
					v1.BackgroundColor3 = backgroundColor3
				end
		end

		function tbl5.Copy(_, arg2)
			local v1

			if v12 then
				v1 = pcall(v12, tostring(arg2))
			else
				v1 = false
			end

			return v1
		end

		local tbl12 = {}

		local function func27()
			local tbl = {}

			for k, v2 in pairs(tbl2.sfx) do
				tbl[k] = v2
			end

			for k1, v3 in pairs(v1.SoundIds or {}) do
				tbl[k1] = v3
			end

			tbl.load = (v1.SoundIds or {}).load or tbl2.sound
			local tbl1 = {}

			for k2, v4 in pairs(tbl) do
				tbl12[k2] = func3(
					"Sound",
					{
						SoundId = v4,
						Volume = k2:find("cmd") and 0.4 or (k2 == "load" and 0.6 or 0.55)
					}
				)
				table.insert(tbl1, tbl12[k2])
			end

			task.spawn(pcall, v10.PreloadAsync, v10, tbl1)
		end

		func27()

		local function func28(arg1)
			if not tbl12[arg1] then
				return
			end

			if arg1 ~= "load" and arg1 ~= "notify" and not tbl6._sounds then
				return
			end

			pcall(function()
				v9:PlayLocalSound(tbl12[arg1])
			end)
		end

		function tbl5.PlaySound(_, arg2)
			func28(arg2)
		end

		local tbl13 = {}
		local tbl14 = {t = -1, pos = Vector2.zero}

		local function func29(arg1, arg2, arg3)
			local tbl = {btn = arg1, last = 0}

			function tbl.fn(arg1)
				func28(arg3 or "click")
				arg2(arg1)
			end

			table.insert(tbl13, tbl)
			local connection = arg1.MouseButton1Click:Connect(function()
				if os.clock() - tbl.last < 0.4 then
					return
				end

				tbl.last = os.clock()
				tbl.fn(arg1)
			end)
			table.insert(tbl10, connection)
		end

		local connection = v5.InputBegan:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.MouseButton1
					or input.UserInputType == Enum.UserInputType.Touch
			then
				tbl14.t = os.clock()
				tbl14.pos = Vector2.new(input.Position.X, input.Position.Y)
			end
		end)
		table.insert(tbl10, connection)
		local connection1 = v5.TextBoxFocusReleased:Connect(function()
			task.delay(
				0.03,
				function()
					if os.clock() - tbl14.t > 0.25 then
						return
					end

					local X = tbl14.pos.X
					local Y = tbl14.pos.Y

					for _, v1 in ipairs(tbl13) do
						local btn = v1.btn
						if btn.Parent then
							local btnRef = btn
							local flag

							while true do
								if btnRef and btnRef ~= v25 then
									if btnRef:IsA("GuiObject") and not btnRef.Visible then
										flag = false
									else
										btnRef = btnRef.Parent
										continue
									end
								else
									flag = btnRef == v25
								end
								break
							end

							if flag then
								local AbsolutePosition = btn.AbsolutePosition
								local AbsoluteSize = btn.AbsoluteSize

								if
									X >= AbsolutePosition.X
										and X <= AbsolutePosition.X + AbsoluteSize.X
										and Y >= AbsolutePosition.Y
										and Y <= AbsolutePosition.Y + AbsoluteSize.Y
								then
									if os.clock() - v1.last < 0.4 then
										return
									end

									v1.last = os.clock()
									v1.fn(btn)
									return
								end
							end
						end
					end
				end
			)
		end)
		table.insert(tbl10, connection1)
		local v27 = v1.Snow ~= false
		local tbl15 = {}

		local function func30(arg1, arg2, arg3)
			if not v27 then
				return
			end

			local v1 = func3(
				"Frame",
				{
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					ClipsDescendants = true,
					ZIndex = arg3 or 30,
					Visible = tbl6._snow,
					Parent = arg1
				}
			)
			local tbl = {}

			for i = 1, tonumber(arg2) do
				local v2 = math.random(2, 5)

				local tbl1 = {
					f = func3(
						"Frame",
						{
							BackgroundColor3 = tbl4.snow or Color3.fromRGB(236, 246, 255),
							BorderSizePixel = 0,
							BackgroundTransparency = 0.15 + math.random() * 0.5,
							Size = UDim2.fromOffset(v2, v2),
							ZIndex = arg3 or 30,
							Parent = v1
						},
						{(func3("UICorner", {CornerRadius = UDim.new(1, 0)}))}
					)
				}

				tbl1.x = math.random()
				tbl1.y = math.random() * 300
				tbl1.v = 12 + math.random() * 26 + v2 * 5
				tbl1.ph = math.random() * 6.3
				tbl1.amp = 3 + math.random() * 9
				tbl1.fr = 0.5 + math.random() * 1.2
				tbl[i] = tbl1
			end

			table.insert(tbl15, {layer = v1, flakes = tbl})
		end

		local num1 = 0
		local connection2 = v7.RenderStepped:Connect(function(deltaTime)
			if not tbl6._snow then
				return
			end

			num1 = num1 + deltaTime

			if num1 < 0.03333333333333333 then
				return
			end

			local v1 = num1
			num1 = 0
			local v2 = os.clock()

			for i = #tbl15, 1, -1 do
				local v3 = tbl15[i]
				if v3.layer.Parent then
					local layer = v3.layer
					local flag

					while true do
						if layer and layer ~= v25 then
							if layer:IsA("GuiObject") and not layer.Visible then
								flag = false
							else
								layer = layer.Parent
								continue
							end
						else
							flag = layer == v25
						end
						break
					end

					if flag then
						local Y = v3.layer.AbsoluteSize.Y
						for _, flake in ipairs(v3.flakes) do
							flake.y = flake.y + flake.v * v1

							if flake.y > Y + 6 then
								local v4 = math.random()
								flake.y = -6
								flake.x = v4
							end

							flake.f.Position = UDim2.new(
								flake.x,
								math.sin(v2 * flake.fr + flake.ph) * flake.amp,
								0,
								flake.y
							)
						end
					end
				else
					table.remove(tbl15, i)
				end
			end
		end)
		table.insert(tbl10, connection2)

		local function func31(visible)
			for _, v1 in ipairs(tbl15) do
				v1.layer.Visible = visible
			end
		end

		tbl8._snow = tbl8._snow or {}
		table.insert(tbl8._snow, func31)

		local function func32(arg1, arg2, arg3)
			local v1 = func3(
				"Frame",
				{
					BackgroundTransparency = 1,
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = arg3,
					Size = UDim2.fromOffset(12, 8),
					Parent = arg1
				}
			)

			for i, v2 in ipairs({45, -45}) do
				func3(
					"Frame",
					{
						BackgroundColor3 = arg2,
						BorderSizePixel = 0,
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(i == 1 and 0.3 or 0.7, 0.5),
						Size = UDim2.fromOffset(8, 2),
						Rotation = v2,
						Parent = v1
					},
					{(func3("UICorner", {CornerRadius = UDim.new(1, 0)}))}
				)
			end

			return v1
		end

		local tbl16 = {}

		local function func33(arg1, arg2, arg3, arg4)
			local tbl = {
				holder = func3(
					"Frame",
					{
						BackgroundTransparency = 1,
						Size = UDim2.fromScale(1, 1),
						ZIndex = arg2,
						Parent = arg1
					}
				),
				imgs = {},
				cur = 1,
				t = 0,
				fps = 0,
				z = arg2,
				always = arg4
			}

			function tbl.set(arg1, arg21)
				for _, img in ipairs(tbl.imgs) do
					img:Destroy()
				end

				table.clear(tbl.imgs)
				tbl.fps = arg21 or 0
				tbl.cur = 1
				tbl.t = 0

				for i, v1 in ipairs(arg1 or {}) do
					tbl.imgs[i] = func3(
						"ImageLabel",
						{
							BackgroundTransparency = 1,
							Image = v1,
							ScaleType = arg3 or Enum.ScaleType.Crop,
							Size = UDim2.fromScale(1, 1),
							ImageTransparency = i == 1 and 0 or 1,
							ZIndex = i == 2 and arg2 + 1 or arg2,
							Visible = i <= 2,
							Parent = tbl.holder
						}
					)
				end
			end

			function tbl.show(src, srcFps)
				tbl.src = src
				tbl.srcFps = srcFps
				local v1, v2 = func15(src)
				tbl.set(v1, srcFps or v2)
			end

			table.insert(tbl16, tbl)
			return tbl
		end

		local connection3 = v7.Heartbeat:Connect(function(deltaTime)
			for i = #tbl16, 1, -1 do
				local v1 = tbl16[i]
				if v1.holder.Parent then
					local v2 = #v1.imgs > 1

					if v2 then
						local holder = v1.holder
						while true do
							if holder and holder ~= v25 then
								if holder:IsA("GuiObject") and not holder.Visible then
									v2 = false
								else
									holder = holder.Parent
									continue
								end
							else
								v2 = holder == v25
							end
							break
						end
					end

					if v2 and (tbl6._bgAnim or v1.always) then
						v1.t = v1.t + deltaTime
						local v3 = v1.fps > 0 and 1 / v1.fps or 4

						if v1.t >= v3 then
							v1.t = v1.t - v3

							if v1.t > v3 then
								v1.t = 0
							end

							local v4 = v1.imgs[v1.cur]
							local v5 = v1.cur % #v1.imgs + 1
							v1.cur = v5

							if v1.fps > 0 then
								local v7 = v1.imgs[v5 % #v1.imgs + 1]
								local z = v1.z
								local v8 = v4 == v7
								v4.ImageTransparency = 1
								v4.ZIndex = z
								v4.Visible = v8
								local v9 = v1.imgs[v5]
								local v10 = v1.imgs[v5]
								local z1 = v1.z
								v1.imgs[v5].ImageTransparency = 0
								v9.ZIndex = z1
								v10.Visible = true
								v7.ZIndex = v1.z + 1
								v7.Visible = true
							else
								v1.imgs[v5].Visible = true
								v6:Create(
									v1.imgs[v5],
									TweenInfo.new(
										1.2,
										Enum.EasingStyle.Sine or Enum.EasingStyle.Quint,
										Enum.EasingDirection.Out
									),
									{ImageTransparency = 0}
								)
									:Play()
								v6:Create(
									v4,
									TweenInfo.new(
										1.2,
										Enum.EasingStyle.Sine or Enum.EasingStyle.Quint,
										Enum.EasingDirection.Out
									),
									{ImageTransparency = 1}
								)
									:Play()
							end
						end

						if v1.fps > 0 then
							local v11 = math.clamp((v1.t / v3 - 0.35) / 0.65, 0, 1)
							local v12 = v1.imgs[v1.cur % #v1.imgs + 1]

							if v12 ~= v1.imgs[v1.cur] then
								v12.ImageTransparency = 1 - v11 * v11 * (3 - 2 * v11)
							end
						end
					end
				else
					table.remove(tbl16, i)
				end
			end
		end)
		table.insert(tbl10, connection3)
		local v28 = func3(
			"Frame",
			{
				Name = "Notifications",
				BackgroundTransparency = 1,
				Size = UDim2.new(0, 300, 1, -24),
				ZIndex = 40,
				Parent = v25
			}
		)
		local v29 = func7(8)
		v29.Parent = v28

		local function func34()
			local _notifPos = tbl6._notifPos
			local v1 = _notifPos == "Bottom Left" or _notifPos == "Top Left"
			v28.AnchorPoint = Vector2.new(v1 and 0 or 1, 0)
			v28.Position = v1 and UDim2.fromOffset(12, 12) or UDim2.new(1, -12, 0, 12)
			v29.VerticalAlignment =
				(_notifPos == "Top Right" or _notifPos == "Top Left") and Enum.VerticalAlignment.Top
					or Enum.VerticalAlignment.Bottom
		end

		func34()
		tbl8._notifPos = tbl8._notifPos or {}
		table.insert(tbl8._notifPos, func34)
		local tbl17 = {}
		local num2 = 0

		function tbl5:Notify(player)
			if type(player) ~= "table" then
				player = {Text = tostring(player)}
			end

			if not flag then
				return
			end

			num2 = num2 + 1
			local v3 = player.Duration or player.Compact and 3 or v1.NotifyDuration or 5
			local v4 =
				player.Kind == "error" and tbl4.danger
					or (player.Kind == "good" and tbl4.good or tbl4.pink)
			local v5 = UDim2.fromOffset(
				(tbl6._notifPos == "Bottom Left" or tbl6._notifPos == "Top Left") and -330 or 330,
				0
			)
			local v6 = func3(
				"Frame",
				{
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 0),
					LayoutOrder = num2,
					Parent = v28
				}
			)
			local v7 = func3(
				"Frame",
				{
					BackgroundColor3 = tbl4.popup,
					BackgroundTransparency = 0.02,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					Position = v5,
					Parent = v6
				},
				{func4(9), (func5(0.9))}
			)
			local v8 = func3(
				"TextButton",
				{
					Text = "",
					AutoButtonColor = false,
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					ZIndex = 2,
					Parent = v7
				}
			)
			local v9 = func3(
				"Frame",
				{
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					ZIndex = 3,
					Parent = v7
				},
				{
					func6(14, 14, player.Compact and 9 or 11, player.Compact and 10 or 14),
					(func7(player.Compact and 0 or 3))
				}
			)
			local flag1 = false
			local flag2 = false
			local v10 = v3
			local func2
			local tbl

			if player.Compact then
				tbl = {}
				tbl.Text =
					'<font color="#'
						.. v4:ToHex() .. '">●</font>  ' .. Escape(tostring(player.Text or ""))
				tbl.RichText = true
				tbl.FontFace = font
				tbl.TextSize = 14
				tbl.TextWrapped = true
				tbl.Size = UDim2.new(1, 0, 0, 0)
				tbl.AutomaticSize = Enum.AutomaticSize.Y
				tbl.ZIndex = 3
				tbl.Parent = v9
				func25(tbl)
			else
				local v11 = func3(
					"Frame",
					{
						BackgroundTransparency = 1,
						Size = UDim2.new(1, 0, 0, 18),
						LayoutOrder = 1,
						ZIndex = 3,
						Parent = v9
					}
				)
				tbl = func3(
					"ImageLabel",
					{
						BackgroundColor3 = tbl4.elem,
						Size = UDim2.fromOffset(16, 16),
						Position = UDim2.fromOffset(0, 1),
						ScaleType = Enum.ScaleType.Crop,
						ZIndex = 3,
						Parent = v11
					},
					{(func4(3))}
				)

				if player.UserId then
					task.spawn(function()
						local ok, result = pcall(
							v2.GetUserThumbnailAsync,
							v2,
							player.UserId,
							Enum.ThumbnailType.HeadShot,
							Enum.ThumbnailSize.Size48x48
						)
						if ok then
							tbl.Image = result
						end
					end)
				else
					tbl.Image = func16(player.Image or v17)
				end

				func25(
					{
						Text = Escape(tostring(player.Tag or str)),
						RichText = true,
						FontFace = font1,
						TextSize = 12,
						TextColor3 = v4,
						Position = UDim2.fromOffset(23, 0),
						Size = UDim2.new(1, -70, 1, 0),
						TextTruncate = Enum.TextTruncate.AtEnd,
						ZIndex = 3,
						Parent = v11
					}
				)
				local v12 = func26(
					{
						Text = "×",
						FontFace = font2,
						TextSize = 16,
						TextColor3 = tbl4.dim,
						BackgroundTransparency = 1,
						AnchorPoint = Vector2.new(1, 0),
						Position = UDim2.new(1, 4, 0, -1),
						Size = UDim2.fromOffset(20, 20),
						ZIndex = 6,
						Parent = v11
					}
				)
				func29(
					v12,
					function()
						if func2 then
							func2()
						end
					end
				)

				if player.Title then
					local v13 = func25(
						{
							Text = tostring(player.Title),
							FontFace = font1,
							TextSize = 15,
							TextWrapped = true,
							Size = UDim2.new(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
							LayoutOrder = 2,
							ZIndex = 3,
							Parent = v9
						}
					)
					if player.Refs then
						player.Refs.title = v13
					end
				end

				if player.Text then
					local v14 = func25(
						{
							Text = tostring(player.Text),
							FontFace = font,
							TextSize = 14,
							TextColor3 = tbl4.text,
							TextTransparency = 0.12,
							TextWrapped = true,
							Size = UDim2.new(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
							LayoutOrder = 3,
							ZIndex = 3,
							Parent = v9
						}
					)
					if player.Refs then
						player.Refs.text = v14
					end
				end

				if player.Foot then
					func25(
						{
							Text = tostring(player.Foot),
							FontFace = font,
							TextSize = 12,
							TextColor3 = tbl4.dim,
							TextWrapped = true,
							Size = UDim2.new(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
							LayoutOrder = 4,
							ZIndex = 3,
							Parent = v9
						}
					)
				end

				if type(player.Buttons) == "table" and #player.Buttons > 0 then
					func3(
						"Frame",
						{
							BackgroundTransparency = 1,
							Size = UDim2.new(1, 0, 0, 5),
							LayoutOrder = 5,
							Parent = v9
						}
					)
					local v15 = func3(
						"Frame",
						{
							BackgroundTransparency = 1,
							Size = UDim2.new(1, 0, 0, 26),
							LayoutOrder = 6,
							ZIndex = 3,
							Parent = v9
						},
						{(func8(6))}
					)

					for i, button in ipairs(player.Buttons) do
						local v16 = func26(
							{
								Text = tostring(button.Text or "ok"),
								FontFace = font1,
								TextSize = 12,
								TextColor3 = tbl4.text,
								BackgroundColor3 = i == 1 and v4 or tbl4.elem,
								BackgroundTransparency = i == 1 and 0.72 or 0,
								Size = UDim2.fromOffset(0, 26),
								AutomaticSize = Enum.AutomaticSize.X,
								LayoutOrder = i,
								ZIndex = 6,
								Parent = v15
							},
							{
								func3("UICorner", {CornerRadius = UDim.new(0, math.floor(8))}),
								(func3(
									"UIPadding",
									{
										PaddingLeft = UDim.new(0, 11),
										PaddingRight = UDim.new(0, 11),
										PaddingTop = UDim.new(0, 0),
										PaddingBottom = UDim.new(0, 0)
									}
								))
							}
						)

						local function func()
							if button.Callback then
								task.spawn(func13, button.Callback)
							end
							if button.Close ~= false and func2 then
								func2()
							end
						end

						local v19
						local tbl1 = {btn = v16, last = 0}

						function tbl1.fn(arg1)
							func28(v19 or "click")
							func(arg1)
						end

						table.insert(tbl13, tbl1)
						local connection = v16.MouseButton1Click:Connect(function()
							if os.clock() - tbl1.last < 0.4 then
								return
							end

							tbl1.last = os.clock()
							tbl1.fn(v16)
						end)
						table.insert(tbl10, connection)
					end
				end
			end

			tbl = not player.Compact
			tbl = tbl and v3 ~= math.huge
			local func1, spawn, func10

			if tbl then
				tbl = func3

				local tbl2 = {
					BackgroundColor3 = v4,
					BackgroundTransparency = 0.35,
					BorderSizePixel = 0,
					AnchorPoint = Vector2.new(0, 1),
					Position = UDim2.new(0, 14, 1, -5),
					Size = UDim2.new(1, -28, 0, 2),
					ZIndex = 4,
					Parent = v7
				}

				local tbl3 = {(tbl("UICorner", {CornerRadius = UDim.new(1, 0)}))}
				tbl = tbl("Frame", tbl2, tbl3)
				local v18 = tbl
				tbl = tbl6._notifSound
				tbl = tbl and not player.Silent

				if tbl then
					tbl = func28
					tbl("notify")
				end

				tbl = v18

				if tbl then
					tbl = func9
					UDim2.new(0, 0, 0, 2)
					local tbl5 = {}
					tbl5.Size = nil
					tbl(v18, v3, tbl5, Enum.EasingStyle.Linear)
					tbl = nil
				end

				v8.MouseEnter:Connect(function()
					flag2 = true

					if tbl then
						tbl:Pause()
					end

					func9(v7, 0.15, {BackgroundColor3 = tbl4.elem})
				end)
				table.insert(tbl10, nil)
				v8.MouseLeave:Connect(function()
					flag2 = false

					if tbl then
						tbl:Play()
					end

					func9(v7, 0.15, {BackgroundColor3 = tbl4.popup})
				end)
				table.insert(tbl10, nil)

				function func1()
					if not flag1 then
						func9(v6, 0.22, {Size = UDim2.new(1, 0, 0, v7.AbsoluteSize.Y)})
					end
				end

				v7:GetPropertyChangedSignal("AbsoluteSize");
				(nil):Connect(func1)
				table.insert(tbl10, nil)
				task.defer(function()
					if flag1 or not v6.Parent then
						return
					end

					func1()
					func9(v7, 0.42, {Position = UDim2.new()}, Enum.EasingStyle.Back)
				end)

				function func2()
					if flag1 then
						return
					end

					flag1 = true
					local v1 = table.find(tbl17, func2)

					if v1 then
						table.remove(tbl17, v1)
					end

					func9(
						v7,
						0.22,
						{Position = v5},
						Enum.EasingStyle.Quint,
						Enum.EasingDirection.In
					)
					task.delay(
						0.18,
						function()
							if not v6.Parent then
								return
							end

							v6.ClipsDescendants = true
							func9(v6, 0.2, {Size = UDim2.new(1, 0, 0, 0)})
							task.delay(
								0.22,
								function()
									v6:Destroy()
								end
							)
						end
					)
				end

				table.insert(tbl17, func2)

				if #tbl17 > 5 then
					tbl17[1]()
				end

				func29(v8, func2)
				spawn = task.spawn

				function func10()
					while not flag1 and v10 > 0 do
						local v1 = task.wait(0.1)
						if not flag2 then
							v10 = v10 - v1
						end
					end
					func2()
				end
			else
				tbl = tbl6._notifSound
				tbl = tbl and not player.Silent

				if tbl then
					tbl = func28
					tbl("notify")
				end

				tbl = nil
				local connection1 = v8.MouseEnter:Connect(function()
					flag2 = true

					if tbl then
						tbl:Pause()
					end

					func9(v7, 0.15, {BackgroundColor3 = tbl4.elem})
				end)
				table.insert(tbl10, connection1)
				local connection2 = v8.MouseLeave:Connect(function()
					flag2 = false

					if tbl then
						tbl:Play()
					end

					func9(v7, 0.15, {BackgroundColor3 = tbl4.popup})
				end)
				table.insert(tbl10, connection2)

				function func1()
					if not flag1 then
						func9(v6, 0.22, {Size = UDim2.new(1, 0, 0, v7.AbsoluteSize.Y)})
					end
				end

				local connection3 = v7:GetPropertyChangedSignal("AbsoluteSize"):Connect(func1)
				table.insert(tbl10, connection3)
				task.defer(function()
					if flag1 or not v6.Parent then
						return
					end

					func1()
					func9(v7, 0.42, {Position = UDim2.new()}, Enum.EasingStyle.Back)
				end)

				function func2()
					if flag1 then
						return
					end

					flag1 = true
					local v1 = table.find(tbl17, func2)

					if v1 then
						table.remove(tbl17, v1)
					end

					func9(
						v7,
						0.22,
						{Position = v5},
						Enum.EasingStyle.Quint,
						Enum.EasingDirection.In
					)
					task.delay(
						0.18,
						function()
							if not v6.Parent then
								return
							end

							v6.ClipsDescendants = true
							func9(v6, 0.2, {Size = UDim2.new(1, 0, 0, 0)})
							task.delay(
								0.22,
								function()
									v6:Destroy()
								end
							)
						end
					)
				end

				table.insert(tbl17, func2)

				if #tbl17 > 5 then
					tbl17[1]()
				end

				func29(v8, func2)
				spawn = task.spawn

				function func10()
					while not flag1 and v10 > 0 do
						local v1 = task.wait(0.1)
						if not flag2 then
							v10 = v10 - v1
						end
					end
					func2()
				end
			end

			spawn(func10)
			return func2
		end

		function tbl5.Live(_, arg2)
			local v1 = arg2

			if type(arg2) ~= "table" then
				v1 = {Text = tostring(arg2)}
			end

			local tbl = {}
			local huge = math.huge
			v1.Refs = tbl
			v1.Duration = huge
			v1.Text = v1.Text or ""
			local v2 = tbl5:Notify(v1)
			return
				{
					Set = function(_, arg2, arg3)
						if tbl.text and tbl.text.Parent then
							tbl.text.Text = tostring(arg2)
						end
						if arg3 and tbl.title and tbl.title.Parent then
							tbl.title.Text = tostring(arg3)
						end
					end,
					Alive = function()
						return tbl.text ~= nil and tbl.text.Parent ~= nil
					end,
					Close = function()
						if v2 then
							v2()
						end
					end,
				}
		end

		function tbl5:Toast(arg2, arg3)
			return tbl5:Notify({Text = arg2, Kind = arg3 or "info", Silent = true, Compact = true})
		end

		local tbl18 = {}
		local v30 = func3(
			"TextButton",
			{
				Text = "",
				AutoButtonColor = false,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 1, 200),
				Position = UDim2.fromOffset(0, -100),
				Visible = false,
				ZIndex = 60,
				Parent = v25
			}
		)
		local v31 = func3(
			"Frame",
			{
				BackgroundColor3 = tbl4.popup,
				Visible = false,
				ZIndex = 61,
				Size = UDim2.fromOffset(260, 320),
				ClipsDescendants = true,
				Parent = v25
			},
			{func4(12), (func5(0.85))}
		)
		local v32 = func3("UIScale", {Parent = v31})
		local v33 = func3(
			"Frame",
			{
				BackgroundColor3 = tbl4.elem,
				Position = UDim2.fromOffset(8, 8),
				Size = UDim2.new(1, -16, 0, 34),
				Parent = v31
			},
			{(func4(8))}
		)
		func25(
			{
				Text = "✿",
				TextSize = 13,
				TextColor3 = tbl4.sub,
				Position = UDim2.fromOffset(10, 0),
				Size = UDim2.new(0, 16, 1, 0),
				Parent = v33
			}
		)
		local v34 = func3(
			"TextBox",
			{
				BackgroundTransparency = 1,
				Text = "",
				PlaceholderText = "Search…",
				PlaceholderColor3 = tbl4.dim,
				TextColor3 = tbl4.text,
				FontFace = font,
				TextSize = 15,
				ClearTextOnFocus = false,
				TextXAlignment = Enum.TextXAlignment.Left,
				Position = UDim2.fromOffset(32, 0),
				Size = UDim2.new(1, -40, 1, 0),
				Parent = v33
			}
		)

		local tbl19 = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Position = UDim2.fromOffset(0, 48),
			Size = UDim2.new(1, 0, 1, -48),
			CanvasSize = UDim2.new()
		}

		tbl19.AutomaticCanvasSize = Enum.AutomaticSize.Y
		tbl19.ScrollBarThickness = 3
		tbl19.ScrollBarImageColor3 = tbl4.dim
		tbl19.ScrollingDirection = Enum.ScrollingDirection.Y
		tbl19.Parent = v31
		local v35 = func3("ScrollingFrame", tbl19, {func6(6, 6, 0, 6), (func7(1))})
		local tbl20 = {}
		local v64
		local flag2 = false
		local num3 = 340
		local num4 = 54

		function tbl18.close()
			if not flag2 then
				return
			end

			flag2 = false
			v30.Visible = false
			v31.Visible = false
			v34:ReleaseFocus()
		end

		local connection4 = v30.MouseButton1Click:Connect(tbl18.close)
		table.insert(tbl10, connection4)
		local connection5 = v30.MouseButton2Click:Connect(tbl18.close)
		table.insert(tbl10, connection5)
		local connection6 = v34:GetPropertyChangedSignal("Text")
			:Connect(function()
				local v1 = v34.Text:lower()
				local num = 0

				for _, v2 in ipairs(tbl20) do
					if v2.section then
						v2.gui.Visible = v1 == ""
					else
						v2.gui.Visible = v1 == "" or v2.search:find(v1, 1, true) ~= nil
					end
					if v2.gui.Visible then
						num = num + (v2.section and 27 or 33)
					end
				end

				v31.Size = UDim2.fromOffset(
					v31.Size.X.Offset,
					math.min(num3, math.max(num, 33) + num4)
				)
			end)
		table.insert(tbl10, connection6)
		local connection7 = v34.FocusLost:Connect(function(enterPressed)
			if not enterPressed then
				return
			end
			for _, v1 in ipairs(tbl20) do
				if not v1.section and v1.gui.Visible and not v1.disabled then
					local v2 = v64
					tbl18.close()

					if v2 then
						v2(v1.value)
					end

					return
				end
			end
		end)
		table.insert(tbl10, connection7)

		function tbl18.open(arg1, arg2, arg3, arg4, arg5)
			local v1 = arg5 or {}

			for _, v2 in ipairs(tbl20) do
				v2.gui:Destroy()
			end

			table.clear(tbl20)
			v64 = arg4
			local v3 = v1.search ~= false
			v33.Visible = v3
			v35.Position = UDim2.fromOffset(0, v3 and 48 or 6)
			v35.Size = UDim2.new(1, 0, 1, v3 and -48 or -6)
			v34.Text = ""
			local num = 0

			for i, v4 in ipairs(arg2) do
				local section = v4.section
				local tbl

				if section then
					section = func25
					tbl = {}
					tbl.Text = tostring(v4.section):upper()
					tbl.FontFace = font2
					tbl.TextSize = 11
					tbl.TextColor3 = tbl4.dim
					tbl.Size = UDim2.new(1, 0, 0, 26)
					tbl.TextYAlignment = Enum.TextYAlignment.Bottom
					tbl.LayoutOrder = i
					tbl.Parent = v35
					section = section(tbl)
					tbl = func3
					local tbl1 = {
						PaddingLeft = UDim.new(0, 8),
						PaddingBottom = UDim.new(0, 4),
						Parent = section
					}
					tbl("UIPadding", tbl1)
					tbl = table.insert
					tbl(tbl20, {gui = section, section = true})
					tbl = 27
					num = num + 27
				else
					tbl = v4.value
					section = tbl ~= nil

					if section then
						section = arg3
						tbl = v4.value
						section = section(tbl)
					end

					tbl = func3

					local tbl2 = {
						Text = "",
						AutoButtonColor = false,
						LayoutOrder = i,
						BackgroundColor3 = tbl4.accent,
						BackgroundTransparency = section and 0.82 or 1,
						Size = UDim2.new(1, 0, 0, 32),
						Parent = v35
					}

					local tbl3 = {(func3("UICorner", {CornerRadius = UDim.new(0, math.floor(11))}))}
					tbl = tbl("TextButton", tbl2, tbl3)
					func25(
						{
							Text = tostring(v4.label),
							FontFace = section and font1 or font,
							TextSize = 15,
							TextColor3 = v4.disabled and tbl4.dim or tbl4.text,
							Position = UDim2.fromOffset(10, 0),
							Size = UDim2.new(1, -90, 1, 0),
							TextTruncate = Enum.TextTruncate.AtEnd,
							Parent = tbl
						}
					)

					local tbl5 = {
						Text = (section and "✓  " or "") .. tostring(v4.sub or ""),
						FontFace = font,
						TextSize = 13,
						TextColor3 = section and tbl4.accent or tbl4.dim,
						AnchorPoint = Vector2.new(1, 0),
						Position = UDim2.new(1, -10, 0, 0),
						Size = UDim2.new(0, 120, 1, 0)
					}

					tbl5.TextXAlignment = Enum.TextXAlignment.Right
					tbl5.TextTruncate = Enum.TextTruncate.AtEnd
					tbl5.Parent = tbl
					func25(tbl5)

					if not v4.disabled then
						tbl.MouseEnter:Connect(function()
							if not section then
								func9(tbl, 0.1, {BackgroundTransparency = 0.94})
							end
						end)
						tbl.MouseLeave:Connect(function()
							if not section then
								func9(tbl, 0.1, {BackgroundTransparency = 1})
							end
						end)
						tbl.MouseButton1Click:Connect(function()
							local v1 = v64
							tbl18.close()
							func28("click")

							if v1 then
								v1(v4.value)
							end
						end)
					end

					table.insert(
						tbl20,
						{
							gui = tbl,
							value = v4.value,
							disabled = v4.disabled,
							search = (tostring(v4.label)
								.. " "
									.. tostring(v4.sub or "")
										.. " " .. tostring(v4.search or "")):lower()
						}
					)
					num = num + 33
				end
			end

			local v5 = math.max(v1.width or 0, arg1.AbsoluteSize.X, 250)
			local v6 = v3 and 54 or 12
			num3 = v1.maxHeight or 340
			num4 = v6
			local v7 = math.min(num3, num + num4)
			v31.Size = UDim2.fromOffset(v5, v7)
			local AbsoluteSize = v25.AbsoluteSize
			local AbsolutePosition = arg1.AbsolutePosition
			local v8 = math.clamp(
				AbsolutePosition.X + arg1.AbsoluteSize.X - v5,
				6,
				math.max(6, AbsoluteSize.X - v5 - 6)
			)
			local v9 = AbsolutePosition.Y + arg1.AbsoluteSize.Y + 6
			local v10 = v9

			if v9 + v7 > AbsoluteSize.Y - 6 then
				v10 = math.max(6, AbsolutePosition.Y - v7 - 6)
			end

			v31.Position = UDim2.fromOffset(v8, v10)
			v30.Visible = true
			v31.Visible = true
			flag2 = true

			if v1.canvas then
				v32.Scale = 1
				task.defer(function()
					v35.CanvasPosition = v1.canvas
				end)
			else
				v32.Scale = 0.96
				func9(v32, 0.18, {Scale = 1})
				v35.CanvasPosition = Vector2.zero
			end

			if v3 and not v1.canvas and not v11 then
				task.defer(function()
					v34:CaptureFocus()
				end)
			end
		end

		function tbl18.isOpen()
			return flag2
		end

		function tbl18.canvas()
			return v35.CanvasPosition
		end

		local v36 = v1.Size or Vector2.new(700, 470)
		local X = v36.X
		local Y = v36.Y
		local v37 = func3(
			"Frame",
			{
				Name = "W",
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(X, Y),
				BackgroundTransparency = 1,
				ZIndex = 10,
				Parent = v25
			}
		)
		tbl5.Frame = v37
		local v38 = func3("UIScale", {Parent = v37})
		local flag3 = true
		local num5 = 1

		local function func35()
			local AbsoluteSize = v25.AbsoluteSize

			if AbsoluteSize.X < 50 then
				return
			end

			num5 = math.min(1, (AbsoluteSize.X - 16) / X, (AbsoluteSize.Y - 16) / Y)

			if flag3 then
				v38.Scale = num5
			end
		end

		local connection8 = v25:GetPropertyChangedSignal("AbsoluteSize"):Connect(func35)
		table.insert(tbl10, connection8)
		func35()
		func3(
			"ImageLabel",
			{
				Name = "Shadow",
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, 0.5, 6),
				Size = UDim2.new(1, 80, 1, 80),
				BackgroundTransparency = 1,
				Image = "rbxassetid://6014261993",
				ImageColor3 = Color3.new(0, 0, 0),
				ImageTransparency = 0.45,
				ScaleType = Enum.ScaleType.Slice,
				SliceCenter = Rect.new(49, 49, 450, 450),
				ZIndex = 1,
				Parent = v37
			}
		)
		local v39 = func3(
			"Frame",
			{
				Name = "M",
				Size = UDim2.fromScale(1, 1),
				BackgroundColor3 = tbl4.bg,
				ClipsDescendants = true,
				ZIndex = 2,
				Parent = v37
			},
			{
				func4(14),
				(func3("UIStroke", {Color = tbl4.accent, Transparency = 0.55, Thickness = 1.5}))
			}
		)
		local v41

		if v1.Background ~= false then
			local v40 = func3(
				"CanvasGroup",
				{
					BackgroundTransparency = 1,
					Size = UDim2.fromScale(1, 1),
					ZIndex = 0,
					Parent = v39
				},
				{(func4(14))}
			)
			v41 = func33(v40, 0, Enum.ScaleType.Crop)
			v41.show(v1.Background or "bg", v1.BackgroundFps)
			func3(
				"Frame",
				{
					BackgroundColor3 = tbl4.bg,
					BackgroundTransparency = v1.BackgroundDim or 0.45,
					BorderSizePixel = 0,
					Size = UDim2.fromScale(1, 1),
					ZIndex = 0,
					Parent = v40
				}
			)
		end

		function tbl5.SetBackground(_, arg2, arg3)
			if v41 then
				v41.show(arg2, arg3)
			end
		end

		local v42 = func3(
			"Frame",
			{
				BackgroundColor3 = tbl4.side,
				BackgroundTransparency = 0.18,
				Size = UDim2.new(0, 176, 1, 0),
				Parent = v39
			},
			{(func4(14))}
		)
		func3(
			"Frame",
			{
				BackgroundColor3 = tbl4.side,
				BackgroundTransparency = 0.18,
				BorderSizePixel = 0,
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.fromScale(1, 0),
				Size = UDim2.new(0, 22, 1, 0),
				Parent = v42
			}
		)
		func3(
			"Frame",
			{
				BackgroundColor3 = tbl4.accent,
				BackgroundTransparency = 0.8,
				BorderSizePixel = 0,
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.fromScale(1, 0),
				Size = UDim2.new(0, 1, 1, 0),
				Parent = v42
			}
		)
		local v43

		if v1.SideImage ~= false then
			v43 = func3(
				"ImageLabel",
				{
					BackgroundTransparency = 1,
					Image = func16(v1.SideImage or "button"),
					ImageTransparency = 0.84,
					ScaleType = Enum.ScaleType.Fit,
					AnchorPoint = Vector2.new(0.5, 1),
					Position = UDim2.new(0.5, 0, 1, -44),
					Size = UDim2.fromOffset(150, 150),
					Parent = v42
				}
			)
		end

		local v44 = func3(
			"ImageLabel",
			{
				BackgroundColor3 = tbl4.elem,
				Image = func16(v17),
				ScaleType = Enum.ScaleType.Crop,
				Position = UDim2.fromOffset(14, 13),
				Size = UDim2.fromOffset(40, 40),
				Parent = v42
			},
			{
				func3("UICorner", {CornerRadius = UDim.new(1, 0)}),
				(func3("UIStroke", {Color = tbl4.pink, Thickness = 2, Transparency = 0.2}))
			}
		)
		local v45 = func25(
			{
				Text = str,
				FontFace = font2,
				TextScaled = true,
				Position = UDim2.fromOffset(62, 14),
				Size = UDim2.new(1, -70, 0, 22),
				Parent = v42
			}
		)
		func3("UITextSizeConstraint", {MaxTextSize = 18, Parent = v45})
		local v46 = func25(
			{
				Text = v1.Subtitle or "❄ (っ˘ω˘ς)",
				TextScaled = true,
				TextColor3 = tbl4.sub,
				Position = UDim2.fromOffset(62, 36),
				Size = UDim2.new(1, -70, 0, 15),
				Parent = v42
			}
		)
		func3("UITextSizeConstraint", {MaxTextSize = 12, Parent = v46})

		function tbl5.SetTitle(_, arg2, arg3)
			v45.Text = tostring(arg2)
			if arg3 then
				v46.Text = tostring(arg3)
			end
		end

		local tbl21 = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Position = UDim2.fromOffset(10, 70),
			Size = UDim2.new(1, -20, 1, -130),
			CanvasSize = UDim2.new()
		}

		tbl21.AutomaticCanvasSize = Enum.AutomaticSize.Y
		tbl21.ScrollBarThickness = 0
		tbl21.ScrollingDirection = Enum.ScrollingDirection.Y
		tbl21.Parent = v42
		local v47 = func3("ScrollingFrame", tbl21)
		local v48 = func3(
			"Frame",
			{
				BackgroundColor3 = tbl4.accent,
				BackgroundTransparency = 0.8,
				Size = UDim2.new(1, 0, 0, 38),
				Visible = false,
				Parent = v47
			},
			{
				func4(8),
				(func3(
					"Frame",
					{
						BackgroundColor3 = tbl4.pink,
						AnchorPoint = Vector2.new(0, 0.5),
						Position = UDim2.fromScale(0, 0.5),
						Size = UDim2.fromOffset(3, 18)
					},
					{(func3("UICorner", {CornerRadius = UDim.new(1, 0)}))}
				))
			}
		)
		local v49 = func3(
			"Frame",
			{
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Parent = v47
			},
			{(func7(3))}
		)
		local v50 = func25(
			{
				Text = "",
				RichText = true,
				TextSize = 12,
				TextColor3 = tbl4.dim,
				TextWrapped = true,
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.new(0, 16, 1, -12),
				Size = UDim2.new(1, -32, 0, 34),
				TextYAlignment = Enum.TextYAlignment.Bottom,
				Parent = v42
			}
		)

		local function func36()
			v50.Text =
				(v11 and "tap <b>the button</b>" or "<b>" .. func17(tbl6._menuKey) .. "</b>")
					.. " = menu  ♡"
						.. (tbl11.current and "\nconfig: " .. Escape(tbl11.current) or "")
		end

		tbl8._menuKey = tbl8._menuKey or {}
		table.insert(tbl8._menuKey, func36)
		tbl8.__configs = tbl8.__configs or {}
		table.insert(tbl8.__configs, func36)
		func36()
		local v51 = func3(
			"Frame",
			{
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(176, 0),
				Size = UDim2.new(1, -176, 0, 58),
				Parent = v39
			}
		)
		local v52 = func25(
			{
				Text = "",
				RichText = true,
				FontFace = font2,
				TextSize = 20,
				Position = UDim2.fromOffset(22, 0),
				Size = UDim2.new(1, -120, 1, 0),
				TextTruncate = Enum.TextTruncate.AtEnd,
				Parent = v51
			}
		)

		local function func37(arg1, arg2, arg3)
			local v1 = func26(
				{
					Text = arg1,
					FontFace = font2,
					TextSize = 16,
					TextColor3 = tbl4.sub,
					BackgroundColor3 = tbl4.elem,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, arg2, 0.5, 0),
					Size = UDim2.fromOffset(32, 32),
					Parent = v51
				},
				{(func4(8))}
			)
			func29(v1, arg3)
			return v1
		end

		local v53 = func26(
			{
				Text = "",
				BackgroundColor3 = tbl4.elem,
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -92, 0.5, 0),
				Size = UDim2.fromOffset(0, 30),
				AutomaticSize = Enum.AutomaticSize.X,
				Visible = false,
				RichText = true,
				TextSize = 13,
				ZIndex = 2,
				Parent = v51
			},
			{func4(15), (func6(12, 12, 0, 0))}
		)
		local v65
		func29(
			v53,
			function()
				if v65 then
					task.spawn(func13, v65)
				end
			end
		)

		function tbl5.SetStatus(_, arg2, arg3, arg4)
			v53.Visible = arg2 ~= nil

			if arg2 == nil then
				v52.Size = UDim2.new(1, -120, 1, 0)
				return
			end

			v53.Text =
				'<font color="#' .. (arg3 or tbl4.good):ToHex() .. '">●</font>  ' .. Escape(arg2)

			if arg4 ~= nil then
				v65 = arg4 or nil
			end

			v52.Size = UDim2.new(1, -300, 1, 0)
		end

		local v54 = func3(
			"Frame",
			{
				BackgroundColor3 = tbl4.line or Color3.new(1, 1, 1),
				BackgroundTransparency = 0.94,
				BorderSizePixel = 0,
				Position = UDim2.new(0, 176, 0, 58),
				Size = UDim2.new(1, -176, 0, 1),
				Parent = v39
			}
		)
		local v55 = func3(
			"Frame",
			{
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(176, 59),
				Size = UDim2.new(1, -176, 1, -59),
				Parent = v39
			}
		)
		func30(v39, 38, 30)

		local function func38(arg1, arg2)
			if arg1 == flag3 and v37.Visible == arg1 then
				return
			end

			flag3 = arg1

			if not arg2 then
				func28(arg1 and "open" or "close")
			end

			if arg1 then
				v37.Visible = true
				v38.Scale = num5 * 0.92
				func9(v38, 0.32, {Scale = num5}, Enum.EasingStyle.Back)
			else
				tbl18.close()
				local tbl = {Scale = num5 * 0.92}
				func9(
					v38,
					0.16,
					tbl,
					Enum.EasingStyle.Quint,
					Enum.EasingDirection.In
				).Completed:Connect(function()
					if not flag3 then
						v37.Visible = false
					end
				end)
			end

			if v1.OnToggle then
				task.spawn(func13, v1.OnToggle, arg1)
			end
		end

		function tbl5:SetOpen(arg2)
			func38(arg2 ~= false)
		end

		function tbl5.IsOpen(_)
			return flag3
		end

		function tbl5.ToggleOpen(_)
			func38(not flag3)
		end

		func37(
			"X",
			-16,
			function()
				func38(false)
				tbl5:Toast(
					v11 and "menu hidden, tap the button to open it again ♡"
						or "menu hidden, press " .. func17(tbl6._menuKey) .. " to open it again ♡"
				)
			end
		)
		func37(
			"–",
			-52,
			function()
				func38(false)
			end
		)
		local flag5
		local Position
		local Position1
		local v56 = func3(
			"TextButton",
			{Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, -100, 1, 0), Parent = v51}
		)
		local v57 = func3(
			"TextButton",
			{Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 62), Parent = v42}
		)

		local function func39(arg1)
			if
				arg1.UserInputType == Enum.UserInputType.MouseButton1
					or arg1.UserInputType == Enum.UserInputType.Touch
			then
				flag5, Position, Position1 = true, arg1.Position, v37.Position
			end
		end

		local connection9 = v56.InputBegan:Connect(func39)
		table.insert(tbl10, connection9)
		local connection10 = v57.InputBegan:Connect(func39)
		table.insert(tbl10, connection10)
		local connection11 = v5.InputChanged:Connect(function(input)
			if
				flag5
					and (input.UserInputType == Enum.UserInputType.MouseMovement
						or input.UserInputType == Enum.UserInputType.Touch)
			then
				local v1 = input.Position - Position
				local AbsoluteSize = v25.AbsoluteSize
				local AbsoluteSize1 = v37.AbsoluteSize
				local v2 = Position1.X.Scale * AbsoluteSize.X
				local v3 = Position1.Y.Scale * AbsoluteSize.Y
				local v4 = math.clamp(
					v2 + Position1.X.Offset + v1.X,
					120 - AbsoluteSize1.X / 2,
					math.max(120 - AbsoluteSize1.X / 2, AbsoluteSize.X - 120 + AbsoluteSize1.X / 2)
				)
				local v5 = math.clamp(
					v3 + Position1.Y.Offset + v1.Y,
					AbsoluteSize1.Y / 2,
					math.max(AbsoluteSize1.Y / 2, AbsoluteSize.Y - 60 + AbsoluteSize1.Y / 2)
				)
				v37.Position = UDim2.new(Position1.X.Scale, v4 - v2, Position1.Y.Scale, v5 - v3)
			end
		end)
		table.insert(tbl10, connection11)
		local connection12 = v5.InputEnded:Connect(function(input)
			if
				input.UserInputType == Enum.UserInputType.MouseButton1
					or input.UserInputType == Enum.UserInputType.Touch
			then
				flag5 = false
			end
		end)
		table.insert(tbl10, connection12)
		local tbl22 = {}
		local v66
		local tbl23 = {items = {}, moved = {}, extra = {}, token = 0, active = false}

		local tbl24 = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(1, 1),
			CanvasSize = UDim2.new()
		}

		tbl24.AutomaticCanvasSize = Enum.AutomaticSize.Y
		tbl24.ScrollBarThickness = 3
		tbl24.ScrollBarImageColor3 = tbl4.dim
		tbl24.ScrollingDirection = Enum.ScrollingDirection.Y
		tbl24.Visible = false
		tbl24.Parent = v55
		tbl23.page = func3("ScrollingFrame", tbl24, {func6(18, 18, 12, 18), (func7(8))})
		tbl23.wrap = func3(
			"Frame",
			{
				BackgroundColor3 = tbl4.elem,
				BackgroundTransparency = 0.25,
				Position = UDim2.fromOffset(10, 68),
				Size = UDim2.new(1, -20, 0, 30),
				Visible = not tbl6._compact,
				Parent = v42
			},
			{(func4(8))}
		)

		local tbl25 = {
			BackgroundTransparency = 1,
			Text = "",
			PlaceholderText = "search every tab…",
			ClearTextOnFocus = false,
			PlaceholderColor3 = tbl4.dim,
			TextColor3 = tbl4.text,
			FontFace = font,
			TextSize = 13
		}

		tbl25.TextXAlignment = Enum.TextXAlignment.Left
		tbl25.TextTruncate = Enum.TextTruncate.AtEnd
		tbl25.Size = UDim2.new(1, -20, 1, 0)
		tbl25.Position = UDim2.fromOffset(10, 0)
		tbl25.Parent = tbl23.wrap
		tbl23.box = func3("TextBox", tbl25)

		local function func40(arg1)
			tbl23.wrap.Visible = not arg1
			v47.Position = UDim2.fromOffset(10, arg1 and 70 or 104)
			v47.Size = UDim2.new(1, -20, 1, arg1 and -130 or -164)
		end

		func40(tbl6._compact)

		local function func41(arg1)
			func40(arg1)
		end

		tbl8._compact = tbl8._compact or {}
		table.insert(tbl8._compact, func41)

		function tbl23.add(arg1, arg2, arg3)
			if arg2 == nil or tostring(arg2) == "" then
				return
			end
			table.insert(
				tbl23.items,
				{card = arg1, text = (tostring(arg2) .. " " .. tostring(arg3 or "")):lower()}
			)
		end

		function tbl23.restore()
			for _, v1 in ipairs(tbl23.moved) do
				if v1.card.Parent == tbl23.page then
					v1.card.Parent = v1.parent
					v1.card.LayoutOrder = v1.order
				end
			end

			table.clear(tbl23.moved)

			for _, v2 in ipairs(tbl23.extra) do
				v2:Destroy()
			end

			table.clear(tbl23.extra)
		end

		function tbl23.run(arg1)
			tbl23.restore()
			local v1 = tostring(arg1 or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")

			if v1 == "" then
				if tbl23.active then
					tbl23.active = false
					tbl23.page.Visible = false

					if v66 then
						v66.Page.Visible = true
						v52.Text = func24(v66.icon.Text) .. "  " .. v66.Name
					end
				end
				return
			end

			tbl23.active = true

			for _, v2 in ipairs(tbl22) do
				v2.Page.Visible = false
			end

			tbl23.page.Visible = true
			tbl23.page.CanvasPosition = Vector2.zero
			local num = 0
			local num1 = 0

			for _, v3 in ipairs(tbl22) do
				local flag = true
				for _, item in ipairs(tbl23.items) do
					local card = item.card
					if card.Parent == v3.Page and card.Visible and item.text:find(v1, 1, true) then
						if flag then
							flag = false
							num1 = num1 + 1
							local insert = table.insert
							local extra = tbl23.extra
							local Text = v3.icon.Text
							local v4 =
								func22(Text)
									and "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
									or Text == "✊" and "rbxasset://fonts/families/Guru.json"

							local tbl = {
								Text = (v4
									and ('<font family="%s" size="%d">%s</font>'):format(
										v4,
										v4 == "rbxasset://fonts/families/Guru.json" and 30 or 22,
										Text
									)
									or Text)
									.. "  " .. v3.Name:upper(),
								RichText = true,
								FontFace = font2,
								TextSize = 12,
								TextColor3 = tbl4.dim,
								Size = UDim2.new(1, 0, 0, 26),
								TextYAlignment = Enum.TextYAlignment.Bottom,
								LayoutOrder = num1,
								Parent = tbl23.page,
								BackgroundTransparency = 1
							}

							tbl.FontFace = tbl.FontFace or font
							tbl.TextColor3 = tbl.TextColor3 or tbl4.text
							tbl.TextSize = tbl.TextSize or 14
							tbl.TextXAlignment = tbl.TextXAlignment or Enum.TextXAlignment.Left
							insert(extra, (func3("TextLabel", tbl)))
						end

						num1 = num1 + 1
						table.insert(
							tbl23.moved,
							{card = card, parent = card.Parent, order = card.LayoutOrder}
						)
						card.LayoutOrder = num1
						card.Parent = tbl23.page
						num = num + 1
					end
				end
			end

			if num == 0 then
				table.insert(
					tbl23.extra,
					(func25(
						{
							Text = 'nothing found for "' .. Escape(v1) .. '"',
							TextSize = 14,
							TextColor3 = tbl4.sub,
							Size = UDim2.new(1, 0, 0, 30),
							LayoutOrder = 1,
							Parent = tbl23.page
						}
					))
				)
			end

			v52.Text = "search  ·  " .. num .. (num == 1 and " thing" or " things")
		end

		local connection13 = tbl23.box:GetPropertyChangedSignal("Text")
			:Connect(function()
				tbl23.token = tbl23.token + 1
				local token = tbl23.token
				task.delay(
					0.15,
					function()
						if token == tbl23.token and tbl23.box.Parent then
							tbl23.run(tbl23.box.Text)
						end
					end
				)
			end)
		table.insert(tbl10, connection13)

		local function func42(arg1)
			local v1 = v66

			if not v1 then
				return
			end

			v48.Visible = true
			local v2 = UDim2.fromOffset(0, v1.order * 41)

			if arg1 then
				v48.Position = v2
			else
				func9(v48, 0.4, {Position = v2}, Enum.EasingStyle.Quint)
			end
		end

		local function func43(arg1)
			if tbl23.active then
				tbl23.token = tbl23.token + 1
				tbl23.box.Text = ""
				tbl23.run("")
			end

			local v1 = v66
			v66 = arg1

			for _, v2 in ipairs(tbl22) do
				local v3 = v2 == arg1
				v2.Page.Visible = v3
				local text = v2.text
				local tbl = {TextColor3 = v3 and tbl4.text or tbl4.sub}
				v6:Create(
					text,
					TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
					tbl
				)
					:Play()
				local icon = v2.icon
				local tbl1 = {TextColor3 = v3 and tbl4.pink or tbl4.sub}
				v6:Create(
					icon,
					TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
					tbl1
				)
					:Play()

				if v3 then
					v52.Text = func24(v2.icon.Text) .. "  " .. v2.Name
					if v1 and v1 ~= v2 then
						v2.Page.Position = UDim2.fromOffset(0, 14)
						local Page = v2.Page
						local tbl2 = {Position = UDim2.new()}
						v6:Create(
							Page,
							TweenInfo.new(
								0.35,
								Enum.EasingStyle.Quint or Enum.EasingStyle.Quint,
								Enum.EasingDirection.Out
							),
							tbl2
						)
							:Play()
					end
				end
			end

			func42(not v1)
			tbl18.close()
		end

		local function func44(arg1)
			local v1 = arg1 and 64 or 176
			local Quint = Enum.EasingStyle.Quint
			func9(v42, 0.4, {Size = UDim2.new(0, v1, 1, 0)}, Quint)
			func9(
				v51,
				0.4,
				{Position = UDim2.fromOffset(v1, 0), Size = UDim2.new(1, -v1, 0, 58)},
				Quint
			)
			func9(
				v55,
				0.4,
				{Position = UDim2.fromOffset(v1, 59), Size = UDim2.new(1, -v1, 1, -59)},
				Quint
			)
			func9(
				v54,
				0.4,
				{Position = UDim2.new(0, v1, 0, 58), Size = UDim2.new(1, -v1, 0, 1)},
				Quint
			)
			local v2 = not arg1
			local v3 = not arg1
			v45.Visible = not arg1
			v46.Visible = v2
			v50.Visible = v3

			if v43 then
				v43.Visible = not arg1
			end

			for _, v4 in ipairs(tbl22) do
				v4.text.Visible = not arg1
			end
		end

		tbl8._compact = tbl8._compact or {}
		table.insert(tbl8._compact, func44)

		if tbl6._compact then
			func2("_compact")
		end

		local num6 = 0

		local function func45(parent, arg2)
			local tbl = {
				BackgroundColor3 = tbl4.card,
				BackgroundTransparency = 0.12,
				Size = UDim2.new(1, 0, 0, arg2)
			}

			num6 = num6 + 1
			tbl.LayoutOrder = num6
			tbl.Parent = parent
			return (func3("Frame", tbl, {func4(10), (func5(0.92))}))
		end

		local function func46(arg1, arg2, arg3, arg4)
			tbl23.add(arg1, arg2, arg3)
			local Offset = arg1.Size.Y.Offset
			local v1 = func25(
				{
					Text = tostring(arg2 or ""),
					FontFace = font1,
					TextSize = 15,
					Position = UDim2.fromOffset(14, arg3 and 9 or 0),
					Size = UDim2.new(1, -(arg4 + 32), 0, arg3 and 18 or Offset),
					TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = arg1
				}
			)
			local v3

			if arg3 then
				local v2 = func25(
					{
						Text = tostring(arg3),
						TextSize = 13,
						TextColor3 = tbl4.sub,
						Position = UDim2.fromOffset(14, 28),
						Size = UDim2.new(1, -(arg4 + 32), 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						TextWrapped = true,
						Parent = arg1
					}
				)
				v3 = v2
				func3("UIPadding", {PaddingBottom = UDim.new(0, 10), Parent = v2})
				arg1.AutomaticSize = Enum.AutomaticSize.Y
			end

			return v1, v3
		end

		local function func47(arg1, arg2)
			local connection = arg2.MouseEnter:Connect(function()
				func9(arg1, 0.1, {BackgroundColor3 = tbl4.cardHover})
			end)
			table.insert(tbl10, connection)
			local connection1 = arg2.MouseLeave:Connect(function()
				func9(arg1, 0.1, {BackgroundColor3 = tbl4.card})
			end)
			table.insert(tbl10, connection1)
		end

		local function func48(flag, frame, arg3)
			local v1 = arg3 or {}
			v1.Flag = flag
			v1.Frame = frame

			function v1:Set(arg2)
				func14(flag, arg2)
			end

			function v1.Get(_)
				return tbl6[flag]
			end

			function v1:OnChanged(arg2)
				tbl8[flag] = tbl8[flag] or {}
				table.insert(tbl8[flag], arg2)
			end

			function v1.SetVisible(_, arg2)
				frame.Visible = arg2 ~= false
			end

			return v1
		end

		local function func49(arg1, arg2)
			if arg2.Callback then
				func1(arg1, arg2.Callback)
				local v1 = tbl6[arg1]

				if arg1:sub(1, 2) ~= "__" and not func11(v1, tbl7[arg1]) then
					task.spawn(func13, arg2.Callback, v1)
				end
			end
		end

		local tbl26 = {}
		tbl26.__index = tbl26

		function tbl26:Section(arg2)
			local tbl = {
				Text = tostring(arg2):upper(),
				FontFace = font2,
				TextSize = 12,
				TextColor3 = tbl4.dim,
				Size = UDim2.new(1, 0, 0, 26),
				TextYAlignment = Enum.TextYAlignment.Bottom
			}

			num6 = num6 + 1
			tbl.LayoutOrder = num6
			tbl.Parent = self.Page
			return (func25(tbl))
		end

		function tbl26.Note(arg1, arg2)
			local tbl = {
				Text = tostring(arg2),
				RichText = true,
				TextSize = 13,
				TextColor3 = tbl4.sub,
				TextWrapped = true,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y
			}

			num6 = num6 + 1
			tbl.LayoutOrder = num6
			tbl.Parent = arg1.Page
			local v1 = func25(tbl)
			return
				{
					Frame = v1,
					Set = function(_, arg2)
						v1.Text = tostring(arg2)
					end,
				}
		end

		function tbl26:Paragraph(arg2)
			local v1 = func45(self.Page, 0)
			v1.AutomaticSize = Enum.AutomaticSize.Y
			func6(14, 14, 10, 12).Parent = v1
			func7(3).Parent = v1
			tbl23.add(v1, arg2.Title, nil)
			local v2 = func25(
				{
					Text = tostring(arg2.Title or ""),
					FontFace = font1,
					TextSize = 15,
					Size = UDim2.new(1, 0, 0, 18),
					Visible = arg2.Title ~= nil,
					LayoutOrder = 1,
					Parent = v1
				}
			)
			local v3 = func25(
				{
					Text = tostring(arg2.Text or ""),
					RichText = true,
					TextSize = 13,
					TextColor3 = tbl4.sub,
					TextWrapped = true,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					LayoutOrder = 2,
					Parent = v1
				}
			)
			return
				{
					Frame = v1,
					Set = function(_, arg2, arg3)
						v3.Text = tostring(arg2)
						if arg3 then
							v2.Text = tostring(arg3)
							v2.Visible = true
						end
					end,
				}
		end

		function tbl26.Progress(arg1, arg2)
			local v1 = func45(arg1.Page, 0)
			v1.AutomaticSize = Enum.AutomaticSize.Y
			func6(14, 14, 10, 12).Parent = v1
			func7(6).Parent = v1
			tbl23.add(v1, arg2.Title, nil)
			local v2 = func3(
				"Frame",
				{
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 18),
					LayoutOrder = 1,
					Parent = v1
				}
			)
			local v3 = func25(
				{
					Text = tostring(arg2.Title or ""),
					FontFace = font1,
					TextSize = 15,
					Size = UDim2.new(1, -90, 1, 0),
					TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = v2
				}
			)
			local v4 = func25(
				{
					Text = "",
					FontFace = font1,
					TextSize = 14,
					TextColor3 = tbl4.pink,
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.fromScale(1, 0),
					Size = UDim2.new(0, 90, 1, 0),
					TextXAlignment = Enum.TextXAlignment.Right,
					Parent = v2
				}
			)
			local v5 = func3(
				"Frame",
				{
					Size = UDim2.new(1, 0, 0, 8),
					BackgroundColor3 = tbl4.off,
					LayoutOrder = 2,
					Parent = v1
				},
				{(func4(4))}
			)
			local v6 = func3(
				"Frame",
				{
					Size = UDim2.fromScale(0, 1),
					BackgroundColor3 = arg2.Color or tbl4.accent,
					Parent = v5
				},
				{(func4(4))}
			)
			local v7 = func25(
				{
					Text = tostring(arg2.Text or ""),
					RichText = true,
					TextSize = 13,
					TextColor3 = tbl4.sub,
					TextWrapped = true,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					LayoutOrder = 3,
					Visible = (arg2.Text or "") ~= "",
					Parent = v1
				}
			)
			local v8 = arg2.Value or 0
			local v9 = arg2.Max or 1

			local tbl = {
				Frame = v1,
				Set = function(_, arg21, arg3, arg4, arg5)
					local v1 = tonumber(arg21) or v8
					local v2 = tonumber(arg3) or v9
					v8 = v1
					v9 = v2
					local v5 = v9 > 0 and math.clamp(v8 / v9, 0, 1) or 0
					v4.Text = math.floor(v8) .. " / " .. math.floor(v9)
					func9(
						v6,
						0.35,
						{
							Size = UDim2.fromScale(v5, 1),
							BackgroundColor3 = v5 >= 1 and tbl4.good or (arg2.Color or tbl4.accent)
						}
					)

					if arg4 ~= nil then
						local str = tostring(arg4)
						local v10 = tostring(arg4) ~= ""
						v7.Text = str
						v7.Visible = v10
					end

					if arg5 then
						v3.Text = tostring(arg5)
					end
				end,
				SetVisible = function(_, arg2)
					v1.Visible = arg2 ~= false
				end,
			}

			tbl:Set(v8, v9)
			return tbl
		end

		function tbl26:Banner(arg2)
			local tbl = {
				BackgroundColor3 = tbl4.card,
				Size = UDim2.new(1, 0, 0, arg2.Height or 120)
			}
			num6 = num6 + 1
			tbl.LayoutOrder = num6
			tbl.Parent = self.Page
			local v1 = func3("CanvasGroup", tbl, {(func4(10))})
			local v2 = func33(v1, 1, Enum.ScaleType.Crop, true)
			v2.holder.Position = UDim2.fromScale(0.35, 0)
			v2.holder.Size = UDim2.fromScale(0.65, 1)
			local Images = arg2.Images

			if Images == nil then
				Images = arg2.Image
			end

			if Images == nil then
				Images = "splash"
			end

			v2.show(Images, arg2.Fps)
			func3(
				"Frame",
				{
					BackgroundColor3 = tbl4.card,
					BorderSizePixel = 0,
					Size = UDim2.fromScale(0.62, 1),
					ZIndex = 2,
					Parent = v1
				},
				{
					(func3(
						"UIGradient",
						{
							Transparency = NumberSequence.new(
								{
									NumberSequenceKeypoint.new(0, 0),
									NumberSequenceKeypoint.new(0.6, 0),
									NumberSequenceKeypoint.new(1, 1)
								}
							)
						}
					))
				}
			)
			local v3 = func25(
				{
					Text = tostring(arg2.Title or str),
					FontFace = font2,
					TextScaled = true,
					Position = UDim2.fromOffset(18, 16),
					Size = UDim2.new(0.58, 0, 0, 32),
					ZIndex = 3,
					Parent = v1
				}
			)
			func3("UITextSizeConstraint", {MaxTextSize = 28, Parent = v3})
			func25(
				{
					Text = tostring(arg2.Text or ""),
					TextSize = 14,
					TextColor3 = tbl4.sub,
					TextWrapped = true,
					TextYAlignment = Enum.TextYAlignment.Top,
					Position = UDim2.fromOffset(18, 52),
					Size = UDim2.new(0.58, -6, 0, 36),
					ZIndex = 3,
					Parent = v1
				}
			)
			func25(
				{
					Text = tostring(arg2.Foot or ""),
					TextSize = 12,
					TextColor3 = tbl4.pink,
					Position = UDim2.fromOffset(18, 92),
					Size = UDim2.new(0.58, 0, 0, 16),
					ZIndex = 3,
					Parent = v1
				}
			)
			func30(v1, 14, 4)
			return
				{
					Frame = v1,
					SetImages = function(_, arg2, arg3)
						v2.show(arg2, arg3)
					end,
				}
		end

		local v67
		local tbl27 = {}

		function tbl26:Toggle(arg2)
			local v1 = func18(arg2.Flag, arg2.Default == true)
			local v2 = func45(self.Page, arg2.Desc and 56 or 44)
			local v3 = arg2.NoKey ~= true and tbl5.ToggleKeys ~= false
			func46(v2, arg2.Title, arg2.Desc, v3 and 112 or 46)
			local v4 = func3(
				"Frame",
				{
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -14, 0.5, 0),
					Size = UDim2.fromOffset(42, 24),
					BackgroundColor3 = tbl4.off,
					Parent = v2
				},
				{(func4(12))}
			)
			local v5
			local v6

			if v3 then
				v5 = func18(v1 .. "_key", "None")
				v6 = func26(
					{
						Text = "",
						TextSize = 12,
						AnchorPoint = Vector2.new(1, 0.5),
						Position = UDim2.new(1, -64, 0.5, 0),
						Size = UDim2.fromOffset(52, 32),
						ZIndex = 3,
						Parent = v2
					},
					{(func4(8))}
				)
				local num = 0

				local function func()
					local v1 = tbl6[v5]
					v6.Text =
						v67 == v5 and "key…"
							or ((v1 == nil or v1 == "None") and "⚙" or tostring(v1))
				end

				func29(
					v6,
					function()
						v67 = v5
						num = num + 1
						local v1 = num
						func()
						task.delay(
							5,
							function()
								if v67 == v5 and v1 == num then
									v67 = nil
									func2("__capture")
								end
							end
						)
					end
				)
				func1(v5, func)
				tbl8.__capture = tbl8.__capture or {}
				table.insert(tbl8.__capture, func)
				func()
				table.insert(
					tbl27,
					{
						flag = v5,
						fn = function()
							func14(v1, not tbl6[v1])
						end,
					}
				)
			end

			local v7 = func3(
				"Frame",
				{
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 3, 0.5, 0),
					Size = UDim2.fromOffset(18, 18),
					BackgroundColor3 = Color3.new(1, 1, 1),
					Parent = v4
				},
				{(func4(9))}
			)
			local v8 = func3(
				"TextButton",
				{Text = "", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = v2}
			)

			local function func5(arg1)
				local v2 = tbl6[v1]
				local v3 = arg1 == true and 0 or 0.18
				func9(v4, v3, {BackgroundColor3 = v2 and tbl4.accent or tbl4.off})
				func9(
					v7,
					v3 * 1.6,
					{Position = v2 and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)},
					Enum.EasingStyle.Back
				)
			end

			func29(
				v8,
				function()
					func14(v1, not tbl6[v1])
				end,
				"toggle"
			)
			func47(v2, v8)
			func1(
				v1,
				function()
					func5(false)
				end
			)
			func5(true)
			func49(v1, arg2)
			return (func48(v1, v2))
		end

		function tbl26:Slider(arg2)
			local v1 = arg2.Min or 0
			local v2 = arg2.Max or 100
			local v3 = arg2.Step or 1
			local v4 =
				v3 < 1 and math.max(0, math.ceil(-math.log10(v3) - 1.0000000000000001e-09)) or 0
			local v6 = func18(arg2.Flag, math.clamp(arg2.Default or v1, v1, v2))
			local v7 = func45(self.Page, 60)
			func46(v7, arg2.Title, arg2.Desc, 210)
			local v8 = func25(
				{
					Text = "",
					FontFace = font1,
					TextSize = 14,
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.new(1, -14, 0, 9),
					Size = UDim2.fromOffset(80, 18),
					TextXAlignment = Enum.TextXAlignment.Right,
					Parent = v7
				}
			)
			local v9 = func3(
				"Frame",
				{
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.new(1, -16, 0, 38),
					Size = UDim2.fromOffset(190, 6),
					BackgroundColor3 = tbl4.off,
					Parent = v7
				},
				{(func4(3))}
			)
			local v10 = func3(
				"Frame",
				{Size = UDim2.fromScale(0, 1), BackgroundColor3 = tbl4.accent, Parent = v9},
				{(func4(3))}
			)
			local v11 = func3(
				"Frame",
				{
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0, 0.5),
					Size = UDim2.fromOffset(14, 14),
					BackgroundColor3 = Color3.new(1, 1, 1),
					Parent = v9
				},
				{(func4(7))}
			)
			local v12 = func3(
				"TextButton",
				{
					Text = "",
					BackgroundTransparency = 1,
					Position = UDim2.new(0, -8, 0.5, -12),
					Size = UDim2.new(1, 16, 0, 24),
					Parent = v9
				}
			)
			local flag = false

			local function func(arg1)
				local v5 = math.clamp((arg1 - v9.AbsolutePosition.X) / v9.AbsoluteSize.X, 0, 1)
				local floor = math.floor
				local v7 = v1 + (v2 - v1) * v5
				local v8 = floor(v7 / v3 + 0.5) * v3
				local num = tonumber(string.format("%." .. v4 .. "f", math.clamp(v8, v1, v2)))
				func14(v6, num)
			end

			local connection = v12.MouseButton1Down:Connect(function(x)
				flag = true
				func(x)
			end)
			table.insert(tbl10, connection)
			local connection1 = v5.InputChanged:Connect(function(input)
				if
					flag
						and (input.UserInputType == Enum.UserInputType.MouseMovement
							or input.UserInputType == Enum.UserInputType.Touch)
				then
					func(input.Position.X)
				end
			end)
			table.insert(tbl10, connection1)
			local connection2 = v5.InputEnded:Connect(function(input)
				if
					input.UserInputType == Enum.UserInputType.MouseButton1
						or input.UserInputType == Enum.UserInputType.Touch
				then
					flag = false
				end
			end)
			table.insert(tbl10, connection2)

			local function func1()
				local v3 = tonumber(tbl6[v6]) or v1
				local v5 = math.clamp((v3 - v1) / (v2 - v1), 0, 1)
				v10.Size = UDim2.fromScale(v5, 1)
				v11.Position = UDim2.fromScale(v5, 0.5)
				v8.Text = string.format("%." .. v4 .. "f", v3) .. (arg2.Suffix or "")
			end

			tbl8[v6] = tbl8[v6] or {}
			table.insert(tbl8[v6], func1)
			func1()
			func49(v6, arg2)
			return (func48(v6, v7))
		end

		local function func50(arg1)
			local tbl = {}

			for _, v1 in ipairs(arg1 or {}) do
				if type(v1) == "table" then
					if v1.Section then
						table.insert(tbl, {section = v1.Section})
					else
						local Value = v1.Value

						if Value == nil then
							Value = v1.Label
						end

						table.insert(
							tbl,
							{
								value = Value,
								label = v1.Label or tostring(Value),
								sub = v1.Sub,
								search = v1.Search,
								disabled = v1.Disabled
							}
						)
					end
				else
					table.insert(tbl, {value = v1, label = tostring(v1)})
				end
			end

			return tbl
		end

		function tbl26:Dropdown(arg2)
			local function func()
				local Options = arg2.Options

				if type(Options) == "function" then
					Options = Options()
				end

				return (func50(Options))
			end

			local Default = arg2.Default

			if Default == nil then
				if arg2.Multi then
					Default = {}
				elseif arg2.Placeholder then
					Default = ""
				else
					for _, v1 in ipairs((func())) do
						if v1.value ~= nil then
							Default = v1.value
							break
						end
					end
					if Default == nil then
						Default = ""
					end
				end
			end

			local v2 = func18(arg2.Flag, Default)
			local v3 = func45(self.Page, arg2.Desc and 56 or 44)
			local v4 = arg2.Width or 190
			func46(v3, arg2.Title, arg2.Desc, v4 + 6)

			local tbl = {
				Text = "",
				TextSize = 14,
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -12, 0.5, 0),
				Size = UDim2.fromOffset(v4, 32)
			}

			tbl.TextXAlignment = Enum.TextXAlignment.Left
			tbl.TextTruncate = Enum.TextTruncate.AtEnd
			tbl.Parent = v3
			local v5 = func26(tbl, {func4(8), (func6(12, 28, 0, 0))})
			func32(v5, tbl4.sub, UDim2.new(1, 14, 0.5, 0))

			local function func1(arg1)
				for _, v1 in ipairs((func())) do
					if v1.value == arg1 then
						return v1.label
					end
				end
				return tostring(arg1)
			end

			local function func2(arg1)
				local v1 = tbl6[v2]

				if arg2.Multi then
					return type(v1) == "table" and table.find(v1, arg1) ~= nil
				end

				return v1 == arg1
			end

			local function func3()
				local v1 = tbl6[v2]
				local v6

				if arg2.Multi then
					local tbl = {}
					::leakd_lp45230_0::

					for _, v3 in ipairs(type(v1) == "table" and v1 or {}) do
						local insert = table.insert

						for _, v4 in ipairs((func())) do
							if v4.value == v3 then
								insert(tbl, v4.label)
								goto leakd_lp45230_0
							end
						end

						insert(tbl, tostring(v3))
					end

					v6 = #tbl > 0 and table.concat(tbl, ", ") or nil
				else
					v6 = v1 ~= nil and v1 ~= "" and func1(v1) or nil
				end

				v5.Text = v6 or (arg2.Placeholder or "Select…")
				v5.TextColor3 = v6 and tbl4.text or tbl4.dim
			end

			local function func5(arg1)
				local v1 = func()

				if #v1 == 0 then
					v1 = {{label = "Nothing here yet", disabled = true}}
				end

				local Search = arg2.Search

				if Search == nil then
					Search = #v1 > 8
				end

				tbl18.open(
					v5,
					v1,
					func2,
					function(arg1)
						if arg1 == nil then
							return
						end
						if arg2.Multi then
							local tbl = {}

							for _, v1 in ipairs(type(tbl6[v2]) == "table" and tbl6[v2] or {}) do
								if v1 ~= arg1 then
									table.insert(tbl, v1)
								end
							end

							if not func2(arg1) then
								table.insert(tbl, arg1)
							end

							local v3 = tbl18.canvas()
							func14(v2, tbl)
							task.defer(func5, v3)
						else
							func14(v2, arg1)
						end
					end,
					{search = Search, width = arg2.ListWidth, canvas = arg1}
				)
			end

			func29(
				v5,
				function()
					func5()
				end
			)
			tbl8[v2] = tbl8[v2] or {}
			table.insert(tbl8[v2], func3)
			func3()
			func49(v2, arg2)
			return
				(func48(
					v2,
					v3,
					{
						Refresh = function(_, options)
							if options ~= nil then
								arg2.Options = options
							end
							func3()
						end,
					}
				))
		end

		function tbl26:Keybind(arg2)
			local v1 = func18(arg2.Flag, arg2.Default or "None")
			local v2 = func45(self.Page, arg2.Desc and 56 or 44)
			func46(v2, arg2.Title, arg2.Desc, 130)
			local v3 = func26(
				{
					Text = "",
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -12, 0.5, 0),
					Size = UDim2.fromOffset(124, 32),
					Parent = v2
				},
				{(func4(8))}
			)

			local function func()
				v3.Text = v67 == v1 and "Press a key…" or tostring(tbl6[v1])
			end

			local num = 0
			func29(
				v3,
				function()
					v67 = v1
					num = num + 1
					local v2 = num
					func()
					task.delay(
						5,
						function()
							if v67 == v1 and v2 == num then
								v67 = nil
								func2("__capture")
							end
						end
					)
				end
			)
			tbl8[v1] = tbl8[v1] or {}
			table.insert(tbl8[v1], func)
			tbl8.__capture = tbl8.__capture or {}
			table.insert(tbl8.__capture, func)
			func()

			if arg2.Callback then
				table.insert(tbl27, {flag = v1, fn = arg2.Callback})
			end

			if arg2.Changed then
				func1(v1, arg2.Changed)
			end

			return (func48(v1, v2))
		end

		function tbl26.Input(arg1, arg2)
			local v1 = func18(
				arg2.Flag,
				arg2.Default ~= nil and arg2.Default or (arg2.Numeric and 0 or "")
			)
			local v2 = func45(arg1.Page, arg2.Desc and 56 or 44)
			local v3 = arg2.Width or 150
			func46(v2, arg2.Title, arg2.Desc, v3)
			local v4 = func3(
				"Frame",
				{
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -12, 0.5, 0),
					Size = UDim2.fromOffset(v3, 32),
					BackgroundColor3 = tbl4.elem,
					Parent = v2
				},
				{(func4(8))}
			)

			local tbl = {
				BackgroundTransparency = 1,
				Text = tostring(tbl6[v1]),
				PlaceholderText = arg2.Placeholder or "",
				PlaceholderColor3 = tbl4.dim,
				TextColor3 = tbl4.text,
				FontFace = font,
				TextSize = 14,
				ClearTextOnFocus = arg2.ClearOnFocus == true
			}

			tbl.TextXAlignment = Enum.TextXAlignment.Left
			tbl.TextTruncate = Enum.TextTruncate.AtEnd
			tbl.Size = UDim2.new(1, -20, 1, 0)
			tbl.Position = UDim2.fromOffset(10, 0)
			tbl.Parent = v4
			local v5 = func3("TextBox", tbl)
			local connection = v5.FocusLost:Connect(function()
				if arg2.Numeric then
					local num = tonumber(v5.Text)
					if num then
						func14(v1, num)
					else
						v5.Text = tostring(tbl6[v1])
					end
				else
					func14(v1, v5.Text)
				end
			end)
			table.insert(tbl10, connection)
			func1(
				v1,
				function()
					v5.Text = tostring(tbl6[v1])
				end
			)
			func49(v1, arg2)
			return (func48(v1, v2, {Box = v5}))
		end

		function tbl26:Button(arg2)
			local v1 = func45(self.Page, arg2.Desc and 56 or 44)
			func46(v1, arg2.Title or arg2.Text, arg2.Desc, 150)
			local v2, v3 = func26(
				{
					Text = tostring(arg2.Text or "Run"),
					TextSize = 14,
					BackgroundColor3 = arg2.Color or tbl4.accentDim,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -12, 0.5, 0),
					Size = UDim2.fromOffset(0, 32),
					AutomaticSize = Enum.AutomaticSize.X,
					Parent = v1
				},
				{func4(8), (func6(16, 16, 0, 0))}
			)
			func29(
				v2,
				function()
					if arg2.Callback then
						task.spawn(func13, arg2.Callback, v2)
					end
				end
			)
			return
				{
					Frame = v1,
					Button = v2,
					SetText = function(_, arg2)
						v2.Text = tostring(arg2)
					end,
					SetColor = function(_, arg2)
						v3(arg2)
					end,
					SetVisible = function(_, arg2)
						v1.Visible = arg2 ~= false
					end,
				}
		end

		function tbl26:Collapsible(arg2)
			local v1 = func45(self.Page, 0)
			v1.AutomaticSize = Enum.AutomaticSize.Y
			func7(0).Parent = v1
			local v2 = func3(
				"TextButton",
				{
					Text = "",
					AutoButtonColor = false,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 46),
					LayoutOrder = 1,
					Parent = v1
				}
			)
			func25(
				{
					Text = tostring(arg2.Title or "✉  update logs"),
					FontFace = font1,
					TextSize = 15,
					Position = UDim2.fromOffset(14, 0),
					Size = UDim2.new(1, -60, 1, 0),
					TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = v2
				}
			)
			local v3 = func32(v2, tbl4.sub, UDim2.new(1, -24, 0.5, 0))
			local v4 = func25(
				{
					Text = tostring(arg2.Text or ""),
					RichText = true,
					TextSize = 13,
					TextColor3 = tbl4.sub,
					TextWrapped = true,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					Visible = arg2.Open == true,
					LayoutOrder = 2,
					Parent = v1
				}
			)
			func6(14, 14, 0, 14).Parent = v4
			v3.Rotation = v4.Visible and 0 or -90

			local function func(visible)
				v4.Visible = visible
				func9(v3, 0.2, {Rotation = visible and 0 or -90})
			end

			func29(
				v2,
				function()
					func(not v4.Visible)
				end
			)
			func47(v1, v2)
			return
				{
					Frame = v1,
					Body = v4,
					Set = function(_, arg2)
						v4.Text = tostring(arg2)
					end,
					SetOpen = function(_, arg2)
						func(arg2 ~= false)
					end,
				}
		end

		function tbl26:Link(arg2)
			local v1 = arg2.Copy or arg2.Text
			local v2 = func45(self.Page, 0)
			v2.AutomaticSize = Enum.AutomaticSize.Y
			func6(14, 14, 10, 12).Parent = v2
			func7(2).Parent = v2
			local v3 = func3(
				"Frame",
				{
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 32),
					LayoutOrder = 1,
					Parent = v2
				},
				{(func8(8))}
			)

			local tbl = {
				Text = tostring(arg2.Text or v1),
				FontFace = font1,
				TextSize = 15,
				TextColor3 = tbl4.accent,
				BackgroundTransparency = 1,
				AutoButtonColor = false,
				Size = UDim2.fromOffset(0, 32)
			}

			tbl.TextTruncate = Enum.TextTruncate.AtEnd
			tbl.AutomaticSize = Enum.AutomaticSize.X
			tbl.LayoutOrder = 1
			tbl.Parent = v3
			local v4 = func3("TextButton", tbl)
			func3("UISizeConstraint", {MaxSize = Vector2.new(X - 176 - 160, 32), Parent = v4})
			local v5 = arg2.Button or "♡ copy"
			local v6 = func26(
				{
					Text = v5,
					TextSize = 13,
					BackgroundColor3 = tbl4.elem,
					Size = UDim2.fromOffset(84, 30),
					LayoutOrder = 2,
					Parent = v3
				},
				{(func4(8))}
			)
			local v7 = func3(
				"TextButton",
				{
					Text = tostring(arg2.Hint or "↑ click to copy"),
					FontFace = font,
					TextSize = 13,
					TextColor3 = tbl4.sub,
					BackgroundTransparency = 1,
					AutoButtonColor = false,
					Size = UDim2.fromOffset(0, 18),
					AutomaticSize = Enum.AutomaticSize.X,
					LayoutOrder = 2,
					Parent = v2
				}
			)

			local function func()
				local v2

				if v12 then
					v2 = pcall(v12, tostring(v1))
				else
					v2 = false
				end

				if v2 then
					tbl5:Toast(arg2.Toast or "copied ♡")
					v6.Text = "★ copied"
					task.delay(
						1.5,
						function()
							v6.Text = v5
						end
					)
				else
					tbl5:Toast("ur exec cant copy to clipboard, its " .. tostring(v1), "error")
				end
			end

			func29(v4, func)
			func29(v6, func)
			func29(v7, func)
			return {Frame = v2}
		end

		function tbl26:Profile(arg2)
			local tbl = {
				BackgroundColor3 = tbl4.card,
				BackgroundTransparency = 0.12,
				Size = UDim2.new(1, 0, 0, 84)
			}

			num6 = num6 + 1
			tbl.LayoutOrder = num6
			tbl.Parent = self.Page
			local v1 = func3("Frame", tbl, {func4(10), (func5(0.9))})

			local tbl1 = {
				BackgroundColor3 = tbl4.elem,
				Image = "",
				ScaleType = Enum.ScaleType.Crop,
				Position = UDim2.fromOffset(14, 12),
				Size = UDim2.fromOffset(60, 60),
				Parent = v1
			}

			local v4 = func3("UICorner", {CornerRadius = UDim.new(1, 0)})
			local v5 = func3(
				"ImageLabel",
				tbl1,
				{v4, (func3("UIStroke", {Color = tbl4.pink, Thickness = 2, Transparency = 0.15}))}
			)
			local v6 = func3(
				"Frame",
				{
					BackgroundColor3 = tbl4.off,
					AnchorPoint = Vector2.new(1, 1),
					Position = UDim2.fromOffset(76, 74),
					Size = UDim2.fromOffset(16, 16),
					ZIndex = 3,
					Parent = v1
				},
				{
					func3("UICorner", {CornerRadius = UDim.new(1, 0)}),
					(func3("UIStroke", {Color = tbl4.card, Thickness = 3}))
				}
			)
			local str = tostring(arg2.User or "")
			local v7 = func25(
				{
					Text = str .. " ♡",
					FontFace = font2,
					TextSize = 19,
					Position = UDim2.fromOffset(88, 12),
					Size = UDim2.new(1, -100, 0, 24),
					TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = v1
				}
			)
			local v8 = arg2.Text and "  ·  " .. tostring(arg2.Text) or ""
			local v9 = func25(
				{
					Text = "@" .. str .. v8,
					TextSize = 13,
					TextColor3 = tbl4.sub,
					Position = UDim2.fromOffset(88, 36),
					Size = UDim2.new(1, -100, 0, 16),
					TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = v1
				}
			)
			local v10 = func25(
				{
					Text = "checking…",
					FontFace = font2,
					TextSize = 14,
					TextColor3 = tbl4.dim,
					Position = UDim2.fromOffset(88, 55),
					Size = UDim2.new(1, -100, 0, 18),
					Parent = v1
				}
			)

			local tbl2 = {
				[0] = {"offline (っ˘ω˘ς)", "off"},
				[1] = {"online ♡", "good"},
				[2] = {"in a game ★", "accent"},
				[3] = {"in studio ⚙", Color3.fromRGB(255, 196, 110)},
				[4] = {"offline (っ˘ω˘ς)", "off"}
			}

			local num = tonumber(arg2.User)

			local function func1()
				num = num or v2:GetUserIdFromNameAsync(str)

				if v5.Image == "" then
					v5.Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(num)
				end

				local ok, result = pcall(function()
					return game:GetService("UserService"):GetUserInfosByUserIdsAsync({num})
				end)

				if ok and result[1] then
					v7.Text = result[1].DisplayName .. " ♡"
					v9.Text = "@" .. result[1].Username .. v8
				end

				if not v13 or __RukiHttp.blocking then
					v10.Text = ""
					return
				end

				local v1, v4 = func(
					{
						Url = "https://presence.roblox.com/v1/presence/users",
						Method = "POST",
						Headers = {["Content-Type"] = "application/json"},
						Body = '{"userIds":[' .. num .. "]}"
					}
				)
				local ok1, result1 = pcall(function()
					return v3:JSONDecode(v4.Body).userPresences[1].userPresenceType
				end)

				if v1 and ok1 then
					local v11 = tbl2[result1] or tbl2[0]
					local v12 = type(v11[2]) == "string" and tbl4[v11[2]] or v11[2]
					v10.Text = v11[1]
					v10.TextColor3 = v12
					v6.BackgroundColor3 = v12
				end
			end

			task.spawn(function()
				while v1.Parent and flag do
					if not pcall(func1) and v10.Text == "checking…" then
						v10.Text = ""
					end

					if __RukiHttp.blocking then
						break
					end

					task.wait(60)
				end
			end)
			return {Frame = v1}
		end

		function tbl26:MessageBox(arg2)
			local v1 = arg2.Max or 500
			local v2 = func45(self.Page, 0)
			v2.AutomaticSize = Enum.AutomaticSize.Y
			func6(14, 14, 12, 12).Parent = v2
			func7(8).Parent = v2

			if arg2.Text then
				func25(
					{
						Text = tostring(arg2.Text),
						TextSize = 13,
						TextColor3 = tbl4.sub,
						TextWrapped = true,
						Size = UDim2.new(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						LayoutOrder = 1,
						Parent = v2
					}
				)
			end

			local v3 = func3(
				"Frame",
				{
					BackgroundColor3 = tbl4.elem,
					Size = UDim2.new(1, 0, 0, arg2.Height or 92),
					LayoutOrder = 2,
					Parent = v2
				},
				{func4(10), (func6(12, 12, 9, 9))}
			)

			local tbl = {
				Text = "",
				PlaceholderText = arg2.Placeholder or "type here…",
				MultiLine = true,
				TextWrapped = true,
				ClearTextOnFocus = false,
				BackgroundTransparency = 1,
				FontFace = font,
				TextSize = 14,
				TextColor3 = tbl4.text,
				PlaceholderColor3 = tbl4.dim
			}

			tbl.TextXAlignment = Enum.TextXAlignment.Left
			tbl.TextYAlignment = Enum.TextYAlignment.Top
			tbl.Size = UDim2.fromScale(1, 1)
			tbl.Parent = v3
			local v4 = func3("TextBox", tbl)
			local v5 = func3(
				"Frame",
				{
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 32),
					LayoutOrder = 3,
					Parent = v2
				}
			)
			local v6 = func25(
				{
					Text = "0 / " .. v1,
					TextSize = 12,
					TextColor3 = tbl4.dim,
					Size = UDim2.new(0.6, 0, 1, 0),
					Parent = v5
				}
			)
			local v7 = arg2.Button or "send ♡"
			local v8 = func26(
				{
					Text = v7,
					BackgroundColor3 = tbl4.accentDim,
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.fromScale(1, 0),
					Size = UDim2.fromOffset(110, 32),
					Parent = v5
				},
				{(func4(10))}
			)

			if arg2.Foot then
				func25(
					{
						Text = tostring(arg2.Foot),
						TextSize = 12,
						TextColor3 = tbl4.dim,
						TextWrapped = true,
						Size = UDim2.new(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						LayoutOrder = 4,
						Parent = v2
					}
				)
			end

			local connection = v4:GetPropertyChangedSignal("Text")
				:Connect(function()
					local v2 = utf8.len(v4.Text) or #v4.Text

					if v2 > v1 then
						local v3 = utf8.offset(v4.Text, v1 + 1)
						v4.Text = v3 and v4.Text:sub(1, v3 - 1) or v4.Text:sub(1, v1)
						return
					end

					v6.Text = v2 .. " / " .. v1
				end)
			table.insert(tbl10, connection)
			local v9 = -math.huge
			local flag = false
			func29(
				v8,
				function()
					local v1 = func12(v4.Text)

					if #v1 < 3 then
						tbl5:Toast("write a lil more first", "error")
						return
					end

					local v2 = (arg2.Cooldown or 0) - (os.clock() - v9)

					if v2 > 0 then
						tbl5:Toast(
							("wait %ds before sending another one"):format(math.ceil(v2)),
							"error"
						)
						return
					end

					if flag or not arg2.Callback then
						return
					end

					local v3 = os.clock()
					flag = true
					v9 = v3
					v8.Text = "Sending…"
					task.spawn(function()
						local ok, result, result1 = pcall(arg2.Callback, v1)
						flag = false
						v8.Text = v7

						if ok and result ~= false then
							v4.Text = ""
							tbl5:Toast(type(result) == "string" and result or "sent!! thank u ♡")
						else
							v9 = -math.huge
							tbl5:Toast(
								"couldnt send it ("
									.. tostring(ok and (result1 or "?") or result) .. ")",
								"error"
							)
						end
					end)
				end
			)
			return {Frame = v2, Box = v4}
		end

		function tbl5:Tab(arg2, arg3, arg4)
			local tbl = {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.fromScale(1, 1),
				CanvasSize = UDim2.new()
			}

			tbl.AutomaticCanvasSize = Enum.AutomaticSize.Y
			tbl.ScrollBarThickness = 3
			tbl.ScrollBarImageColor3 = tbl4.dim
			tbl.ScrollingDirection = Enum.ScrollingDirection.Y
			tbl.Visible = false
			tbl.Parent = v55
			local v1 = func3("ScrollingFrame", tbl, {func6(18, 18, 12, 18), (func7(8))})
			local v2 = #tbl22
			local v3 = func3(
				"TextButton",
				{
					Text = "",
					AutoButtonColor = false,
					BackgroundColor3 = tbl4.accent,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 38),
					LayoutOrder = v2,
					Parent = v49
				},
				{(func4(8))}
			)
			local v4 = func25(
				{
					Text = arg3 or "✿",
					FontFace = func23(arg3) or font2,
					TextSize = arg3 == "✊" and 30 or func23(arg3) and 20 or 17,
					TextColor3 = tbl4.sub,
					Position = UDim2.fromOffset(10, 0),
					Size = UDim2.new(0, 24, 1, 0),
					TextXAlignment = Enum.TextXAlignment.Center,
					Parent = v3
				}
			)
			local v5 = func25(
				{
					Text = tostring(arg2),
					FontFace = typeof(arg4) == "Font" and arg4 or font1,
					TextScaled = true,
					TextColor3 = tbl4.sub,
					Position = UDim2.fromOffset(44, 0),
					Size = UDim2.new(1, -50, 1, 0),
					Visible = not tbl6._compact,
					Parent = v3
				}
			)
			func3("UITextSizeConstraint", {MaxTextSize = 15, MinTextSize = 8, Parent = v5})
			local v6 = setmetatable(
				{
					Name = tostring(arg2),
					Page = v1,
					TabButton = v3,
					text = v5,
					icon = v4,
					order = v2
				},
				tbl26
			)
			local connection = v3.MouseEnter:Connect(function()
				if v66 ~= v6 then
					func9(v3, 0.15, {BackgroundTransparency = 0.94})
					func9(v4, 0.3, {Rotation = -12}, Enum.EasingStyle.Back)
				end
			end)
			table.insert(tbl10, connection)
			local connection1 = v3.MouseLeave:Connect(function()
				func9(v3, 0.15, {BackgroundTransparency = 1})
				func9(v4, 0.3, {Rotation = 0}, Enum.EasingStyle.Back)
			end)
			table.insert(tbl10, connection1)
			func29(
				v3,
				function()
					func43(v6)
				end
			)
			table.insert(tbl22, v6)

			if not v66 then
				func43(v6)
			end

			return v6
		end

		function tbl26.Select(arg1)
			func43(arg1)
		end

		function tbl5:SelectTab(arg2)
			local v1 = arg2

			if type(arg2) == "string" then
				for _, v2 in ipairs(tbl22) do
					if v2.Name == arg2 then
						v1 = v2
						break
					end
				end
			end

			if type(v1) == "table" then
				func43(v1)
			end
		end

		tbl5.Tabs = tbl22
		local v58 = func3(
			"ImageButton",
			{
				Name = "F",
				AutoButtonColor = false,
				Image = "",
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Size = UDim2.fromOffset(64, 64),
				Visible = false,
				ZIndex = 35,
				Parent = v25
			}
		)
		local v59 = func3(
			"ImageLabel",
			{
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromScale(1, 1),
				ScaleType = Enum.ScaleType.Fit,
				ZIndex = 36,
				Parent = v58
			}
		)
		local v60 = func3("UICorner", {Parent = v59})
		local v61 = v6:Create(
			v59,
			TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
			{Position = UDim2.new(0.5, 0, 0.5, -3)}
		)

		local function func51()
			local _btnSize = tbl6._btnSize
			local _btnShape = tbl6._btnShape
			local v2 = _btnShape == "No background"
			v58.Size = UDim2.fromOffset(_btnSize, _btnSize)
			v60.CornerRadius =
				_btnShape == "Circle" and UDim.new(1, 0)
					or (_btnShape == "Rounded" and UDim.new(0.28, 0) or UDim.new(0, 0))
			v59.Image =
				v2 and func16(v1.ButtonBareImage or "button") or func16(v1.ButtonImage or v17)
			v59.Size = v2 and UDim2.new(1, -6, 1, -6) or UDim2.fromScale(1, 1)

			if v2 then
				v61:Play()
			else
				v61:Cancel()
				v59.Position = UDim2.fromScale(0.5, 0.5)
			end

			v58.Visible = tbl6._btn == "Always" or tbl6._btn == "Auto" and v11
			local AbsoluteSize = v25.AbsoluteSize
			local v3 = tbl6._btnX >= 0 and tbl6._btnX or AbsoluteSize.X - _btnSize / 2 - 18
			local v4 = tbl6._btnY >= 0 and tbl6._btnY or math.floor(AbsoluteSize.Y * 0.42)
			v58.Position = UDim2.fromOffset(
				math.clamp(v3, _btnSize / 2, math.max(_btnSize / 2, AbsoluteSize.X - _btnSize / 2)),
				math.clamp(v4, _btnSize / 2, math.max(_btnSize / 2, AbsoluteSize.Y - _btnSize / 2))
			)
		end

		for _, v62 in ipairs({"_btnSize", "_btnShape", "_btn", "_btnX", "_btnY"}) do
			tbl8[v62] = tbl8[v62] or {}
			table.insert(tbl8[v62], func51)
		end

		local connection14 = v25:GetPropertyChangedSignal("AbsoluteSize"):Connect(func51)
		table.insert(tbl10, connection14)
		func51()
		tbl5.FloatingButton = v58
		local v68
		local v69
		local vector2
		local flag4 = false

		local function func52(arg1)
			return
				arg1.UserInputType == Enum.UserInputType.MouseButton1
					or arg1.UserInputType == Enum.UserInputType.Touch
		end

		local connection15 = v58.InputBegan:Connect(function(input)
			if not func52(input) then
				return
			end

			v68 = input
			flag4 = false
			v69 = v58.AbsolutePosition - v25.AbsolutePosition + v58.AbsoluteSize / 2
			vector2 = Vector2.new(input.Position.X, input.Position.Y)
			func9(v58, 0.1, {Size = UDim2.fromOffset(tbl6._btnSize * 0.9, tbl6._btnSize * 0.9)})
		end)
		table.insert(tbl10, connection15)
		local connection16 = v5.InputChanged:Connect(function(input)
			if not v68 then
				return
			end

			if
				input.UserInputType ~= Enum.UserInputType.MouseMovement
					and input.UserInputType ~= Enum.UserInputType.Touch
			then
				return
			end

			local v1 = Vector2.new(input.Position.X, input.Position.Y) - vector2

			if not flag4 and v1.Magnitude > 8 then
				flag4 = true
			end

			if flag4 and not tbl6._btnLocked then
				local AbsoluteSize = v25.AbsoluteSize
				local v2 = tbl6._btnSize / 2
				local v3 = v69 + v1
				v58.Position = UDim2.fromOffset(
					math.clamp(v3.X, v2, AbsoluteSize.X - v2),
					math.clamp(v3.Y, v2, AbsoluteSize.Y - v2)
				)
			end
		end)
		table.insert(tbl10, connection16)
		local connection17 = v5.InputEnded:Connect(function(input)
			if not v68 or not func52(input) then
				return
			end

			v68 = nil
			func9(
				v58,
				0.15,
				{Size = UDim2.fromOffset(tbl6._btnSize, tbl6._btnSize)},
				Enum.EasingStyle.Back
			)
			local Magnitude = (Vector2.new(input.Position.X, input.Position.Y) - vector2).Magnitude

			if flag4 and not tbl6._btnLocked then
				local v1 = math.floor(v58.Position.X.Offset)
				local v2 = math.floor(v58.Position.Y.Offset)
				func14("_btnX", v1)
				func14("_btnY", v2)
			elseif not flag4 or Magnitude < 40 then
				func38(not flag3)
			end
		end)
		table.insert(tbl10, connection17)

		local tbl28 = {
			isOpen = false,
			hist = {},
			moved = false,
			listUp = false,
			user = {},
			builtin = {},
			showAll = false,
			suggestions = {},
			sel = 1,
			rows = {}
		}

		tbl5.Commands = tbl28

		function tbl5:Command(arg2)
			local tbl = {
				name = tostring(arg2.Name):lower(),
				alias = arg2.Alias and tostring(arg2.Alias):lower(),
				arg = arg2.Arg,
				icon = arg2.Icon or "✿",
				desc = arg2.Desc or "",
				flag = arg2.Flag,
				options = arg2.Options,
				fn = arg2.Callback
			}

			if tbl.flag and not tbl.arg then
				tbl.arg = "on|off"
			end

			if tbl.options and not tbl.arg then
				tbl.arg = "<pick>"
			end

			table.insert(tbl28.user, tbl)
			return tbl
		end

		if v1.CommandBar then
			local v63 = type(v1.CommandBar) == "table" and v1.CommandBar or {}
			tbl28.bar = func3(
				"Frame",
				{
					Name = "C",
					AnchorPoint = Vector2.new(0.5, 0),
					Position = UDim2.new(0.5, 0, 0, -80),
					Size = UDim2.fromOffset(580, 52),
					BackgroundColor3 = tbl4.popup,
					BackgroundTransparency = 0.04,
					Visible = false,
					ZIndex = 45,
					Parent = v25
				},
				{(func4(14))}
			)
			tbl28.grad = func3(
				"UIGradient",
				{
					Color = ColorSequence.new(
						{
							ColorSequenceKeypoint.new(0, tbl4.accent),
							ColorSequenceKeypoint.new(0.5, tbl4.pink),
							ColorSequenceKeypoint.new(1, tbl4.accent)
						}
					)
				}
			)
			func3(
				"UIStroke",
				{
					Color = Color3.new(1, 1, 1),
					Transparency = 0.25,
					Thickness = 1.6,
					Parent = tbl28.bar
				},
				{tbl28.grad}
			)
			tbl28.icon = func3(
				"ImageLabel",
				{
					BackgroundColor3 = tbl4.elem,
					Image = func16(v17),
					ScaleType = Enum.ScaleType.Crop,
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 8, 0.5, 0),
					Size = UDim2.fromOffset(36, 36),
					ZIndex = 46,
					Parent = tbl28.bar
				},
				{
					func3("UICorner", {CornerRadius = UDim.new(1, 0)}),
					(func3("UIStroke", {Color = tbl4.pink, Thickness = 1.5, Transparency = 0.25}))
				}
			)
			tbl28.state = func3(
				"TextButton",
				{
					Text = "",
					FontFace = font2,
					TextSize = 13,
					TextColor3 = tbl4.bg,
					BackgroundColor3 = tbl4.accent,
					AutoButtonColor = false,
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -10, 0.5, 0),
					Visible = false,
					Size = UDim2.fromOffset(66, 26),
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 49,
					Parent = tbl28.bar
				},
				{(func4(9))}
			)
			tbl28.box = func3(
				"TextBox",
				{
					Text = "",
					PlaceholderText = v63.Placeholder or "✿ type a command… (help)",
					ClearTextOnFocus = false,
					BackgroundTransparency = 1,
					FontFace = font,
					TextSize = 17,
					TextColor3 = tbl4.text,
					PlaceholderColor3 = tbl4.dim,
					TextXAlignment = Enum.TextXAlignment.Left,
					Position = UDim2.fromOffset(54, 0),
					Size = UDim2.new(1, -136, 1, 0),
					ZIndex = 48,
					Parent = tbl28.bar
				}
			)
			tbl28.ghost = func25(
				{
					Text = "",
					RichText = true,
					FontFace = font,
					TextSize = 17,
					TextColor3 = tbl4.dim,
					Position = UDim2.fromOffset(54, 0),
					Size = UDim2.new(1, -136, 1, 0),
					ZIndex = 47,
					Parent = tbl28.bar
				}
			)
			func30(tbl28.bar, 16, 49)
			tbl28.list = func3(
				"Frame",
				{
					BackgroundColor3 = tbl4.popup,
					BackgroundTransparency = 0.04,
					Position = UDim2.new(0, 0, 1, 8),
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					Visible = false,
					ZIndex = 45,
					Parent = tbl28.bar
				},
				{func4(12), func5(0.88), func6(6, 6, 6, 6), (func7(2))}
			)
			tbl28.feedback = func25(
				{
					Text = "",
					TextSize = 14,
					FontFace = font1,
					TextWrapped = true,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					Visible = false,
					LayoutOrder = 0,
					ZIndex = 46,
					Parent = tbl28.list
				}
			)
			func6(10, 10, 9, 9).Parent = tbl28.feedback
			tbl28.hint = func25(
				{
					Text = "tab = fill  ·  up/down = pick  ·  enter = go  ·  esc = close",
					TextSize = 12,
					TextColor3 = tbl4.dim,
					TextXAlignment = Enum.TextXAlignment.Center,
					Size = UDim2.new(1, 0, 0, 20),
					LayoutOrder = 999,
					Visible = false,
					ZIndex = 46,
					Parent = tbl28.list
				}
			)
			table.insert(
				tbl28.builtin,
				{
					name = "menu",
					alias = "gui",
					icon = "⌨",
					desc = "open the full menu",
					fn = function()
						func38(true)
					end,
				}
			)
			table.insert(
				tbl28.builtin,
				{
					name = "load",
					arg = "<config>",
					icon = "★",
					desc = "load one of ur configs",
					options = function()
						return tbl11.list()
					end,
					fn = function(arg1)
						local v1, v2 = tbl11.load(
							(tostring(arg1):gsub("^%s+", ""):gsub("%s+$", ""))
						)

						if v1 then
							return
								"loaded "
									.. tostring(arg1):gsub("^%s+", ""):gsub("%s+$", "") .. " ♡"
						end

						return v2, true
					end,
				}
			)
			table.insert(
				tbl28.builtin,
				{
					name = "sounds",
					arg = "on|off",
					flag = "_sounds",
					icon = "♪",
					desc = "button + menu sounds"
				}
			)

			if v27 then
				table.insert(
					tbl28.builtin,
					{
						name = "snow",
						arg = "on|off",
						flag = "_snow",
						icon = "❄",
						desc = "snow in the menu"
					}
				)
			end

			table.insert(
				tbl28.builtin,
				{
					name = "compact",
					arg = "on|off",
					flag = "_compact",
					icon = "⚙",
					desc = "sidebar w just the icons"
				}
			)
			table.insert(
				tbl28.builtin,
				{name = "light", arg = "on|off", flag = "_light", icon = "☀", desc = "light colors"}
			)
			table.insert(tbl28.builtin, {name = "help", icon = "?", desc = "every command"})
			table.insert(tbl28.builtin, {name = "close", icon = "·", desc = "hide the cmd bar"})

			local function func53()
				local tbl = {}

				for _, v1 in ipairs(tbl28.user) do
					table.insert(tbl, v1)
				end

				for _, v2 in ipairs(tbl28.builtin) do
					table.insert(tbl, v2)
				end

				return tbl
			end

			function tbl28.hop()
				func9(
					tbl28.icon,
					0.1,
					{Position = UDim2.new(0, 8, 0.5, -5)}
				).Completed:Connect(function()
					func9(
						tbl28.icon,
						0.35,
						{Position = UDim2.new(0, 8, 0.5, 0)},
						Enum.EasingStyle.Bounce
					)
				end)
			end

			function tbl28.suggest(arg1)
				local v1 = arg1:gsub("^%s+", "")
				local v2 = v1:lower()
				local tbl = {}

				if v2 == "" then
					if tbl28.showAll then
						for _, v3 in ipairs((func53())) do
							table.insert(
								tbl,
								{
									fill = v3.name .. (v3.arg and " " or ""),
									label = v3.name,
									hint = v3.arg,
									icon = v3.icon,
									desc = v3.desc,
									run = not v3.arg
								}
							)
						end
					else
						local v4 = #tbl28.hist
						local v5 = math.max(1, #tbl28.hist - 3)

						for i = v4, v5, -1 do
							table.insert(
								tbl,
								{
									fill = tbl28.hist[i],
									label = tbl28.hist[i],
									icon = "☆",
									desc = "again ♡",
									run = true
								}
							)
						end
					end
					return tbl
				end

				local v6, v7 = v2:match("^(%S+)%s+(.*)$")

				if v6 then
					local v8 = v1:match("^%S+%s+(.*)$") or ""

					for _, v9 in ipairs((func53())) do
						if v9.arg and (v9.name == v6 or v9.alias == v6) then
							if v9.flag then
								for _, v10 in ipairs({"on", "off"}) do
									if v10:sub(1, #v7) == v7 then
										table.insert(
											tbl,
											{
												fill = v9.name .. " " .. v10,
												label = v9.name .. " " .. v10,
												icon = v9.icon,
												desc = tbl6[v9.flag] == (v10 == "on")
													and "its already " .. v10
													or v9.desc,
												run = true
											}
										)
									end
								end
							elseif v9.options then
								local ok, result = pcall(function()
									return
										type(v9.options) == "function" and v9.options(v8)
											or v9.options
								end)

								for _, v11 in
									ipairs(ok and type(result) == "table" and result or {})
								do
									local v12 = v11
									local Label
									local desc = v9.desc

									if type(v11) == "table" then
										v12 = v11.Value

										if v12 == nil then
											v12 = v11.Label
										end

										Label = v11.Label
										desc = v11.Desc
										desc = desc or desc
									end

									local str = tostring(v12)
									local str1 = tostring(Label or str)

									if
										str:lower():sub(1, #v7) == v7
											or str1:lower():sub(1, #v7) == v7
									then
										table.insert(
											tbl,
											{
												fill = v9.name .. " " .. str,
												label = v9.name .. " " .. str1,
												icon = v9.icon,
												desc = desc,
												run = true
											}
										)
									end

									if #tbl >= 8 then
										break
									end
								end

								if #tbl == 0 then
									table.insert(
										tbl,
										{
											fill = v9.name .. " " .. v8,
											label = v8,
											icon = v9.icon,
											desc = "enter = go",
											run = true
										}
									)
								end
							elseif tostring(v8):gsub("^%s+", ""):gsub("%s+$", "") == "" then
								table.insert(
									tbl,
									{
										fill = v9.name .. " ",
										label = v9.name,
										hint = v9.arg,
										icon = v9.icon,
										desc = v9.desc
									}
								)
							else
								table.insert(
									tbl,
									{
										fill = v9.name .. " " .. v8,
										label = v8,
										icon = v9.icon,
										desc = "enter = go",
										run = true
									}
								)
							end
							break
						end
					end

					return tbl
				end

				for _, v13 in ipairs((func53())) do
					for _, v14 in ipairs({v13.name, v13.alias}) do
						if v14:sub(1, #v2) == v2 then
							table.insert(
								tbl,
								{
									fill = v14 .. (v13.arg and " " or ""),
									label = v14,
									hint = v13.arg,
									icon = v13.icon,
									desc = v13.desc,
									run = not v13.arg
								}
							)
							break
						end
					end
				end

				return tbl
			end

			local function func54()
				local Text = tbl28.box.Text
				local v1 = tbl28.suggestions[tbl28.sel]

				if
					Text ~= ""
						and v1
						and #v1.fill > #Text
						and v1.fill:sub(1, #Text):lower() == Text:lower()
				then
					tbl28.ghost.Text =
						'<font transparency="1">'
							.. Escape(Text) .. "</font>" .. Escape(v1.fill:sub(#Text + 1))
				else
					tbl28.ghost.Text = ""
				end
			end

			function tbl28.render()
				for _, row in ipairs(tbl28.rows) do
					row:Destroy()
				end

				table.clear(tbl28.rows)
				local v1 = tbl28.showAll and 20 or 6

				for i, suggestion in ipairs(tbl28.suggestions) do
					if i > v1 then
						break
					end

					local v2 = i == tbl28.sel
					local v3 = func3(
						"TextButton",
						{
							Text = "",
							AutoButtonColor = false,
							BackgroundColor3 = tbl4.accent,
							BackgroundTransparency = v2 and 0.82 or 1,
							Size = UDim2.new(1, 0, 0, tbl28.showAll and 28 or 34),
							LayoutOrder = i,
							ZIndex = 46,
							Parent = tbl28.list
						},
						{(func3("UICorner", {CornerRadius = UDim.new(0, math.floor(12.5))}))}
					)
					func3(
						"Frame",
						{
							Name = "Bar",
							BackgroundColor3 = tbl4.pink,
							BorderSizePixel = 0,
							AnchorPoint = Vector2.new(0, 0.5),
							Position = UDim2.new(0, 3, 0.5, 0),
							Size = UDim2.fromOffset(3, v2 and 16 or 0),
							ZIndex = 47,
							Parent = v3
						},
						{(func3("UICorner", {CornerRadius = UDim.new(1, 0)}))}
					)
					func25(
						{
							Name = "Ic",
							Text = suggestion.icon or "✿",
							FontFace = font2,
							TextSize = 15,
							TextColor3 = v2 and tbl4.pink or tbl4.dim,
							TextXAlignment = Enum.TextXAlignment.Center,
							Position = UDim2.fromOffset(10, 0),
							Size = UDim2.new(0, 22, 1, 0),
							ZIndex = 47,
							Parent = v3
						}
					)
					func25(
						{
							Text = Escape(suggestion.label)
								.. (suggestion.hint
									and ' <font transparency="0.55">'
										.. Escape(suggestion.hint) .. "</font>"
									or ""),
							RichText = true,
							FontFace = font1,
							TextSize = 15,
							Position = UDim2.fromOffset(38, 0),
							Size = UDim2.new(0.5, -38, 1, 0),
							TextTruncate = Enum.TextTruncate.AtEnd,
							ZIndex = 47,
							Parent = v3
						}
					)

					local tbl = {
						Text = suggestion.desc or "",
						TextSize = 13,
						TextColor3 = tbl4.sub,
						AnchorPoint = Vector2.new(1, 0),
						Position = UDim2.new(1, -12, 0, 0),
						Size = UDim2.new(0.5, -12, 1, 0)
					}

					tbl.TextXAlignment = Enum.TextXAlignment.Right
					tbl.TextTruncate = Enum.TextTruncate.AtEnd
					tbl.ZIndex = 47
					tbl.Parent = v3
					func25(tbl)
					v3.MouseButton1Click:Connect(function()
						tbl28.pick(i)
					end)
					v3.MouseEnter:Connect(function()
						if tbl28.sel ~= i then
							tbl28.hl(i)
						end
					end)
					tbl28.rows[i] = v3
				end

				tbl28.hint.Visible = #tbl28.rows > 0 and not v11
				local v4 = #tbl28.rows > 0 or tbl28.feedback.Visible

				if v4 and not tbl28.listUp then
					tbl28.list.Position = UDim2.new(0, 0, 1, 0)
					func9(
						tbl28.list,
						0.25,
						{Position = UDim2.new(0, 0, 1, 8)},
						Enum.EasingStyle.Back
					)
				end

				tbl28.listUp = v4
				tbl28.list.Visible = v4
				func54()
			end

			function tbl28.hl(sel)
				tbl28.sel = sel

				for i, row in ipairs(tbl28.rows) do
					local v1 = i == tbl28.sel
					v6:Create(
						row,
						TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
						{BackgroundTransparency = v1 and 0.82 or 1}
					)
						:Play()
					local Bar = row.Bar
					local tbl = {Size = UDim2.fromOffset(3, v1 and 16 or 0)}
					v6:Create(
						Bar,
						TweenInfo.new(
							0.22,
							Enum.EasingStyle.Back or Enum.EasingStyle.Quint,
							Enum.EasingDirection.Out
						),
						tbl
					)
						:Play()
					row.Ic.TextColor3 = v1 and tbl4.pink or tbl4.dim
				end

				func54()
			end

			function tbl28.move(arg1)
				if #tbl28.rows == 0 then
					return
				end

				tbl28.moved = true
				tbl28.hl((tbl28.sel - 1 + arg1) % #tbl28.rows + 1)
			end

			local num7 = 0

			function tbl28.say(arg1, arg2, arg3)
				tbl28.feedback.Text = (arg2 and "(っ˘ω˘ς)  " or "(≧◡≦)  ") .. tostring(arg1)
				tbl28.feedback.TextColor3 = arg2 and tbl4.danger or tbl4.good
				tbl28.feedback.Visible = true
				tbl28.suggestions = {}
				tbl28.render()

				if not arg2 then
					tbl28.hop()
				end

				num7 = num7 + 1
				local v1 = num7
				task.delay(
					arg3 or 2.4,
					function()
						if v1 == num7 and not tbl28.box:IsFocused() then
							tbl28.close()
						end
					end
				)
			end

			function tbl5.Say(_, arg2, arg3, arg4)
				if not tbl28.isOpen then
					tbl28.open()
				end
				tbl28.say(arg2, arg3, arg4)
			end

			local v70

			function tbl5.SetCommandStatus(_, arg2, arg3, arg4)
				tbl28.state.Visible = arg2 ~= nil

				if arg2 == nil then
					return
				end

				tbl28.state.Text = tostring(arg2)
				tbl28.state.BackgroundColor3 = arg3 == false and tbl4.off or tbl4.accent
				tbl28.state.TextColor3 = arg3 == false and tbl4.sub or tbl4.bg

				if arg4 ~= nil then
					v70 = arg4 or nil
				end
			end

			func29(
				tbl28.state,
				function()
					if v70 then
						task.spawn(func13, v70)
					end
					task.defer(function()
						tbl28.box:CaptureFocus()
						tbl28.box.CursorPosition = #tbl28.box.Text + 1
					end)
				end,
				"toggle"
			)

			function tbl28.remember(arg1)
				for i = #tbl28.hist, 1, -1 do
					if tbl28.hist[i]:lower() == arg1:lower() then
						table.remove(tbl28.hist, i)
					end
				end

				table.insert(tbl28.hist, arg1)

				if #tbl28.hist > 10 then
					table.remove(tbl28.hist, 1)
				end
			end

			function tbl28.run(arg1)
				local v1 = func12(arg1)
				local v2, v3 = v1:lower():match("^(%S+)%s*(.*)$")
				local v4 = v1:match("^%S+%s*(.*)$") or ""
				tbl28.box.Text = ""

				if not v2 then
					tbl28.close()
					return
				end

				local v6

				for _, v5 in ipairs((func53())) do
					if v5.name == v2 or v5.alias == v2 then
						v6 = v5
						break
					end
				end

				if not v6 then
					tbl28.say("dont know that one, type help to see every cmd", true)
					return
				end

				if v6.name == "help" then
					local feedback = tbl28.feedback
					tbl28.showAll = true
					feedback.Visible = false
					tbl28.sel = 1
					tbl28.suggestions = tbl28.suggest("")
					tbl28.render()
					task.defer(function()
						tbl28.box:CaptureFocus()
						tbl28.box.CursorPosition = #tbl28.box.Text + 1
					end)
					return
				end

				if v6.name == "close" then
					tbl28.close()
					return
				end

				if v6.flag then
					tbl28.remember(v1)
					local v7 = v3 == "on" or v3 ~= "off" and not tbl6[v6.flag]
					func14(v6.flag, v7)
					tbl28.say(v6.name .. " " .. (v7 and "on ♡" or "off"))
					return
				end

				if v6.arg and tostring(v4):gsub("^%s+", ""):gsub("%s+$", "") == "" then
					tbl28.say("type something after " .. v6.name .. " " .. tostring(v6.arg), true)
					return
				end

				tbl28.remember(v1)

				if not v6.fn then
					tbl28.close()
					return
				end

				task.spawn(function()
					local ok, result, result1 = pcall(v6.fn, v4, v1)
					if not ok then
						tbl28.say("that broke: " .. tostring(result), true)
					elseif result ~= nil then
						tbl28.say(result, result1 == true)
					elseif tbl28.isOpen and not tbl28.feedback.Visible then
						tbl28.close()
					end
				end)
			end

			function tbl28.pick(arg1)
				local v1 = tbl28.suggestions[arg1]

				if not v1 then
					return
				end

				if v1.run then
					tbl28.run(v1.fill)
				else
					tbl28.box.Text = v1.fill
					task.defer(function()
						tbl28.box:CaptureFocus()
						tbl28.box.CursorPosition = #tbl28.box.Text + 1
					end)
				end
			end

			function tbl28.complete()
				local v1 = tbl28.suggestions[tbl28.sel]
				if v1 then
					tbl28.box.Text = v1.fill
					task.defer(function()
						tbl28.box:CaptureFocus()
						tbl28.box.CursorPosition = #tbl28.box.Text + 1
					end)
				end
			end

			function tbl28.open(arg1)
				local isOpen = tbl28.isOpen

				if isOpen and tbl28.box:IsFocused() then
					return
				end

				tbl28.isOpen = true

				if not isOpen then
					func28("cmdOpen")
					tbl28.bar.Size = UDim2.fromOffset(math.min(580, v25.AbsoluteSize.X - 24), 52)
					tbl28.bar.Position = UDim2.new(0.5, 0, 0, -70)
					tbl28.bar.Visible = true
				end

				tbl28.feedback.Visible = false
				tbl28.listUp = false
				tbl28.box.Text = ""
				tbl28.showAll = false
				tbl28.moved = false
				tbl28.sel = 1
				tbl28.suggestions = tbl28.suggest("")
				tbl28.render()

				if arg1 then
					local connection
					connection = tbl28.box:GetPropertyChangedSignal("Text")
						:Connect(function()
							connection:Disconnect()
							if utf8.len(tbl28.box.Text) == 1 then
								tbl28.box.Text = ""
							end
						end)
					task.delay(
						0.4,
						function()
							if connection.Connected then
								connection:Disconnect()
							end
						end
					)
				end

				if not isOpen then
					func9(
						tbl28.bar,
						0.4,
						{Position = UDim2.new(0.5, 0, 0, 12)},
						Enum.EasingStyle.Back
					)
					tbl28.icon.Rotation = -25
					func9(tbl28.icon, 0.6, {Rotation = 0}, Enum.EasingStyle.Elastic)
					task.spawn(function()
						while tbl28.isOpen and flag do
							tbl28.grad.Rotation = (tbl28.grad.Rotation + 90 * task.wait()) % 360
						end
					end)
				end

				task.defer(function()
					tbl28.box:CaptureFocus()
					tbl28.box.CursorPosition = #tbl28.box.Text + 1
				end)
			end

			function tbl28.close()
				if not tbl28.isOpen then
					return
				end

-- https://leakd.fr
				tbl28.isOpen = false
				func28("cmdClose")
				pcall(function()
					tbl28.box:ReleaseFocus()
				end)
				tbl28.list.Visible = false
				tbl28.listUp = false
				local bar = tbl28.bar
				local tbl = {Position = UDim2.new(0.5, 0, 0, -70)}
				func9(
					bar,
					0.22,
					tbl,
					Enum.EasingStyle.Quint,
					Enum.EasingDirection.In
				).Completed:Connect(function()
					if not tbl28.isOpen then
						tbl28.bar.Visible = false
					end
				end)
			end

			function tbl5.OpenCommandBar(_)
				tbl28.open()
			end

			function tbl5.CloseCommandBar(_)
				tbl28.close()
			end

			local connection18 = tbl28.box:GetPropertyChangedSignal("Text")
				:Connect(function()
					if tbl28.box.Text:find("\t") then
						tbl28.box.Text = tbl28.box.Text:gsub("\t", "")
						return
					end

					if tbl28.box.Text ~= "" then
						tbl28.feedback.Visible = false
						tbl28.showAll = false
					end

					if tbl28.feedback.Visible then
						return
					end

					tbl28.moved = false
					tbl28.suggestions = tbl28.suggest(tbl28.box.Text)
					tbl28.sel = 1
					tbl28.render()
				end)
			table.insert(tbl10, connection18)
			local connection19 = tbl28.box.FocusLost:Connect(function(enterPressed)
				if not tbl28.isOpen then
					return
				end

				if enterPressed then
					local v1 = func12(tbl28.box.Text)
					local v2 = tbl28.suggestions[tbl28.sel]

					if v1 == "" then
						if tbl28.moved and v2 then
							tbl28.pick(tbl28.sel)
						else
							tbl28.close()
						end
						return
					end

					if
						v2
							and (tbl28.sel > 1 or v2.fill:lower():sub(1, #v1) == v1:lower())
							and func12(v2.fill):lower() ~= v1:lower()
					then
						if not v2.run then
							tbl28.box.Text = v2.fill
							task.defer(function()
								tbl28.box:CaptureFocus()
								tbl28.box.CursorPosition = #tbl28.box.Text + 1
							end)
							return
						end
						v1 = v2.fill
					end

					tbl28.run(v1)
					return
				end

				task.delay(
					0.03,
					function()
						if os.clock() - tbl14.t < 0.25 then
							local X = tbl14.pos.X
							local Y = tbl14.pos.Y

							for i, row in ipairs(tbl28.rows) do
								local AbsolutePosition = row.AbsolutePosition
								local AbsoluteSize = row.AbsoluteSize

								if
									X >= AbsolutePosition.X
										and X <= AbsolutePosition.X + AbsoluteSize.X
										and Y >= AbsolutePosition.Y
										and Y <= AbsolutePosition.Y + AbsoluteSize.Y
								then
									tbl28.pick(i)
									return
								end
							end
						end
						if not tbl28.box:IsFocused() and not tbl28.feedback.Visible then
							tbl28.close()
						end
					end
				)
			end)
			table.insert(tbl10, connection19)
			v5.InputBegan:Connect(function(input)
				if input.UserInputType ~= Enum.UserInputType.Keyboard then
					return
				end

				if v67 then
					local Name = input.KeyCode.Name

					if Name == "Backspace" or Name == "Escape" or Name == "Delete" then
						Name = "None"
					end

					local v1 = v67
					v67 = nil
					func14(v1, Name)
					func2("__capture")
					return
				end

				local FocusedTextBox = v5:GetFocusedTextBox()

				if tbl28.box and FocusedTextBox == tbl28.box then
					if input.KeyCode == Enum.KeyCode.Up then
						tbl28.move(-1)
					elseif input.KeyCode == Enum.KeyCode.Down then
						tbl28.move(1)
					elseif input.KeyCode == Enum.KeyCode.Tab then
						tbl28.complete()
					end
					return
				end

				if FocusedTextBox then
					return
				end

				local Name1 = input.KeyCode.Name

				if Name1 == (tbl6._menuKey == "None" and "RightAlt" or tbl6._menuKey) then
					func38(not flag3)
					return
				end

				if tbl28.bar and tbl6._cmdKey ~= "None" and Name1 == tbl6._cmdKey then
					tbl28.open(true)
					return
				end

				for _, v2 in ipairs(tbl27) do
					if tbl6[v2.flag] == Name1 then
						task.spawn(func13, v2.fn, Name1)
					end
				end
			end)
			table.insert(tbl10, nil)
			local num8 = 0

			function tbl5.Splash(_, arg2)
				local v1 = type(arg2) == "table" and arg2 or {Title = arg2}
				num8 = num8 + 1
				local v2 = num8
				local v3 = v1.Duration or 5.5
				local v4 = math.min(470, v25.AbsoluteSize.X - 24)
				local v5 = func3(
					"CanvasGroup",
					{
						Name = "S",
						AnchorPoint = Vector2.new(0.5, 0),
						Position = UDim2.new(0.5, 0, 0, -190),
						Size = UDim2.fromOffset(v4, 150),
						BackgroundColor3 = tbl4.bg,
						ZIndex = 70,
						Parent = v25
					},
					{(func4(16))}
				)
				local v7 = func3(
					"Frame",
					{
						BackgroundTransparency = 1,
						AnchorPoint = Vector2.new(0.5, 0),
						Size = v5.Size,
						Position = v5.Position,
						ZIndex = 79,
						Parent = v25
					},
					{
						func4(16),
						(func3(
							"UIStroke",
							{Color = tbl4.accent, Thickness = 1.5, Transparency = 0.3}
						))
					}
				)
				local v8 = func3(
					"Frame",
					{
						BackgroundTransparency = 1,
						Size = UDim2.new(0, 165, 1, 0),
						ZIndex = 71,
						Parent = v5
					}
				)
				local v10 = func33(v8, 71, Enum.ScaleType.Crop, true)

				if v1.Images == nil then
					v10.show("splash", v1.Fps)
				else
					v10.show(v1.Images, v1.Fps)
				end

				func3(
					"Frame",
					{
						BackgroundColor3 = tbl4.bg,
						BorderSizePixel = 0,
						AnchorPoint = Vector2.new(1, 0),
						Position = UDim2.fromScale(1, 0),
						Size = UDim2.new(0, 70, 1, 0),
						ZIndex = 72,
						Parent = v8
					},
					{(func3("UIGradient", {Transparency = NumberSequence.new(1, 0)}))}
				)
				func25(
					{
						Text = tostring(v1.Title or str),
						FontFace = font2,
						TextSize = 22,
						Position = UDim2.fromOffset(170, 22),
						Size = UDim2.new(1, -184, 0, 26),
						TextTruncate = Enum.TextTruncate.AtEnd,
						ZIndex = 73,
						Parent = v5
					}
				)
				local Mascot = v1.Mascot

				if Mascot == nil then
					Mascot = "spirit"
				end

				func25(
					{
						Text = tostring(
							v1.Text or "loaded ♡ " .. func17(tbl6._menuKey) .. " opens the menu"
						),
						TextSize = 13,
						TextColor3 = tbl4.sub,
						TextWrapped = true,
						TextYAlignment = Enum.TextYAlignment.Top,
						Position = UDim2.fromOffset(170, 54),
						Size = UDim2.new(1, Mascot and -250 or -184, 0, 80),
						ZIndex = 73,
						Parent = v5
					}
				)
				local v11

				if Mascot then
					v11 = func3(
						"ImageLabel",
						{
							BackgroundTransparency = 1,
							Image = func16(Mascot),
							ScaleType = Enum.ScaleType.Fit,
							AnchorPoint = Vector2.new(1, 1),
							Position = UDim2.new(1, -10, 1, -10),
							Size = UDim2.fromOffset(66, 66),
							ZIndex = 74,
							Parent = v5
						}
					)
				end

				func30(v5, 22, 75)
				local v12 = func3(
					"Frame",
					{
						BackgroundColor3 = tbl4.pink,
						BorderSizePixel = 0,
						AnchorPoint = Vector2.new(0, 1),
						Position = UDim2.fromScale(0, 1),
						Size = UDim2.new(1, 0, 0, 3),
						ZIndex = 76,
						Parent = v5
					}
				)

				local function func(arg1, arg2, arg3, arg4)
					func9(v5, arg2, {Position = UDim2.new(0.5, 0, 0, arg1)}, arg3, arg4)
					func9(v7, arg2, {Position = UDim2.new(0.5, 0, 0, arg1)}, arg3, arg4)
				end

				func(14, 0.6, Enum.EasingStyle.Back)
				func9(v12, v3, {Size = UDim2.new(0, 0, 0, 3)}, Enum.EasingStyle.Linear)

				if type(v1.Sound) == "string" then
					local v13 = func3("Sound", {SoundId = v1.Sound, Volume = 0.6})
					pcall(function()
						v9:PlayLocalSound(v13)
					end)
				elseif v1.Sound ~= false and tbl6._loadSound then
					func28("load")
				end

				if v11 then
					task.spawn(function()
						task.wait(0.5)
						for i = 1, 4 do
							if v2 ~= num8 or not v5.Parent then
								return
							end

							local v1 = v11
							local tbl = {
								Position = UDim2.new(1, -10, 1, -34),
								Rotation = i % 2 == 0 and 12 or -12
							}
							v6:Create(
								v1,
								TweenInfo.new(
									0.2,
									Enum.EasingStyle.Quad or Enum.EasingStyle.Quint,
									Enum.EasingDirection.Out
								),
								tbl
							)
								:Play()
							task.wait(0.2)
							local v3 = v11
							local tbl1 = {Position = UDim2.new(1, -10, 1, -10), Rotation = 0}
							v6:Create(
								v3,
								TweenInfo.new(
									0.32,
									Enum.EasingStyle.Bounce or Enum.EasingStyle.Quint,
									Enum.EasingDirection.Out
								),
								tbl1
							)
								:Play()
							task.wait(0.36)
						end
					end)
				end

				task.delay(
					v3,
					function()
						if not v5.Parent then
							return
						end

						func(-190, 0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
						task.wait(0.4)
						v5:Destroy()
						v7:Destroy()
					end
				)
			end

			function tbl5:ConfigTab(arg2)
				local v1 = arg2 or {}
				local v2 = tbl5:Tab(v1.Name or "Configs", v1.Icon or "★", v1.Font)
				local Page = v2.Page
				local v16
				v2:Section("Save current settings")
				local v3 = func45(Page, 56)
				local v4 = func3(
					"Frame",
					{
						BackgroundColor3 = tbl4.elem,
						Position = UDim2.fromOffset(12, 12),
						Size = UDim2.new(1, -130, 0, 32),
						Parent = v3
					},
					{(func4(8))}
				)
				local v5 = func3(
					"TextBox",
					{
						BackgroundTransparency = 1,
						Text = "",
						PlaceholderText = "Config name",
						PlaceholderColor3 = tbl4.dim,
						TextColor3 = tbl4.text,
						FontFace = font,
						TextSize = 14,
						ClearTextOnFocus = false,
						TextXAlignment = Enum.TextXAlignment.Left,
						Position = UDim2.fromOffset(12, 0),
						Size = UDim2.new(1, -24, 1, 0),
						Parent = v4
					}
				)
				local v6 = func26(
					{
						Text = "Save",
						BackgroundColor3 = tbl4.accentDim,
						AnchorPoint = Vector2.new(1, 0),
						Position = UDim2.new(1, -12, 0, 12),
						Size = UDim2.fromOffset(100, 32),
						Parent = v3
					},
					{(func4(8))}
				)
				v2:Section("Your configs")
				local v7 = func45(Page, 104)
				func25(
					{
						Text = "Config",
						FontFace = font1,
						TextSize = 15,
						Position = UDim2.fromOffset(14, 0),
						Size = UDim2.new(0, 100, 0, 52),
						Parent = v7
					}
				)

				local tbl = {
					Text = "",
					TextSize = 14,
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.new(1, -12, 0, 10),
					Size = UDim2.new(1, -110, 0, 32)
				}

				tbl.TextXAlignment = Enum.TextXAlignment.Left
				tbl.TextTruncate = Enum.TextTruncate.AtEnd
				tbl.Parent = v7
				local v8 = func26(tbl, {func4(8), (func6(12, 28, 0, 0))})
				func32(v8, tbl4.sub, UDim2.new(1, 14, 0.5, 0))
				local v9 = func3(
					"Frame",
					{
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(12, 56),
						Size = UDim2.new(1, -24, 0, 34),
						Parent = v7
					},
					{(func8(8))}
				)

				local function func(arg1, arg2, arg3, arg4, arg5)
					return
						func26(
							{
								Text = arg1,
								TextScaled = true,
								BackgroundColor3 = arg2 or tbl4.elem,
								TextColor3 = arg3 or tbl4.text,
								LayoutOrder = arg4,
								Size = UDim2.new(arg5, -6, 1, 0),
								Parent = v9
							},
							{
								func4(8),
								func6(6, 6, 0, 0),
								(func3("UITextSizeConstraint", {MaxTextSize = 13, MinTextSize = 8}))
							}
						)
				end

				local v10 = func("Load", tbl4.accentDim, nil, 1, 0.2)
				local v11 = func("Overwrite", nil, nil, 2, 0.25)
				local v12 = func("Set autoload", nil, nil, 3, 0.33)
				local v13 = func("Delete", nil, tbl4.danger, 4, 0.22)
				local v14 = func45(Page, 0)
				v14.AutomaticSize = Enum.AutomaticSize.Y
				func6(14, 14, 10, 10).Parent = v14
				local v15 = func25(
					{
						Text = "",
						RichText = true,
						TextSize = 13,
						TextColor3 = tbl4.sub,
						TextWrapped = true,
						Size = UDim2.new(1, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.Y,
						Parent = v14
					}
				)
				v2:Toggle(
					{
						Title = "Auto-save changes",
						Desc = "Every change you make is saved to the active config",
						Flag = "_autoSave"
					}
				)
				v2:Button(
					{
						Title = "Reset to defaults",
						Desc = "Puts every setting back to how it started",
						Text = "Reset",
						Color = tbl4.elem,
						Callback = function()
							tbl11.reset()
							tbl5:Toast("Settings reset to defaults.")
						end,
					}
				)

				local function func1()
					local v1 = tbl11.list()

					if v16 and not table.find(v1, v16) then
						v16 = nil
					end

					v16 = v16 or (tbl11.current or v1[1])
					v8.Text = v16 or (#v1 == 0 and "No configs saved yet" or "Select a config")
					v8.TextColor3 = v16 and tbl4.text or tbl4.dim
					local v2 = tbl11.getAutoload()
					v12.Text = v16 and v2 == v16 and "Remove autoload" or "Set autoload"
					local tbl = {}

					if not tbl1.can then
						table.insert(
							tbl,
							"<font color=\"#f04858\">This executor can't save files, so configs only last until you leave.</font>"
						)
					end

					table.insert(
						tbl,
						"Active: <b>"
							.. (tbl11.current and Escape(tbl11.current) or "none")
								.. "</b>"
									.. (tbl11.current
										and tbl6._autoSave
										and '  <font color="#2ecc71">· auto-saving</font>'
										or "")
					)
					table.insert(tbl, "Autoload: <b>" .. (v2 and Escape(v2) or "none") .. "</b>")
					table.insert(
						tbl,
						"Saved "
							.. #v1
								.. (#v1 == 1 and " config" or " configs")
									.. " in your executor's workspace folder → <b>"
										.. Escape(v18) .. "</b>"
					)
					v15.Text = table.concat(tbl, "\n")
				end

				tbl8.__configs = tbl8.__configs or {}
				table.insert(tbl8.__configs, func1)
				tbl8._autoSave = tbl8._autoSave or {}
				table.insert(tbl8._autoSave, func1)
				func29(
					v8,
					function()
						local v1 = tbl11.list()
						local v2 = tbl11.getAutoload()
						local tbl = {}
						local v3 = tbl

						for _, v4 in ipairs(v1) do
							local tbl1 = {}

							if v4 == v2 then
								table.insert(tbl1, "autoload")
							end

							if v4 == tbl11.current then
								table.insert(tbl1, "active")
							end

							table.insert(
								tbl,
								{value = v4, label = v4, sub = table.concat(tbl1, " · ")}
							)
						end

						if #tbl == 0 then
							v3 = {{label = "No configs saved yet", disabled = true}}
						end

						tbl18.open(
							v8,
							v3,
							function(arg1)
								return arg1 == v16
							end,
							function(arg1)
								v16 = arg1
								func1()
							end,
							{search = #v1 > 6, width = 300}
						)
					end
				)

				local function func2(arg1)
					local v1, v2 = tbl11.save(arg1)
					if v1 then
						v16 = tbl11.sanitize(arg1)
						func1()
						tbl5:Toast('Saved config "' .. v16 .. '".')
					else
						tbl5:Toast(v2, "error")
					end
				end

				func29(
					v6,
					function()
						func2(v5.Text)
						v5.Text = ""
					end
				)
				local connection = v5.FocusLost:Connect(function(enterPressed)
					if enterPressed and func12(v5.Text) ~= "" then
						func2(v5.Text)
						v5.Text = ""
					end
				end)
				table.insert(tbl10, connection)
				func29(
					v10,
					function()
						if not v16 then
							tbl5:Toast("Pick a config first.", "error")
							return
						end

						local v1, v2 = tbl11.load(v16)
						tbl5:Toast(v1 and 'Loaded "' .. v16 .. '".' or v2, v1 and "info" or "error")
					end
				)
				func29(
					v11,
					function()
						if not v16 then
							tbl5:Toast("Pick a config first.", "error")
							return
						end
						func2(v16)
					end
				)
				func29(
					v12,
					function()
						if not v16 then
							tbl5:Toast("Pick a config first.", "error")
							return
						end

						if tbl11.getAutoload() == v16 then
							tbl11.setAutoload(nil)
							tbl5:Toast("Autoload removed.")
						else
							local v1 = v16
							tbl11.setAutoload(v1)
							tbl5:Toast(
								'"'
									.. v1
										.. '" will load automatically every time you run '
											.. str .. "."
							)
						end

						func1()
					end
				)
				local flag = false
				func29(
					v13,
					function()
						if not v16 then
							tbl5:Toast("Pick a config first.", "error")
							return
						end

						if not flag then
							flag = true
							v13.Text = "Confirm?"
							task.delay(
								2.5,
								function()
									flag = false
									v13.Text = "Delete"
								end
							)
							return
						end

						flag = false
						v13.Text = "Delete"
						local v1 = v16
						tbl11.delete(v1)
						v16 = nil
						func1()
						tbl5:Toast('Deleted "' .. v1 .. '".')
					end
				)
				func1()
				v2:Section("Menu")
				v2:Keybind(
					{
						Title = "Menu key",
						Desc = "Shows / hides the menu. Backspace puts it back to right alt",
						Flag = "_menuKey"
					}
				)

				if tbl28.bar then
					v2:Keybind(
						{
							Title = "Cmd bar key",
							Desc = "Opens the cmd bar. Backspace = no key",
							Flag = "_cmdKey"
						}
					)
				end

				v2:Toggle(
					{
						Title = "Show menu on load",
						Desc = "Off = it loads hidden, open it w the menu key",
						Flag = "_showOnLoad"
					}
				)
				v2:Toggle(
					{
						Title = "Splash on load",
						Desc = "The card that slides down when it loads",
						Flag = "_splash"
					}
				)
				v2:Toggle({Title = "Load sound", Flag = "_loadSound"})
				v2:Toggle({Title = "Light Mode", Flag = "_light"})
				v2:Toggle(
					{
						Title = "Compact mode",
						Desc = "Sidebar shows just the icons, no text",
						Flag = "_compact"
					}
				)

				if v41 then
					v2:Toggle(
						{
							Title = "Animated background",
							Desc = "Off = the background stays still",
							Flag = "_bgAnim"
						}
					)
				end

				if v27 then
					v2:Toggle(
						{
							Title = "Snow",
							Desc = "Little snowflakes falling in the menu",
							Flag = "_snow"
						}
					)
				end

				v2:Toggle(
					{
						Title = "UI sounds",
						Desc = "Clicks, toggles and the sound when the menu opens",
						Flag = "_sounds"
					}
				)
				v2:Section("Notifications")
				v2:Dropdown(
					{
						Title = "Position",
						Flag = "_notifPos",
						Options = {"Bottom Right", "Top Right", "Bottom Left", "Top Left"},
						Search = false
					}
				)
				v2:Toggle({Title = "Notification sound", Flag = "_notifSound"})
				v2:Section("Floating button")
				v2:Dropdown(
					{
						Title = "Show it",
						Desc = "Auto = only on phones",
						Flag = "_btn",
						Options = {"Auto", "Always", "Off"},
						Search = false
					}
				)
				v2:Dropdown(
					{
						Title = "Shape",
						Desc = "No background = just Rukia",
						Flag = "_btnShape",
						Options = {"No background", "Circle", "Rounded", "Square"},
						Search = false
					}
				)
				v2:Slider(
					{
						Title = "Size",
						Flag = "_btnSize",
						Min = 40,
						Max = 128,
						Step = 2,
						Suffix = "px"
					}
				)
				v2:Toggle(
					{
						Title = "Lock position",
						Desc = "So u cant drag it by accident",
						Flag = "_btnLocked"
					}
				)
				v2:Button(
					{
						Title = "Reset position",
						Text = "Reset",
						Color = tbl4.elem,
						Callback = function()
							func14("_btnX", -1)
							func14("_btnY", -1)
						end,
					}
				)
				return v2
			end

			table.insert(
				tbl3,
				function()
					if not flag then
						return false
					end

					v44.Image = func16(v17)

					if v43 then
						v43.Image = func16(v1.SideImage or "button")
					end

					if tbl28.icon then
						tbl28.icon.Image = func16(v17)
					end

					for _, v2 in ipairs(tbl16) do
						if type(v2.src) == "string" and tbl2[v2.src] ~= nil then
							v2.show(v2.src, v2.srcFps)
						end
					end

					func27()
					func51()
				end
			)

			function tbl5:Destroy()
				if not flag then
					return
				end

				if flag1 then
					flag1 = false
					if tbl6._autoSave and tbl11.current then
						tbl11.save(tbl11.current, true)
					end
				end

				flag = false
				tbl28.isOpen = false

				for _, v2 in ipairs(tbl10) do
					pcall(function()
						v2:Disconnect()
					end)
				end

				pcall(function()
					v25:Destroy()
				end)

				if env.__RukiUI and env.__RukiUI[v4] == tbl5 then
					env.__RukiUI[v4] = nil
				end

				if v1.OnDestroy then
					task.spawn(func13, v1.OnDestroy)
				end
			end

			function tbl5.IsAlive(_)
				return flag
			end

			tbl5.Files = tbl1
			env.__RukiUI[v4] = tbl5

			if tbl6._showOnLoad then
				v38.Scale = num5 * 0.92
				func9(v38, 0.32, {Scale = num5}, Enum.EasingStyle.Back)
			else
				flag3 = false
				v37.Visible = false
			end

			if tbl6._splash and v1.Splash ~= false then
				local defer = task.defer
				local Splash = tbl5.Splash
				type(v1.Splash)
				defer(Splash, tbl5, false and v1.Splash or {})
			end

			if v23 and v23 ~= "default" then
				task.defer(function()
					tbl5:Toast('Loaded config "' .. v23 .. '".')
				end)
			end

			return tbl5
		end

		local connection20 = v5.InputBegan:Connect(function(input)
			if input.UserInputType ~= Enum.UserInputType.Keyboard then
				return
			end

			if v67 then
				local Name = input.KeyCode.Name

				if Name == "Backspace" or Name == "Escape" or Name == "Delete" then
					Name = "None"
				end

				local v1 = v67
				v67 = nil
				func14(v1, Name)
				func2("__capture")
				return
			end

			local FocusedTextBox = v5:GetFocusedTextBox()

			if tbl28.box and FocusedTextBox == tbl28.box then
				if input.KeyCode == Enum.KeyCode.Up then
					tbl28.move(-1)
				elseif input.KeyCode == Enum.KeyCode.Down then
					tbl28.move(1)
				elseif input.KeyCode == Enum.KeyCode.Tab then
					tbl28.complete()
				end
				return
			end

			if FocusedTextBox then
				return
			end

			local Name1 = input.KeyCode.Name

			if Name1 == (tbl6._menuKey == "None" and "RightAlt" or tbl6._menuKey) then
				func38(not flag3)
				return
			end

			if tbl28.bar and tbl6._cmdKey ~= "None" and Name1 == tbl6._cmdKey then
				tbl28.open(true)
				return
			end

			for _, v2 in ipairs(tbl27) do
				if tbl6[v2.flag] == Name1 then
					task.spawn(func13, v2.fn, Name1)
				end
			end
		end)
		table.insert(tbl10, connection20)
		local num9 = 0

		function tbl5.Splash(_, arg2)
			local v1 = type(arg2) == "table" and arg2 or {Title = arg2}
			num9 = num9 + 1
			local v2 = num9
			local v3 = v1.Duration or 5.5
			local v4 = math.min(470, v25.AbsoluteSize.X - 24)
			local v5 = func3(
				"CanvasGroup",
				{
					Name = "S",
					AnchorPoint = Vector2.new(0.5, 0),
					Position = UDim2.new(0.5, 0, 0, -190),
					Size = UDim2.fromOffset(v4, 150),
					BackgroundColor3 = tbl4.bg,
					ZIndex = 70,
					Parent = v25
				},
				{(func4(16))}
			)
			local v7 = func3(
				"Frame",
				{
					BackgroundTransparency = 1,
					AnchorPoint = Vector2.new(0.5, 0),
					Size = v5.Size,
					Position = v5.Position,
					ZIndex = 79,
					Parent = v25
				},
				{
					func4(16),
					(func3("UIStroke", {Color = tbl4.accent, Thickness = 1.5, Transparency = 0.3}))
				}
			)
			local v8 = func3(
				"Frame",
				{
					BackgroundTransparency = 1,
					Size = UDim2.new(0, 165, 1, 0),
					ZIndex = 71,
					Parent = v5
				}
			)
			local v10 = func33(v8, 71, Enum.ScaleType.Crop, true)

			if v1.Images == nil then
				v10.show("splash", v1.Fps)
			else
				v10.show(v1.Images, v1.Fps)
			end

			func3(
				"Frame",
				{
					BackgroundColor3 = tbl4.bg,
					BorderSizePixel = 0,
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.fromScale(1, 0),
					Size = UDim2.new(0, 70, 1, 0),
					ZIndex = 72,
					Parent = v8
				},
				{(func3("UIGradient", {Transparency = NumberSequence.new(1, 0)}))}
			)
			func25(
				{
					Text = tostring(v1.Title or str),
					FontFace = font2,
					TextSize = 22,
					Position = UDim2.fromOffset(170, 22),
					Size = UDim2.new(1, -184, 0, 26),
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 73,
					Parent = v5
				}
			)
			local Mascot = v1.Mascot

			if Mascot == nil then
				Mascot = "spirit"
			end

			func25(
				{
					Text = tostring(
						v1.Text or "loaded ♡ " .. func17(tbl6._menuKey) .. " opens the menu"
					),
					TextSize = 13,
					TextColor3 = tbl4.sub,
					TextWrapped = true,
					TextYAlignment = Enum.TextYAlignment.Top,
					Position = UDim2.fromOffset(170, 54),
					Size = UDim2.new(1, Mascot and -250 or -184, 0, 80),
					ZIndex = 73,
					Parent = v5
				}
			)
			local v11

			if Mascot then
				v11 = func3(
					"ImageLabel",
					{
						BackgroundTransparency = 1,
						Image = func16(Mascot),
						ScaleType = Enum.ScaleType.Fit,
						AnchorPoint = Vector2.new(1, 1),
						Position = UDim2.new(1, -10, 1, -10),
						Size = UDim2.fromOffset(66, 66),
						ZIndex = 74,
						Parent = v5
					}
				)
			end

			func30(v5, 22, 75)
			local v12 = func3(
				"Frame",
				{
					BackgroundColor3 = tbl4.pink,
					BorderSizePixel = 0,
					AnchorPoint = Vector2.new(0, 1),
					Position = UDim2.fromScale(0, 1),
					Size = UDim2.new(1, 0, 0, 3),
					ZIndex = 76,
					Parent = v5
				}
			)

			local function func(arg1, arg2, arg3, arg4)
				func9(v5, arg2, {Position = UDim2.new(0.5, 0, 0, arg1)}, arg3, arg4)
				func9(v7, arg2, {Position = UDim2.new(0.5, 0, 0, arg1)}, arg3, arg4)
			end

			func(14, 0.6, Enum.EasingStyle.Back)
			func9(v12, v3, {Size = UDim2.new(0, 0, 0, 3)}, Enum.EasingStyle.Linear)

			if type(v1.Sound) == "string" then
				local v13 = func3("Sound", {SoundId = v1.Sound, Volume = 0.6})
				pcall(function()
					v9:PlayLocalSound(v13)
				end)
			elseif v1.Sound ~= false and tbl6._loadSound then
				func28("load")
			end

			if v11 then
				task.spawn(function()
					task.wait(0.5)
					for i = 1, 4 do
						if v2 ~= num9 or not v5.Parent then
							return
						end

						local v1 = v11
						local tbl = {
							Position = UDim2.new(1, -10, 1, -34),
							Rotation = i % 2 == 0 and 12 or -12
						}
						v6:Create(
							v1,
							TweenInfo.new(
								0.2,
								Enum.EasingStyle.Quad or Enum.EasingStyle.Quint,
								Enum.EasingDirection.Out
							),
							tbl
						)
							:Play()
						task.wait(0.2)
						local v3 = v11
						local tbl1 = {Position = UDim2.new(1, -10, 1, -10), Rotation = 0}
						v6:Create(
							v3,
							TweenInfo.new(
								0.32,
								Enum.EasingStyle.Bounce or Enum.EasingStyle.Quint,
								Enum.EasingDirection.Out
							),
							tbl1
						)
							:Play()
						task.wait(0.36)
					end
				end)
			end

			task.delay(
				v3,
				function()
					if not v5.Parent then
						return
					end

					func(-190, 0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
					task.wait(0.4)
					v5:Destroy()
					v7:Destroy()
				end
			)
		end

		function tbl5:ConfigTab(arg2)
			local v1 = arg2 or {}
			local v2 = tbl5:Tab(v1.Name or "Configs", v1.Icon or "★", v1.Font)
			local Page = v2.Page
			local v16
			v2:Section("Save current settings")
			local v3 = func45(Page, 56)
			local v4 = func3(
				"Frame",
				{
					BackgroundColor3 = tbl4.elem,
					Position = UDim2.fromOffset(12, 12),
					Size = UDim2.new(1, -130, 0, 32),
					Parent = v3
				},
				{(func4(8))}
			)
			local v5 = func3(
				"TextBox",
				{
					BackgroundTransparency = 1,
					Text = "",
					PlaceholderText = "Config name",
					PlaceholderColor3 = tbl4.dim,
					TextColor3 = tbl4.text,
					FontFace = font,
					TextSize = 14,
					ClearTextOnFocus = false,
					TextXAlignment = Enum.TextXAlignment.Left,
					Position = UDim2.fromOffset(12, 0),
					Size = UDim2.new(1, -24, 1, 0),
					Parent = v4
				}
			)
			local v6 = func26(
				{
					Text = "Save",
					BackgroundColor3 = tbl4.accentDim,
					AnchorPoint = Vector2.new(1, 0),
					Position = UDim2.new(1, -12, 0, 12),
					Size = UDim2.fromOffset(100, 32),
					Parent = v3
				},
				{(func4(8))}
			)
			v2:Section("Your configs")
			local v7 = func45(Page, 104)
			func25(
				{
					Text = "Config",
					FontFace = font1,
					TextSize = 15,
					Position = UDim2.fromOffset(14, 0),
					Size = UDim2.new(0, 100, 0, 52),
					Parent = v7
				}
			)

			local tbl = {
				Text = "",
				TextSize = 14,
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -12, 0, 10),
				Size = UDim2.new(1, -110, 0, 32)
			}

			tbl.TextXAlignment = Enum.TextXAlignment.Left
			tbl.TextTruncate = Enum.TextTruncate.AtEnd
			tbl.Parent = v7
			local v8 = func26(tbl, {func4(8), (func6(12, 28, 0, 0))})
			func32(v8, tbl4.sub, UDim2.new(1, 14, 0.5, 0))
			local v9 = func3(
				"Frame",
				{
					BackgroundTransparency = 1,
					Position = UDim2.fromOffset(12, 56),
					Size = UDim2.new(1, -24, 0, 34),
					Parent = v7
				},
				{(func8(8))}
			)

			local function func(arg1, arg2, arg3, arg4, arg5)
				return
					func26(
						{
							Text = arg1,
							TextScaled = true,
							BackgroundColor3 = arg2 or tbl4.elem,
							TextColor3 = arg3 or tbl4.text,
							LayoutOrder = arg4,
							Size = UDim2.new(arg5, -6, 1, 0),
							Parent = v9
						},
						{
							func4(8),
							func6(6, 6, 0, 0),
							(func3("UITextSizeConstraint", {MaxTextSize = 13, MinTextSize = 8}))
						}
					)
			end

			local v10 = func("Load", tbl4.accentDim, nil, 1, 0.2)
			local v11 = func("Overwrite", nil, nil, 2, 0.25)
			local v12 = func("Set autoload", nil, nil, 3, 0.33)
			local v13 = func("Delete", nil, tbl4.danger, 4, 0.22)
			local v14 = func45(Page, 0)
			v14.AutomaticSize = Enum.AutomaticSize.Y
			func6(14, 14, 10, 10).Parent = v14
			local v15 = func25(
				{
					Text = "",
					RichText = true,
					TextSize = 13,
					TextColor3 = tbl4.sub,
					TextWrapped = true,
					Size = UDim2.new(1, 0, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					Parent = v14
				}
			)
			v2:Toggle(
				{
					Title = "Auto-save changes",
					Desc = "Every change you make is saved to the active config",
					Flag = "_autoSave"
				}
			)
			v2:Button(
				{
					Title = "Reset to defaults",
					Desc = "Puts every setting back to how it started",
					Text = "Reset",
					Color = tbl4.elem,
					Callback = function()
						tbl11.reset()
						tbl5:Toast("Settings reset to defaults.")
					end,
				}
			)

			local function func1()
				local v1 = tbl11.list()

				if v16 and not table.find(v1, v16) then
					v16 = nil
				end

				v16 = v16 or (tbl11.current or v1[1])
				v8.Text = v16 or (#v1 == 0 and "No configs saved yet" or "Select a config")
				v8.TextColor3 = v16 and tbl4.text or tbl4.dim
				local v2 = tbl11.getAutoload()
				v12.Text = v16 and v2 == v16 and "Remove autoload" or "Set autoload"
				local tbl = {}

				if not tbl1.can then
					table.insert(
						tbl,
						"<font color=\"#f04858\">This executor can't save files, so configs only last until you leave.</font>"
					)
				end

				table.insert(
					tbl,
					"Active: <b>"
						.. (tbl11.current and Escape(tbl11.current) or "none")
							.. "</b>"
								.. (tbl11.current
									and tbl6._autoSave
									and '  <font color="#2ecc71">· auto-saving</font>'
									or "")
				)
				table.insert(tbl, "Autoload: <b>" .. (v2 and Escape(v2) or "none") .. "</b>")
				table.insert(
					tbl,
					"Saved "
						.. #v1
							.. (#v1 == 1 and " config" or " configs")
								.. " in your executor's workspace folder → <b>"
									.. Escape(v18) .. "</b>"
				)
				v15.Text = table.concat(tbl, "\n")
			end

			tbl8.__configs = tbl8.__configs or {}
			table.insert(tbl8.__configs, func1)
			tbl8._autoSave = tbl8._autoSave or {}
			table.insert(tbl8._autoSave, func1)
			func29(
				v8,
				function()
					local v1 = tbl11.list()
					local v2 = tbl11.getAutoload()
					local tbl = {}
					local v3 = tbl

					for _, v4 in ipairs(v1) do
						local tbl1 = {}

						if v4 == v2 then
							table.insert(tbl1, "autoload")
						end

						if v4 == tbl11.current then
							table.insert(tbl1, "active")
						end

						table.insert(tbl, {value = v4, label = v4, sub = table.concat(tbl1, " · ")})
					end

					if #tbl == 0 then
						v3 = {{label = "No configs saved yet", disabled = true}}
					end

					tbl18.open(
						v8,
						v3,
						function(arg1)
							return arg1 == v16
						end,
						function(arg1)
							v16 = arg1
							func1()
						end,
						{search = #v1 > 6, width = 300}
					)
				end
			)

			local function func2(arg1)
				local v1, v2 = tbl11.save(arg1)
				if v1 then
					v16 = tbl11.sanitize(arg1)
					func1()
					tbl5:Toast('Saved config "' .. v16 .. '".')
				else
					tbl5:Toast(v2, "error")
				end
			end

			func29(
				v6,
				function()
					func2(v5.Text)
					v5.Text = ""
				end
			)
			local connection = v5.FocusLost:Connect(function(enterPressed)
				if enterPressed and func12(v5.Text) ~= "" then
					func2(v5.Text)
					v5.Text = ""
				end
			end)
			table.insert(tbl10, connection)
			func29(
				v10,
				function()
					if not v16 then
						tbl5:Toast("Pick a config first.", "error")
						return
					end

					local v1, v2 = tbl11.load(v16)
					tbl5:Toast(v1 and 'Loaded "' .. v16 .. '".' or v2, v1 and "info" or "error")
				end
			)
			func29(
				v11,
				function()
					if not v16 then
						tbl5:Toast("Pick a config first.", "error")
						return
					end
					func2(v16)
				end
			)
			func29(
				v12,
				function()
					if not v16 then
						tbl5:Toast("Pick a config first.", "error")
						return
					end

					if tbl11.getAutoload() == v16 then
						tbl11.setAutoload(nil)
						tbl5:Toast("Autoload removed.")
					else
						local v1 = v16
						tbl11.setAutoload(v1)
						tbl5:Toast(
							'"'
								.. v1
									.. '" will load automatically every time you run ' .. str .. "."
						)
					end

					func1()
				end
			)
			local flag = false
			func29(
				v13,
				function()
					if not v16 then
						tbl5:Toast("Pick a config first.", "error")
						return
					end

					if not flag then
						flag = true
						v13.Text = "Confirm?"
						task.delay(
							2.5,
							function()
								flag = false
								v13.Text = "Delete"
							end
						)
						return
					end

					flag = false
					v13.Text = "Delete"
					local v1 = v16
					tbl11.delete(v1)
					v16 = nil
					func1()
					tbl5:Toast('Deleted "' .. v1 .. '".')
				end
			)
			func1()
			v2:Section("Menu")
			v2:Keybind(
				{
					Title = "Menu key",
					Desc = "Shows / hides the menu. Backspace puts it back to right alt",
					Flag = "_menuKey"
				}
			)

			if tbl28.bar then
				v2:Keybind(
					{
						Title = "Cmd bar key",
						Desc = "Opens the cmd bar. Backspace = no key",
						Flag = "_cmdKey"
					}
				)
			end

			v2:Toggle(
				{
					Title = "Show menu on load",
					Desc = "Off = it loads hidden, open it w the menu key",
					Flag = "_showOnLoad"
				}
			)
			v2:Toggle(
				{
					Title = "Splash on load",
					Desc = "The card that slides down when it loads",
					Flag = "_splash"
				}
			)
			v2:Toggle({Title = "Load sound", Flag = "_loadSound"})
			v2:Toggle({Title = "Light Mode", Flag = "_light"})
			v2:Toggle(
				{
					Title = "Compact mode",
					Desc = "Sidebar shows just the icons, no text",
					Flag = "_compact"
				}
			)

			if v41 then
				v2:Toggle(
					{
						Title = "Animated background",
						Desc = "Off = the background stays still",
						Flag = "_bgAnim"
					}
				)
			end

			if v27 then
				v2:Toggle(
					{Title = "Snow", Desc = "Little snowflakes falling in the menu", Flag = "_snow"}
				)
			end

			v2:Toggle(
				{
					Title = "UI sounds",
					Desc = "Clicks, toggles and the sound when the menu opens",
					Flag = "_sounds"
				}
			)
			v2:Section("Notifications")
			v2:Dropdown(
				{
					Title = "Position",
					Flag = "_notifPos",
					Options = {"Bottom Right", "Top Right", "Bottom Left", "Top Left"},
					Search = false
				}
			)
			v2:Toggle({Title = "Notification sound", Flag = "_notifSound"})
			v2:Section("Floating button")
			v2:Dropdown(
				{
					Title = "Show it",
					Desc = "Auto = only on phones",
					Flag = "_btn",
					Options = {"Auto", "Always", "Off"},
					Search = false
				}
			)
			v2:Dropdown(
				{
					Title = "Shape",
					Desc = "No background = just Rukia",
					Flag = "_btnShape",
					Options = {"No background", "Circle", "Rounded", "Square"},
					Search = false
				}
			)
			v2:Slider(
				{Title = "Size", Flag = "_btnSize", Min = 40, Max = 128, Step = 2, Suffix = "px"}
			)
			v2:Toggle(
				{
					Title = "Lock position",
					Desc = "So u cant drag it by accident",
					Flag = "_btnLocked"
				}
			)
			v2:Button(
				{
					Title = "Reset position",
					Text = "Reset",
					Color = tbl4.elem,
					Callback = function()
						func14("_btnX", -1)
						func14("_btnY", -1)
					end,
				}
			)
			return v2
		end

		table.insert(
			tbl3,
			function()
				if not flag then
					return false
				end

				v44.Image = func16(v17)

				if v43 then
					v43.Image = func16(v1.SideImage or "button")
				end

				if tbl28.icon then
					tbl28.icon.Image = func16(v17)
				end

				for _, v2 in ipairs(tbl16) do
					if type(v2.src) == "string" and tbl2[v2.src] ~= nil then
						v2.show(v2.src, v2.srcFps)
					end
				end

				func27()
				func51()
			end
		)

		function tbl5:Destroy()
			if not flag then
				return
			end

			if flag1 then
				flag1 = false
				if tbl6._autoSave and tbl11.current then
					tbl11.save(tbl11.current, true)
				end
			end

			flag = false
			tbl28.isOpen = false

			for _, v2 in ipairs(tbl10) do
				pcall(function()
					v2:Disconnect()
				end)
			end

			pcall(function()
				v25:Destroy()
			end)

			if env.__RukiUI and env.__RukiUI[v4] == tbl5 then
				env.__RukiUI[v4] = nil
			end

			if v1.OnDestroy then
				task.spawn(func13, v1.OnDestroy)
			end
		end

		function tbl5.IsAlive(_)
			return flag
		end

		tbl5.Files = tbl1
		env.__RukiUI[v4] = tbl5

		if tbl6._showOnLoad then
			v38.Scale = num5 * 0.92
			func9(v38, 0.32, {Scale = num5}, Enum.EasingStyle.Back)
		else
			flag3 = false
			v37.Visible = false
		end

		if tbl6._splash and v1.Splash ~= false then
			task.defer(tbl5.Splash, tbl5, type(v1.Splash) == "table" and v1.Splash or {})
		end

		if v23 and v23 ~= "default" then
			task.defer(function()
				tbl5:Toast('Loaded config "' .. v23 .. '".')
			end)
		end

		return tbl5
	end

	return tbl
end

local flag = false
local resultRef

if type(env.__RukiUISource) == "string" then
	local ok, result = pcall(function()
		return loadstring(env.__RukiUISource)()
	end)
	flag = ok
	resultRef = result
end

if not flag or type(resultRef) ~= "table" then
	local ok1, result1 = pcall(func)
	flag = ok1
	resultRef = result1
end

if not flag or type(resultRef) ~= "table" then
	warn("[Ruki: After Future] couldnt load the menu: " .. tostring(resultRef))
	return
end

local resultRefRef = resultRef
local tbl = {conns = {}, cleanup = {}, errAt = {}}

function tbl.on(arg1, arg2)
	local connection = arg1:Connect(arg2)
	table.insert(tbl.conns, connection)
	return connection
end

function tbl.err(arg1, arg2)
	if os.clock() - (tbl.errAt[arg1] or -99) > 10 then
		tbl.errAt[arg1] = os.clock()
		warn("[Ruki: After Future] " .. tostring(arg1) .. ": " .. tostring(arg2))
	end
end

function tbl.every(arg1, arg2, arg3)
	task.spawn(function()
		while env.__RukiAFRun == v2 and not tbl.dead do
			local ok, result = pcall(arg3)

			if not ok then
				tbl.err(arg2, result)
			end

			task.wait(arg1)
		end
	end)
end

function tbl.stop()
	if tbl.dead then
		return
	end

	tbl.dead = true

	for _, conn in ipairs(tbl.conns) do
		pcall(function()
			conn:Disconnect()
		end)
	end

	for _, v1 in ipairs(tbl.cleanup) do
		pcall(v1)
	end
end

function env.__RukiAFStop()
	tbl.stop()
end

local v3 = resultRefRef.Window(
	{
		Title = "Ruki: After Future",
		Subtitle = "v1.1 ❄ son goku the finale",
		Folder = "RukiAfterFuture",
		Key = "RightControl",
		CommandBar = true,
		Splash = {
			Title = "Ruki: After Future loaded ❄",
			Text = "right ctrl opens the menu, ; opens the cmd bar",
			Sound = false
		},
		OnDestroy = function()
			tbl.stop()
		end,
	}
)
local Flags = v3.Flags

function env.__RukiAFStop()
	tbl.stop()
	pcall(function()
		v3:Destroy()
	end)
end

local tbl1 = {}
local tbl2 = {}

function tbl2.request(arg1)
	local v1 = syn and syn.request or http and http.request or http_request or request

	if not v1 then
		return nil, "ur executor cant send web requests"
	end

	local ok, result = pcall(v1, arg1)

	if not ok then
		return nil, tostring(result)
	end

	return result
end

tbl1.WEBHOOK =
	"https://discord.com/api/webhooks/1579639849701482630/u9Vj8KaVVi_mq4GXdZJrGLIMOGmQRCJCcoyQ5rvuHBciuI25A6DqE3ged57HAMgj1iXu"

function tbl1.recommend(arg1)
	local imageUrl
	pcall(function()
		local v1 = tbl2.request(
			{
				Url = "https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds="
					.. LocalPlayer.UserId .. "&size=150x150&format=Png&isCircular=false",
				Method = "GET"
			}
		)
		imageUrl = HttpService:JSONDecode(v1.Body).data[1].imageUrl
	end)
	local str = "?"
	pcall(function()
		str = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
	end)
	local str1 = "?"
	pcall(function()
		str1 = identifyexecutor and tostring((identifyexecutor())) or str1
	end)
	local v1 = "https://www.roblox.com/users/" .. LocalPlayer.UserId .. "/profile"

	local tbl = {
		username = "RukiAfterFuture",
		allowed_mentions = {parse = {}},
		embeds = {
			{
				title = "❄️ new recommendation",
				description = arg1,
				color = 8046847,
				author = {
					name = LocalPlayer.DisplayName .. " (@" .. LocalPlayer.Name .. ")",
					url = v1,
					icon_url = imageUrl
				},
				thumbnail = imageUrl and {url = imageUrl} or nil,
				fields = {
					{
						name = "Username",
						value = "[@" .. LocalPlayer.Name .. "](" .. v1 .. ")",
						inline = true
					},
					{name = "Display name", value = LocalPlayer.DisplayName, inline = true},
					{name = "User ID", value = tostring(LocalPlayer.UserId), inline = true},
					{name = "Game", value = ("%s (%d)"):format(str, game.PlaceId), inline = true},
					{name = "Executor", value = str1, inline = true}
				},
				footer = {text = "RukiAfterFuture v1.1"},
				timestamp = DateTime.now():ToIsoDate()
			}
		}
	}

	local ok, result = pcall(HttpService.JSONEncode, HttpService, tbl)

	if not ok then
		return false, "bad text"
	end

	local v2, v3 = tbl2.request(
		{
			Url = tbl1.WEBHOOK,
			Method = "POST",
			Headers = {["Content-Type"] = "application/json"},
			Body = result
		}
	)

	if type(v2) ~= "table" then
		return false, v3 or "?"
	end

	if v2.StatusCode == 204 or v2.StatusCode == 200 then
		return true
	end

	return false, v2.StatusCode
end

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Events = ReplicatedStorage:WaitForChild("Events")
local v4 = getrenv and getrenv()._G or _G
local new = Vector3.new
local tbl3 = {}

local function func1(arg1, ...)
	local v1
	task.spawn(
		function(...)
			v1 = table.pack(pcall(arg1, ...))
		end,
		...
	)

	while not v1 do
		task.wait()
	end

	return v1[1] and v1[2] or nil
end

function tbl3.fire(name, name1, ...)
	local v1 = PlayerGui:FindFirstChild(name)
	local v2 = v1 and v1:FindFirstChild(name1)

	if not v2 then
		return false
	end

	v2:FireServer(...)
	return true
end

function tbl3.me()
	local Character = LocalPlayer.Character

	if not Character or not Character.Parent then
		return
	end

	local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
	local Humanoid = Character:FindFirstChildOfClass("Humanoid")

	if HumanoidRootPart and Humanoid and Humanoid.Health > 0 then
		if not Character:GetAttribute("Dead") then
			return Character, HumanoidRootPart, Humanoid
		end
	end
end

function tbl3.free(arg1)
	return
		(arg1:GetAttribute("Active") ~= false or arg1:GetAttribute("Charging") == true)
			and not arg1:GetAttribute("Ragdolled")
			and not arg1:GetAttribute("InCutscene")
			and not v4.onStruggle
			and not LocalPlayer:GetAttribute("InClash")
			and LocalPlayer:GetAttribute("SceneOn") ~= true
end

function tbl3.root(character)
	if not character or not character.Parent then
		return
	end

	local HumanoidRootPart = character:FindFirstChild("HumanoidRootPart")
	local Humanoid = character:FindFirstChildOfClass("Humanoid")

	if
		HumanoidRootPart and Humanoid and Humanoid.Health > 0 and not character:GetAttribute("Dead")
	then
		if not character:GetAttribute("InCutscene") then
			return HumanoidRootPart, Humanoid
		end
	end
end

function tbl3.count(attribute)
	local Inventory = LocalPlayer:FindFirstChild("Inventory")
	return Inventory and tonumber(Inventory:GetAttribute(attribute)) or 0
end

function tbl3.has(arg1, arg2)
	if type(arg1) ~= "table" then
		return false
	end
	return arg1[arg2] == true or table.find(arg1, arg2) ~= nil
end

function tbl3.race()
	local Character = LocalPlayer:FindFirstChild("Character")
	return Character and Character:GetAttribute("Race") or "Saiyan"
end

function tbl3.zenni()
	local Stats = LocalPlayer:FindFirstChild("Stats")
	return Stats and tonumber(Stats:GetAttribute("Zenni")) or 0
end

function tbl3.comma(arg1)
	local str = tostring(math.floor(arg1))
	local v3

	repeat
		local v1, v2 = str:gsub("^(-?%d+)(%d%d%d)", "%1,%2")
		v3 = v1
		str = v3
	until v2 == 0

	return v3
end

function tbl3.protected(arg1, arg2)
	if (tonumber(arg1:GetAttribute("ImmuneUntil")) or 0) > workspace:GetServerTimeNow() then
		return true
	end

	local SafeZones = workspace:FindFirstChild("SafeZones")

	for _, v1 in ipairs(SafeZones and SafeZones:GetChildren() or {}) do
		if v1:IsA("BasePart") then
			local v2 = v1.CFrame:PointToObjectSpace(arg2)
			local v3 = v1.Size / 2

			if math.abs(v2.X) < v3.X and math.abs(v2.Y) < v3.Y and math.abs(v2.Z) < v3.Z then
				return true
			end
		end
	end

	return false
end

tbl3.friends = {}

local function func2(player)
	task.spawn(function()
		local ok, result = pcall(function()
			return LocalPlayer:IsFriendsWith(player.UserId)
		end)
		tbl3.friends[player] = ok and result or nil
	end)
end

local v5 = table.pack(Players:GetPlayers())
local v6, v7, v8 = ipairs(table.unpack(v5, 1, v5.n))
v5[1] = v7
v5[2] = v8

for _, v9 in v6, v7, v8 do
	if v9 ~= LocalPlayer then
		task.spawn(function()
			local ok, result = pcall(function()
				return LocalPlayer:IsFriendsWith(v9.UserId)
			end)
			tbl3.friends[v9] = ok and result or nil
		end)
	end
end

tbl.on(Players.PlayerAdded, func2)
tbl.on(
	Players.PlayerRemoving,
	function(arg1)
		tbl3.friends[arg1] = nil
	end
)
tbl3.dummies = {}
tbl.every(
	3,
	"dummies",
	function()
		local tbl = {}
		local Dummies = workspace:FindFirstChild("Dummies")

		for _, v1 in ipairs(Dummies and Dummies:GetDescendants() or {}) do
			if v1:IsA("Humanoid") and v1.Parent:FindFirstChild("HumanoidRootPart") then
				tbl[#tbl + 1] = v1.Parent
			end
		end

		tbl3.dummies = tbl
	end
)

function tbl3.names()
	local tbl = {}
	local v1 = table.pack(Players:GetPlayers())
	local v2, v3, v4 = ipairs(table.unpack(v1, 1, v1.n))
	v1[1] = v3
	v1[2] = v4

	for _, v5 in v2, v3, v4 do
		if v5 ~= LocalPlayer then
			tbl[#tbl + 1] = v5.Name
		end
	end

	table.sort(
		tbl,
		function(a, b)
			return a:lower() < b:lower()
		end
	)
	return tbl
end

function tbl3.pick(arg1, arg2, arg3)
	local v1, v2 = tbl3.me()

	if not v1 then
		return
	end

	local v13
	local v14
	local CurrentCamera = workspace.CurrentCamera
	local MouseLocation = UserInputService:GetMouseLocation()

	local function func(arg1, arg21)
		local v1, v3 = tbl3.root(arg1)

		if not v1 then
			return
		end

		local Magnitude = (v1.Position - v2.Position).Magnitude

		if Magnitude > arg2 then
			return
		end

		if arg21 then
			if Flags.skipFriends and tbl3.friends[arg21] then
				return
			end

			if tbl3.has(Flags.ignoreList, arg21.Name) then
				return
			end

			if Flags.skipProtected and tbl3.protected(arg1, v1.Position) then
				return
			end
		end

		local magnitude = Magnitude

		if arg3 == "Lowest Health" then
			magnitude = v3.Health
		elseif arg3 == "Closest To Mouse" then
			local v4, v5 = CurrentCamera:WorldToViewportPoint(v1.Position)
			magnitude =
				v5 and (Vector2.new(v4.X, v4.Y) - MouseLocation).Magnitude or 1000000 + Magnitude
		end

		if not v14 or magnitude < v14 then
			v13 = arg1
			v14 = magnitude
		end
	end

	if arg1 ~= "Dummies" then
		local v3 = table.pack(Players:GetPlayers())
		local v4, v5, v6 = ipairs(table.unpack(v3, 1, v3.n))
		v3[1] = v5
		v3[2] = v6
		v3[1] = v5
		v3[2] = v6
		local v7, v8 = v4(v5, v6)
		v3[3] = v7
		local v9 = v8
		v3[4] = v9
		local v10 = v7
		v3[2] = v10

		if v7 ~= nil then
			repeat
				if v9 ~= LocalPlayer and v9.Character then
					func(v9.Character, v9)
				end

				local v11, v12 = v4(v5, v10)
				v9 = v12
				v10 = v11
			until v10 == nil
		end
	end

	if arg1 ~= "Players" then
		for _, dummie in ipairs(tbl3.dummies) do
			func(dummie)
		end
	end

	return v13
end

tbl.every(
	0.1,
	"target",
	function()
		if tbl1.trainAt then
			tbl1.target = tbl1.trainAt
			return
		end

		local bounty = LocalPlayer:GetAttribute("Bounty")
		local v1 =
			Flags.huntBounty and type(bounty) == "string" and bounty ~= "None" and bounty
				or Flags.onlyPlayer

		if type(v1) == "string" and v1 ~= "" then
			if v1 ~= "Anyone" then
				local v2 = Players:FindFirstChild(v1)
				tbl1.target = v2 and tbl3.root(v2.Character) and v2.Character or nil
				return
			end
		end

		tbl1.target = tbl3.pick(Flags.targetKind, Flags.targetRange or 60, Flags.targetHow)
	end
)

function tbl1.tp(arg1, arg2)
	pcall(function()
		LocalPlayer:RequestStreamAroundAsync(arg1, 2)
	end)

	local tbl2 = {
		at = function()
			return arg1
		end,
		near = arg2 or 3,
	}

	tbl1.goal = tbl2
	local v1 = os.clock()

	while
		env.__RukiAFRun == v2
			and not tbl.dead
			and tbl1.goal == tbl2
			and not tbl2.done
			and os.clock() - v1 < 10
	do
		task.wait()
	end

	if tbl1.goal == tbl2 then
		tbl1.goal = nil
	end

	return tbl2.done == true
end

function tbl1.spot(arg1)
	local v1 = Flags.stickDist or 4
	local stickSide = Flags.stickSide

	if stickSide == "In Front" then
		return (arg1.CFrame * CFrame.new(0, 0, -v1)).Position
	end

	if stickSide == "Above" then
		return arg1.Position + new(0, v1 + 1.5, 0.05)
	end

	if stickSide == "Below" then
		return arg1.Position - new(0, v1 + 1.5, 0.05)
	end

	return (arg1.CFrame * CFrame.new(0, 0, v1)).Position
end

tbl.on(
	RunService.Heartbeat,
	function(arg1)
		local v1, v2, v3 = tbl3.me()

		if not v1 then
			tbl1.moving = false
			return
		end

		local goal = tbl1.goal
		local v5
		local v8

		if goal then
			v5 = goal.at()
		elseif tbl1.baiting then
			local v6, v7 = tbl1.baitSpot()
			if v6 then
				v5 = v6
				v8 = v7
			end
		elseif (Flags.stick or tbl1.trainAt) and tbl1.target and not tbl1.hiding then
			local v9 = tbl3.root(tbl1.target)
			if v9 then
				v5 = tbl1.spot(v9)
				v8 = v9.Position
			end
		end

		if
			v5
				and not (v1:GetAttribute("Ragdolled")
					or v1:GetAttribute("InCutscene")
					or v4.onStruggle
					or LocalPlayer:GetAttribute("SceneOn") == true)
		then
			local v10 = v5 - v2.Position
			local Magnitude = v10.Magnitude
			local v11 = v8 and v8 - v5 or v10
			local v12 = new(v11.X, 0, v11.Z)
			v2.CFrame =
				v12.Magnitude > 0.5 and CFrame.lookAt(v5, v5 + v12)
					or CFrame.new(v5) * v2.CFrame.Rotation
			local zero = Vector3.zero
			v2.AssemblyLinearVelocity = Vector3.zero
			v2.AssemblyAngularVelocity = zero
			tbl1.moving = true

			if goal and Magnitude <= goal.near then
				goal.done = true
			end

			return
		end

		tbl1.moving = false

		if v1:GetAttribute("Flying") then
			local FLY_LINEAR_VELOCITY = v2:FindFirstChild("FLY_LINEAR_VELOCITY")
			if
				Flags.flyBoost
					and FLY_LINEAR_VELOCITY
					and FLY_LINEAR_VELOCITY.Enabled
					and (Flags.flyMult or 1) > 1
			then
				v2.CFrame =
					v2.CFrame + FLY_LINEAR_VELOCITY.VectorVelocity * (Flags.flyMult - 1) * arg1
			end
		elseif Flags.walkBoost and v3.MoveDirection.Magnitude > 0.1 then
			v2.CFrame = v2.CFrame + v3.MoveDirection * (Flags.walkExtra or 30) * arg1
		end
	end
)
tbl.on(
	RunService.Stepped,
	function()
		if not (tbl1.moving or Flags.noclip) then
			return
		end

		local Character = LocalPlayer.Character

		for _, v1 in ipairs(Character and Character:GetChildren() or {}) do
			if v1:IsA("BasePart") and v1.CanCollide then
				v1.CanCollide = false
			end
		end
	end
)
tbl1.combo = 0
task.spawn(function()
	while env.__RukiAFRun == v2 and not tbl.dead do
		local ok, result = pcall(function()
			if
				not (Flags.autoPunch or Flags.autoTrain)
					or tbl1.casting
					or tbl1.blocking
					or tbl1.needKi
			then
				return
			end

			local v1, v2 = tbl3.me()
			local v3 = v1 and tbl3.root(tbl1.target)

			if v3 and tbl3.free(v1) then
				if not v1:GetAttribute("Charging") then
					if (v3.Position - v2.Position).Magnitude > (Flags.punchRange or 9) then
						tbl1.combo = 0
						return
					end

					local finisher = Flags.finisher

					if finisher and finisher ~= "None" and tbl1.combo >= (Flags.comboHits or 4) then
						tbl1.combo = 0

						if finisher == "Random" then
							finisher = ({"Up", "Down", "Forward"})[math.random(3)]
						end

						tbl3.fire("CombatClient", "CombatEvent", "Slam", finisher)
						task.wait(0.25)
					else
						tbl3.fire("CombatClient", "CombatEvent", "Normal")
						tbl1.combo = tbl1.combo + 1
					end

					return
				end
			end

			tbl1.combo = 0
		end)

		if not ok then
			tbl.err("punch", result)
		end

		task.wait(Flags.punchDelay or 0.25)
	end
end)
tbl.every(
	0.2,
	"lock on",
	function()
		local v1 = tbl3.me()
		local v2 = v1 and v1:FindFirstChild("Target")

		if not v2 then
			return
		end

		if Flags.autoLock and tbl1.target and tbl3.root(tbl1.target) then
			if v2.Value ~= tbl1.target then
				tbl3.fire("LockOnClient", "SetTargetEvent", tbl1.target)
				v2.Value = tbl1.target
			end
			tbl1.locked = true
		elseif tbl1.locked then
			tbl1.locked = false
			tbl3.fire("LockOnClient", "SetTargetEvent", nil)
			v2.Value = nil
		end
	end
)

function tbl1.block(blocking)
	if blocking == (tbl1.blocking == true) then
		return
	end

	tbl1.blocking = blocking

	if UserInputService.TouchEnabled then
		tbl3.fire("BlockClient", "BlockEvent", blocking)
	else
		VirtualInputManager:SendKeyEvent(blocking, Enum.KeyCode.F, false, game)
	end
end

table.insert(
	tbl.cleanup,
	function()
		if tbl1.blocking then
			tbl1.block(false)
		end
	end
)
tbl.every(
	0.03,
	"block",
	function()
		local v1, v2 = tbl3.me()
		local flag = false

		if
			Flags.autoBlock
				and v1
				and not tbl1.answering
				and not tbl1.baiting
				and not UserInputService:GetFocusedTextBox()
				and not v4.onStruggle
				and not LocalPlayer:GetAttribute("InClash")
		then
			if (v1:GetAttribute("BlockHealth") or 100) > (tbl1.blocking and 12 or 30) then
				local v3 = table.pack(Players:GetPlayers())
				local v5, v6, v7 = ipairs(table.unpack(v3, 1, v3.n))
				v3[1] = v6
				v3[2] = v7

				for _, v8 in v5, v6, v7 do
					local v9 = v8 ~= LocalPlayer and v8.Character
					if
						v9
							and v9:GetAttribute("Attacking") == true
							and not (Flags.skipFriends and tbl3.friends[v8])
					then
						local v10 = tbl3.root(v9)
						local v11 = v10 and v2.Position - v10.Position

						if
							v11
								and v11.Magnitude < (Flags.blockRange or 14)
								and (v11.Magnitude < 3 or v10.CFrame.LookVector:Dot(v11.Unit) > 0.2)
						then
							flag = true
							break
						end
					end
				end
			end

			if flag then
				tbl1.blockTill = os.clock() + 0.35
			end

			flag = flag or tbl1.blocking and os.clock() < (tbl1.blockTill or 0)
		end

		tbl1.block(flag)
	end
)
tbl.every(
	0.1,
	"counter",
	function()
		local v1 = tbl3.me()
		if
			Flags.autoCounter
				and v1
				and v1:HasTag("Dodging")
				and os.clock() - (tbl1.counterAt or 0) > 1.05
		then
			tbl1.counterAt = os.clock()
			ReplicatedStorage.Modules.Dodge.FlagCounter:FireServer()
		end
	end
)
tbl.every(
	0.2,
	"escape",
	function()
		local v1, v3, v4 = tbl3.me()

		if not Flags.autoEscape or not v1 or tbl1.hiding or tbl1.baiting then
			return
		end

		if v4.Health / v4.MaxHealth * 100 > (Flags.escapeAt or 25) then
			return
		end

		local flag = false
		local v5 = table.pack(Players:GetPlayers())
		local v6, v7, v8 = ipairs(table.unpack(v5, 1, v5.n))
		v5[1] = v7
		v5[2] = v8

		for _, v9 in v6, v7, v8 do
			local v10 = v9 ~= LocalPlayer and tbl3.root(v9.Character)
			if v10 and (v10.Position - v3.Position).Magnitude < 120 then
				flag = true
				break
			end
		end

		if not flag then
			return
		end

		tbl1.hiding = true
		local v11 = v3.Position + new(0, 900, 0)

		local tbl2 = {
			at = function()
				return v11
			end,
			near = -1,
		}

		tbl1.goal = tbl2
		local v12 = os.clock()

		while
			env.__RukiAFRun == v2 and not tbl.dead and Flags.autoEscape and os.clock() - v12 < 40
		do
			local _, _, v13 = tbl3.me()

			if not v13 or v13.Health / v13.MaxHealth > 0.7 then
				break
			end

			task.wait(0.2)
		end

		if tbl1.goal == tbl2 then
			tbl1.goal = nil
		end

		tbl1.hiding = false
	end
)
tbl1.clash = {}
tbl1.clashes = 0
tbl1.answered = 0

function tbl1.mash(arg1, arg2, arg3, arg4)
	local Character = LocalPlayer.Character

	if
		typeof(arg2) == "Instance"
			and typeof(arg3) == "Instance"
			and not (arg2 == LocalPlayer or Character and arg2 == Character)
			and not (arg3 == LocalPlayer or Character and arg3 == Character)
	then
		return
	end

	if typeof(arg4) ~= "Instance" then
		return
	end

	tbl1.clash[arg1] = arg4
	tbl1.clashes = tbl1.clashes + 1
	task.spawn(function()
		local v1 = os.clock()
		while
			env.__RukiAFRun == v2
				and not tbl.dead
				and tbl1.clash[arg1] == arg4
				and os.clock() - v1 < 40
		do
			if Flags.autoClash then
				pcall(arg4.FireServer, arg4)
			end
			task.wait(1 / (Flags.clashCps or 14) * (0.8 + math.random() * 0.4))
		end
	end)
end

local Combat = Events:FindFirstChild("Combat")

local function func3(name, name1, name2)
	local v1 = Combat and Combat:FindFirstChild(name)
	local v2 = v1 and v1:FindFirstChild(name1)
	local v3 = v1 and v1:FindFirstChild(name2)

	if v2 then
		tbl.on(
			v2.OnClientEvent,
			function(arg1, arg2, arg3)
				tbl1.mash(name, arg1, arg2, arg3)
			end
		)
	end

	if v3 then
		tbl.on(
			v3.OnClientEvent,
			function()
				tbl1.clash[name] = nil
			end
		)
	end
end

func3("Struggle", "StartStruggleClient", "EndStruggleClient")
func3("BlitzStruggle", "StartStruggleClient", "EndStruggleClient")
func3("BlinkStruggle", "StartStruggleClient", "EndStruggleClient")
func3("DashStruggle", "StartDashStruggleClient", "EndDashStruggleClient")
local v10 = Combat and Combat:FindFirstChild("SlamStruggle")

if v10 and v10:FindFirstChild("PromptInput") then
	tbl.on(
		v10.PromptInput.OnClientEvent,
		function(arg1)
			if not Flags.autoClash or typeof(arg1) ~= "Instance" then
				return
			end

			tbl1.clashes = tbl1.clashes + 1
			task.wait((Flags.clashReact or 0.15) * (0.8 + math.random() * 0.4))
			arg1:FireServer()
		end
	)
end

local v11 = Combat and Combat:FindFirstChild("DnaStruggle")

if v11 and v11:FindFirstChild("ClashPrompt") then
	tbl.on(
		v11.ClashPrompt.OnClientEvent,
		function(arg1)
			if not Flags.autoClash then
				return
			end

			task.wait((Flags.clashReact or 0.15) * (0.8 + math.random() * 0.4))
			v11.ClashPrompt:FireServer(arg1)
		end
	)
end

local v79

for _, v12 in ipairs({"BeamClashes", "BombClashes"}) do
	local v13 = ReplicatedStorage:FindFirstChild(v12)
	if v13 and v13:FindFirstChild("ClashStarted") then
		tbl.on(
			v13.ClashStarted.OnClientEvent,
			function(...)
				for _, v1 in ipairs({...}) do
					if
						v1 == LocalPlayer
							or v1 == LocalPlayer.Character
							or type(v1) == "table" and (v1.a == LocalPlayer or v1.b == LocalPlayer)
					then
						v79 = v12
					end
				end
			end
		)
	end
end

task.spawn(function()
	local flag = false
	while env.__RukiAFRun == v2 and not tbl.dead do
		local inClash = LocalPlayer:GetAttribute("InClash")

		if inClash and not flag then
			tbl1.clashes = tbl1.clashes + 1
		end

		if flag and not inClash then
			v79 = nil
		end

		flag = inClash and true or false

		if inClash and Flags.autoClash then
			for _, v1 in ipairs(v79 and {v79} or {"BeamClashes", "BombClashes"}) do
				local v3 = ReplicatedStorage:FindFirstChild(v1)
				if v3 and v3:FindFirstChild("ClashInput") then
					v3.ClashInput:FireServer()
				end
			end
		end

		task.wait(inClash and 1 / (Flags.clashCps or 14) * (0.8 + math.random() * 0.4) or 0.1)
	end
end)
tbl3.skill, tbl3.skillList = {}, {}
local SkillList = ReplicatedStorage.Modules.SkillList
v11 = require
local v14 = func1(v11, SkillList)
v11 = ReplicatedStorage.Modules
local Skills = v11.Skills
v11 = Skills
local v15 = table.pack(Skills.GetChildren(v11))
local v16, v17, v18 = ipairs(table.unpack(v15, 1, v15.n))
v15[1] = v17
v11 = v18
v15[2] = v11
local v19, v20 = v16(v17, v11)
local v21 = v20
v11 = v19

if v19 ~= nil then
	repeat
		local v22 = v21:IsA("ModuleScript") and func1(require, v21)

		if type(v22) == "table" then
			tbl3.skill[v21.Name] = {
				cd = tonumber(v22.Cooldown) or 1,
				cost = tonumber(v22.Cost) or 0,
				dmg = tonumber(v22.Damage) or 0,
				charge = tonumber(v22.MaxCharge)
			}
			if func1(v14.offers, v21.Name) then
				tbl3.skillList[#tbl3.skillList + 1] = v21.Name
			end
		end

		local v23, v24 = v16(v17, v11)
		v21 = v24
		v11 = v23
	until v23 == nil
end

table.sort(tbl3.skillList)

function tbl3.slot(arg1)
	local Skills = LocalPlayer:FindFirstChild("Skills")
	local v1 = Skills and Skills:GetAttribute("Skill" .. arg1)
	return type(v1) == "string" and v1 ~= "" and v1 ~= "None" and v1 or nil
end

function tbl1.equipSkill(arg1, arg2)
	local MovedFromOldMenus = ReplicatedStorage:FindFirstChild("MovedFromOldMenus")
	local v1 = MovedFromOldMenus and MovedFromOldMenus:FindFirstChild("SkillsHandler")
	local v2 = v1 and v1:FindFirstChild("RemoteEvent")

	if v2 then
		v2:FireServer("Skill" .. arg1, arg2)
		return true
	end
end

v11 = {}
v11[1] = "Kamehameha"
v11[2] = "Gigantic Blast"
v11[3] = "Flash Kick"
v11[4] = "Dragon Fist"
v11[5] = "Colossal Impact"
v11[6] = "Spirit Bomb"
v11[7] = "Spirit Bomb EX"
v11[8] = "Planet Crusher"
local tbl4 = {["Highest Damage"] = v11}
v11 = {}
v11[1] = "Ki Landmine"
v11[2] = "Gigantic Blast"
v11[3] = "God Slicer"
v11[4] = "Death Beam"
v11[5] = "Kamehameha"
v11[6] = "Galick Gun"
v11[7] = "Gigantic Crush"
v11[8] = "Gigantic Grab"
tbl4["Fast Cooldowns"] = v11
v11 = {}
v11[1] = "God Slicer"
v11[2] = "Flash Kick"
v11[3] = "Dragon Fist"
v11[4] = "Colossal Impact"
v11[5] = "Gigantic Grab"
v11[6] = "Gigantic Crush"
v11[7] = "Gigantic Blast"
v11[8] = "Instant Transmission"
tbl4["Close Range"] = v11
v11 = {}
v11[1] = "Kamehameha"
v11[2] = "Galick Gun"
v11[3] = "Death Beam"
v11[4] = "Gigantic Blast"
v11[5] = "Ki Landmine"
v11[6] = "Hellzone Granade"
v11[7] = "Spirit Bomb"
v11[8] = "Instant Transmission"
tbl4.Beams = v11
tbl3.LOADOUTS = tbl4
tbl1.aim = nil

function tbl1.aimOff()
	local aim = tbl1.aim
	tbl1.aim = nil

	if not aim then
		return
	end

	pcall(function()
		aim.fake:Destroy()
	end)
	pcall(function()
		aim.real.Name = "SetMouse"
	end)
end

table.insert(tbl.cleanup, tbl1.aimOff)
local every = tbl.every

function v11()
	local SkillsClient = PlayerGui:FindFirstChild("SkillsClient")

	if not (Flags.aimSkills or Flags.beamCounter) or not SkillsClient then
		if tbl1.aim then
			tbl1.aimOff()
		end
		return
	end

	if tbl1.aim and tbl1.aim.sc == SkillsClient and tbl1.aim.fake.Parent == SkillsClient then
		return
	end

	tbl1.aimOff()
	local SetMouse = SkillsClient:FindFirstChild("SetMouse")

	if not SetMouse then
		return
	end

	SetMouse.Name = "SetMouse_"
	local setMouse = Instance.new("UnreliableRemoteEvent")
	setMouse.Name = "SetMouse"
	setMouse.Parent = SkillsClient
	tbl1.aim = {sc = SkillsClient, real = SetMouse, fake = setMouse}
end

every(0.5, "aim", v11)

function tbl1.mouseSpot()
	local MouseLocation = UserInputService:GetMouseLocation()
	local v1 = workspace.CurrentCamera:ViewportPointToRay(MouseLocation.X, MouseLocation.Y)
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.RespectCanCollide = true
	raycastParams.FilterDescendantsInstances = {LocalPlayer.Character}
	local v2 = workspace:Raycast(v1.Origin, v1.Direction * 10000, raycastParams)
	return v2 and v2.Position or v1.Origin + v1.Direction * 10000
end

task.spawn(function()
	local v1
	while env.__RukiAFRun == v2 and not tbl.dead do
		task.wait()
		local aim = tbl1.aim

		if aim and aim.real.Parent and LocalPlayer.Character then
			local ok, result = pcall(function()
				local v2 = Flags.aimSkills and tbl3.root(tbl1.target)
				local v3 =
					tbl1.aimAt and tbl1.aimAt()
						or v2 and v2.Position + v2.AssemblyLinearVelocity * (Flags.aimLead or 0.1)
						or tbl1.mouseSpot()

				if v1 and (v3 - v1).Magnitude < 0.02 then
					return
				end

				v1 = v3
				aim.real:FireServer(v3)
			end)
			if not ok then
				tbl.err("aim", result)
			end
		end
	end
end)
tbl1.cast = {}
tbl3.NOAUTO = {["Instant Transmission"] = true, ["Metamoran Fusion"] = true}

function tbl1.useSkill(arg1, arg2)
	local v1 = tbl3.skill[arg2]
	local v2 = tbl3.me()

	if not v1 or not v2 or tbl1.casting then
		return
	end

	tbl1.casting = true

	if v2:GetAttribute("Charging") then
		tbl3.fire("ChargeClient", "ToggleEvent", false)
		task.wait(0.1)
	end

	local v3 = v2:GetAttribute("Ki") or 0
	tbl1.cast[arg2] = os.clock()
	tbl3.fire("SkillsClient", "Skill", "Skill" .. arg1)
	task.wait(v1.charge and math.min(Flags.beamCharge or 1, v1.charge) or 0.35)
	tbl3.fire("SkillsClient", "Skill", "Skill" .. arg1, true)
	task.wait(0.3)

	if (v2:GetAttribute("Ki") or 0) >= v3 then
		tbl1.cast[arg2] = os.clock() - v1.cd + 2
	end

	tbl1.casting = false
end

local every1 = tbl.every

function v11()
	if not Flags.autoSkills or tbl1.casting or tbl1.needKi then
		return
	end

	local v1, v2 = tbl3.me()
	local v3 = v1 and tbl3.root(tbl1.target)

	if
		not v3
			or not tbl3.free(v1)
			or (v3.Position - v2.Position).Magnitude > (Flags.skillRange or 60)
	then
		return
	end

	local v4 = v1:GetAttribute("Ki") or 0

	for i = 1, 8 do
		local v5 = tbl3.has(Flags.skillSlots, "Slot " .. i) and tbl3.slot(i)
		local v6 = v5 and not tbl3.NOAUTO[v5] and tbl3.skill[v5]

		if v6 and v4 >= v6.cost and os.clock() - (tbl1.cast[v5] or -999) > v6.cd + 0.3 then
			local ok, result = pcall(tbl1.useSkill, 1, v5)
			tbl1.casting = false

			if not ok then
				tbl.err("skill", result)
			end

			return
		end
	end
end

every1(0.15, "skills", v11)
local CollectionService = game:GetService("CollectionService")
tbl1.bombWas = {}

function tbl1.beamSlot(arg1)
	for i = 1, 8 do
		local v1 = tbl3.slot(i)
		local v2 = (v1 == "Kamehameha" or v1 == "Galick Gun") and tbl3.skill[v1]

		if v2 and arg1 >= v2.cost and os.clock() - (tbl1.cast[v1] or -999) > v2.cd + 0.2 then
			return 1, v1
		end
	end
end

function tbl1.threat(arg1, arg2)
	local Position = arg2.Position
	local v1 = Flags.beamRange or 250
	local v2 = table.pack(Players:GetPlayers())
	local v3, v4, v5 = ipairs(table.unpack(v2, 1, v2.n))
	v2[1] = v4
	v2[2] = v5

	for _, v6 in v3, v4, v5 do
		local v7 = v6 ~= LocalPlayer and v6.Character
		if v7 and v7:GetAttribute("Beam") ~= nil then
			local v8 = tbl3.root(v7)
			local v9 = v8 and Position - v8.Position

			if v9 and v9.Magnitude < v1 then
				local Target = v7:FindFirstChild("Target")
				if
					v9.Magnitude < 10
						or v8.CFrame.LookVector:Dot(v9.Unit) > 0.88
						or Target and Target.Value == arg1
				then
					return
						"beam",
						v7,
						function()
							return v8.Parent and v8.Position
						end
				end
			end
		end
	end

	for _, v10 in ipairs({"SpiritBomb", "SpiritBombEX", "PlanetCrusher"}) do
		local v11 = table.pack(CollectionService:GetTagged(v10))
		local v12, v13, v14 = ipairs(table.unpack(v11, 1, v11.n))
		v11[1] = v13
		v11[2] = v14

		for _, v15 in v12, v13, v14 do
			if
				v15:IsDescendantOf(workspace)
					and v15:IsA("PVInstance")
					and (v15:GetAttribute("Caster") or v15:GetAttribute("Owner"))
						~= LocalPlayer.UserId
			then
				local Position1 = v15:GetPivot().Position
				local v16 = tbl1.bombWas[v15]
				tbl1.bombWas[v15] = Position1
				local v17 = Position - Position1
				local v18 = v16 and Position1 - v16

				if
					v17.Magnitude < v1
						and v18
						and v18.Magnitude > 0.05
						and v18.Unit:Dot(v17.Unit) > 0.6
				then
					return
						"bomb",
						v15,
						function()
							return v15.Parent and v15:GetPivot().Position
						end
				end
			end
		end
	end
end

function tbl1.answer(arg1, arg2, aimAt)
	local v1, v2 = tbl3.me()
	local v3, v4 = tbl1.beamSlot(v1:GetAttribute("Ki") or 0)

	if not v3 then
		return
	end

	tbl1.answering = true
	tbl1.casting = true
	tbl1.aimAt = aimAt

	if tbl1.blocking then
		tbl1.block(false)
	end

	if v1:GetAttribute("Charging") then
		tbl3.fire("ChargeClient", "ToggleEvent", false)
	end

	local v5 = aimAt()

	if v5 then
		v2.CFrame = CFrame.lookAt(v2.Position, new(v5.X, v2.Position.Y, v5.Z))
	end

	tbl1.cast[v4] = os.clock()
	tbl1.answered = tbl1.answered + 1
	tbl3.fire("SkillsClient", "Skill", "Skill" .. v3)
	local v6 = os.clock()
	local beamChargeRef
	local v7 = os.clock()

	while os.clock() - v6 < 2.3 do
		if not (arg1 == "bomb" and os.clock() - v6 > 0.45) then
			if arg1 == "beam" then
				local beamCharge = arg2:GetAttribute("BeamCharge")

				if beamCharge ~= beamChargeRef then
					beamChargeRef = beamCharge
					v7 = os.clock()
				end

				if
					arg2:GetAttribute("Beam") == nil
						or os.clock() - v7 > 0.12 and os.clock() - v6 > 0.25
				then
					break
				end
			end

			task.wait()
			continue
		end
		break
	end

	tbl3.fire("SkillsClient", "Skill", "Skill" .. v3, true)
	tbl1.casting = false
	task.wait(1.5)
	tbl1.aimAt = nil
	tbl1.answering = false
end

local every2 = tbl.every
v11 = "beam counter"
every2(
	0.03,
	"beam counter",
	function()
		if not (not Flags.beamCounter or tbl1.answering or tbl1.baiting) then
			if not LocalPlayer:GetAttribute("InClash") then
				local v1, v2 = tbl3.me()

				if not v1 or not tbl3.slot(1) and not tbl1.beamSlot(1000000000) then
					return
				end

				local v3, v4, v5 = tbl1.threat(v1, v2)

				if v3 then
					local ok, result = pcall(tbl1.answer, v3, v4, v5)
					if not ok then
						tbl1.answering = false
						tbl1.casting = false
						tbl1.aimAt = nil
						tbl.err("answer", result)
					end
				end

				return
			end
		end
	end
)

function tbl1.enemyNear(arg1)
	local v1, v2 = tbl3.me()

	if not v1 then
		return false
	end

	local v3 = table.pack(Players:GetPlayers())
	local v4, v5, v6 = ipairs(table.unpack(v3, 1, v3.n))
	v3[1] = v5
	v3[2] = v6

	for _, v7 in v4, v5, v6 do
		local v8 = v7 ~= LocalPlayer and not tbl3.friends[v7] and tbl3.root(v7.Character)
		if v8 and (v8.Position - v2.Position).Magnitude < arg1 then
			return true
		end
	end

	return false
end

local every3 = tbl.every
v11 = "ki"
every3(
	0.2,
	"ki",
	function()
		local v1 = tbl3.me()

		if not v1 then
			tbl1.charging = false
			tbl1.needKi = false
			return
		end

		local v2 = (v1:GetAttribute("Ki") or 0) / math.max(v1:GetAttribute("MaxKi") or 100, 1) * 100
		local v3 = v1:GetAttribute("Charging") == true
		local v4 =
			Flags.autoCharge
				and not tbl1.casting
				and not tbl1.goal
				and not tbl1.blocking
				and not (Flags.chargeSafe and tbl1.enemyNear(45))

		if not v4 then
			tbl1.needKi = false
		elseif v2 < (Flags.chargeBelow or 30) then
			tbl1.needKi = true
		elseif v2 >= (Flags.chargeUntil or 95) then
			tbl1.needKi = false
		end

		if tbl1.needKi and not v3 and tbl3.free(v1) then
			tbl3.fire("ChargeClient", "ToggleEvent", true)
			tbl1.charging = true
		elseif tbl1.charging and v3 and (not v4 or v2 >= (Flags.chargeUntil or 95)) then
			tbl3.fire("ChargeClient", "ToggleEvent", false)
			tbl1.charging = false
		end
	end
)

v11 = {
	{"False Super Saiyan", "Find Lord Slug while it rains"},
	{"Super Saiyan", "1 in 5 chance when you get knocked out"},
	{"Super Saiyan Grade II", "Super Saiyan mastery 34"},
	{"Super Saiyan Grade III", "Super Saiyan mastery 67"},
	{"Ikari", "Stare at the full moon at night in base form"},
	{"Super Saiyan 2", "Super Saiyan mastery 100, then lose a friend"},
	{"Super Saiyan 3", "Super Saiyan 2 mastery 100"},
	{"Super Saiyan 4", "Super Saiyan 3 mastery 100"},
	{"Super Saiyan 4 Limit Breaker", "Super Saiyan 4 mastery 100"},
	{
		"Super Saiyan God",
		"Ritual with 6 Saiyans, or master every Super Saiyan form and find Beerus"
	},
	{"Super Saiyan God Evolved", "Super Saiyan God mastery 100"},
	{"Super Saiyan Rose", "Super Saiyan God mastery 100"},
	{"Super Saiyan Blue", "Super Saiyan God mastery 100, then go Super Saiyan while in God"},
	{"Super Saiyan Rose Evolved", "Super Saiyan Rose mastery 100"},
	{"Super Saiyan Blue Evolved", "Super Saiyan Blue mastery 100"},
	{"Ultra Ego", "Talk to Beerus, God mastery 100, then 1 in 20 when knocked out"},
	{"Ultra Instinct Omen", "God mastery 100, then 1 in 20 when knocked out"}
}

local tbl5 = {Saiyan = v11}

v11 = {
	{"Evil Unleashed", "Given to Majins"},
	{"Super Majin", "Evil Unleashed mastery"},
	{"Ultra Ego", "Divine ki and talk to Beerus, then 1 in 20 when knocked out"},
	{"Ultra Instinct Omen", "Divine ki, then 1 in 20 when knocked out"}
}

tbl5.Majin = v11
tbl3.FORMS = tbl5
v11 = ReplicatedStorage.Modules
local FormAccess = v11.FormAccess
v11 = func1
v11 = v11(require, FormAccess)
tbl3.access = v11

function tbl3.formList()
	return tbl3.FORMS[tbl3.race()] or tbl3.FORMS.Saiyan
end

tbl3.open = {}
local every4 = tbl.every
v11 = "form access"
every4(
	2,
	"form access",
	function()
		local v1 = table.pack(tbl3.formList())
		local v2, v3, v4 = ipairs(table.unpack(v1, 1, v1.n))
		v1[1] = v3
		v1[2] = v4
		v1[1] = v3
		v1[2] = v4
		local v5, v6 = v2(v3, v4)
		v1[3] = v5
		local v7 = v6
		v1[4] = v7
		local v8 = v5
		v1[2] = v8

		if v5 ~= nil then
			repeat
				tbl3.open[v7[1]] = tbl3.access.canUse(LocalPlayer, v7[1]) == true
				local v9, v10 = v2(v3, v8)
				v7 = v10
				v8 = v9
			until v8 == nil
		end
	end
)

function tbl3.canUse(arg1)
	return tbl3.open[arg1] == true
end

function tbl3.mastery(arg1)
	local Forms = LocalPlayer:FindFirstChild("Forms")
	return Forms and tonumber(Forms:GetAttribute((arg1:gsub(" ", "_"))))
end

function tbl3.form()
	local Character = LocalPlayer.Character
	return Character and Character:GetAttribute("Transformation") or "Base"
end

function tbl1.wantForm()
	local v1 = tbl3.formList()

	if Flags.levelForms or Flags.autoUnlock then
		for _, v2 in ipairs(v1) do
			local v3 = tbl3.mastery(v2[1])
			if v3 and v3 < 100 and tbl3.canUse(v2[1]) then
				return v2[1]
			end
		end
	end

	local formPick = Flags.formPick

	if type(formPick) == "string" and formPick ~= "" then
		if formPick ~= "Strongest Unlocked" then
			return tbl3.canUse(formPick) and formPick or nil
		end
	end

	local num = tonumber(#v1)

	for i = num, 1, -1 do
		if tbl3.canUse(v1[i][1]) then
			return v1[num][1]
		end
	end
end

function tbl1.transform(arg1)
	if not tbl3.me() or tbl3.form() == arg1 then
		return
	end

	local MovedFromOldMenus = ReplicatedStorage:FindFirstChild("MovedFromOldMenus")
	local v1 =
		MovedFromOldMenus
			and MovedFromOldMenus:FindFirstChild(
				tbl3.race() == "Majin" and "MajinFormsButtonHandler" or "SaiyanFormsButtonHandler"
			)
	local v2 = v1 and v1:FindFirstChild("ChangeForm")

	if v2 then
		v2:FireServer(arg1)
		task.wait(0.15)
	end

	tbl3.fire("TransformationsClient", "Transform", true)
end

local every5 = tbl.every
v11 = "forms"
every5(
	1,
	"forms",
	function()
		if
			not (Flags.autoForm or Flags.levelForms or Flags.autoUnlock)
				or tbl1.moonOn
				or tbl1.unlocking
		then
			return
		end

		local v1 = tbl3.me()

		if not v1 or not tbl3.free(v1) or os.clock() - (tbl1.formAt or 0) < 4 then
			return
		end

		local v2 = tbl1.wantForm()

		if v2 and tbl3.form() ~= v2 then
			tbl1.formAt = os.clock()
			tbl1.transform(v2)
		end
	end
)
local every6 = tbl.every
v11 = "moon"
every6(
	0.5,
	"moon",
	function()
		local Forms = LocalPlayer:FindFirstChild("Forms")
		local ClockTime = Lighting.ClockTime
		local v1 = tbl3.me()
		local v2 =
			(Flags.autoMoon or Flags.autoUnlock)
				and v1
				and Forms
				and Forms:GetAttribute("Unlocked_Ikari") == false
				and tbl3.race() == "Saiyan"
				and (ClockTime >= 18 or ClockTime <= 6)
				and workspace:GetAttribute("IsFullMoon") == true
				and Lighting:GetMoonDirection().Y > 0.05

		if v2 and not tbl1.moonOn then
			tbl1.moonOn = true

			if tbl3.form() ~= "Base" then
				tbl3.fire("TransformationsClient", "Transform", false)
			end

			RunService:BindToRenderStep(
				"RukiAFMoon",
				Enum.RenderPriority.Camera.Value + 5,
				function()
					local CurrentCamera = workspace.CurrentCamera
					local Position = CurrentCamera.CFrame.Position
					CurrentCamera.CFrame = CFrame.lookAt(
						Position,
						Position + Lighting:GetMoonDirection()
					)
				end
			)
		elseif not v2 and tbl1.moonOn then
			tbl1.moonOn = false
			pcall(function()
				RunService:UnbindFromRenderStep("RukiAFMoon")
			end)
		end
	end
)
local insert = table.insert
local cleanup = tbl.cleanup

function v11()
	pcall(function()
		RunService:UnbindFromRenderStep("RukiAFMoon")
	end)
end

insert(cleanup, v11)

function tbl3.flag(attribute)
	local Forms = LocalPlayer:FindFirstChild("Forms")
	return Forms and Forms:GetAttribute(attribute)
end

function tbl1.talk(character)
	local v1 = character and character:FindFirstChild("HumanoidRootPart")

	if not v1 or not tbl1.tp(v1.Position + v1.CFrame.LookVector * 4, 4) then
		return
	end

	local v2 = v1.Position + v1.CFrame.LookVector * 4

	local tbl = {
		at = function()
			return v2
		end,
		near = -1,
	}

	tbl1.goal = tbl
	task.wait(0.8)
	local ProximityPrompt = character:FindFirstChildWhichIsA("ProximityPrompt", true)

	if ProximityPrompt then
		tbl1.press(ProximityPrompt)
		task.wait(2)
	end

	if tbl1.goal == tbl then
		tbl1.goal = nil
	end
end

v11 = {}
tbl1.step, tbl1.stepAt = "Off", v11
v11 = "Modules"
local Modules = ReplicatedStorage:WaitForChild("Modules")
v11 = "Skills"
local Skills1 = Modules:WaitForChild("Skills")
v11 = {}
local v25 = v11
v11 = {}
tbl1.mines, tbl1.mineBy, tbl1.swing = v25, v11, {}
tbl1.baitI = 1
tbl1.baitSwap = 0
v11 = {}
tbl1.bombFrom = setmetatable(v11, {__mode = "k"})
v11 = Skills1
local v26 = Skills1.FindFirstChild(v11, "Ki Landmine")
v11 = v26

if v11 then
	v11 = v26.FindFirstChild
	v11 = v11(v26, "Cast")
end

if v11 then
	tbl.on(
		v11.OnClientEvent,
		function(arg1, arg2, arg3, arg4)
			if arg1 == "hold" then
				tbl1.mineBy[arg2] = arg4
			elseif arg1 == "place" then
				if tbl1.mineBy[arg2] ~= LocalPlayer.Character then
					tbl1.mines[arg2] = {at = arg3, t = os.clock()}
				end
			else
				if arg1 ~= "boom" then
					if arg1 ~= "drop" then
						return
					end
				end
				tbl1.mines[arg2] = nil
			end
		end
	)
end

function tbl1.baitSpot()
	for _, v1 in ipairs({"PlanetCrusher", "SpiritBombEX", "SpiritBomb"}) do
		local v2 = table.pack(CollectionService:GetTagged(v1))
		local v3, v4, v5 = ipairs(table.unpack(v2, 1, v2.n))
		v2[1] = v4
		v2[2] = v5

		for _, v6 in v3, v4, v5 do
			if
				v6:IsDescendantOf(workspace)
					and v6:IsA("PVInstance")
					and (v6:GetAttribute("Caster") or v6:GetAttribute("Owner"))
						~= LocalPlayer.UserId
			then
				tbl1.bombFrom[v6] = tbl1.bombFrom[v6] or os.clock()
				local Position = v6:GetPivot().Position

				if os.clock() - tbl1.bombFrom[v6] < 12 then
					return Position, Position + new(0, 0, 1), "Standing in a bomb"
				end
			end
		end
	end

	local tbl = {}
	local v14
	local v7 = table.pack(Players:GetPlayers())
	local v8, v9, v10 = ipairs(table.unpack(v7, 1, v7.n))
	v7[1] = v9
	v7[2] = v10

	for _, v11 in v8, v9, v10 do
		local v12 = v11 ~= LocalPlayer and v11.Character
		local v13 = v12 and tbl3.root(v12)

		if v13 then
			if v12:GetAttribute("Beam") ~= nil then
				return
					(v13.CFrame * CFrame.new(0, 0, -14)).Position,
					v13.Position,
					"Standing in a beam"
			end

			if v12:GetAttribute("Attacking") == true then
				tbl1.swing[v12] = os.clock()
			end

			if os.clock() - (tbl1.swing[v12] or -99) < 4 then
				v14 = v13
			end

			tbl[#tbl + 1] = v13
		end
	end

	for k, mine in pairs(tbl1.mines) do
		if os.clock() - mine.t < 590 then
			return mine.at + new(0, 3, 0), mine.at + new(0, 3, 1), "Standing on a mine"
		end
		tbl1.mines[k] = nil
	end

	if #tbl == 0 then
		return
	end

	if os.clock() > tbl1.baitSwap then
		local v15 = os.clock() + 20
		local v16 = tbl1.baitI + 1
		tbl1.baitSwap = v15
		tbl1.baitI = v16
	end

	local v17 = v14 or tbl[(tbl1.baitI - 1) % #tbl + 1]
	return
		(v17.CFrame * CFrame.new(0, 0, -4)).Position,
		v17.Position,
		v14 and "Standing in a fight" or "Waiting for a hit"
end

local function func4(arg1, arg2)
	if os.clock() - (tbl1.stepAt[arg1] or -9999) < arg2 then
		return false
	end

	tbl1.stepAt[arg1] = os.clock()
	return true
end

v11 = tbl.every
v11(
	1,
	"auto unlock",
	function()
		tbl1.levelUp = false

		if not Flags.autoUnlock then
			tbl1.baiting = nil
			tbl1.step = "Off"
			return
		end

		if not tbl3.me() or tbl1.goal then
			return
		end

		local v1 = tbl3.race() ~= "Majin"

		if tbl1.moonOn then
			tbl1.baiting = nil
			tbl1.step = "Staring at the full moon for Ikari"
			return
		end

		local LordSlug = workspace:FindFirstChild("Lord Slug")

		if
			v1
				and tbl3.flag("Unlocked_FSSJ") == false
				and LordSlug
				and (workspace:GetAttribute("Rain") == true
					or workspace:GetAttribute("SlugOmen") == true)
		then
			tbl1.baiting = nil
			tbl1.step = "Finding Lord Slug for False Super Saiyan"

			if func4("slug", 20) then
				tbl1.unlocking = true
				pcall(tbl1.talk, LordSlug)
				tbl1.unlocking = false
			end

			return
		end

		if tbl3.flag("Spoke_to_beerus") == false and func4("beerus", 180) then
			tbl1.step = "Talking to Beerus"
			tbl1.unlocking = true
			pcall(tbl1.talk, workspace:FindFirstChild("Beerus"))
			tbl1.unlocking = false
			return
		end

		if
			v1
				and tbl3.canUse("Super Saiyan God")
				and (tbl3.mastery("Super Saiyan God") or 0) >= 100
				and tbl3.flag("Unlocked_SSJB") == false
		then
			if func4("blue", 45) then
				tbl1.step = "Going Super Saiyan out of God for Blue"
				tbl1.unlocking = true
				pcall(function()
					tbl1.transform("Super Saiyan God")
					task.wait(5)
					tbl1.transform("Super Saiyan")
					task.wait(5)
				end)
				tbl1.unlocking = false
				return
			end
		end

		local v2 = table.pack(tbl3.formList())
		local v3, v4, v5 = ipairs(table.unpack(v2, 1, v2.n))
		v2[1] = v4
		v2[2] = v5

		for _, v6 in v3, v4, v5 do
			local v7 = tbl3.mastery(v6[1])
			if v7 and v7 < 100 and tbl3.canUse(v6[1]) then
				local v8 = ("Mastering %s, %d%%"):format(v6[1], v7)
				tbl1.baiting = nil
				tbl1.levelUp = true
				tbl1.step = v8
				return
			end
		end

		local str

		if v1 and tbl3.flag("Unlocked_SSJ") == false then
			str = "Super Saiyan"
		else
			str =
				tbl3.flag("Divine_Ki") == true
					and (tbl3.flag("Unlocked_UIO") == false and "Ultra Instinct"
						or tbl3.flag("Unlocked_UE") == false and "Ultra Ego")
		end

		str = str or nil

		if str and Flags.unlockKo then
			local v9, _, v10 = tbl1.baitSpot()
			tbl1.baiting = v9 and true or nil
			tbl1.step =
				v9 and ("%s for %s"):format(v10, str)
					or "No one is around to knock you out for " .. str
			return
		end

		tbl1.baiting = nil
		tbl1.step =
			str and str .. " needs a knockout, turn on Knockout Unlocks"
				or v1 and tbl3.flag("Unlocked_Ikari") == false and "Waiting for a full moon"
				or "Waiting for the next unlock"
	end
)
v11 = {SenzuBean = "Senzu Beans", Mango = "Mangos", FruitOfMight = "Fruits Of Might"}
tbl3.KIND = v11
v11 = {["Senzu Beans"] = {"senzu_bean", 10}, ["Fruits Of Might"] = {"fruit_of_might", 3}}
tbl3.CAP = v11

function v11()
	local tbl = {}
	local Pickups = workspace:FindFirstChild("Pickups")
	local DragonBalls = workspace:FindFirstChild("Dragon Balls")

	for _, v1 in ipairs(Pickups and Pickups:GetChildren() or {}) do
		local v2 = tbl3.KIND[v1.Name]
		if v2 and v1:IsA("PVInstance") then
			tbl[#tbl
				+ 1] = {
				inst = v1,
				kind = v2,
				pos = v1:GetPivot().Position,
				name = v2 == "Senzu Beans" and "Senzu Bean"
					or v2 == "Mangos" and "Mango"
					or "Fruit Of Might"
			}
		end
	end

	for _, v3 in ipairs(DragonBalls and DragonBalls:GetChildren() or {}) do
		local num = tonumber(v3.Name:match("%d"))
		if num and v3:IsA("PVInstance") and tbl3.count("dragon_ball_" .. num) == 0 then
			tbl[#tbl
				+ 1] = {
				inst = v3,
				kind = "Dragon Balls",
				star = num,
				pos = v3:GetPivot().Position,
				name = num .. " Star Ball"
			}
		end
	end

	return tbl
end

tbl3.items = v11

function v11(arg1)
	arg1:InputHoldBegin()
	task.wait(arg1.HoldDuration + 0.2)
	arg1:InputHoldEnd()
end

tbl1.press = v11
v11 = {}
tbl1.skipItem = v11
tbl1.got = 0

function v11(arg1)
	if not tbl1.tp(arg1.pos + new(0, 2.5, 0), 4) then
		return false
	end

	local tbl = {
		at = function()
			return arg1.pos + new(0, 2.5, 0)
		end,
		near = -1,
	}

	tbl1.goal = tbl
	local proximityPrompt

	for _ = 1, 25 do
		local ProximityPrompt = arg1.inst:FindFirstChildWhichIsA("ProximityPrompt", true)
		proximityPrompt = ProximityPrompt

		if ProximityPrompt or not arg1.inst.Parent then
			break
		end

		task.wait(0.1)
	end

	local flag = false
	local v1 =
		arg1.star and "dragon_ball_" .. arg1.star
			or arg1.kind == "Mangos" and "mango"
			or tbl3.CAP[arg1.kind][1]
	local v2 = tbl3.count(v1)

	if proximityPrompt then
		for _ = 1, 3 do
			task.wait(0.15)

			if proximityPrompt:IsDescendantOf(workspace) then
				tbl1.press(proximityPrompt)
				local v3 = os.clock()

				while os.clock() - v3 < 1 and tbl3.count(v1) <= v2 do
					task.wait(0.05)
				end

				if tbl3.count(v1) > v2 then
					flag = true
				else
					continue
				end
			end

			break
		end
	end

	if tbl1.goal == tbl then
		tbl1.goal = nil
	end

	if flag then
		tbl1.got = tbl1.got + 1
	end

	return flag
end

tbl1.grab = v11
v11 = tbl.every
v11(
	0.4,
	"collect",
	function()
		if not Flags.autoCollect or tbl1.goal then
			return
		end

		local v1, v2 = tbl3.me()

		if not v1 or not tbl3.free(v1) or Flags.collectSafe and tbl1.enemyNear(60) then
			return
		end

		local v10
		local v11
		local v3 = table.pack(tbl3.items())
		local v4, v5, v6 = ipairs(table.unpack(v3, 1, v3.n))
		v3[1] = v5
		v3[2] = v6

		for _, v7 in v4, v5, v6 do
			local v8 = tbl3.CAP[v7.kind]
			if
				tbl3.has(Flags.collectWhat, v7.kind)
					and (tbl1.skipItem[v7.inst] or 0) < os.clock()
					and not (v8 and tbl3.count(v8[1]) >= v8[2])
					and not (v7.star and tbl3.count("dragon_ball_" .. v7.star) > 0)
			then
				local v9 = (v7.pos - v2.Position).Magnitude * (v7.star and 0.05 or 1)
				if not v11 or v9 < v11 then
					v10 = v7
					v11 = v9
				end
			end
		end

		if not v10 then
			return
		end

		tbl1.skipItem[v10.inst] = os.clock() + 45
		tbl1.grab(v10)
	end
)
v11 = tbl.every
v11(
	0.3,
	"train",
	function()
		if not (Flags.autoTrain or tbl1.levelUp) then
			tbl1.trainAt = nil
			return
		end

		if tbl3.root(tbl1.trainAt) then
			return
		end

		local v1, v2 = tbl3.me()
		local v6
		local magnitude

		for _, v3 in ipairs(v1 and tbl3.dummies or {}) do
			local v4 = tbl3.root(v3)
			local v5 =
				v3.Name:find("Blocking") and "Blocking" or v3.Name:find("Struggle") and "Struggle"

			if v4 and (Flags.trainKind == "Any" or Flags.trainKind == (v5 or "Normal")) then
				local Magnitude = (v4.Position - v2.Position).Magnitude
				if not magnitude or Magnitude < magnitude then
					v6 = v3
					magnitude = Magnitude
				end
			end
		end

		tbl1.trainAt = v6
	end
)

v11 = {
	Riches = "Wish1",
	Immortality = "Wish2",
	Mastery = "Wish3",
	Prestige = "Wish4",
	Luck = "Wish5",
	Deities = "Wish6"
}

tbl3.WISH = v11
v11 = tbl.every
v11(
	0.3,
	"items",
	function()
		local v1, _, v2 = tbl3.me()

		if not v1 then
			return
		end

		if
			Flags.autoSenzu
				and not tbl1.baiting
				and v2.Health / v2.MaxHealth * 100 <= (Flags.senzuAt or 40)
				and tbl3.count("senzu_bean") > 0
				and os.clock() - (tbl1.senzuAt or 0) > 2
		then
			tbl1.senzuAt = os.clock()
			Events.Inventory.Action:FireServer("use", "senzu_bean")
		end

		if
			Flags.autoFruit
				and tbl3.count("fruit_of_might") > 0
				and os.clock() - (tbl1.fruitAt or -999) > 605
		then
			tbl1.fruitAt = os.clock()
			Events.Inventory.Action:FireServer("use", "fruit_of_might")
		end
	end
)
v11 = tbl.every
v11(
	1,
	"shenron",
	function()
		if not Flags.autoShenron then
			return
		end

		local flag = true

		for i = 1, 7 do
			if tbl3.count("dragon_ball_" .. i) < 1 then
				flag = false
				break
			end
		end

		if flag and os.clock() - (tbl1.summonAt or 0) > 10 then
			tbl1.summonAt = os.clock()
			Events.Other.SummonShenron:FireServer()
		end

		if LocalPlayer:GetAttribute("WishSignal") == true and not tbl1.wished then
			tbl1.wished = true
			task.wait(2)
			local v1 = tbl3.flag("Prestige") or 0
			Events.Other.Wish:FireServer(tbl3.WISH[Flags.wishPick] or "Wish1")

			if Flags.wishPick == "Prestige" then
				task.wait(4)
				if (tbl3.flag("Prestige") or 0) <= v1 then
					Events.Other.Wish:FireServer("Wish1")
					v3:Toast("Prestige Was Refused, Took Riches")
				end
			end

			LocalPlayer:SetAttribute("WishSignal", false)
			task.delay(
				20,
				function()
					tbl1.wished = false
				end
			)
		end
	end
)

function v11(arg1, arg2)
	local _, v1 = tbl3.me()
	local tbl = {}

	local function func(arg11, arg2)
		local v2 = tbl3.root(arg11)
		local v3 = v2 and (v2.Position - v1.Position).Magnitude

		if not v3 or v3 > arg1 then
			return
		end

		if
			arg2
				and (Flags.skipFriends and tbl3.friends[arg2]
					or tbl3.has(Flags.ignoreList, arg2.Name)
					or Flags.skipProtected and tbl3.protected(arg11, v2.Position))
		then
			return
		end

		tbl[#tbl + 1] = {m = arg11, r = v2, d = v3}
	end

	if Flags.targetKind ~= "Dummies" then
		local v2 = table.pack(Players:GetPlayers())
		local v3, v4, v5 = ipairs(table.unpack(v2, 1, v2.n))
		v2[1] = v4
		v2[2] = v5

		for _, v6 in v3, v4, v5 do
			if v6 ~= LocalPlayer and v6.Character then
				func(v6.Character, v6)
			end
		end
	end

	if Flags.targetKind ~= "Players" then
		for _, dummie in ipairs(tbl3.dummies) do
			func(dummie)
		end
	end

	table.sort(
		tbl,
		function(a, b)
			return a.d < b.d
		end
	)
	local v7 = #tbl
	local v8 = arg2 + 1

	for i = v7, tonumber(v8), -1 do
		tbl[i] = nil
	end

	return tbl
end

tbl1.victims = v11
v11 = setmetatable
v11 = v11({}, {__mode = "k"})
tbl1.seenAt = v11

function v11()
	local tbl = {}

	if Flags.nukeMode == "Three Targets" then
		local v1 = table.pack(tbl1.victims(2450, 3))
		local v2, v3, v4 = ipairs(table.unpack(v1, 1, v1.n))
		v1[1] = v3
		v1[2] = v4

		for _, v5 in v2, v3, v4 do
			tbl[#tbl + 1] = v5.r
		end
	else
		tbl[1] =
			tbl3.root(tbl1.target)
				or tbl3.root(tbl3.pick(Flags.targetKind, 100000, Flags.targetHow))
	end

	return tbl
end

tbl1.nukeList = v11

function v11(name, arg2)
	local v1 = tbl3.me()
	local v2 = v1 and Skills1:FindFirstChild(name) and Skills1[name]:FindFirstChild("Explosion")

	if not v2 or #arg2 == 0 then
		return
	end

	for i = 1, 11 do
		local v3 = arg2[(i - 1) % #arg2 + 1]

		if v3.Parent then
			tbl1.seenAt[v3] = v3.Position + v3.AssemblyLinearVelocity * 0.08
		end

		v2:FireServer(v1, tbl1.seenAt[v3] or v3.Position, 30)
		task.wait(0.09)
	end
end

tbl1.blast = v11

function v11()
	local v1, v2 = tbl3.me()

	if not v1 or tbl1.casting or tbl1.answering then
		return "busy"
	end

	if not tbl3.free(v1) then
		return "busy"
	end

	local v3, v4 = tbl1.beamSlot(v1:GetAttribute("Ki") or 0)

	if not v3 then
		return "no beam ready"
	end

	local v5 = tbl1.nukeList()

	if #v5 == 0 then
		return "no target in range"
	end

	tbl1.casting = true
	tbl1.nuking = true
	tbl1.cast[v4] = os.clock()

	function tbl1.aimAt()
		return tbl1.seenAt[v5[1]]
	end

	for _, v6 in ipairs(v5) do
		tbl1.seenAt[v6] = v6.Position
	end

	tbl3.fire("SkillsClient", "Skill", "Skill" .. v3)
	local v7 = os.clock()
	local CFrame1 = v2.CFrame
	local v9

	while os.clock() - v7 < (Flags.nukeCharge or 1) do
		for _, v8 in ipairs(v5) do
			if v8.Parent then
				tbl1.seenAt[v8] = v8.Position
			end
		end

		if
			not v9
				and os.clock() - v7 > (Flags.nukeCharge or 1) - 0.6
				and (tbl1.seenAt[v5[1]] - v2.Position).Magnitude > 280
		then
			local tbl = {
				at = function()
					return tbl1.seenAt[v5[1]] + new(0, 90, 180)
				end,
				near = -1,
			}

			v9 = tbl
			tbl1.goal = tbl
		end

		task.wait()
	end

	tbl3.fire("SkillsClient", "Skill", "Skill" .. v3, true)
	local beam = v1:GetAttribute("Beam")
	task.wait(0.1)
	tbl1.blast(v4, v5)

	if beam and Skills1[v4]:FindFirstChild("End") then
		Skills1[v4].End:FireServer(beam)
	end

	if v9 then
		if tbl1.goal == v9 then
			tbl1.goal = nil
		end
		if v2.Parent then
			local zero = Vector3.zero
			v2.CFrame = CFrame1
			v2.AssemblyLinearVelocity = zero
		end
	end

	tbl1.casting = false
	tbl1.nuking = false
	tbl1.aimAt = nil
	return "sent"
end

tbl1.nuke = v11
v11 = tbl.every
v11(
	0.3,
	"auto nuke",
	function()
		if not Flags.autoNuke or tbl1.casting or tbl1.answering or tbl1.baiting then
			return
		end

		local ok, result = pcall(tbl1.nuke)

		if not ok then
			tbl1.casting = false
			tbl1.nuking = false
			tbl1.aimAt = nil
			tbl1.goal = nil
			tbl.err("nuke", result)
		end
	end
)
v11 = tbl.every
v11(
	0.03,
	"nuke beams",
	function()
		local Character = LocalPlayer.Character
		local v1 = Character and Character:GetAttribute("Beam")

		if not v1 or tbl1.nuking or not Flags.nukeBeams then
			return
		end

		if v1 == tbl1.beamDone then
			return
		end

		if (Character:GetAttribute("BeamCharge") or 0) <= 0 then
			return
		end

		tbl1.beamDone = v1
		local v2 = tbl1.nukeList()
		task.spawn(tbl1.blast, "Kamehameha", v2)
		task.spawn(tbl1.blast, "Galick Gun", v2)
	end
)

function v11(name)
	local v1, v2 = tbl3.me()
	local v3 = Skills1:FindFirstChild(name) and Skills1[name]:FindFirstChild("Damage")

	if not v1 or not v3 or not Flags.hitEveryone then
		return 0
	end

	local tbl = {}
	local v4 = table.pack(tbl1.victims(name == "Flash Kick" and 115 or 290, 8))
	local v5, v6, v7 = ipairs(table.unpack(v4, 1, v4.n))
	v4[1] = v6
	v4[2] = v7
	v4[1] = v6
	v4[2] = v7
	local v8, v9 = v5(v6, v7)
	v4[3] = v8
	local v10 = v9
	v4[4] = v10
	local v11 = v8
	v4[2] = v11

	if v8 ~= nil then
		repeat
			tbl[#tbl + 1] = v10.m
			local v12, v13 = v5(v6, v11)
			v10 = v13
			v11 = v12
		until v11 == nil
	end

	if #tbl > 0 then
		if name == "Flash Kick" then
			v3:FireServer(LocalPlayer, tbl)
		else
			v3:FireServer(LocalPlayer, tbl, v2.CFrame.LookVector * 140)
		end
	end

	return #tbl
end

tbl1.hitAll = v11
v11 = {}
tbl1.moveIds = v11
v11 = ipairs
local v27, v28, v29 = v11({"Flash Kick", "Dragon Fist"})
v11 = v27
local v30, v31 = v11(v28, v29)
local v32 = v31
local v33 = v30

if v33 ~= nil then
	repeat
		for _, v34 in ipairs(Skills1:FindFirstChild(v32) and Skills1[v32]:GetDescendants() or {}) do
			if v34:IsA("Animation") then
				tbl1.moveIds[v34.AnimationId:match("%d+") or ""] = v32
			end
		end

		local v35, v36 = v11(v28, v33)
		v32 = v36
		v33 = v35
	until v33 == nil
end

function v11(character)
	local Humanoid = character:WaitForChild("Humanoid", 10)
	local v1 = Humanoid and Humanoid:WaitForChild("Animator", 10)

	if not v1 then
		return
	end

	tbl.on(
		v1.AnimationPlayed,
		function(arg1)
			local v1 =
				arg1.Animation and tbl1.moveIds[arg1.Animation.AnimationId:match("%d+") or ""]
			if v1 and os.clock() - (tbl1.hitAt or 0) > 1.5 then
				tbl1.hitAt = os.clock()
				task.delay(
					0.15,
					function()
						tbl1.lastHits = tbl1.hitAll(v1)
					end
				)
			end
		end
	)
end

tbl.on(LocalPlayer.CharacterAdded, v11)

if LocalPlayer.Character then
	task.spawn(v11, LocalPlayer.Character)
end

function tbl1.wipe()
	local v1 = tbl3.me()

	if not v1 or tbl1.casting then
		return "busy"
	end

	local num = 0

	for _, v2 in ipairs({"Flash Kick", "Dragon Fist"}) do
		local v3 = tbl3.skill[v2]
		local num1

		if tbl3.slot(1) == v2 then
			num1 = 1
		end

		if tbl3.slot(2) == v2 then
			num1 = 2
		end

		if tbl3.slot(3) == v2 then
			num1 = 3
		end

		if tbl3.slot(4) == v2 then
			num1 = 4
		end

		if tbl3.slot(5) == v2 then
			num1 = 5
		end

		if tbl3.slot(6) == v2 then
			num1 = 6
		end

		if tbl3.slot(7) == v2 then
			num1 = 7
		end

		if tbl3.slot(8) == v2 then
			num1 = 8
		end

		if
			v3
				and num1
				and (v1:GetAttribute("Ki") or 0) >= v3.cost
				and os.clock() - (tbl1.cast[v2] or -999) > v3.cd
		then
			tbl1.useSkill(num1, v2)
			num = num + 1
			task.wait(1)
		end
	end

	return num > 0 and "sent" or "equip Flash Kick or Dragon Fist"
end

function tbl1.spin(arg1)
	local _, v1 = tbl3.me()
	local v2 = v1 and v1:FindFirstChild("Spinning")

	if v2 then
		v2:Destroy()
	end

	if not v1 then
		return
	end

	if not arg1 then
		v1.AssemblyAngularVelocity = Vector3.zero
		return
	end

	local bodyAngularVelocity = Instance.new("BodyAngularVelocity")
	local v3 = new(0, math.huge, 0)
	local v4 = new(0, Flags.spinPower or 500, 0)
	bodyAngularVelocity.Name = "Spinning"
	bodyAngularVelocity.MaxTorque = v3
	bodyAngularVelocity.AngularVelocity = v4
	bodyAngularVelocity.Parent = v1
end

table.insert(
	tbl.cleanup,
	function()
		pcall(tbl1.spin, false)
	end
)
tbl.on(
	LocalPlayer.CharacterAdded,
	function(character)
		if Flags.spin and character:WaitForChild("HumanoidRootPart", 10) then
			task.wait()
			tbl1.spin(true)
		end
	end
)
tbl.on(
	UserInputService.InputBegan,
	function(arg1, arg2)
		if not arg2 and arg1.KeyCode == Enum.KeyCode.RightBracket then
			v3:Set("spin", not Flags.spin)
		end
	end
)

function tbl1.held()
	local Character = LocalPlayer.Character

	local function func(character)
		local v1 = character and character:FindFirstChild("Torso")
		local v2 = v1 and v1:FindFirstChild("GrabAlignPosition")
		return
			v2 and v2.Attachment1 and Character and v2.Attachment1:IsDescendantOf(Character) and v2
	end

	local v1 = table.pack(Players:GetPlayers())
	local v2, v3, v4 = ipairs(table.unpack(v1, 1, v1.n))
	v1[1] = v3
	v1[2] = v4

	for _, v5 in v2, v3, v4 do
		local v6 = v5 ~= LocalPlayer and func(v5.Character)
		if v6 then
			return v6, v5.Character
		end
	end

	for _, dummie in ipairs(tbl3.dummies) do
		local v7 = func(dummie)
		if v7 then
			return v7, dummie
		end
	end
end

tbl1.launches = 0
tbl.on(
	RunService.Heartbeat,
	function()
		if not (Flags.crushLaunch or tbl1.launchOnce) or tbl1.launching then
			return
		end

		local v1 = tbl1.held()

		if not v1 or v1 == tbl1.lastGrab then
			return
		end

		tbl1.lastGrab = v1
		tbl1.launching = true
		task.spawn(function()
			local _, v1 = tbl3.me()
			local v2 = v1 and v1.CFrame
			tbl1.spin(true)
			task.wait(Flags.launchTime or 0.1)

			if not Flags.spin then
				tbl1.spin(false)
			end

			if v2 and v1.Parent then
				local zero = Vector3.zero
				v1.CFrame = v2
				v1.AssemblyLinearVelocity = zero
			end

			tbl1.launches = tbl1.launches + 1
			tbl1.launching = false
		end)
	end
)

function tbl1.crush()
	local v1, v2 = tbl3.me()
	local v3 = v1 and tbl3.root(tbl1.target)

	if not v3 or tbl1.casting then
		return "no target in range"
	end

	local num

	for i = 1, 8 do
		if tbl3.slot(i) == "Gigantic Crush" then
			num = 1
			break
		end
	end

	if not num then
		num = 8
		tbl1.equipSkill(8, "Gigantic Crush")
		task.wait(0.5)
	end

	local v4 = tbl3.skill["Gigantic Crush"]

	if (v1:GetAttribute("Ki") or 0) < v4.cost then
		return "not enough ki"
	end

	if os.clock() - (tbl1.cast["Gigantic Crush"] or -999) < v4.cd then
		return "still on cooldown"
	end

	tbl1.casting = true
	tbl1.launchOnce = true
	tbl1.cast["Gigantic Crush"] = os.clock();
	(function()
		v2.CFrame = CFrame.lookAt((v3.CFrame * CFrame.new(0, 0, 3.5)).Position, v3.Position)
	end)()
	task.wait(0.1)
	tbl3.fire("SkillsClient", "Skill", "Skill" .. num)
	local v5 = os.clock()
	local flag = false

	while os.clock() - v5 < 1.9 and v3.Parent and v2.Parent do
		if tbl1.launching or tbl1.held() then
			flag = true
			break
		end

		v2.CFrame = CFrame.lookAt((v3.CFrame * CFrame.new(0, 0, 3.5)).Position, v3.Position)
		task.wait()
	end

	tbl3.fire("SkillsClient", "Skill", "Skill" .. num, true)
	task.wait(0.5)
	tbl1.casting = false
	tbl1.launchOnce = false
	return flag and "launched" or "missed"
end

tbl.every(
	0.3,
	"auto launch",
	function()
		if not Flags.autoLaunch or tbl1.casting or tbl1.answering then
			return
		end

		local v1 = tbl3.me()

		if v1 and tbl3.root(tbl1.target) and tbl3.free(v1) then
			local ok, result = pcall(tbl1.crush)
			if not ok then
				tbl1.casting = false
				tbl1.launchOnce = false
				tbl.err("launch", result)
			end
		end
	end
)

tbl3.PLACES = {
	Beerus = new(7293, 185, 3238),
	Whis = new(387, 1635, 6027),
	["Perfect Cell"] = new(-328, 362, 2547),
	["Grand Priest"] = new(-9972, -440, -9951),
	Shop = new(1332, 34, -4102),
	["Bounty Board"] = new(926, 34, -4127),
	["Mango Trees"] = new(-222, 280, -1570),
	["Desolate Island"] = new(-9974, 80, -9921),
	["Frieza Landing Spot"] = new(-4671, 520, 1006),
	["West Ridge"] = new(-4927, 520, 238),
	["Dragon's Arch"] = new(1728, 520, 750),
	["Kami's Lookout"] = new(-2113, 3500, 492),
	["Korin's Tower"] = new(-2010, 1400, 521),
	Badlands = new(-1343, 820, -785),
	["Zenith Pad"] = new(-831, 900, -1297),
	["Mount Kami"] = new(5700, 1420, -2671),
	["North City"] = new(1100, 80, -4300),
	["Cell Games Arena"] = new(-319, 380, 2480)
}

tbl1.tags = {}
local v37 = gethui and gethui() or game:GetService("CoreGui")

function tbl1.untag(arg1)
	local v1 = tbl1.tags[arg1]
	tbl1.tags[arg1] = nil

	if v1 then
		pcall(function()
			v1.bb:Destroy()
		end)
		pcall(function()
			if v1.hl then
				v1.hl:Destroy()
			end
		end)
	end
end

table.insert(
	tbl.cleanup,
	function()
		for k in pairs(tbl1.tags) do
			tbl1.untag(k)
		end
	end
)

function tbl1.tag(arg1, adornee, textColor3, arg4)
	local v1 = tbl1.tags[arg1]

	if v1 and v1.part == adornee and v1.bb.Parent then
		return v1
	end

	tbl1.untag(arg1)
	local rukiTag = Instance.new("BillboardGui")
	rukiTag.Name = "RukiTag"
	rukiTag.Adornee = adornee
	rukiTag.AlwaysOnTop = true
	rukiTag.LightInfluence = 0
	local v2 = UDim2.fromOffset(190, 46)
	local v3 = new(0, arg4 and 3.6 or 2, 0)
	local huge = math.huge
	rukiTag.Size = v2
	rukiTag.StudsOffsetWorldSpace = v3
	rukiTag.MaxDistance = huge

	local function func(arg1, arg2, textSize, fontFace)
		local textLabel = Instance.new("TextLabel")
		local v1 = UDim2.fromOffset(0, arg1)
		local uDim2 = UDim2.new(1, 0, 0, arg2)
		textLabel.BackgroundTransparency = 1
		textLabel.Position = v1
		textLabel.Size = uDim2
		local color3 = Color3.new(1, 1, 1)
		textLabel.FontFace = fontFace
		textLabel.TextSize = textSize
		textLabel.TextColor3 = color3
		textLabel.TextStrokeColor3 = Color3.fromRGB(22, 16, 30)
		textLabel.TextStrokeTransparency = 0.35
		textLabel.Parent = rukiTag
		return textLabel
	end

	local tbl = {
		part = adornee,
		bb = rukiTag,
		name = func(
			0,
			17,
			14,
			Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
		),
		sub = func(
			17,
			14,
			11,
			Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
		)
	}

	tbl.name.TextColor3 = textColor3

	if arg4 then
		local frame = Instance.new("Frame")
		local vector2 = Vector2.new(0.5, 0)
		local uDim2 = UDim2.new(0.5, 0, 0, 34)
		local v4 = UDim2.fromOffset(74, 4)
		frame.AnchorPoint = vector2
		frame.Position = uDim2
		frame.Size = v4
		frame.BackgroundColor3 = Color3.fromRGB(22, 16, 30)
		frame.BackgroundTransparency = 0.35
		frame.BorderSizePixel = 0
		Instance.new("UICorner", frame).CornerRadius = UDim.new(1, 0)
		local frame1 = Instance.new("Frame")
		frame1.Size = UDim2.fromScale(1, 1)
		frame1.BackgroundColor3 = textColor3
		frame1.BorderSizePixel = 0
		Instance.new("UICorner", frame1).CornerRadius = UDim.new(1, 0)
		frame1.Parent = frame
		frame.Parent = rukiTag
		tbl.fill = frame1
		tbl.bar = frame
	end

	rukiTag.Parent = v37
	tbl1.tags[arg1] = tbl
	return tbl
end

tbl3.SHORT = {
	["Super Saiyan"] = "SSJ",
	["Super Saiyan 2"] = "SSJ2",
	["Super Saiyan 3"] = "SSJ3",
	["Super Saiyan 4"] = "SSJ4",
	["Super Saiyan 4 Limit Breaker"] = "SSJ4 LB",
	["Super Saiyan God"] = "God",
	["Super Saiyan God Evolved"] = "God Evolved",
	["Super Saiyan Blue"] = "Blue",
	["Super Saiyan Blue Evolved"] = "Blue Evolved",
	["Super Saiyan Rose"] = "Rose",
	["Super Saiyan Rose Evolved"] = "Rose Evolved",
	["Ultra Instinct Omen"] = "UI Omen",
	["Super Saiyan Grade II"] = "Grade II",
	["Super Saiyan Grade III"] = "Grade III",
	["False Super Saiyan"] = "False SSJ"
}

tbl3.COL = {
	["Senzu Beans"] = Color3.fromRGB(150, 232, 140),
	Mangos = Color3.fromRGB(255, 190, 100),
	["Fruits Of Might"] = Color3.fromRGB(255, 120, 140),
	["Dragon Balls"] = Color3.fromRGB(255, 160, 60)
}

local color = Color3.fromRGB(255, 160, 205)
local color1 = Color3.fromRGB(255, 96, 120)
tbl.every(
	0.15,
	"esp",
	function()
		local tbl = {}
		local Position = workspace.CurrentCamera.CFrame.Position
		local v1 = Flags.espRange or 10000

		if Flags.espPlayers then
			local v2 = table.pack(Players:GetPlayers())
			local v3, v4, v5 = ipairs(table.unpack(v2, 1, v2.n))
			v2[1] = v4
			v2[2] = v5

			for _, v6 in v3, v4, v5 do
				local v7 = v6 ~= LocalPlayer and v6.Character
				local v8 = v7 and v7:FindFirstChild("HumanoidRootPart")
				local v9 = v7 and v7:FindFirstChildOfClass("Humanoid")
				local v10 = v8 and (v8.Position - Position).Magnitude

				if v8 and v9 and v10 <= v1 then
					tbl[v6] = true
					local v11 = tbl1.tag(v6, v8, color, v7)
					v11.name.TextColor3 = tbl1.target == v7 and color1 or color
					v11.name.Text = v6.DisplayName
					local tbl2 = {}

					if Flags.espHealth then
						tbl2[#tbl2 + 1] = math.floor(v9.Health) .. " hp"
					end

					if Flags.espForm then
						local v12 = v7:GetAttribute("Transformation") or "Base"
						tbl2[#tbl2 + 1] = tbl3.SHORT[v12] or v12
					end

					if Flags.espKi then
						tbl2[#tbl2 + 1] = math.floor(v7:GetAttribute("Ki") or 0) .. " ki"
					end

					if Flags.espDistance then
						tbl2[#tbl2 + 1] = math.floor(v10) .. "m"
					end

					v11.sub.Text = table.concat(tbl2, "  ·  ")
					v11.bar.Visible = Flags.espHealth == true
					v11.fill.Size = UDim2.fromScale(
						math.clamp(v9.Health / math.max(v9.MaxHealth, 1), 0, 1),
						1
					)

					if Flags.espOutline and not v11.hl then
						v11.hl = Instance.new("Highlight")
						local hl = v11.hl
						local hl1 = v11.hl
						local hl2 = v11.hl
						v11.hl.Adornee = v7
						hl.FillTransparency = 1
						hl1.OutlineColor = color
						hl2.OutlineTransparency = 0.1
						v11.hl.Parent = v37
					elseif not Flags.espOutline and v11.hl then
						v11.hl:Destroy()
						v11.hl = nil
					end

					if v11.hl then
						v11.hl.Adornee = v7
					end
				end
			end
		end

		if Flags.espItems then
			local v13 = table.pack(tbl3.items())
			local v14, v15, v16 = ipairs(table.unpack(v13, 1, v13.n))
			v13[1] = v15
			v13[2] = v16

			for _, v17 in v14, v15, v16 do
				local v18 =
					v17.inst:IsA("BasePart") and v17.inst
						or v17.inst:FindFirstChildWhichIsA("BasePart", true)
				local Magnitude = (v17.pos - Position).Magnitude

				if v18 and Magnitude <= v1 and tbl3.has(Flags.espKinds, v17.kind) then
					tbl[v17.inst] = true
					local v19 = tbl1.tag(v17.inst, v18, tbl3.COL[v17.kind])
					local name = v19.name
					local sub = v19.sub
					local name1 = v17.name
					local v20 = math.floor(Magnitude) .. "m"
					name.Text = name1
					sub.Text = v20
				end
			end
		end

		if Flags.espNpcs then
			for _, v21 in
				ipairs({"Beerus", "Whis", "Perfect Cell", "Grand Priest", "Shop Cashier"})
			do
				local v22 = workspace:FindFirstChild(v21)
				local v23 = v22 and v22:FindFirstChild("HumanoidRootPart")
				local v24 = v23 and (v23.Position - Position).Magnitude

				if v23 and v24 <= v1 then
					tbl[v21] = true
					local v25 = tbl1.tag(v21, v23, Color3.fromRGB(190, 170, 255))
					local name2 = v25.name
					local sub1 = v25.sub
					local v26 = math.floor(v24) .. "m"
					name2.Text = v21
					sub1.Text = v26
				end
			end
		end

		for k in pairs(tbl1.tags) do
			if not tbl[k] then
				tbl1.untag(k)
			end
		end
	end
)

function tbl1.lightSave()
	tbl1.light = {
		Brightness = Lighting.Brightness,
		Ambient = Lighting.Ambient,
		OutdoorAmbient = Lighting.OutdoorAmbient,
		GlobalShadows = Lighting.GlobalShadows,
		FogEnd = Lighting.FogEnd
	}
end

tbl1.lightSave()

function tbl1.lightBack()
	for k, v1 in pairs(tbl1.light) do
		pcall(function()
			Lighting[k] = v1
		end)
	end
end

tbl.every(
	0.5,
	"light",
	function()
		if (Flags.fullbright or Flags.noFog) and not tbl1.lit then
			tbl1.lightSave()
		end

		if Flags.fullbright then
			tbl1.lit = true
			Lighting.Brightness = math.max(tbl1.light.Brightness, 2.2)
			Lighting.GlobalShadows = false
			local color = Color3.fromRGB(150, 150, 150)
			local color1 = Color3.fromRGB(160, 160, 160)
			Lighting.Ambient = color
			Lighting.OutdoorAmbient = color1
		end

		if Flags.noFog then
			tbl1.lit = true
			Lighting.FogEnd = 1000000
			local v1 = table.pack(Lighting:GetChildren())
			local v2, v3, v4 = ipairs(table.unpack(v1, 1, v1.n))
			v1[1] = v3
			v1[2] = v4

			for _, v5 in v2, v3, v4 do
				if v5:IsA("Atmosphere") and v5.Density > 0 then
					v5:SetAttribute("RukiDensity", v5.Density)
					v5.Density = 0
				end
			end
		end

		if tbl1.lit and not Flags.fullbright and not Flags.noFog then
			tbl1.lit = false
			tbl1.lightBack()
		end

		if not Flags.noFog then
			local v6 = table.pack(Lighting:GetChildren())
			local v7, v8, v9 = ipairs(table.unpack(v6, 1, v6.n))
			v6[1] = v8
			v6[2] = v9
			v6[1] = v8
			v6[2] = v9
			local v10, v11 = v7(v8, v9)
			v6[3] = v10
			local v12 = v11
			v6[4] = v12
			local v13 = v10
			v6[2] = v13

			if v10 ~= nil then
				repeat
					local v14 = v12:IsA("Atmosphere") and v12:GetAttribute("RukiDensity")

					if v14 then
						v12.Density = v14
						v12:SetAttribute("RukiDensity", nil)
					end

					local v15, v16 = v7(v8, v13)
					v12 = v16
					v13 = v15
				until v13 == nil
			end
		end
	end
)
table.insert(
	tbl.cleanup,
	function()
		if tbl1.lit then
			tbl1.lightBack()
		end

		local v1 = table.pack(Lighting:GetChildren())
		local v2, v3, v4 = ipairs(table.unpack(v1, 1, v1.n))
		v1[1] = v3
		v1[2] = v4

		for _, v5 in v2, v3, v4 do
			local v6 = v5:IsA("Atmosphere") and v5:GetAttribute("RukiDensity")
			if v6 then
				v5.Density = v6
				v5:SetAttribute("RukiDensity", nil)
			end
		end
	end
)
tbl1.muted = {}

function tbl1.mute(arg1, arg2, arg3)
	for _, v1 in ipairs(tbl1.muted[arg1] or {}) do
		pcall(function()
			v1:Enable()
		end)
	end

	tbl1.muted[arg1] = nil

	if not arg3 or not getconnections then
		return
	end

	local tbl = {}

	for _, v2 in ipairs(arg2) do
		local ok, result = pcall(getconnections, v2)
		for _, v3 in ipairs(ok and result or {}) do
			if
				pcall(function()
					v3:Disable()
				end)
			then
				tbl[#tbl + 1] = v3
			end
		end
	end

	tbl1.muted[arg1] = tbl
end

local function func5(...)
	local tbl = {}

	for _, v1 in ipairs({...}) do
		local events = Events

		for k in v1:gmatch("[^/]+") do
			events = events and events:FindFirstChild(k)
		end

		if events and events:IsA("RemoteEvent") then
			tbl[#tbl + 1] = events.OnClientEvent
		elseif events and events:IsA("BindableEvent") then
			tbl[#tbl + 1] = events.Event
		end
	end

	return tbl
end

function tbl1.shakes()
	tbl1.mute(
		"shake",
		func5("Camera/CameraShaker", "Camera/CameraShaker_Bindable", "CameraShaker"),
		Flags.noShake
	)
end

function tbl1.frames()
	tbl1.mute(
		"frames",
		func5(
			"ImpactFrame",
			"ImpactFrame_BINDABLE",
			"Effects/ImpactFrame",
			"Effects/ImpactFrame_Bindable"
		),
		Flags.noFrames
	)
end

table.insert(
	tbl.cleanup,
	function()
		tbl1.mute("shake", {}, false)
		tbl1.mute("frames", {}, false)
	end
)
tbl.on(
	LocalPlayer.CharacterAdded,
	function()
		task.wait(2)
		if env.__RukiAFRun == v2 and not tbl.dead then
			tbl1.shakes()
			tbl1.frames()
		end
	end
)
tbl1.cut = {}

function tbl1.trim(arg1)
	if
		(arg1:IsA("ParticleEmitter")
			or arg1:IsA("Trail")
			or arg1:IsA("Smoke")
			or arg1:IsA("Fire")
			or arg1:IsA("Sparkles"))
			and arg1.Enabled
	then
		tbl1.cut[arg1] = true
		arg1.Enabled = false
	end
end

function tbl1.boost(arg1)
	if tbl1.boostCon then
		tbl1.boostCon:Disconnect()
		tbl1.boostCon = nil
	end
	if arg1 then
		Lighting.GlobalShadows = false
		tbl1.boostCon = workspace.DescendantAdded:Connect(function(descendant)
			task.defer(function()
				if tbl1.boostCon then
					pcall(tbl1.trim, descendant)
				end
			end)
		end)
		task.spawn(function()
			local v1 = table.pack(workspace:GetDescendants())
			local v2, v3, v4 = ipairs(table.unpack(v1, 1, v1.n))
			v1[1] = v3
			v1[2] = v4
			v1[1] = v3
			v1[2] = v4
			local v5, v6 = v2(v3, v4)
			local v7 = v5
			v1[3] = v7
			local v8 = v6
			v1[4] = v8
			local v9 = v5
			v1[2] = v9

			if v7 ~= nil then
				while tbl1.boostCon do
					pcall(tbl1.trim, v8)

					if v7 % 4000 == 0 then
						task.wait()
					end

					local v10, v11 = v2(v3, v9)
					v7 = v10
					v8 = v11
					v9 = v10

					if v7 == nil then
						return
					end
				end
			end
		end)
	else
		for k in pairs(tbl1.cut) do
			pcall(function()
				k.Enabled = true
			end)
		end

		tbl1.cut = {}

		if not Flags.fullbright then
			Lighting.GlobalShadows = tbl1.light.GlobalShadows
		end
	end
end

table.insert(
	tbl.cleanup,
	function()
		if tbl1.boostCon then
			tbl1.boost(false)
		end
	end
)
tbl.on(
	RunService.RenderStepped,
	function()
		if Flags.fovOn and not v4.onStruggle then
			workspace.CurrentCamera.FieldOfView = Flags.fov or 80
		end
	end
)
tbl.on(
	LocalPlayer.Idled,
	function()
		if not Flags.antiAfk then
			return
		end

		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end
)

function tbl1.hop(arg1)
	local ok, result = pcall(function()
		return
			HttpService:JSONDecode(
				game:HttpGet(
					"https://games.roblox.com/v1/games/"
						.. game.PlaceId
							.. "/servers/Public?sortOrder="
								.. (arg1 and "Asc" or "Desc") .. "&excludeFullGames=true&limit=100"
				)
			)
	end)
	local tbl = {}

	for _, v1 in ipairs(ok and type(result) == "table" and result.data or {}) do
		if v1.id ~= game.JobId and (v1.playing or 0) < (v1.maxPlayers or 0) then
			tbl[#tbl + 1] = v1
		end
	end

	if #tbl == 0 then
		return false
	end

	local v2 = arg1 and tbl[1] or tbl[math.random(#tbl)]
	TeleportService:TeleportToPlaceInstance(game.PlaceId, v2.id, LocalPlayer)
	return true
end

function tbl1.staff(player)
	if game.CreatorType ~= Enum.CreatorType.Group then
		return player.UserId == game.CreatorId and "Owner" or nil
	end

	local ok, result = pcall(function()
		return player:GetRoleInGroup(game.CreatorId)
	end)
	local v1 = ok and tostring(result):lower() or ""

	for _, v2 in
		ipairs({"owner", "dev", "admin", "mod", "staff", "manager", "founder", "tester"})
	do
		if v1:find(v2, 1, true) then
			return result
		end
	end
end

function tbl1.staffCheck(player)
	if player == LocalPlayer or not (Flags.staffAlert or Flags.staffLeave) then
		return
	end

	local v1 = tbl1.staff(player)

	if not v1 or (env.__RukiAFRun ~= v2 or tbl.dead) then
		return
	end

	v3:Notify(
		{
			Title = "Owner In Server",
			Text = player.DisplayName .. " · " .. tostring(v1),
			Duration = 12
		}
	)

	if Flags.staffLeave then
		tbl1.hop(true)
	end
end

tbl.on(
	Players.PlayerAdded,
	function(arg1)
		task.spawn(tbl1.staffCheck, arg1)
	end
)
task.delay(
	3,
	function()
		if env.__RukiAFRun == v2 and not tbl.dead then
			local v1 = table.pack(Players:GetPlayers())
			local v3, v4, v5 = ipairs(table.unpack(v1, 1, v1.n))
			v1[1] = v4
			v1[2] = v5

			for _, v6 in v3, v4, v5 do
				task.spawn(tbl1.staffCheck, v6)
			end
		end
	end
)
local v38 = table.pack(Font.fromEnum(Enum.Font.FredokaOne))
local v39 = v3:Tab("Home", "house", table.unpack(v38, 1, v38.n))
local v40 = table.pack(Font.fromEnum(Enum.Font.FredokaOne))
local v41 = v3:Tab("Combat", "✊", table.unpack(v40, 1, v40.n))
local v42 = table.pack(Font.fromEnum(Enum.Font.FredokaOne))
local v43 = v3:Tab("OP", "crown", table.unpack(v42, 1, v42.n))
local v44 = table.pack(Font.fromEnum(Enum.Font.FredokaOne))
local v45 = v3:Tab("Clashes", "lightning-bolt", table.unpack(v44, 1, v44.n))
local v46 = table.pack(Font.fromEnum(Enum.Font.FredokaOne))
local v47 = v3:Tab("Skills", "crosshairs", table.unpack(v46, 1, v46.n))
local v48 = table.pack(Font.fromEnum(Enum.Font.FredokaOne))
local v49 = v3:Tab("Forms", "flame", table.unpack(v48, 1, v48.n))
local v50 = table.pack(Font.fromEnum(Enum.Font.FredokaOne))
local v51 = v3:Tab("Farm", "shopping-basket", table.unpack(v50, 1, v50.n))
local v52 = table.pack(Font.fromEnum(Enum.Font.FredokaOne))
local v53 = v3:Tab("Items", "backpack", table.unpack(v52, 1, v52.n))
local v54 = table.pack(Font.fromEnum(Enum.Font.FredokaOne))
local v55 = v3:Tab("Travel", "person-teleport", table.unpack(v54, 1, v54.n))
local v56 = table.pack(Font.fromEnum(Enum.Font.FredokaOne))
local v57 = v3:Tab("ESP", "eye", table.unpack(v56, 1, v56.n))
local v58 = table.pack(Font.fromEnum(Enum.Font.FredokaOne))
local v59 = v3:Tab("Fun", "party-cracker", table.unpack(v58, 1, v58.n))
local v60 = table.pack(Font.fromEnum(Enum.Font.FredokaOne))
local v61 = v3:Tab("Visuals", "paint-brush", table.unpack(v60, 1, v60.n))
local v62 = table.pack(Font.fromEnum(Enum.Font.FredokaOne))
local v63 = v3:Tab("Server", "globe-simplified", table.unpack(v62, 1, v62.n))
v39:Banner({Title = "Ruki: After Future", Text = "son goku the finale ♡", Foot = "v1.1"})
tbl1.music = Instance.new("Sound")
local music = tbl1.music
local music1 = tbl1.music
local music2 = tbl1.music
tbl1.music.Name = "RukiMusic"
music.SoundId = "rbxassetid://94216172424191"
music1.Volume = 0.6
music2.Looped = true
tbl1.music.Parent = game:GetService("SoundService")
table.insert(
	tbl.cleanup,
	function()
		pcall(function()
			tbl1.music:Destroy()
		end)
	end
)

function tbl1.siteSong()
	local ok, result = pcall(function()
		local v1 = request or http_request or syn and syn.request

		for _, v2 in
			ipairs(
				{
					"https://github.com/nilaura/RukiRuki/raw/refs/heads/main/audios/music.mp3",
					"https://rukiruki.pages.dev/assets/music.mp3"
				}
			)
		do
			if isfile("RukiAfterFuture/music_v1.mp3") or not v1 then
				break
			end

			local ok, result = pcall(v1, {Url = v2, Method = "GET"})
			local v3 =
				ok
					and type(result) == "table"
					and result.StatusCode == 200
					and type(result.Body) == "string"
					and result.Body
					or ""

			if #v3 > 100000 and (v3:sub(1, 3) == "ID3" or v3:byte(1) == 255) then
				pcall(function()
					if not isfolder("RukiAfterFuture") then
						makefolder("RukiAfterFuture")
					end
				end)
				writefile("RukiAfterFuture/music_v1.mp3", v3)
			end
		end

		if isfile("RukiAfterFuture/music_v1.mp3") then
			return getcustomasset("RukiAfterFuture/music_v1.mp3")
		end
	end)
	return ok and type(result) == "string" and result ~= "" and result or nil
end

function tbl1.setMusic(musicOn)
	tbl1.musicOn = musicOn
	pcall(function()
		if musicOn then
			tbl1.music.Volume = 0.6
			if not tbl1.music.IsPlaying then
				tbl1.music:Play()
			end
		else
			tbl1.music:Stop()
		end
	end)
end

tbl1.musicT0 = os.clock()
v39:Toggle(
	{
		Title = "Music",
		Flag = "__music",
		Default = true,
		NoKey = true,
		Callback = function(value)
			if os.clock() - tbl1.musicT0 > 2 then
				tbl1.setMusic(value)
			end
		end,
	}
)
v39:Dropdown(
	{
		Title = "Phone Buttons",
		Flag = "phoneBtns",
		Options = {"Auto", "Always", "Off"},
		Default = "Auto"
	}
)
task.spawn(function()
	local v3
	local flag = false
	task.spawn(function()
		v3 = tbl1.siteSong()
		flag = true
	end)
	local v1 = os.clock()

	while not flag and os.clock() - v1 < 6 do
		task.wait(0.1)
	end

	if env.__RukiAFRun ~= v2 or tbl.dead or tbl1.musicOn == false then
		return
	end

	if v3 then
		tbl1.music.SoundId = v3
	end

	tbl1.music:Play()
end)
task.delay(
	13,
	function()
		if env.__RukiAFRun ~= v2 or tbl.dead or tbl1.musicOn ~= nil then
			return
		end

		tbl1.setMusic(false)
		tbl1.musicOn = nil
		pcall(function()
			v3:Set("__music", false)
		end)
		v3:Notify(
			{
				Title = "tuff ruki edit music muted ♡",
				Text = "unmute it in the home tab",
				Duration = 14
			}
		)
	end
)
v39:Section("Your Fighter")
tbl1.card = v39:Paragraph({Title = "Loading", Text = "…"})
v39:Section("This Session")
tbl1.sess = v39:Paragraph({Title = "Session", Text = "…"})
local v64 = os.clock()
local v65 = tbl3.zenni()
tbl1.start = v64
tbl1.zenni0 = v65
tbl.every(
	1,
	"home",
	function()
		local v1, _, v2 = tbl3.me()
		local v3 = v1 and v1:GetAttribute("Ki") or 0
		local v4 = v1 and v1:GetAttribute("MaxKi") or 100
		local v5 = tbl3.mastery(tbl3.form())
		tbl1.card:Set(
			("Health  <b>%d / %d</b>\nKi  <b>%d / %d</b>\nForm  <b>%s</b>%s\nZenni  <b>%s</b>\nSenzu Beans  <b>%d</b>   Fruits Of Might  <b>%d</b>"):format(
				v2 and v2.Health or 0,
				v2 and v2.MaxHealth or 100,
				v3,
				v4,
				tbl3.form(),
				v5 and ("  (%d%% mastered)"):format(v5) or "",
				tbl3.comma(tbl3.zenni()),
				tbl3.count("senzu_bean"),
				tbl3.count("fruit_of_might")
			),
			LocalPlayer.DisplayName .. " · " .. tbl3.race()
		)
		local floor = math.floor
		local v6 = os.clock()
		local v7 = floor(v6 - tbl1.start)
		tbl1.sess:Set(
			("Time  <b>%dh %dm %ds</b>\nZenni Earned  <b>%s</b>\nItems Collected  <b>%d</b>\nClashes Played  <b>%d</b>"):format(
				v7 // 3600,
				v7 // 60 % 60,
				v7 % 60,
				tbl3.comma(math.max(tbl3.zenni() - tbl1.zenni0, 0)),
				tbl1.got,
				tbl1.clashes
			)
		)
	end
)
v41:Section("Target")
tbl1.tline = v41:Paragraph({Title = "No Target", Text = "Nobody in range"})
tbl.every(
	0.25,
	"target card",
	function()
		local v1, v2 = tbl3.root(tbl1.target)
		local _, v3 = tbl3.me()

		if not v1 or not v3 then
			tbl1.tline:Set("Nobody in range", "No Target")
			return
		end

		local PlayerFromCharacter = Players:GetPlayerFromCharacter(tbl1.target)
		tbl1.tline:Set(
			("%d / %d hp  ·  %s  ·  %d studs"):format(
				v2.Health,
				v2.MaxHealth,
				tbl1.target:GetAttribute("Transformation") or "Base",
				(v1.Position - v3.Position).Magnitude
			),
			PlayerFromCharacter and PlayerFromCharacter.DisplayName or tbl1.target.Name
		)
	end
)
v41:Dropdown(
	{
		Title = "Target Type",
		Flag = "targetKind",
		Options = {"Players", "Dummies", "Both"},
		Default = "Both"
	}
)
v41:Dropdown(
	{
		Title = "Target Priority",
		Flag = "targetHow",
		Options = {"Closest", "Lowest Health", "Closest To Mouse"},
		Default = "Closest"
	}
)
v41:Slider(
	{
		Title = "Target Range",
		Flag = "targetRange",
		Min = 10,
		Max = 500,
		Step = 5,
		Default = 80,
		Suffix = " studs"
	}
)
v41:Dropdown(
	{
		Title = "Focus One Player",
		Desc = "Ignores the range and priority above",
		Flag = "onlyPlayer",
		Search = true,
		Default = "Anyone",
		Options = function()
			local v1 = tbl3.names()
			table.insert(v1, 1, "Anyone")
			return v1
		end,
	}
)
v41:Toggle(
	{
		Title = "Focus My Bounty",
		Desc = "Targets the player on the bounty you took",
		Flag = "huntBounty"
	}
)
v41:Dropdown(
	{
		Title = "Ignore Players",
		Flag = "ignoreList",
		Multi = true,
		Search = true,
		Options = tbl3.names,
		Placeholder = "Nobody"
	}
)
v41:Toggle({Title = "Ignore Friends", Flag = "skipFriends", Default = true})
v41:Toggle(
	{
		Title = "Ignore Protected Players",
		Desc = "Skips safe zones and spawn protection",
		Flag = "skipProtected",
		Default = true
	}
)
v41:Section("Punching")
v41:Toggle(
	{Title = "Auto Punch", Desc = "Punches your target whenever it is in reach", Flag = "autoPunch"}
)
v41:Slider(
	{
		Title = "Punch Delay",
		Flag = "punchDelay",
		Min = 0.1,
		Max = 1,
		Step = 0.05,
		Default = 0.25,
		Suffix = "s"
	}
)
v41:Slider(
	{
		Title = "Punch Reach",
		Flag = "punchRange",
		Min = 4,
		Max = 15,
		Step = 1,
		Default = 9,
		Suffix = " studs"
	}
)
v41:Dropdown(
	{
		Title = "Combo Finisher",
		Desc = "Slam thrown at the end of every combo",
		Flag = "finisher",
		Options = {"None", "Up", "Down", "Forward", "Random"},
		Default = "None"
	}
)
v41:Slider(
	{Title = "Punches Before Finisher", Flag = "comboHits", Min = 1, Max = 6, Step = 1, Default = 4}
)
v41:Section("Position")
v41:Toggle(
	{
		Title = "Auto Lock On",
		Desc = "Locks on to your target with no range limit",
		Flag = "autoLock"
	}
)
v41:Toggle(
	{
		Title = "Stick To Target",
		Desc = "Follows your target and stays right next to them",
		Flag = "stick"
	}
)
v41:Dropdown(
	{
		Title = "Stick Position",
		Flag = "stickSide",
		Options = {"Behind", "In Front", "Above", "Below"},
		Default = "Behind"
	}
)
v41:Slider(
	{
		Title = "Stick Distance",
		Flag = "stickDist",
		Min = 2,
		Max = 12,
		Step = 0.5,
		Default = 4,
		Suffix = " studs"
	}
)
v41:Section("Defense")
v41:Toggle(
	{
		Title = "Auto Block",
		Desc = "Blocks when someone close swings at you and lets go before your guard breaks",
		Flag = "autoBlock"
	}
)
v41:Slider(
	{
		Title = "Block Range",
		Flag = "blockRange",
		Min = 6,
		Max = 40,
		Step = 1,
		Default = 14,
		Suffix = " studs"
	}
)
v41:Toggle(
	{
		Title = "Auto Counter",
		Desc = "Counters every hit Ultra Instinct dodges",
		Flag = "autoCounter",
		Default = true
	}
)
v41:Toggle(
	{
		Title = "Auto Escape",
		Desc = "Flies out of reach on low health and comes back once healed",
		Flag = "autoEscape"
	}
)
v41:Slider(
	{
		Title = "Escape Below",
		Flag = "escapeAt",
		Min = 5,
		Max = 80,
		Step = 5,
		Default = 25,
		Suffix = "%"
	}
)
v45:Section("Auto Clash")
v45:Toggle(
	{
		Title = "Auto Win Clashes",
		Desc = "Plays struggles, blitz, blink, dash, beam, bomb, slam and DNA clashes for you",
		Flag = "autoClash",
		Default = true
	}
)
v45:Toggle(
	{
		Title = "Auto Beam Clash",
		Desc = "Fires your Kamehameha or Galick Gun back at beams, Spirit Bombs and Planet Crushers so you clash instead of dying",
		Flag = "beamCounter",
		Default = true
	}
)
v45:Slider(
	{
		Title = "Beam Clash Range",
		Flag = "beamRange",
		Min = 50,
		Max = 600,
		Step = 10,
		Default = 250,
		Suffix = " studs"
	}
)
v45:Slider(
	{
		Title = "Clicks Per Second",
		Desc = "14 looks like a fast player, higher wins harder",
		Flag = "clashCps",
		Min = 6,
		Max = 30,
		Step = 1,
		Default = 14
	}
)
v45:Slider(
	{
		Title = "Reaction Time",
		Desc = "Used by slam and DNA prompts",
		Flag = "clashReact",
		Min = 0,
		Max = 0.6,
		Step = 0.05,
		Default = 0.15,
		Suffix = "s"
	}
)
v47:Section("Skill Aim")
v47:Toggle(
	{
		Title = "Aim Skills At Target",
		Desc = "Beams and blasts go to your target instead of your mouse",
		Flag = "aimSkills",
		Default = true
	}
)
v47:Slider(
	{
		Title = "Movement Prediction",
		Flag = "aimLead",
		Min = 0,
		Max = 0.6,
		Step = 0.05,
		Default = 0.1,
		Suffix = "s"
	}
)
v47:Section("Auto Skills")
v47:Toggle(
	{Title = "Auto Use Skills", Desc = "Uses every ready skill on your target", Flag = "autoSkills"}
)
v47:Dropdown(
	{
		Title = "Skill Slots",
		Flag = "skillSlots",
		Multi = true,
		Options = {"Slot 1", "Slot 2", "Slot 3", "Slot 4", "Slot 5", "Slot 6", "Slot 7", "Slot 8"},
		Default = {"Slot 1", "Slot 2", "Slot 3", "Slot 4", "Slot 5", "Slot 6", "Slot 7", "Slot 8"}
	}
)
v47:Slider(
	{
		Title = "Skill Range",
		Flag = "skillRange",
		Min = 10,
		Max = 400,
		Step = 5,
		Default = 60,
		Suffix = " studs"
	}
)
v47:Slider(
	{
		Title = "Beam Charge Time",
		Desc = "Kamehameha and Galick Gun",
		Flag = "beamCharge",
		Min = 0.3,
		Max = 2.5,
		Step = 0.1,
		Default = 1,
		Suffix = "s"
	}
)
v47:Section("Loadout")
tbl1.slots = v47:Paragraph({Title = "Equipped", Text = "…"})
tbl.every(
	1,
	"slots",
	function()
		local tbl = {}

		for i = 1, 8 do
			tbl[i] = i .. "  <b>" .. (tbl3.slot(i) or "Empty") .. "</b>"
		end

		tbl1.slots:Set(table.concat(tbl, "\n"))
	end
)
v47:Dropdown(
	{
		Title = "Loadout",
		Flag = "loadout",
		Options = {"Highest Damage", "Fast Cooldowns", "Close Range", "Beams"},
		Default = "Highest Damage"
	}
)
v47:Button(
	{
		Title = "Equip Loadout",
		Text = "Equip All 8",
		Desc = "Works from anywhere, no menu needed",
		Callback = function()
			for i, v1 in ipairs(tbl3.LOADOUTS[Flags.loadout] or {}) do
				tbl1.equipSkill(i, v1)
				task.wait(0.25)
			end
			v3:Toast((Flags.loadout or "") .. " equipped")
		end,
	}
)
v47:Dropdown({Title = "Single Skill", Flag = "oneSkill", Search = true, Options = tbl3.skillList})
v47:Dropdown(
	{
		Title = "Put It In",
		Flag = "oneSlot",
		Options = {"Slot 1", "Slot 2", "Slot 3", "Slot 4", "Slot 5", "Slot 6", "Slot 7", "Slot 8"},
		Default = "Slot 1"
	}
)
v47:Button(
	{
		Title = "Equip Skill",
		Text = "Equip",
		Callback = function()
			local num = tonumber(tostring(Flags.oneSlot):match("%d"))
			if num and tbl3.skill[Flags.oneSkill] then
				tbl1.equipSkill(num, Flags.oneSkill)
				v3:Toast(Flags.oneSkill .. " in slot " .. num)
			end
		end,
	}
)
v47:Section("Ki")
v47:Toggle(
	{Title = "Auto Charge", Desc = "Charges your ki whenever it runs low", Flag = "autoCharge"}
)
v47:Slider(
	{
		Title = "Charge Below",
		Flag = "chargeBelow",
		Min = 5,
		Max = 90,
		Step = 5,
		Default = 30,
		Suffix = "%"
	}
)
v47:Slider(
	{
		Title = "Charge Up To",
		Flag = "chargeUntil",
		Min = 20,
		Max = 100,
		Step = 5,
		Default = 95,
		Suffix = "%"
	}
)
v47:Toggle(
	{
		Title = "Only Charge When Safe",
		Desc = "Waits until nobody is close",
		Flag = "chargeSafe",
		Default = true
	}
)
v49:Section("Transform")
v49:Toggle(
	{
		Title = "Auto Transform",
		Desc = "Transforms again after you respawn or drop out of it",
		Flag = "autoForm"
	}
)
v49:Dropdown(
	{
		Title = "Form",
		Flag = "formPick",
		Default = "Strongest Unlocked",
		Options = function()
			local tbl = {"Strongest Unlocked"}
			local v1 = table.pack(tbl3.formList())
			local v2, v3, v4 = ipairs(table.unpack(v1, 1, v1.n))
			v1[1] = v3
			v1[2] = v4

			for _, v5 in v2, v3, v4 do
				tbl[#tbl + 1] = v5[1]
			end

			return tbl
		end,
	}
)
v49:Toggle(
	{
		Title = "Level Every Form",
		Desc = "Moves on to the next form as soon as one is fully mastered",
		Flag = "levelForms"
	}
)
v49:Button(
	{
		Title = "Back To Base",
		Text = "Power Down",
		Callback = function()
			if tbl3.form() ~= "Base" then
				tbl3.fire("TransformationsClient", "Transform", false)
			end
		end,
	}
)
v49:Section("Unlocks")
v49:Toggle(
	{
		Title = "Auto Unlock Forms",
		Desc = "Works through every locked form by itself, from Lord Slug and Beerus to leveling the forms you have",
		Flag = "autoUnlock"
	}
)
v49:Toggle(
	{
		Title = "Knockout Unlocks",
		Desc = "Teleports into any beam, bomb, mine or fight in the server until a knockout wakes up Super Saiyan, Ultra Instinct or Ultra Ego",
		Flag = "unlockKo"
	}
)
tbl1.stepCard = v49:Paragraph({Title = "Current Step", Text = "Off"})
tbl.every(
	0.5,
	"step",
	function()
		tbl1.stepCard:Set(tbl1.step)
	end
)
v49:Toggle(
	{
		Title = "Auto Unlock Ikari",
		Desc = "Stares at the full moon for you on full moon nights",
		Flag = "autoMoon"
	}
)
tbl1.unl = v49:Paragraph({Title = "Form Progress", Text = "…"})
tbl.every(
	2,
	"unlocks",
	function()
		local tbl = {}
		local num = 0
		local v1 = tbl3.formList()

		for _, v2 in ipairs(v1) do
			local v3 = tbl3.mastery(v2[1])
			if tbl3.canUse(v2[1]) then
				num = num + 1
				tbl[#tbl
					+ 1] = ("<font color='#ffa0cd'>✓</font>  <b>%s</b>%s"):format(
					v2[1],
					v3 and ("  %d%%"):format(v3) or ""
				)
			else
				tbl[#tbl + 1] = ("○  %s  ·  %s"):format(v2[1], v2[2])
			end
		end

		tbl1.unl:Set(table.concat(tbl, "\n"), ("Forms Unlocked  %d / %d"):format(num, #v1))
	end
)
v51:Section("Training")
v51:Toggle(
	{
		Title = "Auto Train",
		Desc = "Teleports to the training dummies and fights them nonstop",
		Flag = "autoTrain"
	}
)
v51:Dropdown(
	{
		Title = "Dummy Type",
		Flag = "trainKind",
		Options = {"Any", "Normal", "Blocking", "Struggle"},
		Default = "Normal"
	}
)
v51:Section("Collecting")
v51:Toggle(
	{
		Title = "Auto Collect",
		Desc = "Teleports around the map and picks everything up. Dragon Balls you already have are skipped",
		Flag = "autoCollect"
	}
)
v51:Dropdown(
	{
		Title = "What To Collect",
		Flag = "collectWhat",
		Multi = true,
		Options = {"Dragon Balls", "Senzu Beans", "Fruits Of Might", "Mangos"},
		Default = {"Dragon Balls", "Senzu Beans", "Fruits Of Might"}
	}
)
v51:Toggle({Title = "Pause Near Players", Flag = "collectSafe"})
tbl1.left = v51:Paragraph({Title = "On The Map", Text = "…"})
tbl.every(
	1,
	"map items",
	function()
		local tbl = {}
		local v1 = table.pack(tbl3.items())
		local v2, v3, v4 = ipairs(table.unpack(v1, 1, v1.n))
		v1[1] = v3
		v1[2] = v4
		v1[1] = v3
		v1[2] = v4
		local v5, v6 = v2(v3, v4)
		v1[3] = v5
		local v7 = v6
		v1[4] = v7
		local v8 = v5
		v1[2] = v8

		if v5 ~= nil then
			repeat
				tbl[v7.kind] = (tbl[v7.kind] or 0) + 1
				local v9, v10 = v2(v3, v8)
				v7 = v10
				v8 = v9
			until v8 == nil
		end

		local num = 0

		for i = 1, 7 do
			if tbl3.count("dragon_ball_" .. i) > 0 then
				num = num + 1
			end
		end

		tbl1.left:Set(
			("Dragon Balls  <b>%d</b>  (you hold %d / 7)\nSenzu Beans  <b>%d</b>\nFruits Of Might  <b>%d</b>\nMangos  <b>%d</b>"):format(
				tbl["Dragon Balls"] or 0,
				num,
				tbl["Senzu Beans"] or 0,
				tbl["Fruits Of Might"] or 0,
				tbl.Mangos or 0
			)
		)
	end
)
v53:Section("Healing")
v53:Toggle(
	{
		Title = "Auto Senzu Bean",
		Desc = "Eats a bean the moment your health gets low",
		Flag = "autoSenzu",
		Default = true
	}
)
v53:Slider(
	{Title = "Eat Below", Flag = "senzuAt", Min = 5, Max = 95, Step = 5, Default = 40, Suffix = "%"}
)
v53:Button(
	{
		Title = "Eat Senzu Bean",
		Text = "Eat",
		Callback = function()
			Events.Inventory.Action:FireServer("use", "senzu_bean")
		end,
	}
)
v53:Section("Boosts")
v53:Toggle(
	{Title = "Auto Fruit Of Might", Desc = "Keeps the 5x mastery boost running", Flag = "autoFruit"}
)
v53:Section("Shenron")
v53:Toggle(
	{
		Title = "Auto Summon Shenron",
		Desc = "Summons him with all 7 Dragon Balls and makes your wish",
		Flag = "autoShenron"
	}
)
v53:Dropdown(
	{
		Title = "Wish",
		Flag = "wishPick",
		Default = "Riches",
		Desc = "Prestige resets your forms, mastery, stats, skills and Zenni",
		Options = {"Riches", "Immortality", "Mastery", "Prestige", "Luck", "Deities"}
	}
)
v55:Section("Places")
v55:Dropdown(
	{
		Title = "Place",
		Flag = "place",
		Search = true,
		Options = (function(arg1)
			local tbl = {}

			for k in pairs(arg1) do
				tbl[#tbl + 1] = k
			end

			table.sort(tbl)
			return tbl
		end)(tbl3.PLACES),
		Default = "Beerus"
	}
)

function tbl1.goTo(arg1, arg2)
	tbl1.trip = (tbl1.trip or 0) + 1
	local trip = tbl1.trip
	task.spawn(function()
		if not tbl1.tp(arg1, 4) or trip ~= tbl1.trip then
			return
		end

		local tbl2 = {
			at = function()
				return arg1
			end,
			near = -1,
		}

		tbl1.goal = tbl2
		task.wait(0.6)

		if tbl1.goal == tbl2 then
			tbl1.goal = nil
		end

		if env.__RukiAFRun == v2 and not tbl.dead then
			v3:Toast("Teleported to " .. arg2)
		end
	end)
end

v55:Button(
	{
		Title = "Teleport To Place",
		Text = "Teleport",
		Callback = function()
			local v1 = tbl3.PLACES[Flags.place]
			if v1 then
				tbl1.goTo(v1, Flags.place)
			end
		end,
	}
)
v55:Dropdown(
	{
		Title = "Player",
		Flag = "goPlayer",
		Search = true,
		Options = tbl3.names,
		Placeholder = "Pick someone"
	}
)
v55:Button(
	{
		Title = "Teleport To Player",
		Text = "Teleport",
		Callback = function()
			local v1 = Players:FindFirstChild(tostring(Flags.goPlayer))
			local v2 = v1 and tbl3.root(v1.Character)

			if v2 then
				tbl1.goTo(v2.Position + new(0, 4, 0), v1.DisplayName)
			end
		end,
	}
)
v55:Section("Movement")
v55:Toggle({Title = "Flight Boost", Desc = "Speeds up the games own flight", Flag = "flyBoost"})
v55:Slider(
	{
		Title = "Flight Multiplier",
		Flag = "flyMult",
		Min = 1,
		Max = 4,
		Step = 0.1,
		Default = 1.8,
		Suffix = "x"
	}
)
v55:Toggle({Title = "Ground Speed Boost", Flag = "walkBoost"})
v55:Slider(
	{
		Title = "Extra Ground Speed",
		Flag = "walkExtra",
		Min = 5,
		Max = 150,
		Step = 5,
		Default = 30,
		Suffix = " studs/s"
	}
)
v55:Toggle({Title = "Noclip", Flag = "noclip"})
v57:Section("Players")
v57:Toggle({Title = "Player ESP", Flag = "espPlayers", Default = true})
v57:Toggle({Title = "Health", Flag = "espHealth", Default = true, NoKey = true})
v57:Toggle({Title = "Form", Flag = "espForm", Default = true, NoKey = true})
v57:Toggle({Title = "Ki", Flag = "espKi", NoKey = true})
v57:Toggle({Title = "Distance", Flag = "espDistance", Default = true, NoKey = true})
v57:Toggle({Title = "Outline", Flag = "espOutline", NoKey = true})
v57:Section("World")
v57:Toggle({Title = "Item ESP", Flag = "espItems"})
v57:Dropdown(
	{
		Title = "Items Shown",
		Flag = "espKinds",
		Multi = true,
		Options = {"Dragon Balls", "Senzu Beans", "Fruits Of Might", "Mangos"},
		Default = {"Dragon Balls", "Senzu Beans", "Fruits Of Might"}
	}
)
v57:Toggle(
	{
		Title = "Character ESP",
		Desc = "Beerus, Whis, Perfect Cell, Grand Priest and the shop",
		Flag = "espNpcs"
	}
)
v57:Slider(
	{
		Title = "ESP Range",
		Flag = "espRange",
		Min = 200,
		Max = 20000,
		Step = 100,
		Default = 10000,
		Suffix = " studs"
	}
)
v43:Section("Beam Nuke")
v43:Button(
	{
		Title = "Nuke Target",
		Text = "Nuke",
		Desc = "Three full damage beam blasts on your target from anywhere on the map",
		Callback = function()
			v3:Toast("Nuke: " .. tostring(tbl1.nuke()))
		end,
	}
)
v43:Toggle(
	{
		Title = "Auto Nuke",
		Desc = "Nukes every time Kamehameha or Galick Gun is ready",
		Flag = "autoNuke"
	}
)
v43:Toggle(
	{
		Title = "Nuke With Every Beam",
		Desc = "Beams you fire yourself also blast your target",
		Flag = "nukeBeams",
		Default = true
	}
)
v43:Dropdown(
	{
		Title = "Nuke Mode",
		Flag = "nukeMode",
		Options = {"One Target", "Three Targets"},
		Default = "One Target"
	}
)
v43:Slider(
	{
		Title = "Nuke Charge",
		Desc = "A full charge doubles the damage",
		Flag = "nukeCharge",
		Min = 0.1,
		Max = 2.5,
		Step = 0.1,
		Default = 2.5,
		Suffix = "s"
	}
)
v43:Section("Hit Everyone")
v43:Toggle(
	{
		Title = "Hit Everyone",
		Desc = "Flash Kick and Dragon Fist hit up to 8 people around you at once",
		Flag = "hitEveryone",
		Default = true
	}
)
v43:Button(
	{
		Title = "Wipe Nearby",
		Text = "Wipe",
		Desc = "Flash Kick and Dragon Fist on everyone around you",
		Callback = function()
			v3:Toast("Wipe: " .. tostring(tbl1.wipe()))
		end,
	}
)
v59:Section("Spin")
v59:Toggle({Title = "Spin", Desc = "Right bracket ] also turns it on and off", Flag = "spin"})
v59:Slider(
	{Title = "Spin Power", Flag = "spinPower", Min = 10, Max = 2000, Step = 10, Default = 500}
)
v3:OnChanged(
	"spin",
	function()
		tbl1.spin(Flags.spin)
	end
)
v3:OnChanged(
	"spinPower",
	function()
		if Flags.spin then
			tbl1.spin(true)
		end
	end
)
v59:Section("Crush Launch")
v59:Button(
	{
		Title = "Launch Target",
		Text = "Launch",
		Desc = "Gigantic Crush on your target, then a split second spin that sends them to space",
		Callback = function()
			v3:Toast("Crush Launch: " .. tostring(tbl1.crush()))
		end,
	}
)
v59:Toggle(
	{
		Title = "Auto Launch",
		Desc = "Launches your target every time Gigantic Crush is ready",
		Flag = "autoLaunch"
	}
)
v59:Toggle(
	{
		Title = "Launch Every Grab",
		Desc = "Your own Gigantic Crush and Gigantic Grab launch people too",
		Flag = "crushLaunch",
		Default = true
	}
)
v59:Slider(
	{
		Title = "Spin Time",
		Flag = "launchTime",
		Min = 0.03,
		Max = 0.5,
		Step = 0.01,
		Default = 0.1,
		Suffix = "s"
	}
)
v61:Section("Lighting")
v61:Toggle({Title = "Fullbright", Flag = "fullbright"})
v61:Toggle({Title = "No Fog", Flag = "noFog"})
v61:Section("Screen")
v61:Toggle({Title = "No Camera Shake", Flag = "noShake", Default = true})
v61:Toggle(
	{
		Title = "No Impact Frames",
		Desc = "Removes the full screen flashes on big hits",
		Flag = "noFrames"
	}
)
v61:Toggle(
	{
		Title = "Skip Cutscenes",
		Flag = "skipScenes",
		Callback = function(value)
			if tbl1.ready then
				Events.Other.SetSetting:FireServer("Watch_Cutscenes", not value)
			end
		end,
	}
)
v61:Toggle({Title = "Custom Field Of View", Flag = "fovOn"})
v61:Slider({Title = "Field Of View", Flag = "fov", Min = 40, Max = 120, Step = 1, Default = 85})
v61:Slider(
	{
		Title = "Max Zoom Distance",
		Flag = "zoom",
		Min = 50,
		Max = 2000,
		Step = 50,
		Default = LocalPlayer.CameraMaxZoomDistance > 50
			and math.min(LocalPlayer.CameraMaxZoomDistance, 2000)
			or 128
	}
)
v61:Section("Performance")
v61:Toggle(
	{Title = "FPS Boost", Desc = "Turns off particles, trails and shadows", Flag = "fpsBoost"}
)
v3:OnChanged("noShake", tbl1.shakes)
v3:OnChanged("noFrames", tbl1.frames)
v3:OnChanged(
	"fpsBoost",
	function()
		tbl1.boost(Flags.fpsBoost)
	end
)
v3:OnChanged(
	"zoom",
	function()
		LocalPlayer.CameraMaxZoomDistance = Flags.zoom
	end
)
tbl1.zoom0 = LocalPlayer.CameraMaxZoomDistance
table.insert(
	tbl.cleanup,
	function()
		LocalPlayer.CameraMaxZoomDistance = tbl1.zoom0
	end
)
task.defer(function()
	tbl1.shakes()
	tbl1.frames()

	if Flags.fpsBoost then
		tbl1.boost(true)
	end

	tbl1.ready = true
end)
v63:Section("Session")
v63:Toggle({Title = "Anti AFK", Flag = "antiAfk", Default = true})
v63:Button(
	{
		Title = "Rejoin",
		Text = "Rejoin",
		Callback = function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
		end,
	}
)
v63:Button(
	{
		Title = "Server Hop",
		Text = "Random Server",
		Callback = function()
			if not tbl1.hop(false) then
				v3:Toast("No other server open")
			end
		end,
	}
)
v63:Button(
	{
		Title = "Quiet Server",
		Text = "Smallest Server",
		Callback = function()
			if not tbl1.hop(true) then
				v3:Toast("No other server open")
			end
		end,
	}
)
v63:Section("Owner")
v63:Toggle(
	{
		Title = "Owner Alert",
		Desc = "Tells you when the game owner is in your server",
		Flag = "staffAlert",
		Default = true
	}
)
v63:Toggle({Title = "Leave When Owner Joins", Flag = "staffLeave"})
v63:Section("Safety")

tbl1.PANIC_KEEP = {
	__music = true,
	skipFriends = true,
	skipProtected = true,
	chargeSafe = true,
	espHealth = true,
	espForm = true,
	espDistance = true,
	antiAfk = true,
	staffAlert = true
}

function tbl1.panic()
	tbl1.goal = nil

	for k, Flag in pairs(Flags) do
		if Flag == true and not tbl1.PANIC_KEEP[k] and k:sub(1, 2) ~= "__" then
			pcall(function()
				v3:Set(k, false)
			end)
		end
	end

	v3:Notify({Title = "Panic", Text = "All features turned off", Duration = 5})
end

v63:Button(
	{
		Title = "Panic",
		Text = "Turn Everything Off",
		Callback = function()
			tbl1.panic()
		end,
	}
)
local v66 = table.pack(Font.fromEnum(Enum.Font.FredokaOne))
local v67 = v3:Tab("Info", "circle-i", table.unpack(v66, 1, v66.n))
tbl1.DISCORD = "https://discord.com/invite/XjuznVzQ6p"
tbl1.SITE = "https://rukiruki.pages.dev"
tbl1.UPDATE_LOG =
	"<b>v1.1</b>\n- first release ♡\n- op tab: beam nuke, 3 full damage blasts on ur target from anywhere on the map, n hit everyone, flash kick n dragon fist hit 8 ppl at once\n- combat tab: auto punch w combo finishers, lock on, stick to target, auto block, auto counter, auto escape\n- clashes tab: auto beam clash, throws ur beam back at beams n bombs so u clash instead of dying, n auto win for every clash\n- skills tab: skills hit ur target, auto use skills, one click loadouts, auto charge\n- forms tab: auto unlock forms, knockout unlocks, auto transform, level every form\n- farm tab: auto train, auto collect, only the dragon balls ur missing\n- items tab: auto senzu, auto fruit of might, auto shenron w any wish\n- fun tab: crush launch, gigantic crush that sends ppl to space, n spin\n- travel tab: teleport to any place or player, flight boost, ground speed, noclip\n- esp tab: players w health n form, items, characters\n- server tab: anti afk, server hop, owner alert\n- works on pc n mobile"
v67:Banner(
	{
		Title = "Ruki: After Future",
		Text = "v1.1  ·  made w love ❄",
		Foot = "tsugi no mai, hakuren ☆",
		Images = "info"
	}
)
v67:Profile({User = "flusterchan", Text = "made this ✿"})
v67:Paragraph({Title = "credits : flusterchan , 6c0q"})
v67:Link(
	{
		Text = tbl1.DISCORD,
		Hint = "↑ click to copy discord invite",
		Toast = "discord invite copied ♡"
	}
)
v67:Link({Text = tbl1.SITE, Hint = "↑ click to copy the site link", Toast = "site link copied ♡"})
tbl1.logBox = v67:Collapsible({Title = "✉  update logs", Text = tbl1.UPDATE_LOG})
v1.start(
	{
		id = "rukiafterfuture",
		name = "Ruki: After Future",
		version = "1.1",
		openLogs = function()
			v3:SelectTab(v67)
			tbl1.logBox:SetOpen(true)
		end,
	}
)
table.insert(tbl.cleanup, v1.stop)
v67:Section("Recommendations")
v67:MessageBox(
	{
		Text = "got an idea or found a bug? type it here and it goes straight to us ♡",
		Placeholder = "type ur recommendation…",
		Max = 500,
		Cooldown = 45,
		Button = "send ♡",
		Foot = "ur roblox username, display name and avatar get sent with it so we know who to thank",
		Callback = function(value)
			if not (request or http_request or syn and syn.request or http and http.request) then
				return false, "ur exec has no http function"
			end
			return tbl1.recommend(value)
		end,
	}
)
local font = Font.new(
	"rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json",
	Enum.FontWeight.Bold
)
local frame = Instance.new("Frame")
local vector2 = Vector2.new(0.5, 0)
frame.Name = "Phone"
frame.BackgroundTransparency = 1
frame.AnchorPoint = vector2
local uDim2 = UDim2.new(0.62, 0, 0, 8)
local v68 = UDim2.fromOffset(300, 46)
frame.Position = uDim2
frame.Size = v68
frame.ZIndex = 5
frame.Parent = v3.Frame.Parent
local uiListLayout = Instance.new("UIListLayout")
local Horizontal = Enum.FillDirection.Horizontal
local uDim = UDim.new(0, 6)
local Center = Enum.HorizontalAlignment.Center
uiListLayout.FillDirection = Horizontal
uiListLayout.Padding = uDim
uiListLayout.HorizontalAlignment = Center
uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout.Parent = frame
local color2 = Color3.fromRGB(236, 244, 255)
local color3 = Color3.fromRGB(72, 156, 245)
local color4 = Color3.fromRGB(52, 88, 140)

local tbl6 = {
	"Nuke",
	"crown",
	function()
		return tbl1.nuke()
	end,
}

local tbl7 = {
	"Launch",
	"party-cracker",
	function()
		return tbl1.crush()
	end,
}

local tbl8 = {"Punch", "✊", "autoPunch"}
local tbl9 = {"Stick", "person-running", "stick"}
local tbl10 = {"Spin", "arrow-spin-clockwise", "spin"}

for i, v69 in
	ipairs(
		{
			tbl6,
			tbl7,
			tbl8,
			tbl9,
			tbl10,
			{
				"Panic",
				"shield-check",
				function()
					tbl1.panic()
					return "everything is off"
				end,
			}
		}
	)
do
	tbl7 = Instance.new
	tbl7 = tbl7("TextButton")
	local v70 = v69[1]
	tbl9 = ""
	tbl10 = true
	tbl7.Name = v70
	tbl7.Text = ""
	tbl7.AutoButtonColor = true
	tbl7.LayoutOrder = i
	tbl7.ZIndex = 5
	tbl9 = UDim2
	local fromOffset = tbl9.fromOffset
	tbl9 = 44
	tbl10 = 44
	local v71 = fromOffset(44, 44)
	tbl9 = 0.12
	tbl7.Size = v71
	tbl7.BackgroundColor3 = color2
	tbl7.BackgroundTransparency = 0.12
	tbl7.Parent = frame
	tbl9 = Instance
	local new1 = tbl9.new
	tbl9 = "UICorner"
	tbl10 = tbl7
	local v72 = new1("UICorner", tbl10)
	tbl10 = UDim
	tbl9 = tbl10.new
	tbl10 = 1
	tbl9 = tbl9(1, 0)
	v72.CornerRadius = tbl9
	tbl9 = Instance
	local new2 = tbl9.new
	tbl9 = "UIStroke"
	tbl10 = tbl7
	local v73 = new2("UIStroke", tbl10)
	tbl9 = 0.45
	tbl10 = Enum.ApplyStrokeMode.Border
	v73.Color = color3
	v73.Transparency = 0.45
	v73.ApplyStrokeMode = tbl10
	tbl9 = Instance.new("TextLabel")
	tbl10 = Instance.new
	tbl10 = tbl10("TextLabel")

	for _, v74 in ipairs({tbl9, tbl10}) do
		v74.BackgroundTransparency = 1
		v74.TextColor3 = color4
		v74.ZIndex = 6
		v74.Parent = tbl7
	end

	local uDim21 = UDim2.new(1, 0, 0, 24)
	local v75 = UDim2.fromOffset(0, 5)
	tbl9.Size, tbl9.Position, tbl9.Text = uDim21, v75, v69[2]
	tbl9.FontFace = v69[2] == "✊" and Font.new("rbxasset://fonts/families/Guru.json") or font
	tbl9.TextSize = v69[2] == "✊" and 26 or 18
	local uDim22 = UDim2.new(1, 0, 0, 10)
	local v76 = UDim2.fromOffset(0, 28)
	local v77 = v69[1]
	local v78 = Font.fromEnum(Enum.Font.FredokaOne)
	tbl10.Size = uDim22
	tbl10.Position = v76
	tbl10.Text = v77
	tbl10.TextSize = 9
	tbl10.FontFace = v78

	if type(v69[3]) == "string" then
		local function func6()
			local v1 = Flags[v69[3]] == true
			tbl7.BackgroundColor3 = v1 and color3 or color2
			local v2 = tbl9
			local v3 = tbl10
			local v4 = v1 and Color3.new(1, 1, 1) or color4
			local v5 = v1 and Color3.new(1, 1, 1) or color4
			v2.TextColor3 = v4
			v3.TextColor3 = v5
		end

		v3:OnChanged(v69[3], func6)
		func6()
	end

	local Position
	local v80
	local flag1
	tbl.on(
		tbl7.InputBegan,
		function(arg1)
			if
				arg1.UserInputType == Enum.UserInputType.Touch
					or arg1.UserInputType == Enum.UserInputType.MouseButton1
			then
				local Position1 = frame.Position
				Position = arg1.Position
				v80 = Position1
				flag1 = false
			end
		end
	)
	tbl.on(
		UserInputService.InputChanged,
		function(arg1)
			if
				Position
					and (arg1.UserInputType == Enum.UserInputType.Touch
						or arg1.UserInputType == Enum.UserInputType.MouseMovement)
			then
				local v1 = arg1.Position - Position
				if flag1 or math.abs(v1.X) + math.abs(v1.Y) > 12 then
					flag1 = true
					frame.Position = UDim2.new(
						v80.X.Scale,
						v80.X.Offset + v1.X,
						0,
						math.max(0, v80.Y.Offset + v1.Y)
					)
				end
			end
		end
	)
	tbl.on(
		UserInputService.InputEnded,
		function(arg1)
			if
				Position
					and (arg1.UserInputType == Enum.UserInputType.Touch
						or arg1.UserInputType == Enum.UserInputType.MouseButton1)
			then
				local v1 = not flag1
				Position = nil

				if not v1 then
					return
				end

				if type(v69[3]) == "string" then
					v3:Set(v69[3], not Flags[v69[3]])
				else
					task.spawn(function()
						v3:Toast(v69[1] .. ": " .. tostring(v69[3]()))
					end)
				end
			end
		end
	)
end

local function func7()
	local IsMobile = resultRefRef.IsMobile
	pcall(function()
		IsMobile = env.__RukiPhone or UserInputService.PreferredInput == Enum.PreferredInput.Touch
	end)
	frame.Visible = Flags.phoneBtns == "Always" or Flags.phoneBtns ~= "Off" and IsMobile
	local AbsoluteSize = frame.Parent.AbsoluteSize;
	(frame:FindFirstChildOfClass("UIScale")
		or Instance.new("UIScale", frame)).Scale = math.clamp(AbsoluteSize.Y / 420, 0.8, 1.15)
end

tbl1.phoneBar = frame
v3:OnChanged("phoneBtns", func7)
pcall(function()
	tbl.on(UserInputService:GetPropertyChangedSignal("PreferredInput"), func7)
end)
tbl.on(frame.Parent:GetPropertyChangedSignal("AbsoluteSize"), func7)
func7()
table.insert(
	tbl.cleanup,
	function()
		frame:Destroy()
	end
)
v3:Command({Name = "punch", Icon = "✸", Desc = "auto punch", Flag = "autoPunch"})
v3:Command({Name = "stick", Icon = "✸", Desc = "stick to target", Flag = "stick"})
v3:Command({Name = "block", Icon = "✸", Desc = "auto block", Flag = "autoBlock"})
v3:Command({Name = "clash", Icon = "➶", Desc = "auto win clashes", Flag = "autoClash"})
v3:Command({Name = "aim", Icon = "◎", Desc = "aim skills at target", Flag = "aimSkills"})
v3:Command({Name = "skills", Icon = "◎", Desc = "auto use skills", Flag = "autoSkills"})
v3:Command({Name = "train", Icon = "♣", Desc = "auto train on dummies", Flag = "autoTrain"})
v3:Command({Name = "collect", Icon = "♣", Desc = "auto collect items", Flag = "autoCollect"})
v3:Command({Name = "esp", Icon = "☾", Desc = "player esp", Flag = "espPlayers"})
v3:Command({Name = "items", Icon = "☾", Desc = "item esp", Flag = "espItems"})
v3:Command({Name = "noclip", Icon = "▲", Desc = "noclip", Flag = "noclip"})
v3:Command({Name = "unlock", Icon = "★", Desc = "auto unlock forms", Flag = "autoUnlock"})
v3:Command(
	{
		Name = "nuke",
		Icon = "✸",
		Desc = "beam nuke ur target",
		Callback = function()
			return tbl1.nuke()
		end,
	}
)
v3:Command(
	{
		Name = "wipe",
		Icon = "✸",
		Desc = "hit everyone around u",
		Callback = function()
			return tbl1.wipe()
		end,
	}
)
v3:Command({Name = "spin", Icon = "♥", Desc = "spin", Flag = "spin"})
v3:Command(
	{
		Name = "launch",
		Icon = "♥",
		Desc = "crush launch ur target",
		Callback = function()
			return tbl1.crush()
		end,
	}
)
v3:Command(
	{
		Name = "rejoin",
		Icon = "✚",
		Desc = "rejoin this server",
		Callback = function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
		end,
	}
)
v3:Command(
	{
		Name = "panic",
		Icon = "!",
		Desc = "turn every feature off",
		Callback = function()
			tbl1.panic()
		end,
	}
)
local tbl11 = {Icon = "gear", Font = Font.fromEnum(Enum.Font.FredokaOne)}
v3:ConfigTab(tbl11)

if env.__RukiDebug then
	env.__RukiAFDev = {X = tbl1, A = tbl3, F = Flags, win = v3, App = tbl, UI = resultRefRef}
end
