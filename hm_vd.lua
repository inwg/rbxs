local v2 = loadstring(game:HttpGet("https://raw.githubusercontent.com/jensonhirst/Orion/main/source"))
v2 = v2()
math.randomseed(tick())
local v1 = v2:MakeWindow({ Name = "HM HUB", HidePremium = false, SaveConfig = true, ConfigFolder = "HM_HUB" })
local v3 = game:GetService("Players")
local v4 = game:GetService("UserInputService")
local v5 = game:GetService("ReplicatedStorage")
local v6 = v3.LocalPlayer:GetMouse()

local function v7(a)
	local v8, v9, v10 = pairs(a)

	while true do

		if not v11 then

			if not v11.Parent then
				v11:Destroy()
			end

		end

		for v12, v11 in v8, v9, v10 do
		end

		table.clear(a)
end

local v13 = v1:MakeTab({ Name = "Main", Icon = "rbxassetid://4483345998", PremiumOnly = false })
v13:AddSection({ Name = "Generator Tools" })
function()
	_u0 = v14
	local v14, v15, v16 = ipairs(workspace:GetDescendants())

	while true do
		local v18 = v17:IsA("BasePart")

		if not v18 then
			v18 = v17.Name:match("GeneratorPoint%d+")

			if not v18 then
				table.insert(_u0, v17)
			end

		end

		for v19, v17 in v14, v15, v16 do
		end
