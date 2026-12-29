local coreGui = game:GetService("CoreGui")
local v13 = game
local peTd4YU4 = loadstring(v13:HttpGet("https://pastefy.app/PETd4YU4/raw"))()
local v14 = game
local players = v14:GetService("Players")
local v15 = game
local runService = v15:GetService("RunService")
local v16 = game
local v17 = v16:GetService("Workspace")
local v18 = game
local virtualUser = v18:GetService("VirtualUser")
local localPlayer = players.LocalPlayer
local currentCamera = v17.CurrentCamera
local v19 = {
  ESPEnabled = false,
  KillerESP = false,
  SurvivorESP = false,
  GenESP = false,
  HookESP = false,
  GateESP = false,
  SpeedEnabled = false,
  SpeedValue = 16,
  JumpEnabled = false,
  JumpPower = 50,
  AntiAFK = false,
}
local live2 = {}

local function f3(key2)
  if live2[key2] then
    live2[key2] = nil
    pcall(function() key2:Remove() end)
  end
end

local list = {}

local function getDrawing(className, map)
  local drawing = Drawing.new(className)

  for key3, value in pairs(map) do
    drawing[key3] = value
  end

  live2[drawing] = true
  return drawing
end

local function getConnect(p2, p3)
  local connect = p2:Connect(p3)
  table.insert(list, connect)
  return connect
end

local function f4(basePart, color)
  return {
    Inst = basePart,
    Label = getDrawing("Text", {
      Size = 12,
      Center = true,
      Outline = true,
      Font = 2,
      Visible = false,
      Color = color,
    }),
  }
end

local v20 = {
  Players = {},
  Gens = {},
  Hooks = {},
  Gates = {},
}

local function f5()
  for key4, value2 in pairs(v20.Players) do
    f3(value2.Box)
    f3(value2.Name)
    f3(value2.Distance)
    f3(value2.Status)

    v20.Players[key4] = nil
  end

  table.clear(v20.Players)

  for _, value3 in pairs(v20.Gens) do
    f3(value3.Label)
  end

  table.clear(v20.Gens)

  for _, value4 in pairs(v20.Hooks) do
    f3(value4.Label)
  end

  table.clear(v20.Hooks)

  for _, value5 in pairs(v20.Gates) do
    f3(value5.Label)
  end

  table.clear(v20.Gates)
end

local function f6(key5)
  local v21 = {
    Plr = key5,
    Box = getDrawing("Square", {
      Thickness = 1.2,
      Filled = false,
      Visible = false,
      Color = Color3.fromRGB(255, 255, 255),
    }),
    Name = getDrawing("Text", {
      Size = 12,
      Center = true,
      Outline = true,
      Font = 2,
      Visible = false,
      Color = Color3.fromRGB(255, 255, 255),
    }),
    Distance = getDrawing("Text", {
      Size = 11,
      Center = true,
      Outline = true,
      Font = 2,
      Visible = false,
      Color = Color3.fromRGB(180, 180, 180),
    }),
    Status = getDrawing("Text", {
      Size = 10,
      Center = true,
      Outline = true,
      Font = 2,
      Visible = false,
      Color = Color3.fromRGB(255, 100, 100),
    }),
  }
  v20.Players[key5] = v21
  return v21
end

local function f7()
  local character = localPlayer.Character

  if not character then
    return
  end

  local humanoid = character:FindFirstChildOfClass("Humanoid")

  if not humanoid then
    return
  end

  if v19.SpeedEnabled then
    humanoid.WalkSpeed = v19.SpeedValue
  else
    humanoid.WalkSpeed = 16
  end

  if v19.JumpEnabled then
    humanoid.UseJumpPower = true
    humanoid.JumpPower = v19.JumpPower
  else
    humanoid.JumpPower = 50
  end
end

getConnect(runService.Heartbeat, function()
  if v19.SpeedEnabled or v19.JumpEnabled then
    f7()
  end
end)
getConnect(runService.Heartbeat, function()
  if v19.AntiAFK then
    pcall(function() virtualUser:CaptureController() end)
    pcall(function() virtualUser:ClickButton2(Vector2.new()) end)
  end
end)
getConnect(localPlayer.CharacterAdded, function()
  task.wait(1)
  f5()
  f7()
end)
getConnect(v17.ChildRemoved, function(p4)
  if p4.Name == "Map" then
    task.wait(0.5)
    f5()
  end
end)
getConnect(v17.ChildAdded, function(p5)
  if p5.Name == "Map" then
    task.wait(0.5)
    f5()
  end
end)

