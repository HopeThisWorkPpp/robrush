-- [[ luacid.dev ]] v0.2.16 decompiled at 2026-12-12T20:44:24Z
-- Luau bytecode version: 14 | Luau type version: 3
--!optimize 1
local bool1 = false
local SandsStyle = require(game:GetService("ReplicatedStorage"):WaitForChild("RobRushUI"):WaitForChild("SandsStyle"))

local Players: Players = game:GetService("Players")
local ReplicatedStorage: ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService: RunService = game:GetService("RunService")
local UserInputService: UserInputService = game:GetService("UserInputService")

local LocalPlayer: Player = Players.LocalPlayer
local TouchEnabled = game:GetService("UserInputService").TouchEnabled

if TouchEnabled then
    if game.PlaceId == 134478737307892 or game.PlaceId == 106029229464386 then
        bool1 = true
    elseif game.PlaceId == 0 then
        TouchEnabled = game:GetService("RunService"):IsStudio()

        if TouchEnabled then
            if workspace:GetAttribute("LSTouchRehearsal") == true then
                bool1 = true
            else
                TouchEnabled = false
            end
        end
    else
        TouchEnabled = false
    end
end

if bool1 then
    TouchEnabled = ReplicatedStorage:WaitForChild("RR_CityTouchContext")
end

local var1 = TouchEnabled and require(TouchEnabled)

local Hud = require(ReplicatedStorage:WaitForChild("RobRushWeapons"):WaitForChild("Hud"))
local RobRushCharacter: Instance = ReplicatedStorage:WaitForChild("RobRushCharacter")
local Roles = require(RobRushCharacter:WaitForChild("Roles"))
local AnimationIds = require(RobRushCharacter:WaitForChild("AnimationIds"))
local CharacterEvent: Instance = RobRushCharacter:WaitForChild("CharacterEvent")
local img = Hud.img
local colors = Hud.colors
local white = colors.white
local dark = colors.dark
local lime = colors.lime
local _red = colors.red
local font: Font = Font.new(Hud.font.Family, Enum.FontWeight.Bold, Enum.FontStyle.Italic)
local root = Hud.root
local CIVILIAN = Roles.CIVILIAN
local CRIMINAL = Roles.CRIMINAL
local POLICE = Roles.POLICE
local G: Enum.KeyCode = Enum.KeyCode.G
local Q: Enum.KeyCode = Enum.KeyCode.Q
local F: Enum.KeyCode = Enum.KeyCode.F

local police = SandsStyle.police
local tbl1: {Bar_Eclipse: {number}, Bg_Ellipse: {number}, Cry: {number}, GiveUp: {number}, Watch: {number}} = {
    Bg_Ellipse = { 187, 0, 171, 171 },
    Bar_Eclipse = { 361, 0, 134, 134 },
    Cry = { 635, 0, 119, 117 },
    GiveUp = { 856, 0, 125, 104 },
    Watch = { 103, 187, 83, 69 }
}

local function new(className: string, arg1, Parent): Instance -- Luacid: Inlined by compiler; 27 call sites recovered
    local instance: Instance = Instance.new(className)
    for value, value2 in arg1 do
        instance[value] = value2
    end

    instance.Parent = Parent
    return instance
end

local function pimg(str1: string, arg1, arg2)
    local var2 = tbl1[str1]
    local var3 = new("ImageLabel", {
        BackgroundTransparency = 1,
        Image = police,
        ImageRectOffset = Vector2.new(var2[1], var2[2]),
        ImageRectSize = Vector2.new(var2[3], var2[4])
    }, arg2)
    for value, value2 in arg1 do
        var3[value] = value2
    end

    return var3
end

local function text(arg1, arg2) -- Luacid: Inlined by compiler; 11 call sites recovered
    local var2 = new("TextLabel", { BackgroundTransparency = 1, FontFace = Hud.font, TextColor3 = white, TextSize = 16 }, arg2)
    for value, value2 in arg1 do
        var2[value] = value2
    end

    return var2
end

local function keyCap(text2: string, bool2: boolean, arg1, arg2: Instance)
    local var2 = img("Bg_Hint", { Size = UDim2.fromOffset(18.6, 20.4), ImageColor3 = white, ImageTransparency = 0.3 }, arg2)
    for value, value2 in arg1 do
        var2[value] = value2
    end

    text(
        {
            Size = UDim2.fromScale(1, 1),
            TextSize = 14,
            Text = text2,
            TextTransparency = 0.2,
            ZIndex = var2.ZIndex + 1
        },
        var2
    )

    if bool2 then
        img("hold", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0, 1),
            Size = UDim2.fromOffset(16, 8),
            ImageColor3 = white,
            ZIndex = var2.ZIndex + 1
        }, var2)
    end
    if not var1 then
        return var2
    end

    local function mode() -- Luacid: Inlined by compiler; 1 call site recovered
        var2.Visible = not var1.active()
    end

    var1.Changed:Connect(mode)
    mode()
    return var2
