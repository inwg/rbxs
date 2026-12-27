local userInputService = game:GetService("UserInputService")
local v13 = game
local players = v13:GetService("Players")
local v14 = game
local tweenService = v14:GetService("TweenService")
local v15 = game
local textService = v15:GetService("TextService")

local v16 = game
v16:GetService("RunService")

local localPlayer = players.LocalPlayer
local v17 = game
local coreGui = v17:GetService("CoreGui")

if coreGui:FindFirstChild("NVH_KeySystem") then
  coreGui.NVH_KeySystem:Destroy()
end

local v18 = {
  Background = Color3.fromRGB(20, 20, 22),
  TopBar = Color3.fromRGB(30, 30, 34),
  ElementBg = Color3.fromRGB(36, 36, 40),
  ElementStroke = Color3.fromRGB(58, 58, 64),
  TextPrimary = Color3.fromRGB(245, 245, 247),
  TextSecondary = Color3.fromRGB(152, 152, 157),
  Accent = Color3.fromRGB(10, 132, 255),
  InputBg = Color3.fromRGB(28, 28, 32),
  InputStroke = Color3.fromRGB(68, 68, 74),
  NotificationBg = Color3.fromRGB(34, 34, 38),
  TabActive = Color3.fromRGB(48, 48, 54),
}

local nvhKeySystem = Instance.new("ScreenGui")
nvhKeySystem.Name = "NVH_KeySystem"
nvhKeySystem.ResetOnSpawn = false
nvhKeySystem.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
nvhKeySystem.DisplayOrder = 999

pcall(function() nvhKeySystem.Parent = coreGui end)

if not nvhKeySystem.Parent then
  nvhKeySystem.Parent = localPlayer:WaitForChild("PlayerGui")
end

local mainWindow = Instance.new("Frame")
mainWindow.Name = "MainWindow"
mainWindow.AnchorPoint = Vector2.new(0.5, 0.5)
mainWindow.Size = UDim2.fromOffset(340, 260)
mainWindow.Position = UDim2.fromScale(0.5, 0.5)
mainWindow.BackgroundColor3 = v18.Background
mainWindow.BorderSizePixel = 0
mainWindow.ClipsDescendants = true
mainWindow.Parent = nvhKeySystem

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 20)
uiCorner.Parent = mainWindow

local uiStroke = Instance.new("UIStroke")
uiStroke.Color = v18.ElementStroke
uiStroke.Thickness = 1
uiStroke.Transparency = 0.4
uiStroke.Parent = mainWindow

local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 46)
topBar.BackgroundColor3 = v18.TopBar
topBar.BorderSizePixel = 0
topBar.Parent = mainWindow

local uiCorner2 = Instance.new("UICorner")
uiCorner2.CornerRadius = UDim.new(0, 20)
uiCorner2.Parent = topBar

local frame = Instance.new("Frame")
frame.Size = UDim2.new(1, 0, 0, 14)
frame.Position = UDim2.new(0, 0, 1, -14)
frame.BackgroundColor3 = v18.TopBar
frame.BorderSizePixel = 0
frame.Parent = topBar

local frame2 = Instance.new("Frame")
frame2.Size = UDim2.fromOffset(36, 4)
frame2.Position = UDim2.new(0.5, -18, 0, 6)
frame2.BackgroundColor3 = v18.TextSecondary
frame2.BackgroundTransparency = 0.55
frame2.BorderSizePixel = 0
frame2.Parent = topBar

local uiCorner3 = Instance.new("UICorner")
uiCorner3.CornerRadius = UDim.new(1, 0)
uiCorner3.Parent = frame2

local textLabel = Instance.new("TextLabel")
textLabel.BackgroundTransparency = 1
textLabel.Font = Enum.Font.GothamBold
textLabel.TextSize = 15
textLabel.TextXAlignment = Enum.TextXAlignment.Left
textLabel.TextYAlignment = Enum.TextYAlignment.Center
textLabel.TextColor3 = v18.TextPrimary
textLabel.Text = "NVH Hub | Key System"
textLabel.Size = UDim2.new(1, -96, 1, 0)
textLabel.Position = UDim2.fromOffset(16, 2)
textLabel.Parent = topBar