local keyCode = Enum.KeyCode
local nvhHubWindow = peTd4YU4:CreateWindow({
  Name = "NVH Hub",
  Theme = "iOSDark",
  ToggleKey = keyCode.RightShift,
})

task.spawn(function()
  while true do
    for _, value6 in ipairs({ coreGui, localPlayer:FindFirstChild("PlayerGui") }) do
      if value6 then
        for _, value7 in ipairs(value6:GetDescendants()) do
          local textLabel = value7:IsA("TextLabel")
          local v23 = textLabel

          if not textLabel then
            local textButton = value7:IsA("TextButton")
            local textBox = textButton or value7:IsA("TextBox")

            v23 = textBox
          end

          if v23 then
            if value7.Text:lower():find("libex") or value7.Text == "LibEx"
              or value7.Text == "Lib EX" then
              value7.Text = "NVH Hub"
            end
          end
        end
      end
    end

    task.wait(0.5)
  end
end)

local visualsTab = nvhHubWindow:CreateTab("Visuals")
visualsTab:CreateSection("ESP Settings")
visualsTab:CreateToggle({
  Name = "Enable ESP",
  CurrentValue = false,
  Callback = function(value8)
    v19.ESPEnabled = value8

    if not value8 then
      f5()
    end
  end,
})
visualsTab:CreateToggle({
  Name = "Killer ESP",
  CurrentValue = false,
  Callback = function(value9) v19.KillerESP = value9 end,
})
visualsTab:CreateToggle({
  Name = "Survivor ESP",
  CurrentValue = false,
  Callback = function(value10) v19.SurvivorESP = value10 end,
})
visualsTab:CreateToggle({
  Name = "Generator ESP",
  CurrentValue = false,
  Callback = function(value11) v19.GenESP = value11 end,
})
visualsTab:CreateToggle({
  Name = "Hook ESP",
  CurrentValue = false,
  Callback = function(value12) v19.HookESP = value12 end,
})
visualsTab:CreateToggle({
  Name = "Exit Gate ESP",
  CurrentValue = false,
  Callback = function(value13) v19.GateESP = value13 end,
})

local playerTab = nvhHubWindow:CreateTab("Player")
playerTab:CreateSection("Movement")
playerTab:CreateToggle({
  Name = "Speed Hack",
  CurrentValue = false,
  Callback = function(value14) v19.SpeedEnabled = value14 end,
})
playerTab:CreateSlider({
  Name = "Walk Speed",
  Range = { 16, 100 },
  Increment = 1,
  Suffix = " spd",
  CurrentValue = 16,
  Callback = function(value15) v19.SpeedValue = value15 end,
})
playerTab:CreateToggle({
  Name = "Jump Power",
  CurrentValue = false,
  Callback = function(value16) v19.JumpEnabled = value16 end,
})
playerTab:CreateSlider({
  Name = "Jump Power",
  Range = { 0, 350 },
  Increment = 5,
  Suffix = " jp",
  CurrentValue = 50,
  Callback = function(value17) v19.JumpPower = value17 end,
})

local miscTab = nvhHubWindow:CreateTab("Misc")
miscTab:CreateSection("Player")
miscTab:CreateToggle({
  Name = "Anti AFK",
  CurrentValue = false,
  Callback = function(value18) v19.AntiAFK = value18 end,
})
miscTab:CreateButton({
  Name = "Unload Script",
  Callback = function()
    for _, value19 in ipairs(list) do
      pcall(function() value19:Disconnect() end)
    end

    for key6 in pairs(live2) do
      f3(key6)
    end

    nvhHubWindow:Destroy()

    table.clear(list)
    table.clear(live2)

-- https://leakd.fr
    f5()
  end,
})