end

local var2: Instance = new("Frame", {
    Name = "BecomeRobber",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 1, -75),
    Size = UDim2.fromOffset(212, 36),
    Visible = false,
    ZIndex = 4
}, root)
local var3 = img("BgSmall_Base_Pc", { Size = UDim2.fromScale(1, 1), ImageColor3 = dark, ImageTransparency = 0.5, ZIndex = 4 }, var2)

local var4: Instance = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(0, 1), ClipsDescendants = true, ZIndex = 5 }, var2)
img(
    "BgSmall_Base_Pc",
    {
        Size = UDim2.fromOffset(212, 36),
        ImageColor3 = lime,
        ImageTransparency = 0.3,
        ZIndex = 5
    },
    var4
)
keyCap("G", true, { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), ZIndex = 6 }, var2)

local var5: Instance = new("ImageLabel", {
    BackgroundTransparency = 1,
    Image = SandsStyle.roles,
    ImageRectOffset = Vector2.zero,
    ImageRectSize = Vector2.new(44, 64),
    ScaleType = Enum.ScaleType.Fit,
    ImageColor3 = white,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromOffset(191.8, 18),
    Size = UDim2.fromOffset(24, 24),
    ZIndex = 6
}, var2)
local var6: Instance = text({
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.fromOffset(36, 18),
    Size = UDim2.fromOffset(140, 30),
    Text = string.upper(Roles.TEXT.mask),
    TextSize = 22,
    TextScaled = true,
    TextWrapped = false,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 6
}, var2)
new("UITextSizeConstraint", { MaxTextSize = 22 }, var6)
local var7: Instance = new("Frame", {
    Name = "RoleButtons",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 1, -90.7),
    Size = UDim2.fromOffset(70, 86.5),
    ZIndex = 4
}, root)
local function roundButton(str1: string, str2: string, num1: number, str3: string, bool2: boolean)
    local frame = new(
        "Frame",
        {
            Name = str1,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Visible = false,
            ZIndex = 4
        },
        var7
    )
    local ring = pimg("Bar_Eclipse", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0, 27.2),
        Size = UDim2.fromOffset(54, 54),
        ImageColor3 = lime,
        ImageTransparency = 1,
        ZIndex = 4
    }, frame)
    local bg = img("BgSmall_Base_Pc", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0, 27.2),
        Size = UDim2.fromOffset(54, 54),
        ImageColor3 = dark,
        ImageTransparency = 0.6,
        SliceScale = 1.2,
        ZIndex = 5
    }, frame)
    local icon = pimg(str2, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(num1, num1),
        ScaleType = Enum.ScaleType.Fit,
        ImageColor3 = white,
        ZIndex = 6
    }, bg)
    local timer = text({ Size = UDim2.fromScale(1, 1), TextSize = 24, FontFace = font, Text = "", Visible = false, ZIndex = 7 }, bg)
    keyCap(str3, bool2, { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 69.2), ZIndex = 6 }, frame)
    return { frame = frame, ring = ring, bg = bg, icon = icon, timer = timer }
end
local tbl2 = roundButton("Surrender", "GiveUp", 50.3, "Q", false)
local tbl3 = roundButton("SurrenderOrder", "Cry", 46, "Q", true)