local contentFrame = Instance.new("Frame")
contentFrame.Name = "ContentFrame"
contentFrame.Size = UDim2.new(1, -32, 1, -56)
contentFrame.Position = UDim2.fromOffset(16, 46)
contentFrame.BackgroundTransparency = 1
contentFrame.Parent = mainWindow

local uiListLayout = Instance.new("UIListLayout")
uiListLayout.Padding = UDim.new(0, 8)
uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout.Parent = contentFrame

local textLabel2 = Instance.new("TextLabel")
textLabel2.LayoutOrder = 1
textLabel2.BackgroundTransparency = 1
textLabel2.Font = Enum.Font.GothamBold
textLabel2.TextSize = 11
textLabel2.TextXAlignment = Enum.TextXAlignment.Left
textLabel2.TextYAlignment = Enum.TextYAlignment.Center
textLabel2.TextColor3 = v18.TextSecondary
textLabel2.Text = "ENTER ACCESS KEY"
textLabel2.Size = UDim2.new(1, 0, 0, 22)
textLabel2.Parent = contentFrame

local frame3 = Instance.new("Frame")
frame3.LayoutOrder = 2
frame3.Size = UDim2.new(1, 0, 0, 46)
frame3.BackgroundColor3 = v18.InputBg
frame3.BorderSizePixel = 0
frame3.Parent = contentFrame

local uiCorner4 = Instance.new("UICorner")
uiCorner4.CornerRadius = UDim.new(0, 12)
uiCorner4.Parent = frame3

local uiStroke2 = Instance.new("UIStroke")
uiStroke2.Color = v18.InputStroke
uiStroke2.Thickness = 1
uiStroke2.Parent = frame3

local textBox = Instance.new("TextBox")
textBox.Size = UDim2.new(1, -20, 1, 0)
textBox.Position = UDim2.fromOffset(10, 0)
textBox.BackgroundTransparency = 1
textBox.Font = Enum.Font.GothamMedium
textBox.PlaceholderText = "KEY_00000000"
textBox.Text = ""
textBox.TextColor3 = v18.TextPrimary
textBox.PlaceholderColor3 = v18.TextSecondary
textBox.TextSize = 13
textBox.ClearTextOnFocus = false
textBox.Parent = frame3

local frame4 = Instance.new("Frame")
frame4.LayoutOrder = 3
frame4.Size = UDim2.new(1, 0, 0, 46)
frame4.BackgroundColor3 = v18.ElementBg
frame4.BorderSizePixel = 0
frame4.Parent = contentFrame

local uiCorner5 = Instance.new("UICorner")
uiCorner5.CornerRadius = UDim.new(0, 12)
uiCorner5.Parent = frame4

local uiStroke3 = Instance.new("UIStroke")
uiStroke3.Color = v18.ElementStroke
uiStroke3.Thickness = 1
uiStroke3.Transparency = 0.45
uiStroke3.Parent = frame4

local textLabel3 = Instance.new("TextLabel")
textLabel3.BackgroundTransparency = 1
textLabel3.Font = Enum.Font.GothamMedium
textLabel3.TextSize = 13
textLabel3.TextXAlignment = Enum.TextXAlignment.Left
textLabel3.TextYAlignment = Enum.TextYAlignment.Center
textLabel3.TextColor3 = v18.TextPrimary
textLabel3.Text = "Activate Script"
textLabel3.Size = UDim2.new(0.54, -12, 1, 0)
textLabel3.Position = UDim2.fromOffset(14, 0)
textLabel3.Parent = frame4

local textButton = Instance.new("TextButton")
textButton.Text = "Login"
textButton.AutoButtonColor = false
textButton.BorderSizePixel = 0
textButton.Font = Enum.Font.GothamBold
textButton.TextSize = 12
textButton.TextYAlignment = Enum.TextYAlignment.Center
textButton.BackgroundColor3 = v18.Accent
textButton.TextColor3 = Color3.fromRGB(255, 255, 255)
textButton.Size = UDim2.fromOffset(88, 30)
textButton.Position = UDim2.new(1, -100, 0.5, -15)
textButton.Parent = frame4