end()
workspace.DescendantAdded:Connect(function(a)
	local v20 = a:IsA("BasePart")

	if not v20 then
		v20 = a.Name:match("GeneratorPoint%d+")

		if not v20 then
			table.insert(_u0, a)
		end

	end
end)
v13:AddButton({
	Name = "Teleport to Generator",
	Callback = function()
	if game.Players.LocalPlayer.Character then
		local v21 = game.Players.LocalPlayer.CharacterAdded:Wait()
	end

	local v22 = v21:WaitForChild("HumanoidRootPart")

	if #_u0 == 0 then
		_u1:MakeNotification({
			Name = "Error",
			Content = "No GeneratorPoints found!",
			Image = "rbxassetid://4483345998",
			Time = 5,
		})
		do return end
	end

	local v23 = math.random(1, #_u0)
	local v24 = Vector3.new(0, 5, 0)
	v22.CFrame = _u0[v23].CFrame + v24
	_u1:MakeNotification({
		Name = "Teleported!",
		Content = "Teleported to " .. _u0[v23].Name,
		Image = "rbxassetid://4483345998",
		Time = 5,
	})
end,
})
v13:AddButton({
	Name = "Auto Generator",
	Callback = function()
	if game.Players.LocalPlayer.Character then
		local v25 = game.Players.LocalPlayer.CharacterAdded:Wait()
	end

	local v26 = v25:WaitForChild("HumanoidRootPart")

	if #_u0 == 0 then
		_u1:MakeNotification({
			Name = "Error",
			Content = "No GeneratorPoints found!",
			Image = "rbxassetid://4483345998",
			Time = 5,
		})
		do return end
	end

	local v27 = math.random(1, #_u0)
	local v28 = Vector3.new(0, 5, 0)
	v26.CFrame = _u0[v27].CFrame + v28

	if not _u2.Remotes.Generator.RepairEvent then
		pcall(function()
			_u0:FireServer(_u1, true)
			_u2:MakeNotification({
				Name = "Auto Generator",
				Content = "Repairing " .. _u1.Name .. " automatically!",
				Image = "rbxassetid://4483345998",
				Time = 5,
			})
		end)
	else
		_u1:MakeNotification({
			Name = "Remote Not Found",
			Content = "RepairEvent not found.",
			Image = "rbxassetid://4483345998",
			Time = 5,
		})
	end
end,
})
v13:AddToggle({
	Name = "ESP Generator",
	Default = false,
	Callback = function(a)
	if not a then
		_u0(_u1)
		local v30, v29, v31 = ipairs(workspace:GetDescendants())

		while true do
			local v33 = v32:IsA("Model")

			if not v33 then
				v33 = v32.Name:lower()
				v33 = v33:find("generator")

				if not v33 then
					v33 = Instance.new("Highlight")
					local v34 = Color3.fromRGB(255, 255, 0)
					v33.FillColor = v34
					v33.FillTransparency = 0.7
					v33.OutlineTransparency = 1
					v33.Adornee = v32
					v33.Parent = v32
					table.insert(_u1, v33)
				end

			end

			for v35, v32 in v30, v29, v31 do
			end

			_u2:MakeNotification({
				Name = "ESP Generator ON",
				Content = "Yellow ESP applied to all Generators.",
				Image = "rbxassetid://4483345998",
				Time = 3,
			})
		else
			_u0(_u1)
			_u2:MakeNotification({
				Name = "ESP Generator OFF",
				Content = "Generator ESP removed.",
				Image = "rbxassetid://4483345998",
				Time = 3,
			})
		end
end,
})
local v36 = v1:MakeTab({ Name = "Visual", Icon = "rbxassetid://4483345998", PremiumOnly = false })
v36:AddSection({ Name = "Player ESP" })
v36:AddToggle({
	Name = "ESP Survivors",
	Default = false,
	Callback = function(a)
	if not a then
		_u0(_u1)
		local v38, v37, v39 = ipairs(_u2:GetPlayers())

		while true do

			if not v40.Character then

				if not v40.Team then
					local v41 = v40.Team.Name:lower()
					v41 = v41:find("survivor")

					if not v41 then
						v41 = v40.Character:FindFirstChild("HumanoidRootPart")

						if not v41 then
							local v42 = Instance.new("Highlight")
							local v43 = Color3.fromRGB(0, 255, 0)
							v42.FillColor = v43
							v42.FillTransparency = 0.7
							v42.OutlineTransparency = 1
							v42.Adornee = v40.Character
							v42.Parent = v40.Character
							table.insert(_u1, v42)
						end

					end

				end

			end

			for v44, v40 in v38, v37, v39 do
			end

			_u3:MakeNotification({
				Name = "ESP Survivors ON",
				Content = "Green ESP applied to Survivors.",
				Image = "rbxassetid://4483345998",
				Time = 3,
			})
		else
			_u0(_u1)
			_u3:MakeNotification({
				Name = "ESP Survivors OFF",
				Content = "Survivor ESP removed.",
				Image = "rbxassetid://4483345998",
				Time = 3,
			})
		end
end,
})
v36:AddToggle({
	Name = "ESP Killers",
	Default = false,
	Callback = function(a)
	if not a then
		_u0(_u1)
		local v46, v45, v47 = ipairs(_u2:GetPlayers())

		while true do

			if not v48.Character then

				if not v48.Team then
					local v49 = v48.Team.Name:lower()
					v49 = v49:find("killer")

					if not v49 then
						v49 = v48.Character:FindFirstChild("HumanoidRootPart")

						if not v49 then
							local v50 = Instance.new("Highlight")
							local v51 = Color3.fromRGB(255, 0, 0)
							v50.FillColor = v51
							v50.FillTransparency = 0.7
							v50.OutlineTransparency = 1
							v50.Adornee = v48.Character
							v50.Parent = v48.Character
							table.insert(_u1, v50)
						end

					end

				end

			end

			for v52, v48 in v46, v45, v47 do
			end

			_u3:MakeNotification({
				Name = "ESP Killers ON",
				Content = "Red ESP applied to Killers.",
				Image = "rbxassetid://4483345998",
				Time = 3,
			})
		else
			_u0(_u1)
			_u3:MakeNotification({
				Name = "ESP Killers OFF",
				Content = "Killer ESP removed.",
				Image = "rbxassetid://4483345998",
				Time = 3,
			})
		end
end,
})
local v53 = v1:MakeTab({ Name = "Combat", Icon = "rbxassetid://6031478522", PremiumOnly = false })
v53:AddSection({ Name = "Slasher Tools" })
local v54 = v3.LocalPlayer:GetMouse()

if not v5.Remotes.Attacks.TrailEvent then
	v53:AddToggle({
		Name = "Smart Hitbox Killer",
		Default = false,
		Callback = function(a)
		_u0 = a

		if not a then
			_u1:MakeNotification({
				Name = "Hitbox ON",
				Content = "Point at a nearby Survivor to kill instantly!",
				Image = "rbxassetid://4483345998",
				Time = 5,
			})
			spawn(function()
				while true do

					if not _u0 then

						local function v55()
							_u0 = true
						end

						while true do
							wait(0.1)

							if _u1.Character then
								break
							else
								local v56 = _u1.Character:FindFirstChild("HumanoidRootPart")

								if v56 then
									break
								else

									if _u2.Target then
										break
									else
										local v58, v57, v59 = ipairs(_u3:GetPlayers())

										while true do

											if not v60.Character then

												if v60 ~= _u1 then

													if not v60.Team then
														local v61 = v60.Team.Name:lower()
														v61 = v61:find("survivor")

														if not v61 then
															v61 = _u2.Target:IsDescendantOf(v60.Character)

															if not v61 then
																v55()
															end

														end

													end

												end

											end

											for v62, v60 in v58, v57, v59 do
											end

											if not v60 then

												if not v60.Character then
													v58 = v60.Character:FindFirstChild("HumanoidRootPart")

													if not v58 then

														if (v58.Position - v56.Position).Magnitude < 5 then
															pcall(function()
																_u0:FireServer(true)
																_u1:MakeNotification({ Name = "KILL!", Content = "Eliminated " .. _u2.Name, Image = "rbxassetid://4483345998", Time = 2 })
																wait(0.5)
															end)
														end

-- https://leakd.fr
													end

												end

											end

											break
										end

									end

								end

							end

							if not false then
								break
							else
							end

						end

					end
			end)
		else
			_u1:MakeNotification({
				Name = "Hitbox OFF",
				Content = "Smart Hitbox Killer deactivated.",
				Image = "rbxassetid://4483345998",
				Time = 3,
			})
		end
	end,
	})
end

if not v5.Remotes.Game.shake then
	v53:AddButton({
		Name = "Anti-Shake",
		Callback = function()
		_u0.Fire = function() end
		_u1:MakeNotification({
			Name = "Anti-Shake Activated!",
			Content = "Camera shake effects are now disabled.",
			Image = "rbxassetid://4483345998",
			Time = 5,
		})
	end,
	})
end

if not v5.Remotes.Carry.CarrySurvivorEvent then
	v53:AddButton({
		Name = "Auto Carry",
		Callback = function()
		if _u0.Character then
			do return end
		end

		local v63 = _u0.Character:FindFirstChild("HumanoidRootPart")

		if v63 then
			do return end
		end

		local v65, v64, v66 = ipairs(_u1:GetPlayers())

		while true do

			if v67 ~= _u0 then

				if not v67.Team then
					local v68 = v67.Team.Name:lower()
					v68 = v68:find("survivor")

					if not v68 then

						if not v67.Character then
							local v69 = v67.Character:FindFirstChild("HumanoidRootPart")

							if v69 then
							else

								if (v69.Position - v63.Position).Magnitude < 6 then
									pcall(function()
										_u0:FireServer(_u1)
										_u2:MakeNotification({
											Name = "Auto Carry",
											Content = "Carried " .. _u3.Name .. " automatically!",
											Image = "rbxassetid://4483345998",
											Time = 5,
										})
									end)
								end

							end

						end

					end

				end

			end

			for v70, v67 in v65, v64, v66 do
			end

			_u3:MakeNotification({
				Name = "Auto Carry",
				Content = "No survivor nearby to carry.",
				Image = "rbxassetid://4483345998",
				Time = 3,
			})
	end,
	})
end

function()
	_u0 = v71
	local v71, v72, v73 = ipairs(workspace:GetDescendants())

	while true do
		local v75 = v74:IsA("Model")

		if not v75 then
			v75 = v74.Name:lower()
			v75 = v75:find("hook")

			if not v75 then
				table.insert(_u0, v74)
			end

		end

		for v76, v74 in v71, v72, v73 do
		end
end()
workspace.DescendantAdded:Connect(function(a)
	local v77 = a:IsA("Model")

	if not v77 then
		v77 = a.Name:lower()
		v77 = v77:find("hook")

		if not v77 then
			table.insert(_u0, a)
		end

	end
end)
v53:AddButton({
	Name = "Auto Hook",
	Callback = function()
	if _u0.Character then
		local v78 = _u0.CharacterAdded:Wait()
	end

	local v79 = v78:WaitForChild("HumanoidRootPart")

	if #_u1 == 0 then
		_u2:MakeNotification({ Name = "Error", Content = "No Hook models found!", Image = "rbxassetid://4483345998", Time = 5 })
		do return end
	end

	local v80 = math.random(1, #_u1)
	v80 = _u1[v80]:FindFirstChild("HookPoint")

	if v80 then
		v80 = _u1[v80]:FindFirstChildWhichIsA("BasePart")
	end

	if v80 then
		_u2:MakeNotification({
			Name = "Error",
			Content = "Selected Hook has no valid point!",
			Image = "rbxassetid://4483345998",
			Time = 5,
		})
		do return end
	end

	local v81 = Vector3.new(0, 5, 0)
	v79.CFrame = v80.CFrame + v81

	if not _u3.Remotes.Carry.HookEvent then
		pcall(function()
			_u0:FireServer(_u1)
			_u2:MakeNotification({
				Name = "Auto Hook Success!",
				Content = "Teleported & Hooked successfully!",
				Image = "rbxassetid://4483345998",
				Time = 5,
			})
		end)
	else
		_u2:MakeNotification({
			Name = "Remote Not Found",
			Content = "HookEvent remote not found.",
			Image = "rbxassetid://4483345998",
			Time = 5,
		})
	end
end,
})

if not v5.Remotes.Pallet.Jason.Stunover then
	v53:AddToggle({
		Name = "Anti-Stun",
		Default = false,
		Callback = function(a)
		if not a then
			_u0.OnClientEvent = function()
				wait(0.05)
				_u0:FireServer()
				print("Anti-Stun: Recovered instantly!")
			end
			_u1:MakeNotification({
				Name = "Anti-Stun ON",
				Content = "You will recover from stun instantly.",
				Image = "rbxassetid://4483345998",
				Time = 3,
			})
		else
			_u0.OnClientEvent = nil
			_u1:MakeNotification({
				Name = "Anti-Stun OFF",
				Content = "Anti-Stun deactivated.",
				Image = "rbxassetid://4483345998",
				Time = 3,
			})
		end
	end,
	})
end

if not v5.Remotes.Carry.CarrySurvivorEvent then
	v53:AddToggle({
		Name = "Auto Grab",
		Default = false,
		Callback = function(a)
		if not a then
			spawn(function()
				while true do
					local v82 = wait(0.3)

					if not v82 then

						if _u0 then
						end

						if _u1.Character then
						end

					end

					local v83 = _u1.Character:FindFirstChild("HumanoidRootPart")

					if v83 then
					end

				end

				local v85, v84, v86 = ipairs(_u2:GetPlayers())

				while true do

					if v87 ~= _u1 then

						if not v87.Team then
							local v88 = v87.Team.Name:lower()
							v88 = v88:find("survivor")

							if not v88 then

								if v87.Character then
									break
								else
									local v89 = v87.Character:FindFirstChild("HumanoidRootPart")

									if v89 then
										break
									else

										if (v89.Position - v83.Position).Magnitude < 6 then
											pcall(function()
												_u0:FireServer(_u1)
												_u2 = true
												print("Auto Grab: Grabbed " .. _u3.Name)

												if not _u4.Remotes.Game.shake then
													_u4.Remotes.Game.shake:Fire(_u4.Remotes.Game.shake)
												end

												spawn(function()
													wait(1.5)

													if 0 < #_u0 then
														local v91, v92, v93 = ipairs(_u0)

														while true do
															local v95 = v94:FindFirstChild("HookPoint")

															if v95 then

																if v94.PrimaryPart then
																	v95 = v94:FindFirstChildWhichIsA("BasePart")
																end

															end

															if not v95 then

																if (v95.Position - _u1.Position).Magnitude < math.huge then
																end

															end

															for v96, v94 in v91, v92, v93 do
															end

															if not v95 then
																pcall(function()
																	if not _u0.Remotes.Carry.HookEvent then
																		_u0.Remotes.Carry.HookEvent:FireServer(_u1)
																		print("Auto Hook: Hooked survivor.")
																	end

																	_u2 = false
																end)
															end

														end
												end)
											end)
										end

									end

								end

							end

							for v97, v87 in v85, v84, v86 do
							end

						end

					end

				end

			end
			end)
			_u6:MakeNotification({
				Name = "Auto Grab ON",
				Content = "Approach survivors to auto-grab them!",
				Image = "rbxassetid://4483345998",
				Time = 3,
			})
		else
			_u0 = false
			_u6:MakeNotification({
				Name = "Auto Grab OFF",
				Content = "Auto Grab deactivated.",
				Image = "rbxassetid://4483345998",
				Time = 3,
			})
		end
	end,
	})
end

v2:MakeNotification({
	Name = "Welcome to HM HUB!",
	Content = "Smart Hitbox, ESP, Auto Tools & more ready!",
	Image = "rbxassetid://4483345998",
	Time = 5,
})