local var8: Instance = new("Frame", {
    Name = "ArrestPanel",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 1, -102),
    Size = UDim2.fromOffset(314, 96),
    Visible = false,
    ZIndex = 3
}, root)
img(
    "BgSmall_Base_Pc",
    {
        Size = UDim2.fromScale(1, 1),
        ImageColor3 = dark,
        ImageTransparency = 0.5,
        SliceScale = 0.6,
        ZIndex = 3
    },
    var8
)
pimg("Watch", {
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.fromOffset(8, 24),
    Size = UDim2.fromOffset(31, 26),
    ImageColor3 = white,
    ZIndex = 4
}, var8)
text({
    Position = UDim2.fromOffset(46, 8),
    Size = UDim2.fromOffset(200, 32),
    Text = Roles.TEXT.arrestTitle,
    TextSize = 28,
    FontFace = font,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 4
}, var8)
local var9: Instance = text({
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -8, 0, 8),
    Size = UDim2.fromOffset(90, 32),
    Text = "",
    TextSize = 28,
    TextXAlignment = Enum.TextXAlignment.Right,
    ZIndex = 4
}, var8)
local var10: Instance = new(
    "Frame",
    {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(8, 46),
        Size = UDim2.new(1, -16, 0, 42),
        ZIndex = 4
    },
    var8
)
img("BgSmall_Base_Pc", { Size = UDim2.fromScale(1, 1), ImageColor3 = lime, SliceScale = 0.6, ZIndex = 4 }, var10)
local var11 = img(
    "BgSmall_Base_Pc",
    {
        Size = UDim2.fromScale(0, 1),
        ImageColor3 = dark,
        ImageTransparency = 0.78,
        SliceScale = 0.6,
        ZIndex = 5
    },
    var10
)
text({ Size = UDim2.fromScale(1, 1), Text = Roles.TEXT.surrender, TextSize = 24, TextColor3 = dark, ZIndex = 6 }, var10)
keyCap("F", true, { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 3), ZIndex = 6 }, var10)
new(
    "UIStroke",
    { Thickness = 1, Color = dark, Transparency = 0.5 },
    (text({
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 0, -6),
        Size = UDim2.fromOffset(560, 22),
        TextSize = 16,
        Text = Roles.TEXT.releaseIn,
        ZIndex = 4
    }, var8))
)
local var12: Instance = new("Frame", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 0, -34),
    Size = UDim2.fromOffset(200, 30),
    ZIndex = 4
}, var8)
keyCap("G", false, { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), ZIndex = 6 }, var12)
local var13: Instance = text({
    Position = UDim2.fromOffset(44, 0),
    Size = UDim2.new(1, -44, 1, 0),
    Text = "Offer Bribe",
    TextSize = 18,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 5
}, var12)
new("UIStroke", { Thickness = 1, Color = dark, Transparency = 0.5 }, var13)

local function dollars(arg1) -- Luacid: Inlined by compiler; 1 call site recovered
    return "$" .. tostring(math.floor(arg1)):reverse():gsub("(%d%d%d)", "%1."):reverse():gsub("^%.", "")
end

local var14: Instance = new("Frame", {
    Name = "RoleProgress",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 1, -182),
    Size = UDim2.fromOffset(200, 6),
    Visible = false,
    ZIndex = 4
}, root)
img("BgSmall_Base_Pc", {
    Position = UDim2.fromOffset(-1, -1),
    Size = UDim2.new(1, 2, 1, 2),
    ImageColor3 = dark,
    ImageTransparency = 0.6,
    SliceScale = 0.3,
    ZIndex = 4
}, var14)
local var15 = img("BgSmall_Base_Pc", { Size = UDim2.fromScale(0, 1), ImageColor3 = white, SliceScale = 0.3, ZIndex = 5 }, var14)
local var16: Instance = text({
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 0, -6),
    Size = UDim2.fromOffset(214, 35),
    Text = "",
    TextSize = 18,
    ZIndex = 5
}, var14)
new("UIStroke", { Thickness = 1, Color = dark, Transparency = 0.5 }, var16)
local var17: Instance = text({
    Name = "RoleTip",
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 1, -232),
    Size = UDim2.fromOffset(900, 24),
    TextSize = 18,
    RichText = true,
    Text = "",
    TextTransparency = 1,
    ZIndex = 6
}, root)

local var18: Instance = new("UIStroke", { Thickness = 1, Color = dark, Transparency = 1 }, var17)
local num1 = 0
local var19 = nil
local num2 = 0
local function showTip(Text, arg1) -- Luacid: unused: defined but never referenced
    local now = os.clock()
    if Text == var19 and now < num1 then
        num1 = math.max(num1, now + (arg1 or 3))
        return
    end
    var19 = Text
    num2 = now
    var17.Text = Text
    num1 = now + (arg1 or 3)
end
local tipped = Roles.tipped

local function func1(Text) -- Luacid: Inlined by compiler; 1 call site recovered
    local now = os.clock()
    if Text == var19 and now < num1 then
        num1 = math.max(num1, now + 3)
        return
    end
    var19 = Text
    num2 = now
    var17.Text = Text
    num1 = now + 3
end

tipped:Connect(func1)

local var20 = nil
local var21 = nil
local var22 = nil
local num3 = -99
local num4 = 0
local function myChar() -- Luacid: Inlined by compiler; 5 call sites recovered
    local Character = LocalPlayer.Character
    local var23 = Character and Character:FindFirstChildOfClass("Humanoid")
    if Character and var23 and var23.Health > 0 then
        return Character, var23
    end
end