local uiCorner6 = Instance.new("UICorner")
uiCorner6.CornerRadius = UDim.new(0, 9)
uiCorner6.Parent = textButton

local frame5 = Instance.new("Frame")
frame5.LayoutOrder = 4
frame5.Size = UDim2.new(1, 0, 0, 46)
frame5.BackgroundColor3 = v18.ElementBg
frame5.BorderSizePixel = 0
frame5.Parent = contentFrame

local uiCorner7 = Instance.new("UICorner")
uiCorner7.CornerRadius = UDim.new(0, 12)
uiCorner7.Parent = frame5

local uiStroke4 = Instance.new("UIStroke")
uiStroke4.Color = v18.ElementStroke
uiStroke4.Thickness = 1
uiStroke4.Transparency = 0.45
uiStroke4.Parent = frame5

local textLabel4 = Instance.new("TextLabel")
textLabel4.BackgroundTransparency = 1
textLabel4.Font = Enum.Font.GothamMedium
textLabel4.TextSize = 13
textLabel4.TextXAlignment = Enum.TextXAlignment.Left
textLabel4.TextYAlignment = Enum.TextYAlignment.Center
textLabel4.TextColor3 = v18.TextPrimary
textLabel4.Text = "Get Access Key"
textLabel4.Size = UDim2.new(0.54, -12, 1, 0)
textLabel4.Position = UDim2.fromOffset(14, 0)
textLabel4.Parent = frame5

local textButton2 = Instance.new("TextButton")
textButton2.Text = "Copy Link"
textButton2.AutoButtonColor = false
textButton2.BorderSizePixel = 0
textButton2.Font = Enum.Font.GothamBold
textButton2.TextSize = 12
textButton2.TextYAlignment = Enum.TextYAlignment.Center
textButton2.BackgroundColor3 = v18.Accent
textButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
textButton2.Size = UDim2.fromOffset(88, 30)
textButton2.Position = UDim2.new(1, -100, 0.5, -15)
textButton2.Parent = frame5

local uiCorner8 = Instance.new("UICorner")
uiCorner8.CornerRadius = UDim.new(0, 9)
uiCorner8.Parent = textButton2

local notificationsHolder = Instance.new("Frame")
notificationsHolder.Name = "NotificationsHolder"
notificationsHolder.Size = UDim2.new(0, 300, 0, 320)
notificationsHolder.Position = UDim2.new(1, -316, 1, -336)
notificationsHolder.BackgroundTransparency = 1
notificationsHolder.BorderSizePixel = 0
notificationsHolder.Parent = nvhKeySystem

local uiListLayout2 = Instance.new("UIListLayout")
uiListLayout2.VerticalAlignment = Enum.VerticalAlignment.Bottom
uiListLayout2.Padding = UDim.new(0, 8)
uiListLayout2.Parent = notificationsHolder