getConnect(runService.RenderStepped, function()
  if not v19.ESPEnabled or not currentCamera then
    return
  end

  local position = currentCamera.CFrame.Position

  for key7, value20 in pairs(v20.Players) do
    if not key7.Parent or not key7.Character then
      f3(value20.Box)
      f3(value20.Name)
      f3(value20.Distance)
      f3(value20.Status)

      v20.Players[key7] = nil
    end
  end

  for _, value21 in ipairs(players:GetPlayers()) do
    if value21 ~= localPlayer then
      local character2 = value21.Character
      local humanoidRootPart = character2 and character2:FindFirstChild("HumanoidRootPart")
      local humanoidRootPart2 = humanoidRootPart
      local humanoid2 = character2 and character2:FindFirstChildOfClass("Humanoid")

      if not (not humanoidRootPart2 or not humanoid2 or humanoid2.Health <= 0) then
        local team = value21.Team
        local v24 = team

        if team then
          local lower = string.lower(value21.Team.Name)
          v24 = lower:find("killer") ~= nil
        end

        local v25 = v24
        local killerESP = v25 and v19.KillerESP or not v25 and v19.SurvivorESP
        local tab = v20.Players[value21] or f6(value21)

        if not killerESP then
          local box = tab.Box
          local name = tab.Name
          local distance = tab.Distance
          local status = tab.Status
          box.Visible = false
          name.Visible = false
          distance.Visible = false
          status.Visible = false
        else
          local position2 = humanoidRootPart2.Position
          local magnitude = (position2 - position).Magnitude

          if not (magnitude > 1000) then
            local vector = Vector3.new(0, 3.2, 0)
            local vector2 = Vector3.new(0, 2.8, 0)
            local screenPoint, onScreen = currentCamera:WorldToViewportPoint(position2 + vector)
            local screenPoint2, onScreen2 = currentCamera:WorldToViewportPoint(position2
              - vector2)

            if not onScreen or not onScreen2 then
              local box2 = tab.Box
              local name2 = tab.Name
              local distance2 = tab.Distance
              local status2 = tab.Status
              box2.Visible = false
              name2.Visible = false
              distance2.Visible = false
              status2.Visible = false
            else
              local distance3 = math.abs(screenPoint2.Y - screenPoint.Y)
              local v26 = distance3 * 0.6
              local v27 = screenPoint.X - v26 / 2
              local y = screenPoint.Y
              local color2 = v25 and Color3.fromRGB(255, 70, 70) or Color3.fromRGB(70, 170, 255)
              local box3 = tab.Box
              local name3 = tab.Name
              box3.Color = color2
              name3.Color = color2
              local box4 = tab.Box
              local box5 = tab.Box
              local vector3 = Vector2.new(v26, distance3)
              local vector22 = Vector2
              local position3 = vector22.new(v27, y)
              box4.Size = vector3
              box5.Position = position3
              tab.Box.Visible = true
              local name4 = tab.Name
              local name5 = tab.Name
              local displayName = value21.DisplayName
              local vector23 = Vector2
              local new = vector23.new
              local position4 = new(screenPoint.X, y - 14)
              name4.Text = displayName
              name5.Position = position4
              tab.Name.Visible = true
              local distance4 = tab.Distance
              local distance5 = tab.Distance
              local format = string.format
              local text2 = format("[%dm]", math.floor(magnitude))
              local vector24 = Vector2
              local new2 = vector24.new
              local position5 = new2(screenPoint.X, y + distance3 + 2)
              distance4.Text = text2
              distance5.Position = position5
              tab.Distance.Visible = true
              local text3 = ""

              if character2:GetAttribute("Knocked") then
                local status3 = tab.Status
                text3 = "[DOWNED]"
                status3.Color = Color3.fromRGB(255, 150, 50)
              else
                if character2:GetAttribute("IsHooked") then
                  local status4 = tab.Status
                  text3 = "[HOOKED]"
                  status4.Color = Color3.fromRGB(255, 80, 80)
                elseif v25 then
                  local status5 = tab.Status
                  text3 = "[KILLER]"
                  status5.Color = Color3.fromRGB(255, 70, 70)
                end
              end

              if text3 ~= "" then
                local status6 = tab.Status
                local status7 = tab.Status
                local status8 = tab.Status
                local vector25 = Vector2
                local new3 = vector25.new
                local position6 = new3(screenPoint.X, y - 26)
                status6.Text = text3
                status7.Position = position6
                status8.Visible = true
              else
                tab.Status.Visible = false
              end
            end
          end
        end
      end
    end
  end

  if v19.GenESP then
    local map2 = v17:FindFirstChild("Map")

    if map2 then
      for _, value22 in ipairs(map2:GetDescendants()) do
        local repairProgress = value22:GetAttribute("RepairProgress")
        local v28 = repairProgress ~= nil
        local model = v28 and value22:IsA("Model")

        if model then
          if not v20.Gens[value22] then
            local generatorBody = value22:FindFirstChild("GeneratorBody")
            local v29 = generatorBody

            if not generatorBody then
              local hitBox = value22:FindFirstChild("HitBox")
              local v30 = hitBox

              if not hitBox then
                local primaryPart = value22.PrimaryPart
                local basePart2 = primaryPart or value22:FindFirstChildWhichIsA("BasePart")

                v30 = basePart2
              end

              v29 = v30
            end

            if v29 then
              v20.Gens[value22] = f4(v29, Color3.fromRGB(255, 200, 50))
            end
          end

          local v31 = v20.Gens[value22]

          if v31 and v31.Inst and v31.Inst.Parent then
            local inst = v31.Inst
            local screenPoint3, onScreen3 = currentCamera:WorldToViewportPoint(inst.Position)
            local magnitude2 = (v31.Inst.Position - position).Magnitude

            if onScreen3 and magnitude2 < 500 then
              local rounded = math.floor(repairProgress)
              local label = v31.Label
              local color3 = Color3.fromRGB(255, 200, 50)
              label.Color = color3:Lerp(Color3.fromRGB(100, 225, 130), rounded / 100)

              v31.Label.Text = string.format(
                "Generator %d%% [%dm]", rounded, math.floor(magnitude2)
              )
              v31.Label.Position = Vector2.new(screenPoint3.X, screenPoint3.Y - 8)
              v31.Label.Visible = true
            else
              v31.Label.Visible = false
            end
          end
        end
      end
    end
  else
    for _, value23 in pairs(v20.Gens) do
      value23.Label.Visible = false
    end
  end

  if v19.HookESP then
    local map3 = v17:FindFirstChild("Map")

    if map3 then
      for _, value24 in ipairs(map3:GetDescendants()) do
        local v32 = value24.Name == "HookPoint"
        local basePart3 = v32 and value24:IsA("BasePart")

        if basePart3 then
          if not v20.Hooks[value24] then
            v20.Hooks[value24] = f4(value24, Color3.fromRGB(235, 70, 70))
          end

          local v33 = v20.Hooks[value24]

          if v33.Inst and v33.Inst.Parent then
            local inst2 = v33.Inst
            local screenPoint4, onScreen4 = currentCamera:WorldToViewportPoint(inst2.Position)
            local magnitude3 = (v33.Inst.Position - position).Magnitude

            if onScreen4 and magnitude3 < 400 then
              local label2 = v33.Label
              local label3 = v33.Label
              local label4 = v33.Label
              local format2 = string.format
              local text4 = format2("Hook [%dm]", math.floor(magnitude3))
              local vector26 = Vector2
              local new4 = vector26.new
              local x = screenPoint4.X
              local position7 = new4(x, screenPoint4.Y - 8)
              label2.Text = text4
              label3.Position = position7
              label4.Visible = true
            else
              v33.Label.Visible = false
            end
          end
        end
      end
    end
  else
    for _, value25 in pairs(v20.Hooks) do
      value25.Label.Visible = false
    end
  end

  if v19.GateESP then
    local map4 = v17:FindFirstChild("Map")

    if map4 then
      for _, value26 in ipairs(map4:GetDescendants()) do
        local v34 = value26.Name == "ExitLever"
        local v35 = v34

        if not v34 then
          local v36 = value26.Name == "Gate"
          local model2 = v36 and value26:IsA("Model")

          v35 = model2
        end

        if v35 then
          local basePart4 = value26:IsA("BasePart") and value26
          local basePart5 = basePart4 or value26:FindFirstChildWhichIsA("BasePart")

          if basePart5 then
            if not v20.Gates[value26] then
              v20.Gates[value26] = f4(basePart5, Color3.fromRGB(90, 220, 120))
            end

            local v37 = v20.Gates[value26]

            if v37.Inst and v37.Inst.Parent then
              local inst3 = v37.Inst
              local screenPoint5, onScreen5 = currentCamera:WorldToViewportPoint(inst3.Position)
              local magnitude4 = (v37.Inst.Position - position).Magnitude

              if onScreen5 and magnitude4 < 600 then
                local label5 = v37.Label
                local label6 = v37.Label
                local label7 = v37.Label
                local format3 = string.format
                local text5 = format3("Exit Gate [%dm]", math.floor(magnitude4))
                local vector27 = Vector2
                local new5 = vector27.new
                local x2 = screenPoint5.X
                local position8 = new5(x2, screenPoint5.Y - 8)
                label5.Text = text5
                label6.Position = position8
                label7.Visible = true
              else
                v37.Label.Visible = false
              end
            end
          end
        end
      end
    end
  else
    for _, value27 in pairs(v20.Gates) do
      value27.Label.Visible = false
    end
  end
end)
getConnect(players.PlayerRemoving, function(key8)
  if v20.Players[key8] then
    local v38 = v20.Players[key8]

    f3(v38.Box)
    f3(v38.Name)
    f3(v38.Distance)
    f3(v38.Status)

    v20.Players[key8] = nil
  end
end)