local function canMask(): boolean
    local var23, _ = myChar()

    if not var23 or Roles.of(LocalPlayer) ~= CIVILIAN or LocalPlayer:GetAttribute("RRDetainedUntil") then
        return false
    end

    if LocalPlayer:GetAttribute("RRMenuOpen") then
        return false
    end

    local RRState = var23:GetAttribute("RRState")
    return RRState == nil or RRState == "Hidden"
end

local var23 = (setmetatable({}, { __mode = "k" }))
local num5 = 0
local function maskTracks()
    local Character = LocalPlayer.Character
    local var24 = Character and Character:FindFirstChildOfClass("Humanoid")
    local var25 = var24 and var24:FindFirstChildOfClass("Animator")
    if not var25 then
        return nil
    end

    local var26 = var23[Character]
    if var26 then
        return var26
    end

    local result = ({})
    for value, value2 in {
        into = "Man_In_To_Bag",
        hold = "Man_Idle_Bag",
        on = "Man_Out_To_Idle",
        off = "Man_Out_To_Idle_NoMask"
    } do
        if not AnimationIds[value2] then
            continue
        end

        local animation: Animation = Instance.new("Animation")
        animation.AnimationId = "rbxassetid://" .. tostring(AnimationIds[value2])
        local animationResult = var25:LoadAnimation(animation)
        animationResult.Priority = Enum.AnimationPriority.Action2
        animationResult.Looped = value == "hold"
        result[value] = animationResult
    end

    var23[Character] = result
    return result
end

local function trackLen(arg1, arg2) -- Luacid: Inlined by compiler; 2 call sites recovered
    if arg1 and arg1.Length > 0 then
        arg2 = arg1.Length or arg2
    end

    return arg2
end

local function maskAnimStart()
    local Character = LocalPlayer.Character
    local var24 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if not var24 or var24.SeatPart then
        return
    end

    local var25 = maskTracks()
    if not (var25 and var25.into) then
        return
    end

    num5 += 1
    local num6 = num5
    Character:SetAttribute("RRMasking", true)
    for _, value in { "on", "off" } do
        if var25[value] and var25[value].IsPlaying then
            var25[value]:Stop(0.1)
        end
    end

    var25.into:Play(0.15)

    task.delay(math.max(0.05, trackLen(var25.into, 0.67) - 0.12), function()
        if num5 == num6 and var20 and var25.hold then
            var25.hold:Play(0.12)
        end
    end)
end

local function maskAnimEnd(arg1)
    local Character = LocalPlayer.Character
    local var24 = Character and var23[Character]
    if not (var24 and Character:GetAttribute("RRMasking")) then
        return
    end

    num5 += 1
    local num6 = num5
    for _, value in { "into", "hold" } do
        if var24[value] and var24[value].IsPlaying then
            var24[value]:Stop(0.15)
        end
    end

    local var25 = arg1 and var24[arg1]
    if var25 then
        var25:Play(0.12)
    end

    local delay = task.delay
    local var26 = if var25 then math.max(0.1, trackLen(var25, 1.17) - 0.15) or 0 else 0

    delay(var26, function()
        if num5 ~= num6 then
            return
        end

        if var25 then
            var25:Stop(0.25)
        end

        if Character.Parent then
            Character:SetAttribute("RRMasking", nil)
        end
    end)
end

local function cancelMask() -- Luacid: Inlined by compiler; 6 call sites recovered
    if not var20 then
        return
    end

    var20 = nil
    CharacterEvent:FireServer("maskcancel")
    local Character = LocalPlayer.Character
    local RRState = Character and Character:GetAttribute("RRState")
    maskAnimEnd(if RRState == nil or RRState == "Hidden" then "off" else nil)
end

local function startMask() -- Luacid: Inlined by compiler; 3 call sites recovered
    if canMask() and not var20 then
        var20 = os.clock()
        CharacterEvent:FireServer("maskstart")
        maskAnimStart()
    end
end
local RRTutorialMaskInput: BindableEvent = Instance.new("BindableEvent")
RRTutorialMaskInput.Name = "RRTutorialMaskInput"
RRTutorialMaskInput.Event:Connect(function(arg1)
    if not arg1 then
        cancelMask()
    elseif LocalPlayer:GetAttribute("RRTutorialStep") == "mask" then
        startMask()
    end
end)