local function makeTextLabel(text2, text3, p2)
  task.spawn(function()
    local font = Enum.Font
    local gothamBold = font.GothamBold
    local getTextSize = textService:GetTextSize(text2, 14, gothamBold, Vector2.new(232, 200))
    local font2 = Enum.Font
    local gotham = font2.Gotham
    local getTextSize2 = textService:GetTextSize(text3, 12, gotham, Vector2.new(232, 400))
    local clamped = math.clamp(14 + getTextSize.Y + 4 + getTextSize2.Y + 14, 58, 260)

-- https://leakd.fr
    local frame6 = Instance.new("Frame")
    frame6.BackgroundColor3 = v18.NotificationBg
    frame6.BackgroundTransparency = 1
    frame6.BorderSizePixel = 0
    frame6.Size = UDim2.new(1, 0, 0, clamped + 16)
    frame6.ClipsDescendants = true
    frame6.Parent = notificationsHolder

    local uiCorner9 = Instance.new("UICorner")
    uiCorner9.CornerRadius = UDim.new(0, 16)
    uiCorner9.Parent = frame6

    local uiStroke5 = Instance.new("UIStroke")
    uiStroke5.Color = v18.ElementStroke
    uiStroke5.Thickness = 1
    uiStroke5.Transparency = 1
    uiStroke5.Parent = frame6

    local frame7 = Instance.new("Frame")
    frame7.Size = UDim2.fromOffset(32, 32)
    frame7.Position = UDim2.fromOffset(12, 13)

    local color

    if p2 then
      color = Color3.fromRGB(255, 80, 80)
    else
      color = v18.Accent
    end

    frame7.BackgroundColor3 = color
    frame7.BackgroundTransparency = 1
    frame7.BorderSizePixel = 0
    frame7.Parent = frame6

    local uiCorner10 = Instance.new("UICorner")
    uiCorner10.CornerRadius = UDim.new(1, 0)
    uiCorner10.Parent = frame7

    local textLabel5 = Instance.new("TextLabel")
    textLabel5.BackgroundTransparency = 1
    textLabel5.Font = Enum.Font.GothamBold
    textLabel5.TextSize = 15
    textLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel5.TextTransparency = 1

    local text4

    if p2 then
      text4 = "x"
    else
      text4 = "i"
    end

    textLabel5.Text = text4
    textLabel5.Size = UDim2.fromScale(1, 1)
    textLabel5.Parent = frame7

    local textLabel6 = Instance.new("TextLabel")
    textLabel6.BackgroundTransparency = 1
    textLabel6.Font = Enum.Font.GothamBold
    textLabel6.TextSize = 14
    textLabel6.TextWrapped = true
    textLabel6.TextXAlignment = Enum.TextXAlignment.Left
    textLabel6.TextYAlignment = Enum.TextYAlignment.Top
    textLabel6.TextColor3 = v18.TextPrimary
    textLabel6.TextTransparency = 1
    textLabel6.Text = text2
    textLabel6.Size = UDim2.new(1, -66, 0, getTextSize.Y + 2)
    textLabel6.Position = UDim2.fromOffset(54, 12)
    textLabel6.Parent = frame6

    local textLabel7 = Instance.new("TextLabel")
    textLabel7.BackgroundTransparency = 1
    textLabel7.Font = Enum.Font.Gotham
    textLabel7.TextSize = 12
    textLabel7.TextWrapped = true
    textLabel7.TextXAlignment = Enum.TextXAlignment.Left
    textLabel7.TextYAlignment = Enum.TextYAlignment.Top
    textLabel7.TextColor3 = v18.TextSecondary
    textLabel7.TextTransparency = 1
    textLabel7.Text = text3
    textLabel7.Size = UDim2.new(1, -66, 0, getTextSize2.Y + 2)
    textLabel7.Position = UDim2.fromOffset(54, 14 + getTextSize.Y + 4)
    textLabel7.Parent = frame6

    local new = TweenInfo.new
    local easingStyle = Enum.EasingStyle
    local quint = easingStyle.Quint
    local easingDirection = Enum.EasingDirection
    local v25 = new(0.22, quint, easingDirection.Out)

    tweenService:Create(frame6, v25, {
      Size = UDim2.new(1, 0, 0, clamped),
      BackgroundTransparency = 0.06,
    }):Play()
    task.wait(0.05)

    tweenService:Create(frame7, v25, { BackgroundTransparency = 0.12 }):Play()
    tweenService:Create(textLabel5, v25, { TextTransparency = 0 }):Play()

    task.wait(0.04)

    tweenService:Create(textLabel6, v25, { TextTransparency = 0 }):Play()
    tweenService:Create(textLabel7, v25, { TextTransparency = 0 }):Play()
    tweenService:Create(uiStroke5, v25, { Transparency = 0.4 }):Play()

    task.delay(3, function()
      if not frame6.Parent then
        return
      end

      local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

      tweenService:Create(uiStroke5, tweenInfo, { Transparency = 1 }):Play()
      tweenService:Create(textLabel7, tweenInfo, { TextTransparency = 1 }):Play()
      tweenService:Create(textLabel6, tweenInfo, { TextTransparency = 1 }):Play()
      tweenService:Create(frame7, tweenInfo, { BackgroundTransparency = 1 }):Play()
      tweenService:Create(textLabel5, tweenInfo, { TextTransparency = 1 }):Play()

      local create = tweenService:Create(frame6, tweenInfo, {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
      })
      create:Play()
      create.Completed:Connect(function() frame6:Destroy() end)
    end)
  end)
