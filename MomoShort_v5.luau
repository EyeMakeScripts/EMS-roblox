local function activateMomo()
 local endpoint="https://momo-keys-431a68.omo-loud.workers.dev/verify"
 local http=game:GetService("HttpService")
 local user=game.Players.LocalPlayer
 local send=request or http_request or (syn and syn.request)
 local ui=Instance.new("ScreenGui")
 ui.Name="MomoActivation"
 ui.ResetOnSpawn=false
 ui.DisplayOrder=1000
 ui.Parent=user:WaitForChild("PlayerGui")
 local function make(parent,kind,x,y,w,h,text)
  local v=Instance.new(kind)
  v.Position=UDim2.fromOffset(x,y)
  v.Size=UDim2.fromOffset(w,h)
  v.BackgroundColor3=Color3.fromRGB(29,29,35)
  v.BorderSizePixel=0
  if text then
   v.Font=Enum.Font.GothamMedium
   v.TextSize=14
   v.TextColor3=Color3.new(1,1,1)
   v.Text=text
   v.TextWrapped=true
   if kind=="TextLabel" then v.BackgroundTransparency=1 end
  end
  Instance.new("UICorner",v).CornerRadius=UDim.new(0,8)
  v.Parent=parent
  return v
 end
 local card=make(ui,"Frame",0,0,350,222)
 card.Position=UDim2.new(.5,-175,.5,-111)
 card.BackgroundColor3=Color3.fromRGB(9,9,12)
 make(card,"TextLabel",20,12,310,32,"MOMO HUB").Font=Enum.Font.GothamBold
 local box=make(card,"TextBox",20,56,310,42,"")
 box.PlaceholderText="Enter your license key"
 box.ClearTextOnFocus=false
 local status=make(card,"TextLabel",20,101,310,52,"Your access starts on first activation.")
 status.TextSize=12
 local go=make(card,"TextButton",20,160,310,42,"Activate")
 go.BackgroundColor3=Color3.fromRGB(232,232,239)
 go.TextColor3=Color3.new()
 local close=make(card,"TextButton",310,12,26,26,"X")
 local done=Instance.new("BindableEvent")
 local busy,closed=false,false
 local key,deadline
 local function verify()
  if not send then return false,"HTTP requests unavailable in this client." end
  local start=time()
  local ok,data=pcall(function()
   local r=send({Url=endpoint,Method="POST",Headers={["Content-Type"]="application/json"},Body=http:JSONEncode({key=key,user=tostring(user.UserId)})})
   return http:JSONDecode(r.Body)
  end)
  if not ok or type(data)~="table" then return false,"License server unavailable. Try again." end
  if type(data.remaining)~="number" or data.remaining<=0 then return false,data.error or "Verification failed." end
  deadline=start+data.remaining
  return true
 end
 local function submit()
  if closed or busy then return end
  key=box.Text:match("^%s*(.-)%s*$")
  if key~="MOMO" and (#key~=51 or not key:match("^MO%-%x+$")) then status.Text="Enter a valid key." return end
  busy=true
  status.Text="Checking key..."
  local ok,msg=verify()
  if closed then return end
  busy=false
  if ok then closed=true done:Fire(true) else status.Text=msg end
 end
 go.Activated:Connect(submit)
 box.FocusLost:Connect(function(enter) if enter then submit() end end)
 close.Activated:Connect(function() if not closed then closed=true done:Fire(false) end end)
 local allowed=done.Event:Wait()
 ui:Destroy()
 done:Destroy()
 if not allowed then return end
 return function(screen,label)
  local function update()
   local days=math.ceil(math.max(0,deadline-time())/86400)
   label.Text="MOMO HUB |  "..days..(days==1 and " day left" or " days left")
  end
  update()
  task.spawn(function()
   while screen.Parent do
    task.wait(math.clamp(deadline-time(),0.1,30))
    if not screen.Parent then return end
    if time()>=deadline then screen:Destroy() return end
    update()
   end
  end)
  task.spawn(function()
   while screen.Parent do
    task.wait(300)
    if not screen.Parent then return end
    if not verify() then screen:Destroy() return end
   end
  end)
 end
end
local monitorMomo=activateMomo()
if not monitorMomo then return end

local function MomoLibrary()
local f3,getChildren
local httpService = game:GetService("HttpService")
local marketplaceService = game:GetService("MarketplaceService")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local tweenService = game:GetService("TweenService")
local lighting = game:GetService("Lighting")
local contextActionService = game:GetService("ContextActionService")
local coreGui = game:GetService("CoreGui")
local players = game:GetService("Players")
local assets={
 ["lucide-crosshair"]="rbxassetid://10709818534",
 ["lucide-user"]="rbxassetid://10747373176",
 ["lucide-shirt"]="rbxassetid://10734952036",
 ["lucide-settings"]="rbxassetid://10734950309",
 ["lucide-menu"]="rbxassetid://10734887784",
 ["lucide-circle"]="rbxassetid://10709798174"
}
local function flowerBanner()
 local path="MO-a6d9ba1c.png"
 if not isfile(path) or #readfile(path)~=529359 then
  local ok, png = pcall(function() return game:HttpGet("https://momo-banner-431a68.omo-loud.workers.dev/MO-a6d9ba1c.png") end)
  if not ok or #png ~= 529359 or png:sub(2,4) ~= "PNG" then return "" end
  writefile(path,png)
 end
 return getcustomasset(path)
end
local function f2(key2)
  return assets[key2] or ""
end

Color3.fromRGB(255, 60, 60)
Color3.fromRGB(0, 170, 255)
Color3.fromRGB(255, 255, 255)
Color3.fromRGB(255, 255, 255)
Color3.fromRGB(255, 255, 255)

local function getText(color)
  return string.format(
    "%02X%02X%02X", math.floor(color.R * 255 + 0.5), math.floor(color.G * 255 + 0.5),
    math.floor(color.B * 255 + 0.5)
  )
end

local function getColor(text)
  local gsub = text:gsub("#", "")

  if #gsub ~= 6 then
    return nil
  end

  local v15 = tonumber(gsub:sub(1, 2), 16)
  local v16 = tonumber(gsub:sub(3, 4), 16)
  local v17 = tonumber(gsub:sub(5, 6), 16)

  if not v15 or not v16 or not v17 then
    return nil
  end

  return Color3.fromRGB(v15, v16, v17)
end

local textLabel = {
  Background = Color3.fromRGB(15, 15, 30),
  BackgroundAlt = Color3.fromRGB(25, 20, 45),
  Header = Color3.fromRGB(30, 25, 55),
  Element = Color3.fromRGB(35, 30, 60),
  ElementHover = Color3.fromRGB(55, 45, 90),
  Selected = Color3.fromRGB(106, 38, 77),
  Accent = Color3.fromRGB(255, 105, 180),
  AccentSoft = Color3.fromRGB(200, 130, 255),
  Text = Color3.fromRGB(245, 235, 255),
  SubText = Color3.fromRGB(180, 160, 200),
  Track = Color3.fromRGB(25, 20, 50),
  Stroke = Color3.fromRGB(60, 45, 95),
  StrokeLight = Color3.fromRGB(90, 70, 140),
  Section = Color3.fromRGB(30, 25, 55),
  Sidebar = Color3.fromRGB(20, 18, 38),
}
local colorSequence = ColorSequence.new(Color3.fromRGB(15, 45, 110), Color3.fromRGB(80, 15, 80))
local color2 = Color3.fromRGB(15, 15, 30)
local color3 = Color3.fromRGB(25, 20, 45)
local color4 = Color3.fromRGB(30, 25, 55)
local color5 = Color3.fromRGB(35, 30, 60)
local color6 = Color3.fromRGB(55, 45, 90)
local color7 = Color3.fromRGB(80, 30, 110)
local color8 = Color3.fromRGB(160, 80, 255)
local color9 = Color3.fromRGB(200, 130, 255)
local color10 = Color3.fromRGB(245, 235, 255)
local color11 = Color3.fromRGB(180, 160, 200)
local color12 = Color3.fromRGB(25, 20, 50)
local color13 = Color3.fromRGB(60, 45, 95)
local color14 = Color3.fromRGB(90, 70, 140)
local color15 = Color3.fromRGB(30, 25, 55)
local color16 = Color3.fromRGB(20, 18, 38)
local colorSequence2 = ColorSequence.new(
  Color3.fromRGB(20, 160, 140), Color3.fromRGB(40, 20, 80)
)
local color17 = Color3.fromRGB(15, 20, 30)
local color18 = Color3.fromRGB(25, 25, 45)
local color19 = Color3.fromRGB(30, 30, 55)
local color20 = Color3.fromRGB(35, 35, 60)
local color21 = Color3.fromRGB(55, 55, 90)
local color22 = Color3.fromRGB(40, 100, 120)
local color23 = Color3.fromRGB(50, 220, 180)
local color24 = Color3.fromRGB(120, 255, 220)
local color25 = Color3.fromRGB(230, 250, 245)
local color26 = Color3.fromRGB(160, 180, 190)
local color27 = Color3.fromRGB(25, 30, 50)
local color28 = Color3.fromRGB(50, 70, 95)
local color29 = Color3.fromRGB(75, 110, 140)
local color30 = Color3.fromRGB(30, 30, 55)
local color31 = Color3.fromRGB(20, 22, 38)
local color32 = Color3.fromRGB(14, 14, 14)
local color33 = Color3.fromRGB(18, 18, 18)
local color34 = Color3.fromRGB(24, 22, 22)
local color35 = Color3.fromRGB(28, 26, 26)
local color36 = Color3.fromRGB(40, 36, 36)
local color37 = Color3.fromRGB(90, 20, 20)
local color38 = Color3.fromRGB(255, 60, 60)
local color39 = Color3.fromRGB(255, 120, 120)
local color40 = Color3.fromRGB(245, 240, 240)
local color41 = Color3.fromRGB(170, 150, 150)
local color42 = Color3.fromRGB(28, 20, 20)
local color43 = Color3.fromRGB(50, 40, 40)
local color44 = Color3.fromRGB(90, 60, 60)
local color45 = Color3.fromRGB(24, 22, 22)
local color46 = Color3.fromRGB(16, 16, 16)
local colorSequence3 = ColorSequence.new(
  Color3.fromRGB(235, 90, 60), Color3.fromRGB(100, 20, 90)
)
local color47 = Color3.fromRGB(30, 15, 30)
local color48 = Color3.fromRGB(45, 20, 45)
local color49 = Color3.fromRGB(55, 25, 55)
local color50 = Color3.fromRGB(60, 30, 60)
local color51 = Color3.fromRGB(90, 45, 95)
local color52 = Color3.fromRGB(140, 40, 100)
local color53 = Color3.fromRGB(255, 120, 60)
local color54 = Color3.fromRGB(255, 170, 120)
local color55 = Color3.fromRGB(255, 235, 240)
local color56 = Color3.fromRGB(200, 160, 175)
local color57 = Color3.fromRGB(40, 20, 40)
local color58 = Color3.fromRGB(85, 35, 85)
local color59 = Color3.fromRGB(120, 55, 120)
local color60 = Color3.fromRGB(55, 25, 55)
local color61 = Color3.fromRGB(35, 18, 35)
local f3

local function f4(container, p2, p3, p4)
  local instance = f3("UIStroke", {
    Color = p2 or textLabel.Stroke,
    Thickness = p3 or 1,
    Transparency = p4 or 0,
    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    Parent = container,
  })
  local stroke = p2 or textLabel.Stroke

  for key3, value in pairs(textLabel) do
    if stroke == value then
      instance:SetAttribute("Theme_Color", key3)
      break
    end
  end

  return instance
end

local function makeSound(soundId, volume)
  local function makeSound2()
    local sound = Instance.new("Sound")
    sound.SoundId = soundId
    sound.Volume = volume or 0.25
    sound.Parent = coreGui
    sound:Play()

    task.delay(0.5, function() sound:Destroy() end)
  end
end

local v18 = {
  Cosmos = {
    Gradient = { Color = colorSequence, Rotation = 90 },
    Background = color2,
    BackgroundAlt = color3,
    Header = color4,
    Element = color5,
    ElementHover = color6,
    Selected = color7,
    Accent = color8,
    AccentSoft = color9,
    Text = color10,
    SubText = color11,
    Track = color12,
    Stroke = color13,
    StrokeLight = color14,
    Section = color15,
    Sidebar = color16,
    Transparencies = {
      BackgroundAlt = 0.55,
      Header = 0.65,
      Sidebar = 0.5,
      Element = 0.45,
      Section = 0.65,
    },
  },
  Aurora = {
    Gradient = { Color = colorSequence2, Rotation = 90 },
    Background = color17,
    BackgroundAlt = color18,
    Header = color19,
    Element = color20,
    ElementHover = color21,
    Selected = color22,
    Accent = color23,
    AccentSoft = color24,
    Text = color25,
    SubText = color26,
    Track = color27,
    Stroke = color28,
    StrokeLight = color29,
    Section = color30,
    Sidebar = color31,
    Transparencies = {
      BackgroundAlt = 0.55,
      Header = 0.65,
      Sidebar = 0.5,
      Element = 0.45,
      Section = 0.65,
    },
  },
  Obsidian = {
    Background = color32,
    BackgroundAlt = color33,
    Header = color34,
    Element = color35,
    ElementHover = color36,
    Selected = color37,
    Accent = color38,
    AccentSoft = color39,
    Text = color40,
    SubText = color41,
    Track = color42,
    Stroke = color43,
    StrokeLight = color44,
    Section = color45,
    Sidebar = color46,
  },
  Sunset = {
    Gradient = { Color = colorSequence3, Rotation = 90 },
    Background = color47,
    BackgroundAlt = color48,
    Header = color49,
    Element = color50,
    ElementHover = color51,
    Selected = color52,
    Accent = color53,
    AccentSoft = color54,
    Text = color55,
    SubText = color56,
    Track = color57,
    Stroke = color58,
    StrokeLight = color59,
    Section = color60,
    Sidebar = color61,
    Transparencies = {
      BackgroundAlt = 0.55,
      Header = 0.65,
      Sidebar = 0.5,
      Element = 0.45,
      Section = 0.65,
    },
  },
}
local v19 = {}
local menu
local getChildren

local function addGradient(map)
  for key4, value2 in pairs(map) do
    textLabel[key4] = value2
  end

  if menu and menu.ScreenGui then
    getChildren(menu.ScreenGui, map)

    if menu.Container then
      local menuGradient = menu.Container:FindFirstChild("MenuGradient")

      if map.Gradient then
        if not menuGradient then
          menuGradient = Instance.new("UIGradient")
          menuGradient.Name = "MenuGradient"
          menuGradient.Parent = menu.Container
        end

        menuGradient.Color = map.Gradient.Color
        menuGradient.Rotation = map.Gradient.Rotation or 90
      elseif menuGradient then
        menuGradient:Destroy()
      end
    end
  end

  local momoNotifications = coreGui:FindFirstChild("MomoNotifications")

  if momoNotifications then
    getChildren(momoNotifications, map)
  end
end

local list = {}

local function getConnect(p5, p6)
  local connect = p5:Connect(p6)
  table.insert(list, connect)
  return connect
end

function getChildren(instance2, p7)
  local defaultTransparency

  for _, value3 in ipairs(instance2:GetChildren()) do
    local themeBackgroundColor3 = value3:GetAttribute("Theme_BackgroundColor3")

    if themeBackgroundColor3 and p7[themeBackgroundColor3] then
      value3.BackgroundColor3 = p7[themeBackgroundColor3]

      if p7.Transparencies and p7.Transparencies[themeBackgroundColor3] then
        defaultTransparency = p7.Transparencies[themeBackgroundColor3]
      else
        defaultTransparency = value3:GetAttribute("DefaultTransparency") or 0
      end

      value3.BackgroundTransparency = defaultTransparency
    end

    local themeTextColor3 = value3:GetAttribute("Theme_TextColor3")

    if themeTextColor3 and p7[themeTextColor3] then
      if value3:IsA("TextLabel") or value3:IsA("TextBox") or value3:IsA("TextButton") then
        value3.TextColor3 = p7[themeTextColor3]
      end
    end

    local themeImageColor3 = value3:GetAttribute("Theme_ImageColor3")

    if themeImageColor3 and p7[themeImageColor3] then
      if value3:IsA("ImageLabel") or value3:IsA("ImageButton") then
        value3.ImageColor3 = p7[themeImageColor3]
      end
    end

    local themeColor = value3:GetAttribute("Theme_Color")

    if themeColor and p7[themeColor] then
      if value3:IsA("UIStroke") then
        value3.Color = p7[themeColor]
      end
    end

    getChildren(value3, p7)
  end
end

local function f5()
end

local function f6()
end

local function f7(parent, p8)
  return f3("UICorner", { CornerRadius = UDim.new(0, p8 or 6), Parent = parent })
end

function f3(className, map2)
  local instance3 = Instance.new(className)
  local flag = false

  for key5, value4 in pairs(map2) do
    instance3[key5] = value4

    if key5 == "BackgroundColor3" or key5 == "TextColor3" or key5 == "ImageColor3" then
      for key6, value5 in pairs(textLabel) do
        if value4 == value5 then
          instance3:SetAttribute("Theme_" .. key5, key6)
          break
        end
      end
    elseif key5 == "BackgroundTransparency" then
      instance3:SetAttribute("DefaultTransparency", value4)
      flag = true
    end
  end

  if not flag then
    instance3:SetAttribute("DefaultTransparency", 0)
  end

  return instance3
end

local function f8(parent2, p9)
  return f3("UIPadding", {
    PaddingTop = UDim.new(0, p9),
    PaddingBottom = UDim.new(0, p9),
    PaddingLeft = UDim.new(0, p9),
    PaddingRight = UDim.new(0, p9),
    Parent = parent2,
  })
end

local function connect2(text2, parent3, p10)
  local button = f3("TextButton", {
    Size = UDim2.new(0.5, -4, 1, 0),
    BackgroundColor3 = p10 and textLabel.Accent or textLabel.Element,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = text2,
    TextColor3 = p10 and Color3.fromRGB(255, 255, 255) or textLabel.Text,
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    Parent = parent3,
  })
  f7(button, 9)

  if not p10 then
    f4(button, textLabel.Stroke, 1)
  end

  button.MouseEnter:Connect(function()
    tweenService:Create(button, TweenInfo.new(0.15), {
      BackgroundColor3 = p10 and textLabel.AccentSoft or textLabel.ElementHover,
    }):Play()
  end)
  button.MouseLeave:Connect(function()
    tweenService:Create(button, TweenInfo.new(0.15), {
      BackgroundColor3 = p10 and textLabel.Accent or textLabel.Element,
    }):Play()
  end)

  return button
end

local parent4 = f3("ScreenGui", {
  Name = "MomoNotifications",
  ResetOnSpawn = false,
  DisplayOrder = 10001,
  Parent = coreGui,
})
local parent5 = f3("Frame", {
  Size = UDim2.new(0, 260, 1, -20),
  Position = UDim2.new(1, -270, 0, 10),
  BackgroundTransparency = 1,
  ZIndex = 99999,
  Parent = parent4,
})
f3("UIListLayout", {
  Padding = UDim.new(0, 6),
  VerticalAlignment = Enum.VerticalAlignment.Bottom,
  HorizontalAlignment = Enum.HorizontalAlignment.Right,
  SortOrder = Enum.SortOrder.LayoutOrder,
  Parent = parent5,
})

local function create(text3, p11)
  local object = f3("Frame", {
    Size = UDim2.new(1, 0, 0, 52),
    BackgroundColor3 = textLabel.Background,
    BackgroundTransparency = 0.05,
    BorderSizePixel = 0,
    Parent = parent5,
  })
  f7(object, 6)
  f4(object, textLabel.StrokeLight, 1)
  f7(f3("Frame", {
    Size = UDim2.new(0, 4, 1, 0),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = textLabel.Accent,
    BorderSizePixel = 0,
    Parent = object,
  }), 6)

  f3("TextLabel", {
    Size = UDim2.new(1, -24, 0, 18),
    Position = UDim2.new(0, 12, 0, 6),
    BackgroundTransparency = 1,
    Text = "MOMO HUB",
    TextColor3 = textLabel.Accent,
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 2,
    Parent = object,
  })
  f3("TextLabel", {
    Size = UDim2.new(1, -24, 1, -22),
    Position = UDim2.new(0, 12, 0, 22),
    BackgroundTransparency = 1,
    Text = text3,
    TextColor3 = textLabel.Text,
    Font = Enum.Font.GothamMedium,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextWrapped = true,
    ZIndex = 2,
    Parent = object,
  })

  object.Position = UDim2.new(1, 50, 0, 0)
  tweenService:Create(
    object, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    { Position = UDim2.new(0, 0, 0, 0) }
  ):Play()
  task.delay(p11 or 2.5, function()
    if object and object.Parent then
      local create2 = tweenService:Create(object, TweenInfo.new(
        0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In
      ), {
        Position = UDim2.new(1, 50, 0, 0),
        BackgroundTransparency = 1,
      })
      create2:Play()
      create2.Completed:Connect(function() object:Destroy() end)
    end
  end)
end

for k,v in pairs({Background="050506",BackgroundAlt="080809",Header="0b0b0d",Element="0e0e11",ElementHover="19191f",Selected="25252e",Accent="dedee9",AccentSoft="eaeaf0",Text="f2f2f6",SubText="90909c",Track="09090a",Stroke="19191c",StrokeLight="2a2a32",Section="141419",Sidebar="070708"}) do textLabel[k]=Color3.fromHex(v) end
local index2 = {}
index2.__index = index2

local v20 = {
  Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.Left, Enum.KeyCode.Right,
  Enum.KeyCode.Return, Enum.KeyCode.Backspace,
}

function index2.new(p12, p13)
  local menu2 = setmetatable({}, index2)
  menu = menu2
  local momoHubGui = coreGui:FindFirstChild("MomoV3")

  if momoHubGui then
    momoHubGui:Destroy()
  end

  menu2.MenuKey = Enum.KeyCode.RightShift

local menuKey=Enum.KeyCode.RightShift

  if menuKey then
    menu2.MenuKey = menuKey
  end

  menu2.ScreenGui = f3("ScreenGui", {
    Name = "MomoV3",
    ResetOnSpawn = false,
    DisplayOrder = 999,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    Parent = coreGui,
  })
  menu2.Blocker = f3("TextButton", {
    Name = "Blocker",
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    BackgroundTransparency = 1,
    Text = "",
    AutoButtonColor = false,
    Active = false,
    Modal = false,
    ZIndex = 0,
    Visible = false,
    Parent = menu2.ScreenGui,
  })
  menu2.Container = f3("Frame", {
    Name = "KHMenu",
    Size = UDim2.new(0, 600, 0, 540),
    Position = UDim2.new(0, 54, 0, 48),
    BackgroundColor3 = textLabel.Background,
    BorderSizePixel = 0,
    Active = true,
    ZIndex = 5,
    Parent = menu2.ScreenGui,
  })

  f7(menu2.Container, 14)
  f4(menu2.Container, textLabel.StrokeLight, 1)
  local v24 = f3("Frame", {
    Name = "Brand",
    Size = UDim2.new(1, 0, 0, 20),
    Position = UDim2.new(0, 0, 0, -26),
    BackgroundColor3 = textLabel.Sidebar,
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    ZIndex = 6,
    Parent = menu2.Container,
  })
  f7(v24, 8)
  f4(v24, textLabel.StrokeLight, 1)
  f3("TextLabel", {
    Size = UDim2.new(1, -16, 1, 0),
    Position = UDim2.new(0, 8, 0, 0),
    BackgroundTransparency = 1,
    Text = p13 or "",
    TextColor3 = textLabel.Text,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Center,
    ZIndex = 7,
    Parent = v24,
  })
  menu2.Scale = f3("UIScale", { Scale = 1, Parent = menu2.Container })
  local v25 = f3("ImageButton", {
    Name = "Banner",
    Size = UDim2.new(0, 580, 0, 130),
    Position = UDim2.new(0, 10, 0, 10),
    BackgroundColor3 = Color3.new(0,0,0),
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Image = flowerBanner(),
    ScaleType = Enum.ScaleType.Fit,
    ZIndex = 6,
    Parent = menu2.Container,
  })
  f7(v25, 10)
  f4(v25, textLabel.StrokeLight, 1)
  menu2.Banner = v25
  local v26 = f3("Frame", {
    Name = "TitleBar",
    Size = UDim2.new(1, -16, 0, 36),
    Position = UDim2.new(0, 8, 0, 146),
    BackgroundColor3 = textLabel.Header,
    BorderSizePixel = 0,
    ZIndex = 6,
    Parent = menu2.Container,
  })
  f7(v26, 6)
  f4(v26, textLabel.StrokeLight, 1)
  menu2.TitleLabel = f3("TextLabel", {
    Size = UDim2.new(1, -16, 1, 0),
    Position = UDim2.new(0, 8, 0, 0),
    BackgroundTransparency = 1,
    Text = "MAIN MENU",
    TextColor3 = textLabel.Text,
    Font = Enum.Font.GothamBold,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Center,
    ZIndex = 7,
    Parent = v26,
  })
  local v27 = f3("Frame", {
    Name = "ListArea",
    Size = UDim2.new(1, -16, 0, 244),
    Position = UDim2.new(0, 8, 0, 188),
    BackgroundColor3 = textLabel.BackgroundAlt,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    ZIndex = 6,
    Parent = menu2.Container,
  })
  f7(v27, 6)
  f4(v27, textLabel.StrokeLight, 1)

  menu2.ListArea = v27
  menu2.RootList = f3("ScrollingFrame", {
    Name = "RootList",
    Size = UDim2.new(1, -10, 1, 0),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 0,
    ScrollingEnabled = true,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    ZIndex = 7,
    Parent = v27,
  })
  menu2.RootInner = f3("Frame", {
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    ZIndex = 7,
    Parent = menu2.RootList,
  })

  f3("UIListLayout", {
    Padding = UDim.new(0, 0),
    SortOrder = Enum.SortOrder.LayoutOrder,
    Parent = menu2.RootInner,
  })

  menu2.PageHost = f3("Frame", {
    Name = "PageHost",
    Size = UDim2.new(1, -10, 1, 0),
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 7,
    Parent = v27,
  })
  menu2.ScrollTrack = f3("Frame", {
    Size = UDim2.new(0, 3, 1, -8),
    Position = UDim2.new(1, -5, 0, 4),
    BackgroundColor3 = textLabel.Track,
    BorderSizePixel = 0,
    ZIndex = 8,
    Parent = v27,
  })

  f7(menu2.ScrollTrack, 2)
  menu2.ScrollThumb = f3("Frame", {
    Size = UDim2.new(1, 0, 0, 40),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = textLabel.Accent,
    BorderSizePixel = 0,
    ZIndex = 9,
    Parent = menu2.ScrollTrack,
  })
  f7(menu2.ScrollThumb, 2)
  local v28 = f3("Frame", {
    Name = "Hint",
    Size = UDim2.new(1, 0, 0, 20),
    Position = UDim2.new(0, 0, 1, 6),
    BackgroundColor3 = textLabel.Sidebar,
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    ZIndex = 6,
    Parent = menu2.Container,
  })
  f7(v28, 6)
  f4(v28, textLabel.StrokeLight, 1)
  f3("TextLabel", {
    Size = UDim2.new(1, -16, 1, 0),
    Position = UDim2.new(0, 8, 0, 0),
    BackgroundTransparency = 1,
    Text = "Arrows = Navigate    Enter = Select    Backspace = Back",
    TextColor3 = textLabel.SubText,
    Font = Enum.Font.GothamMedium,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Center,
    ZIndex = 7,
    Parent = v28,
  })
  local parent8 = f3("Frame", {
    Name = "Footer",
    Size = UDim2.new(1, -16, 0, 30),
    Position = UDim2.new(0, 8, 1, -34),
    BackgroundColor3 = textLabel.Header,
    BorderSizePixel = 0,
    ZIndex = 6,
    Parent = menu2.Container,
  })
  f7(parent8, 6)
  f4(parent8, textLabel.StrokeLight, 1)
  f3("ImageLabel", {
    Size = UDim2.new(0, 16, 0, 16),
    Position = UDim2.new(0, 8, 0.5, -8),
    BackgroundTransparency = 1,
    Image = f2("lucide-menu"),
    ImageColor3 = textLabel.Accent,
    ZIndex = 7,
    Parent = parent8,
  })

  menu2.FooterLabel = f3("TextLabel", {
    Size = UDim2.new(1, -90, 1, 0),
    Position = UDim2.new(0, 30, 0, 0),
    BackgroundTransparency = 1,
    Text = p12 or "MOMO HUB",
    TextColor3 = textLabel.Text,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 7,
    Parent = parent8,
  })
  menu2.CounterLabel = f3("TextLabel", {
    Size = UDim2.new(0, 60, 1, 0),
    Position = UDim2.new(1, -68, 0, 0),
    BackgroundTransparency = 1,
    Text = "(0/0)",
    TextColor3 = textLabel.SubText,
    Font = Enum.Font.GothamMedium,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Right,
    ZIndex = 7,
    Parent = parent8,
  })
  menu2.SubtitleLabel = f3("TextLabel", {
    Size = UDim2.new(0, 1, 0, 1),
    BackgroundTransparency = 1,
    TextTransparency = 1,
    Text = p13 or "",
    Visible = false,
    Parent = menu2.Container,
  })
  menu2.Tabs = {}
  menu2.SelectedIndex = 1
  menu2.CurrentTab = nil
  menu2.Open = true
  menu2.ScrollOffset = 0
  menu2.ColorPopupOpen = false
  menu2.Setters = {}





  local moved=false
 local flag3 = false
  local position, position2








  v25.InputBegan:Connect(function(input2)
    if input2.UserInputType == Enum.UserInputType.MouseButton1
      or input2.UserInputType == Enum.UserInputType.Touch then
      moved=false flag3 = true
      position = input2.Position
      position2 = menu2.Container.Position
    end
  end)

  getConnect(userInputService.InputChanged,function(input3)
    if flag3
      and (input3.UserInputType == Enum.UserInputType.MouseMovement
        or input3.UserInputType == Enum.UserInputType.Touch) then
      local v29 = input3.Position - position
 if v29.Magnitude>5 then moved=true end
      menu2.Container.Position = UDim2.new(
        position2.X.Scale, position2.X.Offset + v29.X, position2.Y.Scale,
        position2.Y.Offset + v29.Y
      )
    end
  end)
  getConnect(userInputService.InputEnded,function(input4)
    if input4.UserInputType == Enum.UserInputType.MouseButton1
      or input4.UserInputType == Enum.UserInputType.Touch then
      flag3 = false
    end
  end)

  menu2._blockBound = false

  function menu2:BindBlock() end
  function menu2:UnbindBlock() end
  getConnect(userInputService.InputBegan,function(input5, p15)
    if not p15 and input5.KeyCode == menu2.MenuKey then
      menu2:Toggle()
    end

    local keyCode3 = input5.KeyCode
    local getFocusedTextBox = userInputService:GetFocusedTextBox()

    if getFocusedTextBox then
      if keyCode3 == Enum.KeyCode.Return then
        getFocusedTextBox:ReleaseFocus(true)
      end

      return
    elseif not menu2.Open then
      return
    elseif menu2.ColorPopupOpen then
      return
    end

    if menu2.ModalOpen then
      return
    end

    local v30

    if keyCode3 == Enum.KeyCode.Down or keyCode3 == Enum.KeyCode.Up then
      menu2:Navigate(keyCode3 == Enum.KeyCode.Down and 1 or -1)
    elseif keyCode3 == Enum.KeyCode.Return then
      menu2:Activate()
    elseif keyCode3 == Enum.KeyCode.Right or keyCode3 == Enum.KeyCode.Left then
      v30 = keyCode3 == Enum.KeyCode.Right and 1 or -1
      local currentTab = menu2.CurrentTab
        and menu2.CurrentTab.Items[menu2.CurrentTab.SelectedIndex]

      if currentTab and currentTab.isSlider then
        task.spawn(function()
          local v31 = tick()
          menu2:HorizontalInput(v30, 1)
          task.wait(0.18)
          local v32 = tick()

          while userInputService:IsKeyDown(keyCode3) and menu2.Open and not menu2.ColorPopupOpen do
            local v33 = tick() - v31
            local lowest = math.min(8, 1 + v33 * 3)
            local flag4 = false

            if tick() - v32 > 0.14 then
              flag4 = true
              v32 = tick()
            end

            menu2:HorizontalInput(v30, lowest, not flag4)
            task.wait(math.max(0.015, 0.08 - v33 * 0.05))
          end
        end)
      else
        menu2:HorizontalInput(v30, 1)
      end
    elseif keyCode3 == Enum.KeyCode.Backspace then
      menu2:BackToRoot()
    end
  end)

  menu2:BindBlock()

  function menu2.SetTheme(p16, key7)
    if v18[key7] then
      addGradient(v18[key7])
      local v34 = {
        Cosmos = 1,
        Aurora = 2,
        Obsidian = 3,
        Sunset = 4,
      }
      local v35 = v34[key7] or 1





      if p16.CurrentTab then
        p16:RefreshTabSelection()
      else
        p16:RefreshRootSelection()
      end
    end
  end

  function menu2.Notify(_, p17, p18, seconds)
    create(p18 or p17, seconds or 3)
  end

  function menu2.ShowModal(p19, p20)
    p19.ModalOpen = true
    local parent9 = f3("ScreenGui", {
      Name = "MomoModalGui",
      ResetOnSpawn = false,
      DisplayOrder = 10000,
      Parent = coreGui,
    })
    f3("TextButton", {
      Size = UDim2.new(1, 0, 1, 0),
      BackgroundColor3 = Color3.fromRGB(0, 0, 0),
      BackgroundTransparency = 1,
      Text = "",
      AutoButtonColor = false,
      Active = true,
      Modal = true,
      Parent = parent9,
    })
    local inputs = p20.Inputs or {}
    local v36 = 100 + #inputs * 66 + 40
    local parent10 = f3("Frame", {
      Size = UDim2.new(0, 320, 0, v36),
      Position = UDim2.new(0.5, -160, 0.5, -(v36 / 2)),
      BackgroundColor3 = textLabel.Background,
      BorderSizePixel = 0,
      Parent = parent9,
    })

    f7(parent10, 8)
    f4(parent10, textLabel.StrokeLight, 1)
    f3("TextLabel", {
      Size = UDim2.new(1, -16, 0, 24),
      Position = UDim2.new(0, 8, 0, 12),
      BackgroundTransparency = 1,
      Text = string.upper(p20.Title or "MODAL"),
      TextColor3 = textLabel.Text,
      Font = Enum.Font.GothamBold,
      TextSize = 14,
      TextXAlignment = Enum.TextXAlignment.Center,
      Parent = parent10,
    })

    if p20.Description then
      f3("TextLabel", {
        Size = UDim2.new(1, -24, 0, 24),
        Position = UDim2.new(0, 12, 0, 36),
        BackgroundTransparency = 1,
        Text = p20.Description,
        TextColor3 = textLabel.SubText,
        Font = Enum.Font.GothamMedium,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextWrapped = true,
        Parent = parent10,
      })
    end

    local map3 = {}
    local description = p20.Description and 64 or 44

    for index3, value6 in ipairs(inputs) do
      f3("TextLabel", {
        Size = UDim2.new(1, -24, 0, 20),
        Position = UDim2.new(0, 12, 0, description + (index3 - 1) * 66),
        BackgroundTransparency = 1,
        Text = value6.Title or value6.Name,
        TextColor3 = textLabel.SubText,
        Font = Enum.Font.GothamMedium,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = parent10,
      })
      local v37 = f3("Frame", {
        Size = UDim2.new(1, -40, 0, 36),
        Position = UDim2.new(0, 20, 0, description + 20 + (index3 - 1) * 66),
        BackgroundColor3 = textLabel.BackgroundAlt,
        BorderSizePixel = 0,
        Parent = parent10,
      })
      f7(v37, 6)
      f4(v37, textLabel.StrokeLight, 1)
      local v38 = f3("TextBox", {
        Size = UDim2.new(1, -16, 1, 0),
        Position = UDim2.new(0, 8, 0, 0),
        BackgroundTransparency = 1,
        Text = "",
        PlaceholderText = value6.Placeholder or "",
        PlaceholderColor3 = textLabel.SubText,
        TextColor3 = textLabel.Text,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        Parent = v37,
      })
      map3[value6.Name] = v38
    end

    local v39 = f3("Frame", {
      Size = UDim2.new(1, -40, 0, 32),
      Position = UDim2.new(0, 20, 1, -44),
      BackgroundTransparency = 1,
      Parent = parent10,
    })
    f3("UIListLayout", {
      Padding = UDim.new(0, 8),
      FillDirection = Enum.FillDirection.Horizontal,
      HorizontalAlignment = Enum.HorizontalAlignment.Center,
      Parent = v39,
    })
    local v40 = connect2(p20.CancelText or "Cancel", v39, false)
    local v41 = connect2(p20.ConfirmText or "Confirm", v39, true)
    v40.MouseButton1Click:Connect(function()
      p19.ModalOpen = false
      parent9:Destroy()

      if p20.OnCancel then
        pcall(p20.OnCancel)
      end
    end)

    local function destroy()
      local v42 = {}

      for key8, value7 in pairs(map3) do
        v42[key8] = value7.Text
      end

      p19.ModalOpen = false
      parent9:Destroy()

      if p20.OnConfirm then
        pcall(p20.OnConfirm, v42)
      end
    end

    v41.MouseButton1Click:Connect(destroy)

    for _, value8 in pairs(map3) do
      value8.FocusLost:Connect(function(p21)
        if p21 then
          destroy()
        end
      end)
    end
end
menu2.ScreenGui.Destroying:Connect(function() for _,c in list do c:Disconnect() end end)
return menu2 end
function index2:UpdateCounter()
  if self.CurrentTab then
    local count = #self.CurrentTab.Items
    self.CounterLabel.Text = "(" .. (self.CurrentTab.SelectedIndex or 1) .. "/"
      .. math.max(count, 1) .. ")"
  else
    self.CounterLabel.Text = "(" .. self.SelectedIndex .. "/" .. math.max(#self.Tabs, 1) .. ")"
  end
end

function index2:UpdateScrollThumb()
  local v43, selectedIndex, v44

  if self.CurrentTab then
    v43 = #self.CurrentTab.Items
    selectedIndex = self.CurrentTab.SelectedIndex or 1
    v44 = 9
  else
    v43 = #self.Tabs
    selectedIndex = self.SelectedIndex
    v44 = 9
  end

  if v43 <= v44 then
    self.ScrollThumb.Size = UDim2.new(1, 0, 1, 0)
    self.ScrollThumb.Position = UDim2.new(0, 0, 0, 0)
  else
    local v45 = v44 / v43
    self.ScrollThumb.Size = UDim2.new(1, 0, v45, 0)
    local highest = math.max(v43 - 1, 1)
    self.ScrollThumb.Position = UDim2.new(0, 0, (1 - v45) * ((selectedIndex - 1) / highest), 0)
  end
end

function index2:RefreshRootSelection()
  for index4, value9 in ipairs(self.Tabs) do
    if index4 == self.SelectedIndex then
      tweenService:Create(value9.Row, TweenInfo.new(
        0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
      ), {
        BackgroundColor3 = textLabel.Selected,
        BackgroundTransparency = 0,
      }):Play()
      tweenService:Create(value9.Label, TweenInfo.new(
        0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
      ), { TextColor3 = textLabel.Text }):Play()
      tweenService:Create(value9.Icon, TweenInfo.new(
        0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
      ), { ImageColor3 = textLabel.Accent }):Play()
    else
      tweenService:Create(value9.Row, TweenInfo.new(
        0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
      ), { BackgroundTransparency = 1 }):Play()
      tweenService:Create(value9.Label, TweenInfo.new(
        0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
      ), { TextColor3 = textLabel.SubText }):Play()
      tweenService:Create(value9.Icon, TweenInfo.new(
        0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
      ), { ImageColor3 = textLabel.SubText }):Play()
    end
  end

  local v46 = self.Tabs[self.SelectedIndex]

  if v46 and v46.Row then
    local v47 = v46.Row.AbsolutePosition.Y - self.RootList.AbsolutePosition.Y
      + self.RootList.CanvasPosition.Y
    local y = self.RootList.AbsoluteSize.Y
    local y2 = v46.Row.AbsoluteSize.Y
    local y3 = self.RootList.CanvasPosition.Y

    if v47 < self.RootList.CanvasPosition.Y then
      y3 = v47
    elseif v47 + y2 > self.RootList.CanvasPosition.Y + y then
      y3 = v47 + y2 - y
    end

    if y3 ~= self.RootList.CanvasPosition.Y then
      tweenService:Create(self.RootList, TweenInfo.new(
        0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
      ), { CanvasPosition = Vector2.new(0, y3) }):Play()
    end
  end

  self:UpdateCounter()
  self:UpdateScrollThumb()
end

function index2:RefreshTabSelection()
  local currentTab2 = self.CurrentTab

  if not currentTab2 then
    return
  end

  for index5, value10 in ipairs(currentTab2.Items) do
    value10.highlight(index5 == currentTab2.SelectedIndex)
  end

  local v48 = currentTab2.Items[currentTab2.SelectedIndex]

  if v48 and v48.row then
    local v49 = v48.row.AbsolutePosition.Y - currentTab2.PageScroll.AbsolutePosition.Y
      + currentTab2.PageScroll.CanvasPosition.Y
    local y4 = currentTab2.PageScroll.AbsoluteSize.Y
    local y5 = v48.row.AbsoluteSize.Y
    local y6 = currentTab2.PageScroll.CanvasPosition.Y

    if v49 < currentTab2.PageScroll.CanvasPosition.Y then
      y6 = v49
    elseif v49 + y5 > currentTab2.PageScroll.CanvasPosition.Y + y4 then
      y6 = v49 + y5 - y4
    end

    if y6 ~= currentTab2.PageScroll.CanvasPosition.Y then
      tweenService:Create(currentTab2.PageScroll, TweenInfo.new(
        0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
      ), { CanvasPosition = Vector2.new(0, y6) }):Play()
    end
  end

  self:UpdateCounter()
  self:UpdateScrollThumb()
end

function index2:Navigate(p22, p23)
  if self.CurrentTab then
    local items = self.CurrentTab.Items
    local count2 = #items

    if count2 == 0 then
      return
    end

    local selectedIndex2 = self.CurrentTab.SelectedIndex or 1
    local v50 = selectedIndex2

    while true do
      v50 = (v50 - 1 + p22) % count2 + 1
      local v51 = items[v50]

      if not v51.row or v51.row.Visible then
        self.CurrentTab.SelectedIndex = v50
        break
      elseif v50 == selectedIndex2 then
        break
      end
    end

    self:RefreshTabSelection()
  else
    local count3 = #self.Tabs

    if count3 == 0 then
      return
    end

    self.SelectedIndex = (self.SelectedIndex - 1 + p22) % count3 + 1
    self:RefreshRootSelection()
  end
end

function index2:Activate()
  if self.CurrentTab then
    local v52 = self.CurrentTab.Items[self.CurrentTab.SelectedIndex]

    if v52 and v52.activate then
      v52.activate()
    end
  else
    local v53 = self.Tabs[self.SelectedIndex]

    if v53 then
      self:OpenTab(v53)
    end
  end
end

function index2:HorizontalInput(p24, p25, p26)
  if self.CurrentTab then
    local v54 = self.CurrentTab.Items[self.CurrentTab.SelectedIndex]

    if v54 and v54.horizontal then
      v54.horizontal(p24, p25)
    elseif p24 < 0 then
      self:BackToRoot()
    end
  elseif p24 > 0 then
    self:Activate()
  end
end

function index2:OpenTab(text4)
  self.CurrentTab = text4
  self.RootList.Visible = true
  self.PageHost.Visible = true

  for _, value11 in ipairs(self.PageHost:GetChildren()) do
    if value11:IsA("ScrollingFrame") then
      value11.Visible = false
    end
  end

  text4.PageScroll.Visible = true
  self.TitleLabel.Text = text4.Name:sub(1,1)..text4.Name:sub(2):lower()
  text4.SelectedIndex = text4.SelectedIndex or 1
  self:RefreshTabSelection()
end

function index2:BackToRoot()
  if not self.CurrentTab then
    return
  end

  self.CurrentTab = nil
  self.PageHost.Visible = false
  self.RootList.Visible = true
  self.TitleLabel.Text = "Categories"
  self:RefreshRootSelection()
end

function index2.SetBlock(p27, p28)
end

function index2.AddConfigTab(p29, p30, p31)
  local addTab = p29:AddTab("Configs", "Manage your settings", "lucide-save")
  addTab:AddConfigManager(p30, p31)
  return addTab
end

function index2:Toggle()
  self.Open = not self.Open
  self.Container.Visible = self.Open

  if self.Open then
    self:BindBlock()
  else
    self:UnbindBlock()
  end
end

function index2.IsPointInside(p32, p33, p34)
  if not p32.Open or not p32.Container.Visible then
    return false
  end

  local absolutePosition = p32.Container.AbsolutePosition
  local absoluteSize = p32.Container.AbsoluteSize

  return p33 >= absolutePosition.X and p33 <= absolutePosition.X + absoluteSize.X
    and p34 >= absolutePosition.Y and p34 <= absolutePosition.Y + absoluteSize.Y
end

function index2:AddTab(p35, desc, p36)
  local section = {}
  section.Name = p35
  section.Desc = desc or ""
  section.Lib = self
  section.Items = {}
  section.SelectedIndex = 1

  local v55 = f3("TextButton", {
    Size = UDim2.new(1, 0, 0, 30),
    BackgroundColor3 = textLabel.Selected,
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Text = "",
    ZIndex = 7,
    Parent = self.RootInner,
  })
  f7(v55,6)

  section.Icon = f3("ImageLabel", {
    Size = UDim2.new(0, 16, 0, 16),
    Position = UDim2.new(0, 10, 0.5, -8),
    BackgroundTransparency = 1,
    Image = f2(p36 or "lucide-circle"),
    ImageColor3 = textLabel.SubText,
    ZIndex = 8,
    Parent = v55,
  })
  section.Label = f3("TextLabel", {
    Size = UDim2.new(1, -40, 1, 0),
    Position = UDim2.new(0, 34, 0, 0),
    BackgroundTransparency = 1,
    Text = p35,
    TextColor3 = textLabel.SubText,
    Font = Enum.Font.GothamMedium,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 8,
    Parent = v55,
  })
  section.Row = v55

  local v56 = f3("ScrollingFrame", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 0,
    ScrollingEnabled = true,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollingDirection = Enum.ScrollingDirection.Y,
    Visible = false,
    ZIndex = 7,
    Parent = self.PageHost,
  })
  section.PageScroll = v56
  local v57 = f3("Frame", {
    Size = UDim2.new(1, -18, 0, 0),
    Position = UDim2.new(0, 8, 0, 8),
    BackgroundTransparency = 1,
    AutomaticSize = Enum.AutomaticSize.Y,
    ZIndex = 7,
    Parent = v56,
  })
  f3("UIListLayout", {
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder,
    Parent = v57,
  })
  section.Page = v57

  local function f9(p37)
    section.Items[#section.Items + 1] = p37
    if p37.row and p37.row:IsA("Frame") and not p37.isSlider then
      local hit=f3("TextButton",{Size=UDim2.new(1,p37.horizontal and -120 or 0,1,0),Text="",BackgroundTransparency=1,ZIndex=16,Parent=p37.row})
      hit.Activated:Connect(function() section.SelectedIndex=table.find(section.Items,p37) section.Lib:RefreshTabSelection() p37.activate() end)
    end
  end
  function section:AddSection(p38)
    return (f3("TextLabel", {
      Size = UDim2.new(1, 0, 0, 22),
      BackgroundTransparency = 1,
      Text = string.upper(p38),
      TextColor3 = textLabel.Accent,
      Font = Enum.Font.GothamBold,
      TextSize = 11,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 8,
      Parent = v57,
    }))
  end

  function section.AddButton(_, text5, p39)
    local v58 = f3("TextButton", {
      Size = UDim2.new(1, 0, 0, 32),
      BackgroundColor3 = textLabel.Element,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Text = "",
      ZIndex = 8,
      Parent = v57,
    })
    f7(v58, 6)
    local v59 = f4(v58, textLabel.Stroke, 1)
    f3("TextLabel", {
      Size = UDim2.new(1, -20, 1, 0),
      Position = UDim2.new(0, 10, 0, 0),
      BackgroundTransparency = 1,
      Text = text5,
      TextColor3 = textLabel.Text,
      Font = Enum.Font.GothamMedium,
      TextSize = 12,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 9,
      Parent = v58,
    })

    local function f10()
    end

    v58.MouseButton1Click:Connect(f10)
    f9({
      row = v58,
      activate = f10,
      highlight = function(p40)
        tweenService:Create(v58, TweenInfo.new(
          0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), {
          BackgroundColor3 = p40 and textLabel.Selected or textLabel.Element,
        }):Play()
        tweenService:Create(v59, TweenInfo.new(
          0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), { Color = p40 and textLabel.Accent or textLabel.Stroke }):Play()
      end,
    })
    return v58
  end

  function section.AddInput(p41, text6, p42, p43, p44, key9)
    local text7 = p42 or ""
    local v60 = f3("TextButton", {
      Size = UDim2.new(1, 0, 0, 32),
      BackgroundColor3 = textLabel.Element,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Text = "",
      ZIndex = 8,
      Parent = v57,
    })

    f7(v60, 6)
    local v61 = f4(v60, textLabel.Stroke, 1)
    f3("TextLabel", {
      Size = UDim2.new(1, -120, 1, 0),
      Position = UDim2.new(0, 10, 0, 0),
      BackgroundTransparency = 1,
      Text = text6,
      TextColor3 = textLabel.Text,
      Font = Enum.Font.GothamMedium,
      TextSize = 12,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 9,
      Parent = v60,
    })
    local v62 = f3("Frame", {
      Size = UDim2.new(0, 100, 0, 22),
      Position = UDim2.new(1, -108, 0.5, -11),
      BackgroundColor3 = textLabel.Header,
      BorderSizePixel = 0,
      ZIndex = 10,
      Parent = v60,
    })
    f7(v62, 5)
    f4(v62, textLabel.StrokeLight, 1)
    local v63 = f3("TextBox", {
      Size = UDim2.new(1, -10, 1, 0),
      Position = UDim2.new(0, 5, 0, 0),
      BackgroundTransparency = 1,
      Text = text7,
      PlaceholderText = p43 or "",
      PlaceholderColor3 = textLabel.SubText,
      TextColor3 = textLabel.Text,
      Font = Enum.Font.GothamBold,
      TextSize = 11,
      TextXAlignment = Enum.TextXAlignment.Left,
      ClearTextOnFocus = false,
      ZIndex = 11,
      Parent = v62,
    })

-- https://lua-x.online
    local function f11()
      v63:CaptureFocus()
    end

    v60.MouseButton1Click:Connect(f11)
    v63.FocusLost:Connect(function()
      text7 = v63.Text

      if p44 then
        pcall(p44, text7)
      end
    end)

    if p44 then
      pcall(p44, text7)
    end

    if key9 then
      p41.Lib.Setters[key9] = function(p45)
        text7 = tostring(p45)
        v63.Text = text7

        if p44 then
          pcall(p44, text7)
        end
      end
    end

    f9({
      row = v60,
      activate = f11,
      highlight = function(p46)
        tweenService:Create(v60, TweenInfo.new(
          0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), {
          BackgroundColor3 = p46 and textLabel.Selected or textLabel.Element,
        }):Play()
        tweenService:Create(v61, TweenInfo.new(
          0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), { Color = p46 and textLabel.Accent or textLabel.Stroke }):Play()
      end,
    })
    return v60
  end

  function section.AddToggle(p47, text8, p48, p49, key10)
    local v64 = p48 and true or false
    local v65 = f3("TextButton", {
      Size = UDim2.new(1, 0, 0, 32),
      BackgroundColor3 = textLabel.Element,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Text = "",
      ZIndex = 8,
      Parent = v57,
    })

    f7(v65, 6)
    local v66 = f4(v65, textLabel.Stroke, 1)
    f3("TextLabel", {
      Size = UDim2.new(1, -60, 1, 0),
      Position = UDim2.new(0, 10, 0, 0),
      BackgroundTransparency = 1,
      Text = text8,
      TextColor3 = textLabel.Text,
      Font = Enum.Font.GothamMedium,
      TextSize = 12,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 9,
      Parent = v65,
    })
    local v67 = f3("Frame", {
      Size = UDim2.new(0, 20, 0, 20),
      Position = UDim2.new(1, -31, 0.5, -10),
      BackgroundColor3 = textLabel.Track,
      BorderSizePixel = 0,
      ZIndex = 9,
      Parent = v65,
    })
    f7(v67, 5)
    local v68 = f3("Frame", {
      Size = UDim2.new(0, 12, 0, 12),
      Position = UDim2.new(0, 2, 0.5, -6),
      BackgroundColor3 = textLabel.SubText,
      BorderSizePixel = 0,
      ZIndex = 10,
      Parent = v67,
    })
    f7(v68, 6)

    local function create3()
 v68.Visible=false
 v67.BackgroundColor3=v64 and textLabel.Accent or textLabel.Header
 end
 f4(v67,textLabel.Stroke,1)
 create3()

    local function f12()
      v64 = not v64
      create3()

      if p49 then
        pcall(p49, v64)
      end

      create(text8 .. ": " .. (v64 and "Enabled" or "Disabled"), 2.2)
    end

    v65.MouseButton1Click:Connect(f12)

    if p49 then
      pcall(p49, v64)
    end

    if key10 then
      p47.Lib.Setters[key10] = function(p50)
        v64 = p50 and true or false
        create3()

        if p49 then
          pcall(p49, v64)
        end
      end
    end

    f9({
      row = v65,
      activate = f12,
      highlight = function(p51)
        tweenService:Create(v65, TweenInfo.new(
          0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), {
          BackgroundColor3 = p51 and textLabel.Selected or textLabel.Element,
        }):Play()
        tweenService:Create(v66, TweenInfo.new(
          0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), { Color = p51 and textLabel.Accent or textLabel.Stroke }):Play()
      end,
    })
    return v65
  end

  function section.AddKeybind(p52, text9, p53, p54, key11)
    local keyCode4 = p53
    local v69 = f3("TextButton", {
      Size = UDim2.new(1, 0, 0, 32),
      BackgroundColor3 = textLabel.Element,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Text = "",
      ZIndex = 8,
      Parent = v57,
    })

    f7(v69, 6)
    local v70 = f4(v69, textLabel.Stroke, 1)
    f3("TextLabel", {
      Size = UDim2.new(1, -90, 1, 0),
      Position = UDim2.new(0, 10, 0, 0),
      BackgroundTransparency = 1,
      Text = text9,
      TextColor3 = textLabel.Text,
      Font = Enum.Font.GothamMedium,
      TextSize = 12,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 9,
      Parent = v69,
    })
    local textLabel2 = f3("TextLabel", {
      Size = UDim2.new(0, 70, 0, 22),
      Position = UDim2.new(1, -78, 0.5, -11),
      BackgroundColor3 = textLabel.Header,
      BorderSizePixel = 0,
      Text = keyCode4 and keyCode4.Name or "None",
      TextColor3 = textLabel.Text,
      Font = Enum.Font.GothamBold,
      TextSize = 11,
      ZIndex = 10,
      Parent = v69,
    })
    f7(textLabel2, 5)
    f4(textLabel2, textLabel.StrokeLight, 1)
    local flag5 = false

    local function f13()
      flag5 = true
      textLabel2.Text = "..."
    end

    v69.MouseButton1Click:Connect(f13)
    getConnect(userInputService.InputBegan,function(input6, p55)
      if not flag5 then
        return
      end

      if input6.UserInputType == Enum.UserInputType.Keyboard then
        if input6.KeyCode == Enum.KeyCode.Escape or input6.KeyCode == Enum.KeyCode.Return then
          flag5 = false
          textLabel2.Text = keyCode4 and keyCode4.Name or "None"
          return
        end

        flag5 = false
        keyCode4 = input6.KeyCode
        textLabel2.Text = keyCode4.Name

        if p54 then
          pcall(p54, keyCode4)
        end
      end
    end)

    if p54 then
      pcall(p54, keyCode4)
    end

    if key11 then
      p52.Lib.Setters[key11] = function(keyCode5)
        if typeof(keyCode5) == "EnumItem" then
          keyCode4 = keyCode5
          textLabel2.Text = keyCode4.Name

          if p54 then
            pcall(p54, keyCode4)
          end
        end
      end
    end

    f9({
      row = v69,
      activate = f13,
      highlight = function(p56)
        tweenService:Create(v69, TweenInfo.new(
          0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), {
          BackgroundColor3 = p56 and textLabel.Selected or textLabel.Element,
        }):Play()
        tweenService:Create(v70, TweenInfo.new(
          0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), { Color = p56 and textLabel.Accent or textLabel.Stroke }):Play()
      end,
    })
    return v69
  end

  function section.AddSlider(p57, text10, p58, p59, p60, p61, key12)
    local v71 = p60 or p58
    local v72 = f3("Frame", {
      Size = UDim2.new(1, 0, 0, 46),
      BackgroundColor3 = textLabel.Element,
      BorderSizePixel = 0,
      ZIndex = 8,
      Parent = v57,
    })

    f7(v72, 6)
    local v73 = f4(v72, textLabel.Stroke, 1)
    f3("TextLabel", {
      Size = UDim2.new(1, -60, 0, 18),
      Position = UDim2.new(0, 10, 0, 4),
      BackgroundTransparency = 1,
      Text = text10,
      TextColor3 = textLabel.Text,
      Font = Enum.Font.GothamMedium,
      TextSize = 12,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 9,
      Parent = v72,
    })
    local v74 = f3("TextLabel", {
      Size = UDim2.new(0, 50, 0, 18),
      Position = UDim2.new(1, -56, 0, 4),
      BackgroundTransparency = 1,
      Text = tostring(v71),
      TextColor3 = textLabel.Accent,
      Font = Enum.Font.GothamBold,
      TextSize = 12,
      TextXAlignment = Enum.TextXAlignment.Right,
      ZIndex = 9,
      Parent = v72,
    })
    local frame = f3("Frame", {
      Size = UDim2.new(1, -20, 0, 6),
      Position = UDim2.new(0, 10, 1, -14),
      BackgroundColor3 = textLabel.Track,
      BorderSizePixel = 0,
      ZIndex = 9,
      Parent = v72,
    })

    f7(frame, 3)
    local v75 = f3("Frame", {
      Size = UDim2.new((v71 - p58) / (p59 - p58), 0, 1, 0),
      BackgroundColor3 = textLabel.Accent,
      BorderSizePixel = 0,
      ZIndex = 10,
      Parent = frame,
    })
    f7(v75, 3)
 f7(f3("Frame",{Size=UDim2.fromOffset(10,10),Position=UDim2.new(1,-5,0,-2),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=12,Parent=v75}),5)

    local function create4(p62, p63)
      local clamped = math.clamp(p62, p58, p59)
      local rounded

      if p59 - p58 >= 10 then
        rounded = math.floor(clamped + 0.5)
      else
        rounded = math.floor(clamped * 100 + 0.5) / 100
      end

      v71 = rounded
      local udim = UDim2.new((v71 - p58) / (p59 - p58), 0, 1, 0)

      if p63 then
        v75.Size = udim
      else
        tweenService:Create(v75, TweenInfo.new(
          0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), { Size = udim }):Play()
      end

      v74.Text = tostring(v71)

      if p61 then
        pcall(p61, v71)
      end
    end

    local v76 = f3("TextButton", {
      Size = UDim2.new(1, 0, 3, 0),
      Position = UDim2.new(0, 0, -1, 0),
      BackgroundTransparency = 1,
      Text = "",
      AutoButtonColor = false,
      ZIndex = 11,
      Parent = frame,
    })
    local flag6 = false

    local function f14(x)
      local clamp = math.clamp
      local x2 = frame.AbsolutePosition.X
      local absoluteSize2 = frame.AbsoluteSize

      create4(p58 + clamp((x - x2) / absoluteSize2.X, 0, 1) * (p59 - p58))
    end

    v76.InputBegan:Connect(function(input7)
      if not p57.Lib.Open then
        return
      end

      if input7.UserInputType == Enum.UserInputType.MouseButton1
        or input7.UserInputType == Enum.UserInputType.Touch then
        flag6 = true
        f14(input7.Position.X)
      end
    end)

    getConnect(userInputService.InputChanged,function(input8)
      if flag6
        and (input8.UserInputType == Enum.UserInputType.MouseMovement
          or input8.UserInputType == Enum.UserInputType.Touch) then
        f14(input8.Position.X)
      end
    end)
    getConnect(userInputService.InputEnded,function(input9)
      if input9.UserInputType == Enum.UserInputType.MouseButton1
        or input9.UserInputType == Enum.UserInputType.Touch then
        flag6 = false
      end
    end)

    local v77 = 1

    if p59 - p58 >= 1000 then
      v77 = 10
    elseif p59 - p58 >= 10 then
      v77 = 1
    else
      v77 = 0.01
    end

    if p61 then
      pcall(p61, v71)
    end

    if key12 then
      p57.Lib.Setters[key12] = function(p64) create4(tonumber(p64) or v71, true) end
    end

    f9({
      row = v72,
      isSlider = true,
      activate = function() end,
      horizontal = function(p65, p66) create4(v71 + p65 * v77 * (p66 or 1)) end,
      highlight = function(p67)
        tweenService:Create(v72, TweenInfo.new(
          0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), {
          BackgroundColor3 = p67 and textLabel.Selected or textLabel.Element,
        }):Play()
        tweenService:Create(v73, TweenInfo.new(
          0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), { Color = p67 and textLabel.Accent or textLabel.Stroke }):Play()
      end,
    })
    return v72
  end

  function section.AddColorPicker(p68, text11, p69, p70, key13)
    local color62 = p69 or Color3.fromRGB(255, 255, 255)
    local v78 = f3("Frame", {
      Size = UDim2.new(1, 0, 0, 32),
      BackgroundColor3 = textLabel.Element,
      BorderSizePixel = 0,
      ZIndex = 8,
      Parent = v57,
    })

    f7(v78, 6)
    local v79 = f4(v78, textLabel.Stroke, 1)
    f3("TextLabel", {
      Size = UDim2.new(1, -50, 1, 0),
      Position = UDim2.new(0, 10, 0, 0),
      BackgroundTransparency = 1,
      Text = text11,
      TextColor3 = textLabel.Text,
      Font = Enum.Font.GothamMedium,
      TextSize = 12,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 9,
      Parent = v78,
    })
    local v80 = f3("Frame", {
      Size = UDim2.new(0, 28, 0, 18),
      Position = UDim2.new(1, -38, 0.5, -9),
      BackgroundColor3 = color62,
      BorderSizePixel = 0,
      ZIndex = 10,
      Parent = v78,
    })
    f7(v80, 4)
    f4(v80, textLabel.StrokeLight, 1)
    local lib = p68.Lib
    local parent11, connect5, connect6

    local function destroy2()
      if connect5 then
        connect5:Disconnect()
        connect5 = nil
      end

      if connect6 then
        connect6:Disconnect()
        connect6 = nil
      end

      if parent11 then
        parent11:Destroy()
        parent11 = nil
      end

      lib.ColorPopupOpen = false
    end

    local function connect7()
      if parent11 then
        return
      end

      lib.ColorPopupOpen = true
      parent11 = f3("Frame", {
        Size = UDim2.new(0, 240, 0, 310),
        Position = UDim2.new(1, 10, 0, 0),
        BackgroundColor3 = textLabel.Background,
        BorderSizePixel = 0,
        ZIndex = 50,
        Parent = lib.Container,
      })
      f7(parent11, 8)
      f4(parent11, textLabel.StrokeLight, 1)
      f3("TextLabel", {
        Size = UDim2.new(1, -16, 0, 24),
        Position = UDim2.new(0, 8, 0, 6),
        BackgroundTransparency = 1,
        Text = "COLOR PICKER",
        TextColor3 = textLabel.Accent,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 51,
        Parent = parent11,
      })
      local clamped2, v81, v82 = Color3.toHSV(color62)
      local color63 = color62
      local frame2 = f3("Frame", {
        Size = UDim2.new(1, -16, 0, 150),
        Position = UDim2.new(0, 8, 0, 34),
        BackgroundColor3 = Color3.fromHSV(clamped2, 1, 1),
        BorderSizePixel = 0,
        ZIndex = 51,
        Parent = parent11,
      })

      f7(frame2, 6)
      f7(f3("UIGradient", {
        Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(1, 1, 1)),
        Transparency = NumberSequence.new({
          NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1),
        }),
        Rotation = 0,
        Parent = f3("Frame", {
          Size = UDim2.new(1, 0, 1, 0),
          BackgroundColor3 = Color3.new(1, 1, 1),
          ZIndex = 52,
          Parent = frame2,
        }),
      }).Parent, 6)
      f7(f3("UIGradient", {
        Color = ColorSequence.new(Color3.new(0, 0, 0), Color3.new(0, 0, 0)),
        Transparency = NumberSequence.new({
          NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1),
        }),
        Rotation = -90,
        Parent = f3("Frame", {
          Size = UDim2.new(1, 0, 1, 0),
          BackgroundColor3 = Color3.new(0, 0, 0),
          ZIndex = 53,
          Parent = frame2,
        }),
      }).Parent, 6)

      local v83 = f3("Frame", {
        Size = UDim2.new(0, 10, 0, 10),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(v81, 0, 1 - v82, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        ZIndex = 54,
        Parent = frame2,
      })
      f7(v83, 5)
      f4(v83, Color3.new(0, 0, 0), 1)
      local v84 = f3("TextButton", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 55,
        Parent = frame2,
      })
      local frame3 = f3("Frame", {
        Size = UDim2.new(1, -16, 0, 14),
        Position = UDim2.new(0, 8, 0, 194),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
        ZIndex = 51,
        Parent = parent11,
      })

      f7(frame3, 7)
      f3("UIGradient", {
        Color = ColorSequence.new({
          ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
          ColorSequenceKeypoint.new(0.167, Color3.fromRGB(255, 255, 0)),
          ColorSequenceKeypoint.new(0.333, Color3.fromRGB(0, 255, 0)),
          ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
          ColorSequenceKeypoint.new(0.667, Color3.fromRGB(0, 0, 255)),
          ColorSequenceKeypoint.new(0.833, Color3.fromRGB(255, 0, 255)),
          ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
        }),
        Parent = frame3,
      })
      local v85 = f3("Frame", {
        Size = UDim2.new(0, 14, 0, 14),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(clamped2, 0, 0, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        ZIndex = 52,
        Parent = frame3,
      })
      f7(v85, 7)
      f4(v85, Color3.new(0, 0, 0), 1)
      local v86 = f3("TextButton", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 53,
        Parent = frame3,
      })
      local parent12 = f3("Frame", {
        Size = UDim2.new(1, -50, 0, 30),
        Position = UDim2.new(0, 8, 0, 220),
        BackgroundColor3 = textLabel.Element,
        BorderSizePixel = 0,
        ZIndex = 51,
        Parent = parent11,
      })

      f7(parent12, 5)
      f4(parent12, textLabel.Stroke, 1)
      f3("TextLabel", {
        Size = UDim2.new(0, 22, 1, 0),
        Position = UDim2.new(0, 8, 0, 0),
        BackgroundTransparency = 1,
        Text = "#",
        TextColor3 = textLabel.SubText,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 52,
        Parent = parent12,
      })
      local textLabel3 = f3("TextBox", {
        Size = UDim2.new(1, -30, 1, 0),
        Position = UDim2.new(0, 26, 0, 0),
        BackgroundTransparency = 1,
        Text = getText(color63),
        PlaceholderText = "RRGGBB",
        PlaceholderColor3 = textLabel.SubText,
        TextColor3 = textLabel.Text,
        Font = Enum.Font.Code,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        ZIndex = 52,
        Parent = parent12,
      })
      local v87 = f3("Frame", {
        Size = UDim2.new(0, 30, 0, 30),
        Position = UDim2.new(1, -38, 0, 220),
        BackgroundColor3 = color63,
        BorderSizePixel = 0,
        ZIndex = 51,
        Parent = parent11,
      })

      f7(v87, 5)
      f4(v87, textLabel.StrokeLight, 1)

      local v88 = connect2("Confirm", f3("Frame", {
        Size = UDim2.new(1, -16, 0, 32),
        Position = UDim2.new(0, 8, 0, 264),
        BackgroundTransparency = 1,
        ZIndex = 51,
        Parent = parent11,
      }), true)
      v88.Size = UDim2.new(1, 0, 1, 0)
      v88.ZIndex = 52

      local function f15()
        color63 = Color3.fromHSV(clamped2, v81, v82)
        frame2.BackgroundColor3 = Color3.fromHSV(clamped2, 1, 1)
        v83.Position = UDim2.new(v81, 0, 1 - v82, 0)
        v85.Position = UDim2.new(clamped2, 0, 0, 0)
        textLabel3.Text = getText(color63)
        v87.BackgroundColor3 = color63
      end

      local flag7 = false

      v84.InputBegan:Connect(function(input10)
        if input10.UserInputType == Enum.UserInputType.MouseButton1
          or input10.UserInputType == Enum.UserInputType.Touch then
          flag7 = true
          local clamp2 = math.clamp
          local x3 = input10.Position.X
          local x4 = frame2.AbsolutePosition.X
          local x5 = frame2.AbsoluteSize.X
          local v89 = clamp2((x3 - x4) / x5, 0, 1)
          local clamp3 = math.clamp
          local y7 = input10.Position.Y
          local y8 = frame2.AbsolutePosition.Y
          local y9 = frame2.AbsoluteSize.Y
          local v90 = clamp3((y7 - y8) / y9, 0, 1)

          v81 = v89
          v82 = 1 - v90
          f15()
        end
      end)
      local flag8 = false
      v86.InputBegan:Connect(function(input11)
        if input11.UserInputType == Enum.UserInputType.MouseButton1
          or input11.UserInputType == Enum.UserInputType.Touch then
          flag8 = true
          clamped2 = math.clamp((input11.Position.X - frame3.AbsolutePosition.X)
            / frame3.AbsoluteSize.X, 0, 1)
          f15()
        end
      end)
      connect5 = userInputService.InputChanged:Connect(function(input12)
        if input12.UserInputType == Enum.UserInputType.MouseMovement
          or input12.UserInputType == Enum.UserInputType.Touch then
          if flag7 then
            local clamp4 = math.clamp
            local x6 = input12.Position.X
            local x7 = frame2.AbsolutePosition.X
            local x8 = frame2.AbsoluteSize.X
            local v91 = clamp4((x6 - x7) / x8, 0, 1)
            local clamp5 = math.clamp
            local y10 = input12.Position.Y
            local y11 = frame2.AbsolutePosition.Y
            local y12 = frame2.AbsoluteSize.Y
            local v92 = clamp5((y10 - y11) / y12, 0, 1)

            v81 = v91
            v82 = 1 - v92
            f15()
          elseif flag8 then
            clamped2 = math.clamp((input12.Position.X - frame3.AbsolutePosition.X)
              / frame3.AbsoluteSize.X, 0, 1)
            f15()
          end
        end
      end)
      connect6 = userInputService.InputEnded:Connect(function(input13)
        if input13.UserInputType == Enum.UserInputType.MouseButton1
          or input13.UserInputType == Enum.UserInputType.Touch then
          flag7 = false
          flag8 = false
        end
      end)
      textLabel3.FocusLost:Connect(function()
        local color64 = getColor(textLabel3.Text)

        if color64 then
          local v93, v94
          clamped2, v93, v94 = Color3.toHSV(color64)
          v81 = v93
          v82 = v94
          f15()
        else
          textLabel3.Text = getText(color63)
        end
      end)
      v88.MouseButton1Click:Connect(function()
        color62 = color63
        v80.BackgroundColor3 = color62

        if p70 then
          pcall(p70, color62)
        end

        destroy2()
      end)
    end

    if p70 then
      pcall(p70, color62)
    end

    if key13 then
      p68.Lib.Setters[key13] = function(color65)
        if typeof(color65) == "Color3" then
          color62 = color65
          v80.BackgroundColor3 = color62

          if p70 then
            pcall(p70, color62)
          end
        end
      end
    end

    f9({
      row = v78,
      activate = function()
        if parent11 then
          destroy2()
        else
          connect7()
        end
      end,
      highlight = function(p71)
        tweenService:Create(v78, TweenInfo.new(
          0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), {
          BackgroundColor3 = p71 and textLabel.Selected or textLabel.Element,
        }):Play()
        tweenService:Create(v79, TweenInfo.new(
          0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), { Color = p71 and textLabel.Accent or textLabel.Stroke }):Play()
      end,
    })
    return v78
  end

  function section.AddDropdown(p72, text12, p73, p74, p75, key14)
    local list2 = p73
    local v95 = p74 or list2[1]
    local v96 = f3("Frame", {
      Size = UDim2.new(1, 0, 0, 32),
      BackgroundColor3 = textLabel.Element,
      BorderSizePixel = 0,
      ZIndex = 8,
      Parent = v57,
    })

    f7(v96, 6)
    local v97 = f4(v96, textLabel.Stroke, 1)
    f3("TextLabel", {
      Size = UDim2.new(1, -130, 1, 0),
      Position = UDim2.new(0, 10, 0, 0),
      BackgroundTransparency = 1,
      Text = text12,
      TextColor3 = textLabel.Text,
      Font = Enum.Font.GothamMedium,
      TextSize = 12,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 9,
      Parent = v96,
    })
    local parent13 = f3("Frame", {
      Size = UDim2.new(0, 110, 0, 22),
      Position = UDim2.new(1, -120, 0.5, -11),
      BackgroundColor3 = textLabel.Header,
      BorderSizePixel = 0,
      ZIndex = 10,
      Parent = v96,
    })
    f7(parent13, 5)
    f4(parent13, textLabel.StrokeLight, 1)
    local textLabel4 = f3("TextLabel", {
      Size = UDim2.new(1, -24, 1, 0),
      Position = UDim2.new(0, 6, 0, 0),
      BackgroundTransparency = 1,
      Text = tostring(v95),
      TextColor3 = textLabel.Accent,
      Font = Enum.Font.GothamBold,
      TextSize = 11,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 11,
      Parent = parent13,
    })
    f3("TextLabel", {
      Size = UDim2.new(0, 16, 1, 0),
      Position = UDim2.new(1, -18, 0, 0),
      BackgroundTransparency = 1,
      Text = "v",
      TextColor3 = textLabel.SubText,
      Font = Enum.Font.GothamBold,
      TextSize = 11,
      ZIndex = 11,
      Parent = parent13,
    })
    local lib2 = p72.Lib
    local instance4, connect8

    local function destroy3()
      if connect8 then
        connect8:Disconnect()
        connect8 = nil
      end

      if instance4 then
        instance4:Destroy()
        instance4 = nil
      end

      task.delay(0.1, function() lib2.ColorPopupOpen = false end)
    end

    local function connect9()
      if instance4 then
        return
      end

      lib2.ColorPopupOpen = true
      instance4 = f3("Frame", {
        Size = UDim2.new(0, 200, 0, math.min(#list2 * 30 + 40, 240)),
        Position = UDim2.new(1, 10, 0, 0),
        BackgroundColor3 = textLabel.Background,
        BorderSizePixel = 0,
        ZIndex = 50,
        Parent = lib2.Container,
      })
      f7(instance4, 8)
      f4(instance4, textLabel.StrokeLight, 1)
      f3("TextLabel", {
        Size = UDim2.new(1, -16, 0, 24),
        Position = UDim2.new(0, 8, 0, 6),
        BackgroundTransparency = 1,
        Text = string.upper(text12),
        TextColor3 = textLabel.Accent,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 51,
        Parent = instance4,
      })
      local frame4 = f3("ScrollingFrame", {
        Size = UDim2.new(1, -16, 1, -40),
        Position = UDim2.new(0, 8, 0, 32),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = textLabel.Accent,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        ZIndex = 51,
        Parent = instance4,
      })
      f3("UIListLayout", {
        Padding = UDim.new(0, 4),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = frame4,
      })
      local list3 = {}
      local v98 = 1

      for index6, value12 in ipairs(list2) do
        if value12 == v95 then
          v98 = index6
        end

        local v99 = f3("TextButton", {
          Size = UDim2.new(1, -4, 0, 26),
          BackgroundColor3 = value12 == v95 and textLabel.Selected or textLabel.Element,
          BorderSizePixel = 0,
          Text = tostring(value12),
          TextColor3 = value12 == v95 and textLabel.Text or textLabel.SubText,
          Font = Enum.Font.GothamMedium,
          TextSize = 11,
          AutoButtonColor = false,
          ZIndex = 52,
          Parent = frame4,
        })
        f7(v99, 4)
        v99.MouseButton1Click:Connect(function()
          v95 = value12
          textLabel4.Text = tostring(v95)

          if p75 then
            pcall(p75, v95)
          end

          destroy3()
        end)
        table.insert(list3, v99)
      end

      local function create5()
        for index7, value13 in ipairs(list3) do
          if index7 == v98 then
            tweenService:Create(value13, TweenInfo.new(
              0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
            ), { BackgroundColor3 = textLabel.Selected }):Play()
            tweenService:Create(value13, TweenInfo.new(
              0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
            ), { TextColor3 = textLabel.Text }):Play()

            local v100 = value13.AbsolutePosition.Y - frame4.AbsolutePosition.Y
              + frame4.CanvasPosition.Y
            local y13 = frame4.AbsoluteSize.Y
            local y14 = value13.AbsoluteSize.Y
            local y15 = frame4.CanvasPosition.Y

            if v100 < frame4.CanvasPosition.Y then
              y15 = v100
            elseif v100 + y14 > frame4.CanvasPosition.Y + y13 then
              y15 = v100 + y14 - y13
            end

            if y15 ~= frame4.CanvasPosition.Y then
              tweenService:Create(frame4, TweenInfo.new(
                0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
              ), { CanvasPosition = Vector2.new(0, y15) }):Play()
            end
          else
            tweenService:Create(value13, TweenInfo.new(
              0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
            ), { BackgroundColor3 = textLabel.Element }):Play()
            tweenService:Create(value13, TweenInfo.new(
              0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
            ), { TextColor3 = textLabel.SubText }):Play()
          end
        end
      end

      create5()

      connect8 = userInputService.InputBegan:Connect(function(input14, p76)
        if input14.KeyCode == Enum.KeyCode.Up then
          v98 = v98 - 1

          if v98 < 1 then
            v98 = #list2
          end

          create5()
        elseif input14.KeyCode == Enum.KeyCode.Down then
          v98 = v98 + 1

          if v98 > #list2 then
            v98 = 1
          end

          create5()
        elseif input14.KeyCode == Enum.KeyCode.Return then
          v95 = list2[v98]
          textLabel4.Text = tostring(v95)

          if p75 then
            pcall(p75, v95)
          end

          destroy3()
        elseif input14.KeyCode == Enum.KeyCode.Backspace
          or input14.KeyCode == Enum.KeyCode.Escape then
          destroy3()
        end
      end)
      f3("TextButton", {
        Size = UDim2.new(20, 0, 20, 0),
        Position = UDim2.new(-10, 0, -10, 0),
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 49,
        Parent = instance4,
      }).MouseButton1Click:Connect(destroy3)
    end

    local function f16(p77)
      list2 = p77
      local flag9 = false

      for _, value14 in ipairs(list2) do
        if value14 == v95 then
          flag9 = true
          break
        end
      end

      if not flag9 then
        v95 = list2[1]
      end

      textLabel4.Text = tostring(v95)
    end

    if p75 then
      pcall(p75, v95)
    end

    if key14 then
      p72.Lib.Setters[key14] = function(p78)
        v95 = p78
        textLabel4.Text = tostring(v95)

        if p75 then
          pcall(p75, v95)
        end
      end
      v19[key14] = f16
    end

    f9({
      row = v96,
      activate = function()
        if instance4 then
          destroy3()
        else
          connect9()
        end
      end,
      highlight = function(p79)
        tweenService:Create(v96, TweenInfo.new(
          0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), {
          BackgroundColor3 = p79 and textLabel.Selected or textLabel.Element,
        }):Play()
        tweenService:Create(v97, TweenInfo.new(
          0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), { Color = p79 and textLabel.Accent or textLabel.Stroke }):Play()
      end,
    })
    return v96
  end

  function section.AddSelector(p80, text13, p81, p82, p83, key15)
    local v101 = p81
    local highest2 = p82 or 1

    if highest2 < 1 then
      highest2 = 1
    end

    if highest2 > #v101 then
      highest2 = #v101
    end

    local v102 = f3("Frame", {
      Size = UDim2.new(1, 0, 0, 32),
      BackgroundColor3 = textLabel.Element,
      BorderSizePixel = 0,
      ZIndex = 8,
      Parent = v57,
    })
    f7(v102, 6)
    local v103 = f4(v102, textLabel.Stroke, 1)
    f3("TextLabel", {
      Size = UDim2.new(1, -110, 1, 0),
      Position = UDim2.new(0, 10, 0, 0),
      BackgroundTransparency = 1,
      Text = text13,
      TextColor3 = textLabel.Text,
      Font = Enum.Font.GothamMedium,
      TextSize = 12,
      TextXAlignment = Enum.TextXAlignment.Left,
      ZIndex = 9,
      Parent = v102,
    })
    f7(f3("TextButton", {
      Size = UDim2.new(0, 20, 0, 20),
      Position = UDim2.new(1, -100, 0.5, -10),
      BackgroundColor3 = textLabel.Header,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Text = "<",
      TextColor3 = textLabel.Text,
      Font = Enum.Font.GothamBold,
      TextSize = 13,
      ZIndex = 10,
      Parent = v102,
    }), 4)
    local v104 = f3("TextLabel", {
      Size = UDim2.new(0, 50, 0, 20),
      Position = UDim2.new(1, -76, 0.5, -10),
      BackgroundTransparency = 1,
      Text = tostring(v101[highest2]),
      TextColor3 = textLabel.Accent,
      Font = Enum.Font.GothamBold,
      TextSize = 12,
      TextXAlignment = Enum.TextXAlignment.Center,
      ZIndex = 10,
      Parent = v102,
    })
    f7(f3("TextButton", {
      Size = UDim2.new(0, 20, 0, 20),
      Position = UDim2.new(1, -24, 0.5, -10),
      BackgroundColor3 = textLabel.Header,
      BorderSizePixel = 0,
      AutoButtonColor = false,
      Text = ">",
      TextColor3 = textLabel.Text,
      Font = Enum.Font.GothamBold,
      TextSize = 13,
      ZIndex = 10,
      Parent = v102,
    }), 4)

    local function f17()
      v104.Text = tostring(v101[highest2])

      if p83 then
        pcall(p83, highest2, v101[highest2])
      end
    end

    local function f18(p84)
      v101 = p84

      if highest2 > #v101 then
        highest2 = math.max(1, #v101)
      end

      v104.Text = tostring(v101[highest2])
    end

    local function f19(p85)
      highest2 = highest2 + p85

      if highest2 < 1 then
        highest2 = #v101
      end

      if highest2 > #v101 then
        highest2 = 1
      end

      f17()
    end

    if p83 then
      pcall(p83, highest2, v101[highest2])
    end

    if key15 then
      p80.Lib.Setters[key15] = function(p86)
        local v105 = tonumber(p86) or 1

        if v105 < 1 then
          v105 = 1
        end

        if v105 > #v101 then
          v105 = #v101
        end

        highest2 = v105
        f17()
      end
      v19[key15] = f18
    end

    f9({
      row = v102,
      activate = function() f19(1) end,
      horizontal = function(p87) f19(p87 > 0 and 1 or -1) end,
      highlight = function(p88)
        tweenService:Create(v102, TweenInfo.new(
          0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), {
          BackgroundColor3 = p88 and textLabel.Selected or textLabel.Element,
        }):Play()
        tweenService:Create(v103, TweenInfo.new(
          0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
        ), { Color = p88 and textLabel.Accent or textLabel.Stroke }):Play()
      end,
    })
    return v102
  end

 self.Tabs[#self.Tabs + 1] = section

  if #self.Tabs == 1 then
    self.SelectedIndex = 1
  end

  self:RefreshRootSelection()
  return section
end

return index2
end
local pg=game.Players.LocalPlayer.PlayerGui
for _,g in pg:GetChildren() do if g:GetAttribute("MomoUI") or g.Name=="MomoMomo" or g.Name=="MomoV3" then g:Destroy() end end
local Library=MomoLibrary()
local w=Library.new("MOMO HUB |","")
local U=UDim2.fromOffset
local c=w.Container
local screen=workspace.CurrentCamera.ViewportSize
c.Position=U(math.max(0,(screen.X-600)/2),math.max(0,(screen.Y-540)/2))
task.wait()
local old=game.CoreGui:FindFirstChild("MomoHubGui")
if old then old.Enabled=false w.ScreenGui.Destroying:Connect(function() if old.Parent then old.Enabled=true end end) end
c.BackgroundTransparency=.06 c.BackgroundColor3=Color3.new()
local function rect(p,x,y,width,height,color,z)
 local f=Instance.new("Frame",p) f.BorderSizePixel=0 f.Position=U(x,y) f.Size=U(width,height) f.BackgroundColor3=Color3.fromHex(color) f.ZIndex=z or 8
 Instance.new("UICorner",f).CornerRadius=UDim.new(0,6) return f end
local sidebar=rect(c,10,150,180,340,"030305",6)
sidebar.Name="Sidebar" sidebar.BackgroundTransparency=.08
for _,panel in {sidebar,c.Footer,c.ListArea,c.TitleBar} do panel.UICorner.CornerRadius=UDim.new(0,10) end
for j=0,2 do rect(c.Footer,11,13+j*4,10,2,"898992",10) end
rect(c.TitleBar,10,9,3,16,"dedee9",9)
c.TitleBar.BackgroundTransparency=.3 c.ListArea.BackgroundTransparency=.35 c.Footer.BackgroundTransparency=.3
for _,v in c:GetDescendants() do if v:IsA("UIStroke") then v.Transparency=.9 end end
w.RootInner.UIListLayout.Padding=UDim.new(0,3)
c.Brand.Visible=false



 c.Hint.Visible=false
c.TitleBar.Position=U(198,150) c.TitleBar.Size=U(392,34)
w.TitleLabel.TextXAlignment=Enum.TextXAlignment.Left w.TitleLabel.Position=U(20,0)
w.ListArea.Position=U(198,192) w.ListArea.Size=U(392,298)
w.RootList.Parent=c w.RootList.Position=U(22,186) w.RootList.Size=U(156,292)
c.Footer.Position=U(10,500) c.Footer.Size=U(580,34)
do
 c.Brand.Visible=false
 local label=w.FooterLabel
 label.Text="MOMO HUB |"
 label.TextSize=12
 local link=Instance.new("TextButton")
 link.Name="CopyDiscordInvite"
 link.BackgroundTransparency=1
 link.Text=""
 link.Size=UDim2.new(0,76,1,0)
 link.ZIndex=label.ZIndex+1
 link.Activated:Connect(function()
  setclipboard("https://discord.gg/WgvuZrWqp9")
 end)
 link.Parent=label
 monitorMomo(w.ScreenGui,label)
end
local function text(p,x,y,s)
 local a=Instance.new("TextLabel",p) a.Position=U(x,y) a.Size=U(160,20) a.Text=s a.TextSize=10 a.TextColor3=Color3.fromHex("dedee9") a.Font=Enum.Font.GothamBold a.BackgroundTransparency=1 a.TextXAlignment=Enum.TextXAlignment.Left a.ZIndex=12 return a end
text(c,23,162,"CATEGORIES")
local function tab(n,d,icon)
 local t=w:AddTab(n,d,icon)
 local i=#w.Tabs
 t.Row.Size=U(156,30)
 -- AddTab already assigns the icon inside the library.
 local bar=rect(t.Row,148,7,4,16,"dedee9",12)
 local function refresh() bar.Visible=w.SelectedIndex==i end
 refresh() t.Row:GetPropertyChangedSignal("BackgroundTransparency"):Connect(refresh)
 t.Row.Activated:Connect(function() w.SelectedIndex=i w:RefreshRootSelection() w:OpenTab(t) end)
 return t end
local gui=Instance.new("ScreenGui",pg) gui.Name="MomoHUD" gui:SetAttribute("MomoUI",true) gui.ResetOnSpawn=false gui.IgnoreGuiInset=true gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
for _,g in ipairs(game:GetService("CoreGui"):GetChildren()) do if g.Name=="MomoDot" then g:Destroy() end end
local dotGui=Instance.new("ScreenGui",game:GetService("CoreGui")) dotGui.Name="MomoDot" dotGui:SetAttribute("MomoUI",true) dotGui.ResetOnSpawn=false dotGui.IgnoreGuiInset=true dotGui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling dotGui.DisplayOrder=1000
w.ScreenGui.Destroying:Connect(function() gui:Destroy() dotGui:Destroy() end)
gui:SetAttribute("MomoBuild","momo-v5")
local function basketball()
local page=c local root=c local bg=c local preview=false local remote=nil
local district=game.GameId==10773022827 or game.PlaceId==0 and preview~="throw"
local input=game:GetService("UserInputService")
local isMobile=input.TouchEnabled and not input.KeyboardEnabled and (input.AccelerometerEnabled or not input.MouseEnabled)
local U=UDim2.fromOffset
local C=Color3.fromHex
local user=game.Players.LocalPlayer
local momoHoldStart,momoHoldStop,momoStatusShot
local http=game:GetService("HttpService")
local palette={"dedee9","60acff","bc92ff","54daba","ff826e","f5ca65"}
local theme=1
local red,white,gray=palette[1],"faf7fa","c5bec6"
local file="MomoLayout_"..tostring(user and user.UserId or 0)..".json"
local saved,changed
local function valid(t)
 return type(t)=="table" and type(t[1])=="number" and type(t[2])=="number" and type(t[3])=="number" and palette[t[4]]~=nil
end
if user and not preview then
 pcall(function()
 local raw=user:GetAttribute("MomoPrefs")
 if not raw and type(readfile)=="function" then raw=readfile(file) end
 if raw then local t=http:JSONDecode(raw) if valid(t) then saved=t end end
 end)
end
if saved then theme=1 red=palette[theme] end

local function box(p,x,y,w,h,c,r,b,k)
 local a=Instance.new(k or "Frame")
 a.Position=U(x,y) a.Size=U(w,h) a.BorderSizePixel=0
 a.BackgroundTransparency=c and 0 or 1
 a.BackgroundColor3=C(c or "ffffff")
 if r then local corner=Instance.new("UICorner") corner.CornerRadius= UDim.new(math.min(.5,r/math.max(1,math.min(w,h))),0) corner.Parent=a end
 if b then Instance.new("UIStroke",a).Color=C(b) end
 if r and c and not k and r>=2 then
 local function surface(inset,color)
 local img=Instance.new("ImageLabel")
 img.BackgroundTransparency=1 img.Image="rbxassetid://3570695787"
 img.ScaleType=Enum.ScaleType.Slice img.SliceCenter=Rect.new(100,100,100,100) img.SliceScale=math.clamp(r/100,.02,.5)
 img.Position=U(-inset,-inset) img.Size=UDim2.new(1,inset*2,1,inset*2)
 img.ImageColor3=color img.ZIndex=0 img.Parent=a return img end
 if b then a.UIStroke.Enabled=false surface(1,C(b)) end
 local bgImg=surface(0,a.BackgroundColor3) bgImg.Name="Surface"
 a.BackgroundTransparency=1
 a:GetPropertyChangedSignal("BackgroundColor3"):Connect(function() bgImg.ImageColor3=a.BackgroundColor3 end)
 a:GetPropertyChangedSignal("BackgroundTransparency"):Connect(function() if a.BackgroundTransparency~=1 then bgImg.ImageTransparency=a.BackgroundTransparency a.BackgroundTransparency=1 end end)
 end
 a.Parent=p return a
end
local function label(p,x,y,w,h,s,c,sz,fn,center,bold)
 local t=box(p,x,y,w,h,nil,nil,nil,fn and "TextButton" or "TextLabel")
 t.Text=s t.Name=s~="" and s or "Button" t.TextColor3=C(c or white)
 t.Font=bold and Enum.Font.GothamMedium or Enum.Font.Gotham
 t.TextSize=sz or 12 t.TextXAlignment=center and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
 if fn then t.Activated:Connect(fn) end
 return t
end
local defaultSize=input.KeyboardEnabled and 115 or 145
local menuSize=defaultSize
local layoutPrefs={-1,-1,-1,-1,1,1,1,-1,-1,-1,-1}
local function persist()
 if preview then return end
 local s=bg.AbsoluteSize
 if s.X<1 or s.Y<1 then return end
 changed=true
 local data={menuSize,root.Position.X.Offset/s.X,root.Position.Y.Offset/s.Y,theme,table.unpack(layoutPrefs)}
 local raw=http:JSONEncode(data)
 user:SetAttribute("MomoPrefs",raw)
 if type(writefile)=="function" then pcall(writefile,file,raw) end
end
local hud=box(gui,0,0,0,0)
hud.ZIndex=0
hud.Size=UDim2.fromScale(1,1)
local function widget(x,y,w,h)
 local f=box(hud,x,y,w,h,"100e13",10,"39343c")
 f.BackgroundTransparency=.06
 return f
end
local top=widget(0,12,393,34)
top.Position=UDim2.new(1,-405,0,12)
label(top,12,0,110,34,"MOMO HUB",white,12,nil,false,true)

local stats=label(top,128,0,258,34,"60 FPS   •   — ms   •   16.7 ms   •   16:35",white,12,nil,true)
local keys=widget(14,0,154,88)
keys.Position=UDim2.new(0,14,.5,-110)
local viewers=widget(14,0,154,66)
viewers.Position=UDim2.new(0,14,.5,4)
for _,v in ipairs({keys,viewers}) do box(v,10,30,134,1,"302a33") end
label(keys,12,0,130,30,"Keybinds",white,12,nil,false,true)
label(keys,132,0,20,30,"2",red,11)
label(keys,12,33,78,24,"Shoot")
local bind=label(keys,86,33,56,24,"E / Square",red,11)
bind.TextXAlignment=Enum.TextXAlignment.Right
label(keys,12,56,80,24,"Menu")
label(keys,84,56,68,24,"Right Shift",red,11)
label(viewers,12,0,100,30,"Spectators",white,12,nil,false,true)
local count=label(viewers,125,0,24,30,"0",red,11,nil,true)
local names=label(viewers,12,34,133,26,"No spectators",gray,12)
names.TextTruncate=Enum.TextTruncate.AtEnd
keys.Name="Keybinds" viewers.Name="Spectators" top.Name="Watermark"
local widgets={keys,viewers,top}
local function applyLayout()
 for i,w in ipairs(widgets) do
 w.Visible=layoutPrefs[i+4]==1
 if i<=2 then
 local j=i*2-1
 local room=hud.AbsoluteSize-w.AbsoluteSize
 local x,y=layoutPrefs[j],layoutPrefs[j+1]
 w.Position=U(math.clamp(x<0 and 14 or room.X*x,0,math.max(0,room.X)),math.clamp(y<0 and hud.AbsoluteSize.Y*.5+(i==1 and -110 or 4) or room.Y*y,0,math.max(0,room.Y)))
 end end
end
applyLayout()
hud:GetPropertyChangedSignal("AbsoluteSize"):Connect(applyLayout)
viewers:GetPropertyChangedSignal("AbsoluteSize"):Connect(applyLayout)
local function toast(title,msg) w:Notify(title,msg,3) end
toast("Momo HUB","Momo v5 loaded")
local active=0
local profiles={{name="Default",saved={}}}
local values={["Glide speed"]=45,["Auto Green"]=true,["Square to E"]=true,["Lead"]=17,["Green zone aim"]=100,["Fast meter"]=true,["Meter speed"]=2,["Modded build"]=false,["Mod height"]=96,["Mod wingspan"]=104,["Mod rating"]=99,["Shoot button"]=true}
local db={items=profiles,auto=false,start=0}
local path="MomoConfigs_"..tostring(game.PlaceId).."_"..tostring(user and user.UserId or 0)..".json"
local disk=not preview and type(writefile)=="function" and type(readfile)=="function"
profiles[1].saved=table.clone(values)
if not preview then
 pcall(function()
 local raw=disk and readfile(path) or user:GetAttribute("MomoConfigs")
 local data=http:JSONDecode(raw)
 if type(data.items)~="table" or #data.items<1 then return end
 for _,v in ipairs(data.items) do if type(v.name)~="string" or type(v.saved)~="table" then return end end
 db=data profiles=db.items
 end)
end
active=profiles[db.start] and db.start or 0
if active>0 then values=table.clone(profiles[active].saved) end
if isMobile and db.zoom==nil then db.zoom=80 end
if isMobile and type(db.zoom)=="number" and db.zoom<95 then
 local vs=workspace.CurrentCamera.ViewportSize local k=db.zoom/100
 c.Position=U(math.max(0,(vs.X-600*k)/2),math.max(0,(vs.Y-540*k)/2))
end
local selected=math.max(1,active)
local draft=""
local function writeConfigs()
 if preview then return true end
 local ok=pcall(function()
 local raw=http:JSONEncode(db)
 if disk then writefile(path,raw) else user:SetAttribute("MomoConfigs",raw) end
 end)
 if not ok then toast("Configs","Save failed") end
 return ok
end
local function autosave()
 db.sliders={}
 for k,v in pairs(values) do if type(v)=="number" then db.sliders[k]=v end end
 if db.auto and active>0 then profiles[active].saved=table.clone(values) end
 writeConfigs()
end
if active==0 and type(db.sliders)=="table" then
 for k,v in pairs(db.sliders) do if type(v)=="number" then values[k]=v end end
end
local glide=0
local ballSpeed,basePos,baseDir,elapsed=nil,nil,nil,0
local function speed(n)
 if glide~=n then ballSpeed=nil basePos=nil end
 glide=math.clamp(tonumber(n) or 0,0,120)
 gui:SetAttribute("GlideSpeed",glide)
end
if not preview and game.GameId==10773022827 then
 local current=Vector3.zero
 local drive,anchor
 local heldKeys={}
 local keyMap={[Enum.KeyCode.W]="W",[Enum.KeyCode.A]="A",[Enum.KeyCode.S]="S",[Enum.KeyCode.D]="D"}
 local function keyDown(tag)
  if tag=="W" then return input:IsKeyDown(Enum.KeyCode.W) elseif tag=="S" then return input:IsKeyDown(Enum.KeyCode.S) elseif tag=="A" then return input:IsKeyDown(Enum.KeyCode.A) else return input:IsKeyDown(Enum.KeyCode.D) end
 end
 local function updateKey(code,down)
  local tag=keyMap[code] if not tag then return end
  for i=#heldKeys,1,-1 do if heldKeys[i]==tag then table.remove(heldKeys,i) end end
  if down then heldKeys[#heldKeys+1]=tag end
 end
 local function keyDirection()
  for i=#heldKeys,1,-1 do if not keyDown(heldKeys[i]) then table.remove(heldKeys,i) end end
  for _,tag in ipairs({"W","A","S","D"}) do if keyDown(tag) and not table.find(heldKeys,tag) then heldKeys[#heldKeys+1]=tag end end
  if #heldKeys==0 then return Vector3.zero end
  local w,s,a,d=0,0,0,0
  for _,k in ipairs(heldKeys) do
  if k=="W" then w,s=1,0 elseif k=="S" then w,s=0,1 elseif k=="D" then d,a=1,0 elseif k=="A" then d,a=0,1 end
  end
  local look=workspace.CurrentCamera and workspace.CurrentCamera.CFrame.LookVector or Vector3.new(0,0,-1)
  local f=Vector3.new(look.X,0,look.Z)
  if f.Magnitude<.01 then f=Vector3.new(0,0,-1) end
  f=f.Unit
  local dir=f*(w-s)+Vector3.new(-f.Z,0,f.X)*(d-a)
  return dir.Magnitude>.01 and dir.Unit or Vector3.zero
 end
 local keyConns={input.InputBegan:Connect(function(e) updateKey(e.KeyCode,true) end),input.InputEnded:Connect(function(e) updateKey(e.KeyCode,false) end)}
 local function release()
 basePos=nil
 if drive then drive:Destroy() anchor:Destroy() drive=nil end current=Vector3.zero end
 local conn=game:GetService("RunService").PreSimulation:Connect(function(dt)
 local c=user.Character
 local h=c and c:FindFirstChildOfClass("Humanoid")
 local r=c and c:FindFirstChild("HumanoidRootPart")
 if not h or not r or h.Health<=0 or h.Sit or h.PlatformStand or r.Anchored or h.FloorMaterial==Enum.Material.Air or input:GetFocusedTextBox() then release() return end
 local dir=h.MoveDirection
 local keys=keyDirection()
 if keys.Magnitude>.01 and c:FindFirstChild("Ball") and user.DevComputerMovementMode~=Enum.DevComputerMovementMode.Scriptable then
 h:Move(keys,false)
 dir=keys
 end
 if glide<=0 or dir.Magnitude<.05 then release() return end
 local ball=c:FindFirstChild("HasBall")
 if ball and ball.Value==true then
 if not basePos or baseDir:Dot(dir)<.94 then basePos=r.Position baseDir=dir elapsed=0 end
 elapsed+=dt
 if elapsed>=.3 then
 local result=((r.Position-basePos)*Vector3.new(1,0,1)).Magnitude/elapsed
 if result<40 then ballSpeed=result gui:SetAttribute("DribbleSpeed",result) end
 basePos=r.Position elapsed=0
 end
 else basePos=nil end
 local v=r.AssemblyLinearVelocity
 local horizontal=Vector3.new(v.X,0,v.Z)
 if current.Magnitude<.01 then current=horizontal end
 current=current:Lerp(Vector3.new(dir.X,0,dir.Z)*glide,1-math.exp(-(12+glide*.15)*dt))
 if not drive or drive.Parent~=r then
 release()
 current=horizontal
 anchor=Instance.new("Attachment",r)
 drive=Instance.new("LinearVelocity")
 drive.Attachment0=anchor
 drive.RelativeTo=Enum.ActuatorRelativeTo.World
 drive.VelocityConstraintMode=Enum.VelocityConstraintMode.Plane
 drive.PrimaryTangentAxis=Vector3.xAxis
 drive.SecondaryTangentAxis=Vector3.zAxis
 drive.MaxForce=r.AssemblyMass*math.max(1500,glide*60)
 drive.Parent=r
 end
 drive.PlaneVelocity=Vector2.new(current.X,current.Z)
 end)
 gui.Destroying:Connect(function() conn:Disconnect() for _,k in ipairs(keyConns) do k:Disconnect() end release() end)
end
local timingStatus="Ready"
local draw,drag,popup,sliderTouch
local function close() if popup then popup:Destroy() popup=nil end end
local function pill(p,x,y,w,h,s,fn)
 local a=box(p,x,y,w,h,"2a282b",7)
 return label(a,0,0,w,h,s,white,12,fn,true)
end
local category,choice,angle,query="Clothes",nil,0,""
local worn,hidden=nil,{}
local maskConn
local function clearMask()
 if maskConn then maskConn:Disconnect() maskConn=nil end
end
local function removeOutfit()
 clearMask()
 if worn then worn:Destroy() worn=nil end
 for part,n in pairs(hidden) do if part.Parent then part.LocalTransparencyModifier=n end end
 table.clear(hidden)
end
gui.Destroying:Connect(removeOutfit)
local function mascotOn(char,template)
 removeOutfit()
 local rig=template:Clone()
 local function span(m)
 local len=0 local a=m.Head
 for _,n in ipairs({"UpperTorso","LowerTorso","LeftUpperLeg","LeftLowerLeg","LeftFoot"}) do
 local b=m[n] len+=(a.Position-b.Position).Magnitude a=b end
 return len end
 rig:ScaleTo(rig:GetScale()*math.clamp(span(char)/span(rig),.8,1.8))
 local links={}
 for _,joint in rig:GetDescendants() do
 if joint:IsA("JointInstance") or joint:IsA("WeldConstraint") then
 local a,b=joint.Part0,joint.Part1
 if a and b then
 if b.Parent==rig then a,b=b,a end
 local limb=char:FindFirstChild(a.Name)
 if limb and limb:IsA("BasePart") and a.Parent==rig then
 table.insert(links,{limb,b,a.CFrame:ToObjectSpace(b.CFrame)})
 end end end end
 if #links==0 then rig:Destroy() return false end
 for _,v in rig:GetDescendants() do
 if v:IsA("JointInstance") or v:IsA("Constraint") or v:IsA("WeldConstraint") or v:IsA("LuaSourceContainer") then v:Destroy()
 elseif v:IsA("BasePart") then v.Anchored=true v.CanCollide=false v.CanTouch=false v.CanQuery=false v.CastShadow=false end end
 for _,v in char:GetDescendants() do
 if v:IsA("BasePart") and (v.Parent==char or v:FindFirstAncestorOfClass("Accessory")) and v.Name~="Basketball" then hidden[v]=v.LocalTransparencyModifier end end
 worn=rig rig.Name="MomoLocalOutfit"
 local function follow()
 if user.Character~=char or not char.Parent or not char:FindFirstChild("Head") or not gui.Parent then removeOutfit() return end
 for part in pairs(hidden) do if part.Parent then part.LocalTransparencyModifier=1 end end
 local firstPerson=(workspace.CurrentCamera.CFrame.Position-char.Head.Position).Magnitude<1
 for _,link in ipairs(links) do
 link[2].CFrame=link[1].CFrame*link[3]
 link[2].LocalTransparencyModifier=firstPerson and 1 or 0
 end end
 follow() rig.Parent=workspace.CurrentCamera
 maskConn=game:GetService("RunService").RenderStepped:Connect(follow)
 return true
end
local mascotPackFolder,extraMascots
local R15={"Head","UpperTorso","LowerTorso","RightUpperArm","RightLowerArm","RightHand","RightUpperLeg","RightLowerLeg","RightFoot","LeftUpperArm","LeftLowerArm","LeftHand","LeftUpperLeg","LeftLowerLeg","LeftFoot"}
local function tintRig(model,tint,skip)
 for _,v in ipairs(model:GetDescendants()) do
  if v:IsA("BasePart") and v.Transparency<1 then
   local n=v.Name:lower() local c=v.Color
   if not (skip and n:find(skip,1,true)) and c.R>.85 and c.G>.85 and c.B>.85 then
    v.Color=Color3.new(math.clamp(c.R*tint[1],0,1),math.clamp(c.G*tint[2],0,1),math.clamp(c.B*tint[3],0,1))
   end
  end
 end
end
local function ghostRig(model,alpha)
 for _,v in ipairs(model:GetDescendants()) do
  if v:IsA("BasePart") and v.Transparency<.5 then
   local n=v.Name:lower()
   if not n:find("eye",1,true) and not n:find("glint",1,true) then v.Transparency=alpha end
  end
 end
end
local function wrapCharacter(source)
 local m=source:Clone()
 local joints={}
 for _,v in ipairs(m:GetDescendants()) do if v:IsA("JointInstance") or v:IsA("WeldConstraint") then table.insert(joints,v) end end
 local adj={}
 local function link(a,b)
  if not a or not b then return end
  adj[a]=adj[a] or {} table.insert(adj[a],b)
  adj[b]=adj[b] or {} table.insert(adj[b],a)
 end
 for _,j in ipairs(joints) do link(j.Part0,j.Part1) end
 for _,v in ipairs(m:GetDescendants()) do
  if v:IsA("JointInstance") or v:IsA("WeldConstraint") or v:IsA("Humanoid") or v:IsA("Animator") or v:IsA("AnimationController") or v:IsA("LuaSourceContainer") or v:IsA("LayerCollector") or v:IsA("ParticleEmitter") or v:IsA("Highlight") or v:IsA("Sound") or v:IsA("Vector3Value") or v:IsA("Attachment") then v:Destroy() end
 end
 local parts={}
 for _,v in ipairs(m:GetDescendants()) do if v:IsA("BasePart") then table.insert(parts,v) end end
 local body,owner={},{}
 for _,p in ipairs(parts) do if p.Parent==m and table.find(R15,p.Name) then body[p.Name]=p owner[p]=p.Name end end
 local queue={}
 for name,p in pairs(body) do table.insert(queue,{p,name}) end
 local head=1
 while head<=#queue do
  local item=queue[head] head+=1
  local p,lbl=item[1],item[2]
  for _,nb in ipairs(adj[p] or {}) do
   if not owner[nb] then owner[nb]=lbl table.insert(queue,{nb,lbl}) end
  end
 end
 local fallback=owner[parts[1]] or "Head"
 for _,p in ipairs(parts) do if not owner[p] then owner[p]=fallback end end
 local headPart=body["Head"] or parts[1]
 if headPart then for _,p in ipairs(parts) do if not owner[p] then owner[p]=owner[headPart] or "Head" end end end
 local extra=Instance.new("Folder") extra.Name="Extra"
 for name,p in pairs(body) do
  local proxy=Instance.new("Part") proxy.Name=name proxy.Size=Vector3.new(.1,.1,.1) proxy.Transparency=1 proxy.CanCollide=false proxy.CanTouch=false proxy.CanQuery=false proxy.CastShadow=false proxy.CFrame=p.CFrame proxy.Parent=m
 end
 local bodySet={}
 for _,p in pairs(body) do bodySet[p]=true end
 for _,p in ipairs(parts) do p.Parent=extra end
 extra.Parent=m
 for _,p in ipairs(parts) do
  local proxy=m:FindFirstChild(owner[p] or "Head")
  if proxy and proxy:IsA("BasePart") then
   local w=Instance.new("WeldConstraint") w.Part0=proxy w.Part1=p w.Parent=p
  end
 end
 for _,c in ipairs(m:GetChildren()) do if c:IsA("Accessory") or c:IsA("Accoutrement") then c:Destroy() end end
 return m
end
local function buildMascotPack()
 if extraMascots then return extraMascots end
 local list={}
 local assets=game.ReplicatedStorage:FindFirstChild("Assets")
 local mf=assets and assets:FindFirstChild("Mascots")
 local function push(name,model,tint,alpha,skip)
  if not model then return end
  model.Name=name
  if tint then tintRig(model,tint,skip) end
  if alpha then ghostRig(model,alpha) end
  model:SetAttribute("SourceName",name) model:SetAttribute("Kind","Mascots")
  table.insert(list,model)
 end
 local sk=mf and mf:FindFirstChild("SkeletonWhite")
 if sk then
  for _,c in ipairs({{"Skeleton Red",{1,.16,.16}},{"Skeleton Blue",{.2,.45,1}},{"Skeleton Purple",{.66,.32,1}},{"Skeleton Green",{.28,.92,.36}},{"Skeleton Cyan",{.2,.9,.95}},{"Skeleton Pink",{1,.45,.76}},{"Skeleton Orange",{1,.56,.16}},{"Skeleton Shadow",{.28,.16,.42}},{"Skeleton Neon",{.72,1,.25}}}) do
   push(c[1],sk:Clone(),c[2])
  end
  push("Skeleton Ghost",sk:Clone(),{.85,.92,1},.5)
  push("Skeleton Diamond",sk:Clone(),{.55,.9,1},.25)
 end
 local bear=mf and mf:FindFirstChild("DistrictBear")
 if bear then
  for _,c in ipairs({{"Bear Crimson",{1,.28,.28}},{"Bear Ocean",{.32,.56,1}},{"Bear Gold",{1,.82,.28}},{"Bear Shadow",{.28,.28,.36}},{"Bear Toxic",{.48,1,.32}},{"Bear Mystic",{.74,.42,1}},{"Bear Rose",{1,.52,.74}},{"Bear Frost",{.72,.92,1}},{"Bear Ember",{1,.6,.26}}}) do
   push(c[1],bear:Clone(),c[2])
  end
 end
 local santaSrc=assets and assets:FindFirstChild("SantaSleigh") and assets.SantaSleigh:FindFirstChild("Santa")
 if santaSrc then
  push("Santa",wrapCharacter(santaSrc))
  push("Golden Santa",wrapCharacter(santaSrc),{1,.82,.3})
  push("Shadow Santa",wrapCharacter(santaSrc),{.42,.42,.55})
  push("Frost Santa",wrapCharacter(santaSrc),{.72,.9,1})
 end
 local folder=Instance.new("Folder") folder.Name="MomoMascotPack" folder.Parent=workspace.CurrentCamera mascotPackFolder=folder
 for _,m in ipairs(list) do
  m.Archivable=true
  for _,d in ipairs(m:GetDescendants()) do if d:IsA("LuaSourceContainer") or d:IsA("LayerCollector") then d:Destroy() end end
  m.Parent=folder
 end
 extraMascots=list
 return list
end
gui.Destroying:Connect(function() if mascotPackFolder then mascotPackFolder:Destroy() mascotPackFolder=nil extraMascots=nil end end)
local dock=box(c,612,0,310,540)
dock.Name="CosmeticsViewer" dock.Visible=false dock.ZIndex=15
local function fitDock()
 local size=workspace.CurrentCamera.ViewportSize
 local width=dock.Visible and 922 or 600
 local k=math.min((db.zoom or 100)/100,(size.X-20)/width,(size.Y-64)/540)
 w.Scale.Scale=k
 local p=c.Position
 local x=math.clamp(p.X.Offset,8,math.max(8,size.X-width*k-8))
 local y=math.clamp(p.Y.Offset,32*k,math.max(32*k,size.Y-540*k-12))
 if x~=p.X.Offset or y~=p.Y.Offset then c.Position=U(x,y) end
end
c:GetPropertyChangedSignal("Position"):Connect(fitDock)
local resizeConn=workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fitDock)
gui.Destroying:Connect(function() resizeConn:Disconnect() end)
local function wardrobe(page)
 dock:ClearAllChildren()
 local right=box(dock,0,0,310,540,"050506",14,"26262c")
 local strip=box(right,10,10,290,40,"101014",9)

 local assets=game.ReplicatedStorage:FindFirstChild("Assets")
 local items={}
 local folder=assets and assets:FindFirstChild(category)
 local function collect(f)
 if not f then return end
 for _,v in ipairs(f:GetChildren()) do
 if v:IsA("Folder") then collect(v)
 elseif v:IsA("Accessory") or v:IsA("Model") or v:IsA("Clothing") then
 local name=tostring(v:GetAttribute("SourceName") or v.Name):gsub("^Accessory %((.*)%)$","%1")
 table.insert(items,{obj=v,name=name,kind=v:GetAttribute("Kind") or f.Name})
 end end end
 collect(folder)
 if category=="Mascots" then
  for _,m in ipairs(buildMascotPack()) do table.insert(items,{obj=m,name=m:GetAttribute("SourceName") or m.Name,kind="Mascots"}) end
 end
 table.sort(items,function(a,b) if a.name==b.name then return a.obj.Name<b.obj.Name end return a.name<b.name end)
 for i,k in ipairs({"Clothes","Mascots","Wardrobe"}) do
 local b=pill(strip,4+96*(i-1),4,90,32,k,function() category=k choice=nil query="" draw() end)
 if category==k then b.TextColor3=C(red) end end
 local left=box(page,1,0,362,279,"0e0e11",14,"363237")
 local field=box(left,10,10,342,31,"23232b",8)
 local search=box(field,8,0,326,31,nil,nil,nil,"TextBox")
 search.Text=query search.ClearTextOnFocus=false search.PlaceholderText="Search "..#items.." items"
 search.TextColor3=C(white) search.TextSize=12 search.Font=Enum.Font.Gotham
 local list=box(left,8,51,346,220,nil,nil,nil,"ScrollingFrame")
 list.ScrollBarThickness=3 list.ScrollBarImageColor3=C(red)
 local title=label(right,12,56,286,26,"Your player",white,13,nil,true,true)
 title.TextTruncate=Enum.TextTruncate.AtEnd
 local view=box(right,10,86,290,327,nil,nil,nil,"ViewportFrame")
 view.Ambient=Color3.new(.83,.83,.83) view.LightColor=Color3.new(1,.95,.93)
 local cam=Instance.new("Camera",view) cam.FieldOfView=35 view.CurrentCamera=cam
 local world=Instance.new("WorldModel",view)
 local info=label(right,10,416,290,23,"Private preview",gray,11,nil,true)
 local function show(item)
 choice=item world:ClearAllChildren()
 local char=user and user.Character
 local mascot=item and category=="Mascots"
 local source=mascot and item.obj or char
 if not source then info.Text="Waiting for character" return end
 local arch=source.Archivable source.Archivable=true
 local model=source:Clone() source.Archivable=arch
 for _,a in ipairs(model:GetDescendants()) do
 if a:IsA("LuaSourceContainer") or a:IsA("LayerCollector") or a:IsA("ParticleEmitter") or a:IsA("Highlight") or a:IsA("Tool") then a:Destroy()
 elseif a:IsA("BasePart") then a.LocalTransparencyModifier=0 a.Anchored=true end end
 model.Parent=world
 title.Text=item and item.name or "Your player"
 info.Text=item and tostring(item.kind).."  •  Preview only" or "Private preview"
 if item and not mascot then
 local obj=item.obj:Clone()
 for _,v in obj:GetDescendants() do if v:IsA("LuaSourceContainer") then v:Destroy() end end
 if obj:IsA("Accessory") then
 for _,a in ipairs(model:GetChildren()) do
 if a:IsA("Accessory") and (a.AccessoryType==obj.AccessoryType or (obj:GetAttribute("Kind") and obj:GetAttribute("Kind")==a:GetAttribute("Kind"))) then a:Destroy() end end
 local h=obj:FindFirstChild("Handle")
 if h then
 local att=h:FindFirstChildOfClass("Attachment")
 local anchor=att and model:FindFirstChild(att.Name,true)
 if anchor and anchor:IsA("Attachment") then h.CFrame=anchor.WorldCFrame*att.CFrame:Inverse() end
 h.Anchored=false end
 local hum=model:FindFirstChildOfClass("Humanoid")
 if hum and h then hum:AddAccessory(obj) else obj.Parent=model end
 else obj.Parent=model end
 end
 local cf,size=model:GetBoundingBox()
 if not mascot and model:FindFirstChild("HumanoidRootPart") then local lo,hi=math.huge,-math.huge
 for _,v in model:GetChildren() do
 if v:IsA("BasePart") and (v.Name=="Head" or v.Name:find("Foot") or v.Name:find("Leg") or v.Name:find("Torso")) then
 local r=v.Size.Magnitude*.5
 lo=math.min(lo,v.Position.Y-r) hi=math.max(hi,v.Position.Y+r) end end
 local pos=model.HumanoidRootPart.Position
 if hi>lo then cf=CFrame.new(pos.X,(hi+lo)/2,pos.Z) size=Vector3.new(5,hi-lo,2) end end
 local facing=model:FindFirstChild("HumanoidRootPart")
 local dir=facing and facing.CFrame.LookVector or Vector3.new(0,0,-1)
 local d=CFrame.Angles(0,angle,0):VectorToWorldSpace(Vector3.new(dir.X,0,dir.Z).Unit)
 cam.CFrame=CFrame.lookAt(cf.Position+d*(math.max(size.Y,size.X*1.1)*1.84+size.Z*.3),cf.Position)
 if not mascot then task.delay(.25,function()
 if not model.Parent then return end
 local head,foot=model:FindFirstChild("Head"),model:FindFirstChild("LeftFoot")
 if head and foot then
 local center=(head.Position+foot.Position)*.5
 cam.CFrame=CFrame.lookAt(center+d*math.max(17,math.abs(head.Position.Y-foot.Position.Y)*2.75),center)
 end end) end
 end
 local function tryOn()
 local char=user and user.Character
 if char and choice and category=="Mascots" then info.Text=mascotOn(char,choice.obj) and "Wearing locally" or "Rig unavailable" return end
 if not char or not choice or not choice.obj:IsA("Accessory") then info.Text="Choose a clothing item" return end
 removeOutfit()
 local copy=choice.obj:Clone()
 local handle=copy:FindFirstChild("Handle")
 local att=handle and handle:FindFirstChildOfClass("Attachment")
 local body
 if att then for _,v in char:GetChildren() do if v:IsA("BasePart") and v:FindFirstChild(att.Name) then body=v break end end end
 if not body then copy:Destroy() info.Text="Preview only for this item" return end
 for _,v in copy:GetDescendants() do
 if v:IsA("LuaSourceContainer") or v:IsA("JointInstance") then v:Destroy()
 elseif v:IsA("BasePart") then v.Anchored=false v.Massless=true v.CanCollide=false v.CanTouch=false v.CanQuery=false end end
 for _,v in char:GetChildren() do
 if v:IsA("Accessory") and (v.AccessoryType==copy.AccessoryType or (copy:GetAttribute("Kind") and copy:GetAttribute("Kind")==v:GetAttribute("Kind"))) then
 for _,part in v:GetDescendants() do if part:IsA("BasePart") then hidden[part]=part.LocalTransparencyModifier part.LocalTransparencyModifier=1 end end end end
 handle.CFrame=body[att.Name].WorldCFrame*att.CFrame:Inverse()
 local joint=Instance.new("Weld")
 joint.Name="AccessoryWeld" joint.Part0=handle joint.Part1=body joint.C0=att.CFrame joint.C1=body[att.Name].CFrame joint.Parent=handle
 worn=copy copy.Parent=char
 info.Text="Local try-on active"
 end
 do
 view.Size=U(290,327)
 pill(right,12,447,139,34,category=="Mascots" and "Wear" or "Try on",tryOn)
 pill(right,159,447,139,34,"Remove",function() removeOutfit() info.Text="Preview only" end)
 end
 local function render()
 list:ClearAllChildren() local n=0
 for _,entry in ipairs(items) do
 if (entry.name.." "..entry.obj.Name.." "..entry.kind):lower():find(query:lower(),1,true) then
 local b=label(list,7,n*31,328,30,entry.name,entry==choice and red or white,12,function() show(entry) render() end)
 b.TextTruncate=Enum.TextTruncate.AtEnd
 n+=1 end end
 list.CanvasSize=U(0,n*31)
 if n==0 then label(list,4,0,334,32,folder and "No matches" or "Catalog unavailable",gray,12,nil,true) end
 end
 search:GetPropertyChangedSignal("Text"):Connect(function() query=search.Text list.CanvasPosition=Vector2.zero render() end)
 pill(right,12,489,90,36,"Left",function() angle-=math.pi/4 show(choice) end)
 pill(right,110,489,90,36,"Reset",function() removeOutfit() angle=0 show(nil) render() end)
 pill(right,208,489,90,36,"Right",function() angle+=math.pi/4 show(choice) end)
 render() show(choice)
end
local connections={}
local function listen(signal,fn)
 table.insert(connections,signal:Connect(fn))
end
gui.Destroying:Connect(function()
 for _,conn in ipairs(connections) do conn:Disconnect() end
end)
local moving,contact,base
for i,w in ipairs({keys,viewers}) do
 w.Active=true
 w.InputBegan:Connect(function(e)
 if pointer or moving or drag then return end
 if e.UserInputType==Enum.UserInputType.MouseButton1 or e.UserInputType==Enum.UserInputType.Touch then
 moving=i contact=e
 base=Vector2.new(e.Position.X-w.Position.X.Offset,e.Position.Y-w.Position.Y.Offset)
 w.ZIndex=4
 end end)
end
local function stopPanel()
 if moving then widgets[moving].ZIndex=1 moving=nil contact=nil persist() end
end
listen(input.InputChanged,function(e)
 if moving and (contact==e or (contact.UserInputType==Enum.UserInputType.MouseButton1 and e.UserInputType==Enum.UserInputType.MouseMovement)) then
 local room=hud.AbsoluteSize-widgets[moving].AbsoluteSize
 layoutPrefs[moving*2-1]=math.clamp((e.Position.X-base.X)/math.max(1,room.X),0,1)
 layoutPrefs[moving*2]=math.clamp((e.Position.Y-base.Y)/math.max(1,room.Y),0,1)
 applyLayout()
 end end)
listen(input.InputEnded,function(e)
 if moving and (e==contact or (contact.UserInputType==Enum.UserInputType.MouseButton1 and e.UserInputType==contact.UserInputType)) then stopPanel() end end)
listen(input.WindowFocusReleased,stopPanel)
listen(user.CharacterAdded,function(c)
 task.spawn(function()
 if c:WaitForChild("Humanoid",8) and gui.Parent and user.Character==c then speed(values["Glide speed"] or 0) end
 end)
end)
local DOT=48
local dot=box(dotGui,0,0,DOT,DOT,"100e13",DOT/2,"39343c","TextButton")
dot.Name="MenuDot" dot.Text="" dot.AutoButtonColor=false dot.ZIndex=60
local dotText=label(dot,0,0,DOT,DOT,"M",red,19,nil,true,true)
dotText.Name="DotLabel" dotText.ZIndex=61
local function dotRoom() local v=workspace.CurrentCamera.ViewportSize return math.max(0,v.X-DOT),math.max(0,v.Y-DOT) end
local function applyDot()
 local rx,ry=dotRoom()
 local f,g=layoutPrefs[8],layoutPrefs[9]
 local x,y=rx-14,ry*.42
 if f>=0 then x=rx*f end
 if g>=0 then y=ry*g end
 dot.Position=U(math.clamp(x,0,rx),math.clamp(y,0,ry))
end
local function paintDot()
 local open=w.Open and w.Container.Visible
 dot.BackgroundColor3=C(open and red or "100e13")
 dotText.TextColor3=C(open and "100e13" or red)
end
applyDot() paintDot()
w.Container:GetPropertyChangedSignal("Visible"):Connect(paintDot)
hud:GetPropertyChangedSignal("AbsoluteSize"):Connect(applyDot)
workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(applyDot)
local dotContact,dotStart,dotOrigin,dotMoved=nil,nil,nil,false
local function dotSave()
 local rx,ry=dotRoom()
 layoutPrefs[8]=math.clamp(dot.Position.X.Offset/math.max(1,rx),0,1)
 layoutPrefs[9]=math.clamp(dot.Position.Y.Offset/math.max(1,ry),0,1)
 persist()
end
listen(dot.InputBegan,function(e)
 if e.UserInputType==Enum.UserInputType.MouseButton1 or e.UserInputType==Enum.UserInputType.Touch then
  dotContact=e dotStart=e.Position dotOrigin=dot.Position dotMoved=false
 end
end)
listen(input.InputChanged,function(e)
 if not dotContact then return end
 if e.UserInputType==Enum.UserInputType.MouseMovement then
  if dotContact.UserInputType~=Enum.UserInputType.MouseButton1 then return end
 elseif e.UserInputType==Enum.UserInputType.Touch then
  if e~=dotContact then return end
 else return end
 local d=e.Position-dotStart
 if not dotMoved and d.Magnitude>6 then dotMoved=true end
 if dotMoved then
  local rx,ry=dotRoom()
  dot.Position=U(math.clamp(dotOrigin.X.Offset+d.X,0,rx),math.clamp(dotOrigin.Y.Offset+d.Y,0,ry))
 end
end)
listen(input.InputEnded,function(e)
 if not dotContact or e.UserInputType~=dotContact.UserInputType then return end
 if e.UserInputType~=Enum.UserInputType.MouseButton1 and e.UserInputType~=Enum.UserInputType.Touch then return end
 local moved=dotMoved
 dotContact=nil
 if moved then dotSave() else w:Toggle() end
end)
listen(input.WindowFocusReleased,function()
 if dotContact then dotContact=nil if dotMoved then dotSave() end end
end)
local SDOT=58
local shootDot=box(dotGui,0,0,SDOT,SDOT,"100e13",SDOT/2,"39343c","TextButton")
shootDot.Name="ShootDot" shootDot.Text="" shootDot.AutoButtonColor=false shootDot.ZIndex=62
local shootText=label(shootDot,0,0,SDOT,SDOT,"SHOOT",red,10,nil,true,true)
shootText.Name="ShootLabel" shootText.ZIndex=63
local function shootRoom() local v=workspace.CurrentCamera.ViewportSize return math.max(0,v.X-SDOT),math.max(0,v.Y-SDOT) end
local function applyShootDot()
 local rx,ry=shootRoom()
 local f,g=layoutPrefs[10],layoutPrefs[11]
 local x,y=rx-14,ry*.60
 if f>=0 then x=rx*f end
 if g>=0 then y=ry*g end
 shootDot.Position=U(math.clamp(x,0,rx),math.clamp(y,0,ry))
end
local function paintShootDot(active)
 shootDot.BackgroundColor3=C(active and red or "100e13")
 shootText.TextColor3=C(active and "100e13" or red)
end
applyShootDot() paintShootDot(false)
workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(applyShootDot)
local shootContact,shootStart,shootOrigin,shootMoved,shootHolding=nil,nil,nil,false,false
local function shootSave()
 local rx,ry=shootRoom()
 layoutPrefs[10]=math.clamp(shootDot.Position.X.Offset/math.max(1,rx),0,1)
 layoutPrefs[11]=math.clamp(shootDot.Position.Y.Offset/math.max(1,ry),0,1)
 persist()
end
local function stopHolding()
 if shootHolding then
  shootHolding=false
  paintShootDot(false)
  if momoHoldStop then momoHoldStop() end
 end
end
listen(shootDot.InputBegan,function(e)
 if e.UserInputType==Enum.UserInputType.MouseButton1 or e.UserInputType==Enum.UserInputType.Touch then
  shootContact=e shootStart=e.Position shootOrigin=shootDot.Position shootMoved=false
  if not w.Open and values["Shoot button"]~=false then
   shootHolding=true
   paintShootDot(true)
   if momoHoldStart then momoHoldStart() end
  end
 end
end)
listen(input.InputChanged,function(e)
 if not shootContact then return end
 if e.UserInputType==Enum.UserInputType.MouseMovement then
  if shootContact.UserInputType~=Enum.UserInputType.MouseButton1 then return end
 elseif e.UserInputType==Enum.UserInputType.Touch then
  if e~=shootContact then return end
 else return end
 local d=e.Position-shootStart
 if not shootMoved and d.Magnitude>6 then shootMoved=true end
 if shootMoved and w.Open then
  local rx,ry=shootRoom()
  shootDot.Position=U(math.clamp(shootOrigin.X.Offset+d.X,0,rx),math.clamp(shootOrigin.Y.Offset+d.Y,0,ry))
 end
end)
listen(input.InputEnded,function(e)
 if not shootContact or e.UserInputType~=shootContact.UserInputType then return end
 if e.UserInputType~=Enum.UserInputType.MouseButton1 and e.UserInputType~=Enum.UserInputType.Touch then return end
 shootContact=nil
 if shootHolding then stopHolding() end
 if shootMoved and w.Open then shootSave() end
end)
listen(input.WindowFocusReleased,function()
 if shootContact then shootContact=nil end
 stopHolding()
end)
if saved then local t=saved
 for i=1,11 do
 local v=t[i+4]
 if type(v)=="number" and v>=-1 and v<=1 then layoutPrefs[i]=v end
 end
 applyLayout() applyDot() applyShootDot()
end
local shoot=tab("Shooting","Shot timing","lucide-crosshair")
local playerTab=tab("Player","Movement","lucide-user")
local cosmetics=tab("Cosmetics","Local wardrobe","lucide-shirt")
local settings=tab("Settings","Preferences","lucide-settings")



















local busy=true
local pending=0
local function commit()
 if busy then return end
 pending+=1 local id=pending
 task.delay(.25,function() if gui.Parent and pending==id then autosave() end end)
end
local function toggle(t,k,default)
 if values[k]==nil then values[k]=default end
 t:AddToggle(k,values[k],function(v) values[k]=v commit() end,k)
end
local function slide(t,k,max,default)
 t:AddSlider(k,0,max,values[k] or default,function(n)
 values[k]=n if k=="Glide speed" then speed(n) end commit() end,k)
end
local function reading(t,n,initial)
 local line=text(t.Page,0,0,initial)
 line.Size=U(350,23) line.Name=n line.TextSize=12
end
shoot:AddSection(district and "Straight meter" or "Curved meter")
toggle(shoot,"Auto Green",true)
toggle(shoot,"Square to E",true)
slide(shoot,district and "Green zone aim" or "Target center",100,district and 100 or 74)
slide(shoot,"Lead",75,17)
toggle(shoot,"Shoot button",true)
shoot:AddSection("Fast meter")
toggle(shoot,"Fast meter",true)
slide(shoot,"Meter speed",5,2)
shoot:AddSection("Shot feedback")
reading(shoot,"ShotStatus","Ready  •  Hold E or Square")
if district then
 playerTab:AddSection("Movement")
 slide(playerTab,"Glide speed",120,0)
 playerTab:AddButton("Turn glide off",function() w.Setters["Glide speed"](0) end)
 reading(playerTab,"LiveSpeed","Current speed")
 reading(playerTab,"BallSpeed","Last dribble  —")
end
playerTab:AddSection("Modded build")
toggle(playerTab,"Modded build",false)
slide(playerTab,"Mod height",120,96)
reading(playerTab,"ModHeightInfo","Height")
slide(playerTab,"Mod wingspan",160,104)
reading(playerTab,"ModWingspanInfo","Wingspan")
slide(playerTab,"Mod rating",99,99)
playerTab:AddSection("On-screen panels")
for i,v in ipairs(widgets) do
 playerTab:AddToggle(v.Name,v.Visible,function(on)
 layoutPrefs[i+4]=on and 1 or 0 applyLayout() if not busy then persist() end end,"Panel"..i)
end
local holder=box(cosmetics.Page,0,0,364,280)
draw=function()
 holder:ClearAllChildren()
 wardrobe(holder)
end
cosmetics.PageScroll:GetPropertyChangedSignal("Visible"):Connect(function()
 dock.Visible=cosmetics.PageScroll.Visible and w.CurrentTab==cosmetics
 if dock.Visible then draw() end
 fitDock()
end)
settings:AddSection("Menu")
settings:AddSlider("Menu size",75,135,db.zoom or 100,function(v)
 db.zoom=v fitDock()
 if not busy then writeConfigs() end
end,"MenuScale")
settings:AddButton("Center window",function()
 local s=workspace.CurrentCamera.ViewportSize c.Position=U((s.X-c.AbsoluteSize.X)/2,(s.Y-c.AbsoluteSize.Y)/2)
end)
settings:AddButton("Reset panel positions",function() for i=1,4 do layoutPrefs[i]=-1 end applyLayout() persist() end)
settings:AddSection("Configs")
local options={}
for i,p in ipairs(profiles) do options[i]=p.name end
settings:AddInput("Config name","","Enter name",function(n) draft=n end,"Name")
settings:AddButton("Save config",function()
 local n=draft:match("^%s*(.-)%s*$")
 if n=="" or #n>32 then toast("Configs","Enter a name up to 32 bytes") return end
 local i=table.find(options,n) or #options+1
 options[i]=n profiles[i]={name=n,saved=table.clone(values)}
 selected=i active=i w.Setters.Profile(n)
 if db.start~=0 then db.start=i end
 if writeConfigs() then toast("Saved",n) end
end)
settings:AddDropdown("Selected config",options,options[selected],function(v)
 selected=table.find(options,v) or 1
end,"Profile")
settings:AddButton("Load config",function()
 busy=true active=selected
 local item=profiles[active]
 values=table.clone(item.saved)
 for k,v in pairs({["Auto Green"]=true,["Square to E"]=true,["Lead"]=17,["Green zone aim"]=100,["Target center"]=74,["Glide speed"]=0,["Fast meter"]=true,["Meter speed"]=2,["Modded build"]=false,["Mod height"]=96,["Mod wingspan"]=104,["Mod rating"]=99,["Shoot button"]=true}) do
 if values[k]==nil then values[k]=v end
 if w.Setters[k] then w.Setters[k](values[k]) end end
 draft=item.name w.Setters.Name(draft)
 if db.start~=0 then db.start=active end
 busy=false autosave() toast("Loaded",draft)
end)
settings:AddToggle("Auto-save active config",db.auto,function(v) db.auto=v if not busy then writeConfigs() end end)
settings:AddToggle("Load selected on startup",db.start~=0,function(v) if not busy then db.start=v and selected or 0 writeConfigs() end end)
busy=false
w.SelectedIndex=3 w:OpenTab(cosmetics)
w:RefreshRootSelection()
local meterBoost=1
local fastClient,fastApi,fastShot,fastTrack=nil,nil,nil,nil
local function shootingApi()
 local c=user.Character
 local client=c and c:FindFirstChild("Client")
 local mod=client and client:FindFirstChild("Shooting")
 if not mod then fastClient=nil fastApi=nil return nil end
 if fastClient~=mod then
 fastClient=mod fastApi=nil
 local ok,res=pcall(require,mod)
 if ok and type(res)=="table" then fastApi=res end
 end
 return fastApi
end
listen(game:GetService("RunService").RenderStepped,function()
 local mult=math.clamp(tonumber(values["Meter speed"]) or 2,1,5)
 meterBoost=1
 if not values["Fast meter"] or mult<=1 then return end
 local api=shootingApi()
 local track=api and api.CurrentTrack
 if not track or not track.IsPlaying or not api.ActiveMeter then return end
 meterBoost=mult
 if fastShot==api.ShotId and fastTrack==track then return end
 fastShot=api.ShotId fastTrack=track
 track:AdjustSpeed(track.Speed*mult)
end)
local function refresh()
 local meter=page:FindFirstChild("BallSpeed",true) if meter and ballSpeed then meter.Text=string.format("Last dribble   %.1f studs/s",ballSpeed) end
 local live=page:FindFirstChild("LiveSpeed",true) local h=user.Character and user.Character:FindFirstChildOfClass("Humanoid") if live and h then live.Text=string.format("Current speed   %.1f studs/s",(h.RootPart and h.RootPart.AssemblyLinearVelocity*Vector3.new(1,0,1) or Vector3.zero).Magnitude) end
 local mh=page:FindFirstChild("ModHeightInfo",true) if mh then local n=math.floor(tonumber(values["Mod height"]) or 96) mh.Text=string.format("Height   %d'%d\"   (%d in)",math.floor(n/12),n%12,n) end
 local mw=page:FindFirstChild("ModWingspanInfo",true) if mw then local n=math.floor(tonumber(values["Mod wingspan"]) or 104) mw.Text=string.format("Wingspan   %d'%d\"   (%d in)",math.floor(n/12),n%12,n) end
 local list={}
 for _,p in ipairs(game.Players:GetPlayers()) do
 if p~=user and p:GetAttribute("SpectatingUserId")==user.UserId then table.insert(list,p.DisplayName) end end
 count.Text=tostring(#list)
 if #list>6 then list[6]="+"..(#list-5).." more" end
 names.Text=#list==0 and "No spectators" or table.concat(list,"\n",1,math.min(#list,6))
 names.Size=U(133,math.max(1,math.min(#list,6))*20+6)
 viewers.Size=U(154,names.Size.Y.Offset+40)
 bind.Text=values["Square to E"] and "E / Square" or "E"
 if shootDot then shootDot.Visible=values["Shoot button"]~=false end
end
local frames,elapsed=0,0
listen(game:GetService("RunService").RenderStepped,function(dt)
 frames+=1 elapsed+=dt
 if elapsed>=.6 then
 local ping="—"
 pcall(function() ping=tostring(math.round(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())) end)
 stats.Text=string.format("%d FPS   •   %s ms   •   %.1f ms   •   %s",math.round(frames/elapsed),ping,1000*elapsed/frames,os.date("%H:%M"))
 frames=0 elapsed=0 refresh()
 end end)
refresh()
toast("Configs",active>0 and profiles[active].name.." loaded" or "Default settings")
toast("Keybinds","Shoot with "..bind.Text)
local modKeys={"CloseShot","Layup","Dunk","PostControl","MidRange","Three","Handle","Pass","Speed","Vertical","Strength","PerimD","Steal","Block","Rebound","Stamina","InteriorD"}
local modOrig=nil
local modTick=0
local function setAttr(inst,k,v) if inst and inst:GetAttribute(k)~=v then inst:SetAttribute(k,v) end end
local function modBuildRef()
 local d=user:FindFirstChild("Data")
 return d and d:FindFirstChild("Build")
end
local function modSnapshot()
 local p={}
 for k,v in pairs(user:GetAttributes()) do
 if k:sub(1,2)=="R_" or k=="OVR" or k=="BuildArch" or k=="BuildLabel" then p[k]=v end
 end
 local b={}
 local bd=modBuildRef()
 if bd then for k,v in pairs(bd:GetAttributes()) do b[k]=v end end
 local char=user.Character
 return {p=p,b=b,scale=char and char:GetScale() or nil}
end
local function modRestore()
 if not modOrig then return end
 local saved=modOrig modOrig=nil
 for k,v in pairs(saved.p) do setAttr(user,k,v) end
 local bd=modBuildRef()
 if bd then for k,v in pairs(saved.b) do setAttr(bd,k,v) end end
 local char=user.Character
 if char and saved.scale then pcall(function() char:ScaleTo(saved.scale) end) end
end
local function modApply(H,W,R)
 local parts={}
 for i=1,#modKeys do parts[i]=tostring(R) end
 local arch="X:"..table.concat(parts,",")
 for _,k in ipairs(modKeys) do setAttr(user,"R_"..k,R) end
 setAttr(user,"R_Height",H) setAttr(user,"R_Wingspan",W)
 setAttr(user,"OVR",R) setAttr(user,"BuildArch",arch)
 setAttr(user,"BuildLabel",tostring(user:GetAttribute("BuildPos") or "PG").." | MODDED")
 local bd=modBuildRef()
 if bd then
 for _,k in ipairs(modKeys) do setAttr(bd,k,R) end
 setAttr(bd,"Height",H) setAttr(bd,"Wingspan",W)
 setAttr(bd,"Archetype",arch) setAttr(bd,"Placeholder",false)
 end
 local char=user.Character
 if char and char:FindFirstChildOfClass("Humanoid") then
 local target=1.6159*H/72
 if math.abs(char:GetScale()-target)>.002 then pcall(function() char:ScaleTo(target) end) end
 end
end
listen(game:GetService("RunService").Heartbeat,function()
 local now=os.clock()
 if now-modTick<0.15 then return end
 modTick=now
 if values["Modded build"] and not preview then
 if not modOrig then modOrig=modSnapshot() end
 local H=math.clamp(math.floor(tonumber(values["Mod height"]) or 96),48,120)
 local W=math.clamp(math.floor(tonumber(values["Mod wingspan"]) or 104),0,200)
 local R=math.clamp(math.floor(tonumber(values["Mod rating"]) or 99),25,99)
 modApply(H,W,R)
 elseif modOrig then modRestore() end
end)
gui.Destroying:Connect(modRestore)
local cas=game:GetService("ContextActionService")
local action="MomoSquareShoot"
local armed,square,previous,lastAttempt,needReset=false,false,nil,0,false
local function statusShot(msg)
 timingStatus=msg
 local l=page:FindFirstChild("ShotStatus",true)
 if l then l.Text=msg end
end
local function activeGame()
 if input:GetFocusedTextBox() then return false end
 if isMobile then return true end
 return (game.GameId==10773022827 or game.PlaceId==113576917046506) and not input:GetFocusedTextBox() and isrbxactive()
end
local function tempoHook(v)
 local ok,env=pcall(function() return getrenv and getrenv() or nil end)
 local hook=ok and env and env._G and env._G.IB_TempoShoot
 if type(hook)=="function" then pcall(hook,v) return true end
 return false
end
local function releaseShot()
 lastAttempt=os.clock()
 tempoHook(false)
 if type(keyrelease)=="function" then pcall(keyrelease,69) end
 pcall(function() game:GetService("VirtualInputManager"):SendKeyEvent(false,Enum.KeyCode.E,false,game) end)
end
momoStatusShot=statusShot
momoHoldStart=function()
 if not activeGame() then return false end
 if tempoHook(true) then statusShot("Holding shoot - release at green") end
 return true
end
momoHoldStop=function()
 tempoHook(false)
end
gui.Destroying:Connect(function() pcall(function() tempoHook(false) end) end)
local function finish()
 armed=false previous=nil
 if square then square=false if type(keyrelease)=="function" then pcall(keyrelease,69) end end
end
local function begin()
 armed=true previous=nil
 statusShot("Waiting for meter")
end
listen(input.InputBegan,function(e)
 if e.KeyCode==Enum.KeyCode.E and values["Auto Green"] and activeGame() then begin() end
end)
listen(input.InputEnded,function(e)
 if e.KeyCode==Enum.KeyCode.E then armed=false previous=nil end
end)
cas:BindActionAtPriority(action,function(_,state)
 if state==Enum.UserInputState.Begin then
 if not values["Auto Green"] or not values["Square to E"] or not activeGame() or type(keypress)~="function" then return Enum.ContextActionResult.Pass end
 square=true begin() pcall(keypress,69)
 elseif square then
 if state==Enum.UserInputState.End or state==Enum.UserInputState.Cancel then finish() end
 else return Enum.ContextActionResult.Pass end
 return Enum.ContextActionResult.Sink
end,false,3001,Enum.KeyCode.ButtonX)
gui.Destroying:Connect(function() cas:UnbindAction(action) finish() end)
listen(input.WindowFocusReleased,finish)
listen(game:GetService("RunService").RenderStepped,function(dt)
 if not values["Auto Green"] or not activeGame() then if armed then finish() end previous=nil return end
 if not district then
 local meter=user.PlayerGui:FindFirstChild("ShotMeter")
 if not meter or not meter.Enabled then if armed then finish() end previous=nil needReset=false return end
 local found=false
 for _,a in ipairs(meter:GetChildren()) do
 if a:IsA("ImageLabel") and math.abs(a.Size.X.Scale-.14028)<.015 then
 found=true
 local pos=100*(a.Position.X.Scale-0.27333334)/0.45277778
 if needReset then
  if pos<12 then needReset=false previous=nil end
  return end
 if not armed then
  if previous==nil or pos<12 then armed=true previous=nil statusShot("Meter live") else previous=pos return end
 end
 local step=previous and pos-previous or 0
 local target=values["Target center"] or 74
 local prediction=pos+step*(values["Lead"] or 17)/math.max(1,dt*1000)
 if armed and step>0 and step<18*meterBoost and prediction>=target-step*.5 then
 armed=false square=false previous=nil needReset=true releaseShot()
 statusShot(string.format("Sent at %.1f%%   -   Target %d%%",pos,target))
 return end
 previous=pos return end end
 if not found then previous=nil end
 return
 end
 local char=user.Character
 local part=char and char:FindFirstChild("HumanoidRootPart")
 local meter=part and part:FindFirstChild("StraightMeter")
 local frame=meter and meter.Enabled and meter:FindFirstChild("Frame")
 if not frame then if armed then finish() end previous=nil needReset=false return end
 local tip=frame:FindFirstChild("Tip")
 local zone=frame:FindFirstChild("Green")
 if not tip or not zone or zone.Size.Y.Scale<=0 then if armed then finish() end previous=nil needReset=false return end
 local pos=100*(1-tip.Position.Y.Scale)
 if needReset then
  if pos<12 then needReset=false previous=nil end
  return end
 if not armed then
  if previous==nil or pos<12 then armed=true previous=nil statusShot("Meter live") else previous=pos return end
 end
 local target=100*(1-zone.Position.Y.Scale-zone.Size.Y.Scale*(1-zone.AnchorPoint.Y-(values["Green zone aim"] or 100)/100))
 local step=previous and pos-previous or 0
 local prediction=pos+step*(values["Lead"] or 17)/math.max(1,dt*1000)
 if armed and (step>0 or (pos>=99.9 and previous)) and step<20*meterBoost and (prediction>=target-step*.5 or pos>=99.9) then
 armed=false square=false previous=nil needReset=true releaseShot()
 statusShot(string.format("Sent at %.1f%%   -   Green target %.1f%%",pos,target))
 return end
 previous=pos
end)
end
basketball()