RRTutorialMaskInput.Parent = script.Parent
UserInputService.WindowFocusReleased:Connect(cancelMask)
local _RR_Pad = require(game:GetService("ReplicatedStorage"):WaitForChild("RR_Pad"))
local function roleDown(arg1)
    if arg1 == Enum.KeyCode.ButtonL3 and LocalPlayer:GetAttribute("RRTutorialStep") == "mask" then
        startMask()
        return
    end
    if arg1 == G then
        local var24, _ = myChar()

        if var24 and var24:GetAttribute("RRState") == "Arrested" then
            CharacterEvent:FireServer("bribe")
            return
        end

        startMask()
        return
    end

    if arg1 ~= Q then
        if arg1 == F then
            local var24, _ = myChar()

            if var24 and var24:GetAttribute("RRState") == "Arrested" then
                var22 = os.clock()
            end
        end

        return
    end

    local var24, var25 = myChar()

    if not var24 or var25.SeatPart then
        return
    end

    local RRState = var24:GetAttribute("RRState")
    local var26 = Roles.of(LocalPlayer)
    if var26 == POLICE then
        if RRState == nil then
            var21 = os.clock()
        end

        return
    end

    if RRState == "Surrender" then
        if var24:GetAttribute("ArrestingSince") then
            return
        end

        CharacterEvent:FireServer("surrender", false)
        num3 = os.clock()
        return
    end

    if RRState ~= nil or var26 ~= CRIMINAL then
        return
    end

    if os.clock() - num3 < Roles.SURRENDER_COOLDOWN then
        func1(Roles.TEXT.cooldown)
        return
    end

    CharacterEvent:FireServer("surrender", true)
end

local function roleUp(arg1) -- Luacid: Inlined by compiler; 4 call sites recovered
    if arg1 == G or arg1 == Enum.KeyCode.ButtonL3 then
        if var20 then
            var20 = nil
            CharacterEvent:FireServer("maskcancel")
            local Character = LocalPlayer.Character
            local RRState = Character and Character:GetAttribute("RRState")
            maskAnimEnd(if RRState == nil or RRState == "Hidden" then "off" else nil)
        end
    else
        if arg1 == Q then
            var21 = nil
            return
        end

        if arg1 == F then
            var22 = nil
        end
    end
end

UserInputService.InputBegan:Connect(function(input: InputObject, gameProcessedEvent: boolean)
    if not gameProcessedEvent then
        roleDown(
            require(game:GetService("ReplicatedStorage"):WaitForChild("RobRushSettings")).wrap(input, "Mask", "Surrender").KeyCode
        )
    end
end)

UserInputService.InputEnded:Connect(function(input: InputObject)
    roleUp(
        require(game:GetService("ReplicatedStorage"):WaitForChild("RobRushSettings")).wrap(input, "Mask", "Surrender").KeyCode
    )
end)