end

local flag = false
local zero = Vector2.zero
local udim = UDim2.new(0, 0, 0, 0)

topBar.InputBegan:Connect(function(input)
  if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
    flag = true
    zero = Vector2.new(input.Position.X, input.Position.Y)
    udim = mainWindow.Position
  end
end)

userInputService.InputChanged:Connect(function(input2)
  if flag
    and (input2.UserInputType == Enum.UserInputType.MouseMovement
      or input2.UserInputType == Enum.UserInputType.Touch) then
    local v26 = Vector2.new(input2.Position.X, input2.Position.Y) - zero
    mainWindow.Position = UDim2.new(
      udim.X.Scale, udim.X.Offset + v26.X, udim.Y.Scale, udim.Y.Offset + v26.Y
    )
  end
end)
userInputService.InputEnded:Connect(function(input3)
  if input3.UserInputType == Enum.UserInputType.MouseButton1
    or input3.UserInputType == Enum.UserInputType.Touch then
    flag = false
  end
end)

textButton.MouseEnter:Connect(function()
  local tweenInfo2 = TweenInfo.new(0.15)
  tweenService:Create(textButton, tweenInfo2, {
    BackgroundColor3 = Color3.fromRGB(30, 152, 255),
  }):Play()
end)
textButton.MouseLeave:Connect(function()
  tweenService:Create(textButton, TweenInfo.new(0.15), { BackgroundColor3 = v18.Accent }):Play()
end)

textButton2.MouseEnter:Connect(function()
  local tweenInfo3 = TweenInfo.new(0.15)
  tweenService:Create(textButton2, tweenInfo3, {
    BackgroundColor3 = Color3.fromRGB(30, 152, 255),
  }):Play()
end)
textButton2.MouseLeave:Connect(function()
  local tweenInfo4 = TweenInfo.new(0.15)
  tweenService:Create(textButton2, tweenInfo4, { BackgroundColor3 = v18.Accent }):Play()
end)

local function f3(text5)
  if not string.find(text5, "^KEY_") then
    return false, "Invalid key"
  end

  local match = string.match(text5, "^KEY_(%d+)$")

  if not match or #match ~= 8 then
    return false, "Invalid key"
  end

  local v36 = {}

  for k = 1, 8 do
    v36[k] = tonumber(string.sub(match, k, k))
  end

  if v36[2] + v36[3] ~= 10 then
    return false, "Invalid key"
  elseif v36[5] % 2 ~= 0 then
    return false, "Invalid key"
  elseif v36[4] % 2 == 0 then
    return false, "Invalid key"
  elseif v36[6] + v36[7] ~= 7 then
    return false, "Invalid key"
  end

  if v36[8] > 5 then
    return false, "Invalid key"
  end

  return true, "OK"
end

textButton.MouseButton1Click:Connect(function()
  local text6 = textBox.Text

  if text6 == "" then
    makeTextLabel("Error", "Please enter a key", true)
    return
  end

  local v37, v38 = f3(text6)

  if v37 then
    makeTextLabel("Success", "Key is valid! Loading NVH Hub...", false)
    textButton.Text = "Loading..."
    task.wait(0.8)
    nvhKeySystem:Destroy()
    task.spawn(function()
      local ok, result = pcall(function()
        local v39 = game
        loadstring(v39:HttpGet("https://pastefy.app/M7gSwmVg/raw"))()
      end)

      if not ok then
        warn("[NVH] Load failed: " .. tostring(result))
      end
    end)
  else
    makeTextLabel("Error", v38, true)
    textBox.Text = ""
    uiStroke2.Color = Color3.fromRGB(255, 80, 80)
    task.delay(1, function()
      if uiStroke2 then
        uiStroke2.Color = v18.InputStroke
      end
    end)
  end
end)
textButton2.MouseButton1Click:Connect(function()
  local function f4()
    setclipboard("https://shrinki.cc/nXs8Oe")
  end

  makeTextLabel("Link Copied", "Key link copied to clipboard: https://shrinki.cc/nXs8Oe", false)
end)
textBox.FocusLost:Connect(function(p3)
  if p3 then
    textButton:Fire("MouseButton1Click")
  end
end)