if var1 then
    var1.target(var2, function()
        roleDown(G)
    end, function()
        roleUp(G)
    end)

    var1.target(tbl2.frame, function()
        roleDown(Q)
    end)

    var1.target(tbl3.frame, function()
        roleDown(Q)
    end, function()
        roleUp(Q)
    end)

    var1.target(var10, function()
        roleDown(F)
    end, function()
        roleUp(F)
    end)

    var1.target(var12, function()
        roleDown(G)
    end)

    local function caption(frame: Instance, text2: string): Instance
        return text({
            Name = "TouchCaption",
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 55),
            Size = UDim2.fromOffset(110, 22),
            Text = text2,
            TextSize = 15,
            TextStrokeTransparency = 0.45,
            ZIndex = 7
        }, frame)
    end

    local var24: Instance = caption(tbl3.frame, "Hold to order")
    local var25: Instance = caption(tbl2.frame, "Surrender")
    local textLabel = var10:FindFirstChildOfClass("TextLabel")
    local textLabelText = textLabel and textLabel.Text

    local RRCityTouchRoles: ScreenGui = Instance.new("ScreenGui")
    RRCityTouchRoles.Name = "RRCityTouchRoles"
    RRCityTouchRoles.ResetOnSpawn = false
    RRCityTouchRoles.DisplayOrder = Hud.gui.DisplayOrder + 1
    RRCityTouchRoles.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
    RRCityTouchRoles.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
    RRCityTouchRoles.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    RRCityTouchRoles.Enabled = false
    RRCityTouchRoles.Parent = LocalPlayer:WaitForChild("PlayerGui")
    local SafeArea: Frame = Instance.new("Frame")
    SafeArea.Name = "SafeArea"
    SafeArea.BackgroundTransparency = 1
    SafeArea.Size = UDim2.fromScale(1, 1)
    SafeArea.Parent = RRCityTouchRoles
    local tbl4 = ({})
    for _, value in { var2, var7, var8 } do
        local RoleTouchScale: UIScale = Instance.new("UIScale")
        RoleTouchScale.Name = "RoleTouchScale"
        RoleTouchScale.Parent = value
        local tbl5 = {
            scale = RoleTouchScale,
            size = value.Size,
            pos = value.Position,
            anchor = value.AnchorPoint
        }
        tbl4[value] = tbl5
    end
    local Text = var6.Text
    local Size = var6.Size
    local Position = var6.Position
    local TextXAlignment = var6.TextXAlignment
    local imageLabel = var4:FindFirstChildOfClass("ImageLabel")
    local imageLabelSize = imageLabel and imageLabel.Size

    local success, result = pcall(function()
        local LS_TouchInput = ReplicatedStorage:FindFirstChild("LS_TouchInput")
        return LS_TouchInput and require(LS_TouchInput)
    end)
    local var26 = if success then result or nil else nil
    local uiScale = root:FindFirstChildOfClass("UIScale")
    local Position2 = var14.Position
    local Position3 = var17.Position

    local tbl5 = {
        color = var3.ImageColor3,
        alpha = var3.ImageTransparency,
        text = var6.TextColor3,
        font = var6.FontFace,
        scaled = var6.TextScaled,
        size = var6.TextSize,
        fill = imageLabel and imageLabel.ImageColor3,
        fillAlpha = imageLabel and imageLabel.ImageTransparency
    }
    local font2: Font = Font.new(Hud.font.Family, Enum.FontWeight.Bold)
    local function layout()
        local var27 = var1.active()
        RRCityTouchRoles.Enabled = var27
            and Hud.gui.Enabled
            and not (LocalPlayer:GetAttribute("RRMenuOpen")
                or LocalPlayer:GetAttribute("RRCityMapOpen")
                or game:GetService("GuiService").MenuIsOpen
                or UserInputService:GetFocusedTextBox())
        local num6 = math.clamp(math.round(SafeArea.AbsoluteSize.X * 0.1), 36, 78)
        local num7 = math.max(8, (var26 and var26.dockDepth or 0) + 6)
        for value, value2 in tbl4 do
            if var27 then
                value.Parent = SafeArea
                value.AnchorPoint = Vector2.new(0.5, 1)
                value2.scale.Scale = if value == var2 then 1 else 0.82
                local new2 = UDim2.new
                local num8 = 0.5
                local num9 = 0
                local num10 = 1
                local num11 = if value == var8 then math.max(78, num7) or num7 else num7
                value.Position = new2(num8, num9, num10, -num11)
            else
                value.Parent = root
                value.AnchorPoint = value2.anchor
                value.Position = value2.pos
                value.Size = value2.size
                value2.scale.Scale = 1
            end
        end
        if var27 then
            var7.Size = UDim2.fromOffset(70, 77)
            local var28 = var2
            var28.Size = UDim2.fromOffset(math.min(176, math.max(146, num6 * 2 + 20)), 44)
        end

        local num8 = (num7 + 64) / math.max(0.01, uiScale and uiScale.Scale or 1)
        var14.Position = var27 and UDim2.new(0.5, 0, 1, -math.max(182, num8 + 14)) or Position2
        var17.Position = var27 and UDim2.new(0.5, 0, 1, -math.max(232, num8 + 64)) or Position3
        var3.ImageColor3 = var27 and lime or tbl5.color
        var3.ImageTransparency = if var27 then 0 else tbl5.alpha
        var6.TextColor3 = var27 and dark or tbl5.text
        var6.FontFace = var27 and font2 or tbl5.font
        var6.TextScaled = not var27 and tbl5.scaled
        var6.TextSize = if var27 then 18 else tbl5.size
        if imageLabel then
            imageLabel.ImageColor3 = var27 and lime or tbl5.fill
            imageLabel.ImageTransparency = if var27 then 0 else tbl5.fillAlpha
        end
        var5.Visible = not var27
        var6.Text = if var27 then "Hold to mask" else Text
        var6.TextXAlignment = var27 and Enum.TextXAlignment.Center or TextXAlignment
        var6.Position = var27 and UDim2.new(0, 4, 0.5, 0) or Position
        var6.Size = var27 and UDim2.new(1, -8, 1, 0) or Size
        if imageLabel then
            imageLabel.Size = var27 and var2.Size or imageLabelSize
        end

        local var28 = var25
        var24.Visible = var27
        var28.Visible = var27
        if textLabel then
            textLabel.Text = if var27 then "Hold to give up" else textLabelText
        end
    end

    var1.Changed:Connect(layout)
    SafeArea:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout)
    Hud.gui:GetPropertyChangedSignal("Enabled"):Connect(layout)
    if var26 and var26.DockChanged then
        var26.DockChanged.Event:Connect(layout)
    end

    if uiScale then
        uiScale:GetPropertyChangedSignal("Scale"):Connect(layout)
    end

    layout()
end
CharacterEvent.OnClientEvent:Connect(function(arg1, arg2)
    if arg1 == "ordered" and arg2 then
        num4 = os.clock()
        return
    end

    if arg1 ~= "arrested" or arg2 ~= LocalPlayer then
        return
    end

    local arrestDesc = Roles.TEXT.arrestDesc
    local now = os.clock()
    if arrestDesc == var19 and now < num1 then
        num1 = math.max(num1, now + 6)
        return
    end
    var19 = arrestDesc
    num2 = now
    var17.Text = arrestDesc
    num1 = now + 6
end)

local tbl4 = ({})

local tbl5: {LSDoor: boolean, RRArrest: boolean, RRDoorUse: boolean, RRGatePrompt: boolean, RRGetOut: boolean, RRImprison: boolean, RRRelease: boolean, RRTrunkPrompt: boolean, RRVanPrompt: boolean} = {
    RRVanPrompt = true,
    RRTrunkPrompt = true,
    RRDoorUse = true,
    RRGatePrompt = true,
    RRGetOut = true,
    RRArrest = true,
    RRRelease = true,
    RRImprison = true,
    LSDoor = true
}

local function cargoInHands(): boolean -- Luacid: Inlined by compiler; 2 call sites recovered
    local Character = LocalPlayer.Character
    return not (Character == nil) and Character:GetAttribute("RRCargo") ~= nil
end

local function applyPrompt(arg1)
    local RRForRole = arg1:GetAttribute("RRForRole")
    local bool2 = cargoInHands() and not tbl5[arg1.Name]
    if not (RRForRole or bool2 or tbl4[arg1]) then
        return
    end

    tbl4[arg1] = true
    if arg1:GetAttribute("RRBaseDist") == nil and arg1.MaxActivationDistance > 0 then
        arg1:SetAttribute("RRBaseDist", arg1.MaxActivationDistance)
    end

    local RRBaseDist = arg1:GetAttribute("RRBaseDist")
    local Character = LocalPlayer.Character
    local bool3 = not bool2
    if bool3 and RRForRole then
        bool3 = not (Character and arg1:IsDescendantOf(Character))
            and table.find(string.split(RRForRole, ","), Roles.of(LocalPlayer)) ~= nil
    end

    if arg1:GetAttribute("RRCargoGate") == true ~= bool2 then
        arg1:SetAttribute("RRCargoGate", bool2 or nil)
    end

    if not bool3 then
        arg1.MaxActivationDistance = 0
        return
    end

    if RRBaseDist then
        arg1.MaxActivationDistance = RRBaseDist
    end
end

_G.RRPromptSet = tbl4

for _, descendant in workspace:GetDescendants() do
    if not descendant:IsA("ProximityPrompt") then
        continue
    end

    applyPrompt(descendant)
end

workspace.DescendantAdded:Connect(function(descendant: Instance)
    if descendant:IsA("ProximityPrompt") then
        task.defer(applyPrompt, descendant)
    end
end)

local function applyAll()
    for value in tbl4 do
        if value:IsDescendantOf(workspace) then
            applyPrompt(value)
        else
            tbl4[value] = nil
        end
    end
end

LocalPlayer:GetAttributeChangedSignal("RRRole"):Connect(applyAll)
LocalPlayer.CharacterAdded:Connect(function()
    task.defer(applyAll)
end)

local function cargoChanged()
    if not cargoInHands() then
        applyAll()

        return
    end

    for _, descendant in workspace:GetDescendants() do
        if descendant:IsA("ProximityPrompt") then
            applyPrompt(descendant)
        end
    end
end

local function watchCargo(character: Model) -- Luacid: Inlined by compiler; 1 call site recovered
    character:GetAttributeChangedSignal("RRCargo"):Connect(cargoChanged)
end

if LocalPlayer.Character then
    watchCargo(LocalPlayer.Character)
end

LocalPlayer.CharacterAdded:Connect(watchCargo)

RunService.RenderStepped:Connect(function()
    local now = os.clock()
    local serverTimeNow = workspace:GetServerTimeNow()
    local var24, var25 = myChar()
    local RRState = var24 and var24:GetAttribute("RRState")
    local var26 = Roles.of(LocalPlayer)
    local var27 = var25 and var25.SeatPart ~= nil

    if var20 and not canMask() then
        cancelMask()
    end

    local var28 = var2
    local bool2 = canMask() and not (var1 and var1.active() and LocalPlayer:GetAttribute("RRTutorialStep") == "mask")
    var28.Visible = bool2
    local xScale = if var20 then math.clamp((now - var20) / Roles.MASK_TIME, 0, 1) or 0 else 0
    var4.Size = UDim2.fromScale(xScale, 1)
    local Visible = if var1 and var1.active() then var2.Visible or false else false

    if Visible then
        var3.ImageColor3 = var20 and Color3.new(1, 1, 1) or lime
    end

    if var20 and xScale >= 1 then
        var20 = nil
        CharacterEvent:FireServer("mask")
        maskAnimEnd("on")
    end

    local frame = tbl2.frame
    local bool3

    if var24 == nil or var26 ~= CRIMINAL then
        bool3 = false
    else
        bool3 = not var27

        if bool3 then
            if RRState == nil or RRState == "Surrender" then
                bool3 = not workspace:GetAttribute("RRNeutralZone")
            else
                bool3 = false
            end
        end
    end

    frame.Visible = bool3
    local frame2 = tbl3.frame
    frame2.Visible = not (var24 == nil or var26 ~= POLICE) and not var27 and RRState == nil
    if tbl2.frame.Visible then
        local bool4 = RRState == "Surrender"
        tbl2.bg.ImageColor3 = bool4 and lime or dark
        tbl2.bg.ImageTransparency = if bool4 then 0 else 0.6
        tbl2.icon.ImageColor3 = bool4 and dark or white
        local var29 = Roles.SURRENDER_COOLDOWN - (now - num3)
        tbl2.timer.Visible = not bool4 and var29 > 0
        tbl2.icon.Visible = not tbl2.timer.Visible
        if tbl2.timer.Visible then
            local timer = tbl2.timer
            timer.Text = tostring(math.ceil(var29))
        end
        if not bool4 and serverTimeNow - (LocalPlayer:GetAttribute("RROrderedAt") or -99) < Roles.ORDER_TIME then
            local ImageTransparency = now % 1
            tbl2.ring.Size = UDim2.fromOffset(54 + 80 * ImageTransparency, 54 + 80 * ImageTransparency)
            tbl2.ring.ImageTransparency = ImageTransparency
        else
            tbl2.ring.ImageTransparency = 1
        end
        if bool4 then
            local surrenderNotice = Roles.TEXT.surrenderNotice
            local now2 = os.clock()
            if surrenderNotice == var19 and now2 < num1 then
                num1 = math.max(num1, now2 + 0.6)
            else
                var19 = surrenderNotice
                num2 = now2
                var17.Text = surrenderNotice
                num1 = now2 + 0.6
            end
        end
    end

    if tbl3.frame.Visible then
        local var29 = if var21 then math.clamp((now - var21) / 0.4, 0, 1) or 0 else 0
        local num6 = math.clamp(1 - (now - num4) / 0.6, 0, 1)
        local bg = tbl3.bg
        local var30 = dark
        local var31 = lime
        local num7 = var29 * 0.6
        bg.ImageColor3 = var30:Lerp(var31, math.max(num7, num6))
        tbl3.icon.ImageColor3 = white:Lerp(dark, num6)
        if var21 and var29 >= 1 then
            var21 = nil
            CharacterEvent:FireServer("order", workspace.CurrentCamera.CFrame.LookVector)
        end
    else
        var21 = nil
    end

    var8.Visible = RRState == "Arrested"
    if RRState == "Arrested" then
        local var29 = var9
        var29.Text = tostring(math.max(0, math.ceil((var24:GetAttribute("ArrestEnd") or serverTimeNow) - serverTimeNow)))
        local RRBribe = var24:GetAttribute("RRBribe") or 0
        local var30 = var13
        local var31 = if RRBribe > 0 then "Bribe " .. dollars(RRBribe) or "Offer Bribe" else "Offer Bribe"
        var30.Text = var31
        local var32 = var22 and (now - var22) / 1.5 or 0
        var11.Size = UDim2.fromScale(math.clamp(var32, 0, 1), 1)
        if var32 >= 1 then
            var22 = nil
            CharacterEvent:FireServer("accept")
        end
    else
        var22 = nil
    end

    local ArrestingSince = var24 and var24:GetAttribute("ArrestingSince")
    if var20 then
        var14.Visible = not Visible
        var16.Text = Roles.TEXT.masking
        var15.Size = UDim2.fromScale(xScale, 1)
    elseif ArrestingSince and RRState ~= "Arrested" then
        var14.Visible = true
        var16.Text = "ARRESTING..."
        local var29 = var15
        var29.Size = UDim2.fromScale(math.clamp((serverTimeNow - ArrestingSince) / Roles.ARREST_HOLD, 0, 1), 1)
    else
        var14.Visible = false
    end

    local var29 = num1 - now
    local var30 = if var29 > 0.4 then 0 else math.clamp(1 - var29 / 0.4, 0, 1)
    var17.TextTransparency = var30
    var18.Transparency = 0.5 + 0.5 * var30
end)