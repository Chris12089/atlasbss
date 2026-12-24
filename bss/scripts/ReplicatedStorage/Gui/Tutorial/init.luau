-- Decompiled with Potassium's decompiler.

local script_TutorialImages = script.TutorialImages;
local u1 = { "Text", "Image", "Title" };
local u2 = {};
local u3 = {};

local function _pushFrame(p4) -- Line: 82
    -- upvalues: script_TutorialImages (copy), u1 (copy), u2 (copy), u3 (copy)
    if p4.Init then
        local v5 = p4.Init();

        if not v5 then
            return;
        end;

        for i, _ in pairs(p4) do
            p4[i] = nil;
        end;

        for i, v in pairs(v5) do
            p4[i] = v;
        end;
    end;

    if p4.Image then
        p4.Image = script_TutorialImages:FindFirstChild(p4.Image).Decal.Texture;
    end;

    if type(p4.Text) == "function" then
        p4.Text = p4.Text();
    end;

    for _, v in ipairs(u1) do
        if not p4[v] then
            p4[v] = u2[v];
        end;

        u2[v] = p4[v];
    end;

    table.insert(u3, p4);
end;

local u6 = {};

for _, v in ipairs({
    {
        Text = "Welcome to Bee Swarm Simulator! In this game, you collect pollen from flowers and make honey.",
        Image = "rbxgameasset://Images/landscape",
        Title = "Welcome!"
    },
    {
        Text = "But you don\'t do it alone... You are the leader of your own personal swarm of bees!",
        Image = "rbxgameasset://Images/swarmexample"
    },
    {
        Text = "To hatch bees, walk up to an unclaimed honeycomb and press \"Claim Hive\".",
        Image = "rbxgameasset://Images/claimhive",
        Title = "Claiming Your Hive"
    },
    {
        Init = function() -- Line: 8, Name: Init
            if not require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
                return nil;
            end;

            local StringForKeyCode = game:GetService("UserInputService"):GetStringForKeyCode(Enum.KeyCode.ButtonY);

            return {
                Image = "rbxgameasset://Images/moveegg3",
                Title = "Hatching Eggs",
                Text = "Select menus by pressing " .. string.sub(StringForKeyCode, 7) .. " on the controller, then use the Virtual Cursor to navigate the menu."
            };
        end
    },
    {
        Text = "Open the Egg menu, then click and drag an egg onto one of the glowing Hive Slots.",
        Image = "rbxgameasset://Images/moveegg3"
    },
    {
        Text = "Your egg will hatch into a bee! That bee\'s face will appear on the chosen Hive Slot.",
        Image = "rbxgameasset://Images/hatch1"
    },
    {
        Image = "rbxgameasset://Images/collectingpollen",
        Title = "Collecting Pollen",

        Text = function() -- Line: 21, Name: Text
            if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
                return "Once you have your bees, walk into a flower field. Press or hold the Right Trigger down to collect pollen.";
            end;

            local UserInputService = game:GetService("UserInputService");

            return (UserInputService.MouseEnabled or not UserInputService.TouchEnabled) and "Once you have your bees, walk into a flower field. Click or hold the mouse button down to collect pollen." or "Once you have your bees, walk into a flower field. Tap or hold the screen to collect pollen.";
        end
    },
    {
        Text = "Your bees will automatically collect pollen from flowers nearby.",
        Image = nil
    },
    {
        Text = "After a while, your bees will get tired and return to your hive to sleep. After they wake up, they\'ll come find you.",
        Image = "rbxgameasset://Images/sleepbee",
        Title = "Bee Sleep"
    },
    {
        Text = "As you collect pollen, the meter on your backpack will fill up.",
        Image = "rbxgameasset://Images/meterfull",
        Title = "Making Honey"
    },
    {
        Text = "When it\'s full, return to your hive and press \"Make Honey\". Your bees will begin converting pollen to honey.",
        Image = "rbxgameasset://Images/makehoney",
        Title = "Making Honey"
    },
    {
        Image = "rbxgameasset://Images/beehoneymaking"
    },
    {
        Text = "Use honey to buy a faster scooper, a bigger backpack, or more bee eggs!",
        Image = "rbxgameasset://Images/shopexterior",
        Title = "Making Honey"
    },
    {
        Image = "rbxgameasset://Images/shopinterior"
    },
    {
        Image = "rbxgameasset://Images/eggmachine"
    },
    {
        Text = "Be careful, Some flower fields have hostile bugs and monsters in them!",
        Image = "rbxgameasset://Images/ladybugattack",
        Title = "Bugs and Monsters"
    },
    {
        Text = "If they kill you, you lose all the pollen in your backpack.",
        Image = nil,
        Title = "Bugs and Monsters"
    },
    {
        Text = "You can\'t attack monsters yourself, but your bees will defend you!",
        Image = "rbxgameasset://Images/rhinobattle",
        Title = "Bugs and Monsters"
    },
    {
        Text = "Discover new types of bees by hatching eggs and transforming bees with Royal Jelly.",
        Image = "rbxgameasset://Images/discoveringbees2",
        Title = "Bee Types"
    },
    {
        Text = "There are many different types, all with different strengths and abilities!",
        Image = "rbxgameasset://Images/manytypes",
        Title = "Bee Types"
    },
    {
        Text = "Some boost the pollen you receive from flowers of a certain color.",
        Image = "rbxgameasset://Images/boostability",
        Title = "Bee Abilities"
    },
    {
        Text = "Some collect pollen from many flowers at once!",
        Image = "rbxgameasset://Images/areaability",
        Title = "Bee Abilities"
    },
    {
        Text = "Activate your bee\'s abilities by collecting the tokens they spawn.",
        Image = "rbxgameasset://Images/activatingabilities",
        Title = "Bee Abilities"
    },
    {
        Text = "Combo abilities to boost their power!",
        Image = "rbxgameasset://Images/combos",
        Title = "Bee Abilities"
    },
    {
        Text = "To see a bee\'s stats and abilities, click on its face in the Bee menu.",
        Image = "rbxgameasset://Images/beemenu",
        Title = "Bee Abilities"
    },
    {
        Image = "rbxgameasset://Images/beeinfobox"
    },
    {
        Text = "There are bears around the map who have quests for you to do.",
        Image = "rbxgameasset://Images/bearexamples2",
        Title = "Bears and Quests"
    },
    {
        Text = "You can tell they have something for you when you see a \"!\" symbol in front of them.",
        Image = "rbxgameasset://Images/npcnotice",
        Title = "Bears and Quests"
    },
    {
        Text = "To talk to a bear, walk onto the platform in front of them and press \"Talk to Bear\".",
        Image = "rbxgameasset://Images/talkingtonpcs",
        Title = "Bears and Quests"
    },
    {
        Text = "Quests they give you will be listed in the Quest menu.",
        Image = "rbxgameasset://Images/questmenu",
        Title = "Bears and Quests"
    },
    {
        Text = "There, you can see which tasks you have to complete, and how much progress you\'ve made.",
        Image = "rbxgameasset://Images/questprogress",
        Title = "Bears and Quests"
    },
    {
        Text = "Completing quests is a great way to earn honey, eggs, and more!",
        Image = nil,
        Title = "Bears and Quests"
    },
    {
        Text = "As you hatch more eggs and discover more types of bees, you\'ll be able to do more things!",
        Image = "rbxgameasset://Images/egggates",
        Title = "Making Progress"
    },
    {
        Text = "Gates with numbers on them require you to hatch a certain number of eggs to pass.",
        Image = nil,
        Title = "Making Progress"
    },
    {
        Text = "Platforms with magnefying glass icons require you to discover a certain number of bee types to activate them.",
        Image = "rbxgameasset://Images/discovertoys",
        Title = "Making Progress"
    },
    {
        Text = "You can see how many bees you have and which types you\'ve discovered in the Bee menu.",
        Image = "rbxgameasset://Images/beecounts (1)",
        Title = "Making Progress"
    },
    {
        Text = "Grow your hive to work your way to the very top of the mountain! Good luck!",
        Image = "rbxgameasset://Images/thatsit",
        Title = "That\'s it!"
    }
}) do
    _pushFrame(v);
end;

local u7 = u3;
u6.Frames = u7;
local u8 = nil;
local u9 = nil;

function u6.Init(u10) -- Line: 132
    -- upvalues: u8 (ref), u9 (ref), u6 (copy), u7 (ref)
    u8 = u10:WaitForChild("Tutorial");
    local Box = u8:WaitForChild("Box");
    local TextBox = Box.TextBox;
    local Image = Box.Image;
    local ForwardButton = Box:WaitForChild("ForwardButton");
    local BackButton = Box:WaitForChild("BackButton");
    local CloseButton = Box:WaitForChild("CloseButton");
    local PageNumber = Box:WaitForChild("PageNumber");
    local Title = Box:WaitForChild("Title");
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    ScreenInfo.ResizeGui(Box);
    local u11 = 1;
    u8.Visible = false;

    local function close() -- Line: 155
        -- upvalues: u8 (ref), u9 (ref)
        if not u8.Visible then
            return;
        end;

        u8.Visible = false;
        require(game.ReplicatedStorage.CameraTools).EnablePlayerMovement();
        require(game.ReplicatedStorage.Gui.GamepadUtil).EnableYMenuSelect();
        local ContextActionService = game:GetService("ContextActionService");
        ContextActionService:UnbindAction("TutorialGamepadDForward");
        ContextActionService:UnbindAction("TutorialGamepadDBack");
        ContextActionService:UnbindAction("TutorialGamepadExit");

        if u9 then
            u9:Disconnect();
            u9 = nil;
        end;
    end;

    u6.Close = close;

    local function setFrame(p12) -- Line: 189
        -- upvalues: u7 (ref), u11 (ref), PageNumber (copy), TextBox (copy), Title (copy), Image (copy), ForwardButton (copy), BackButton (copy)
        local v13 = p12 < 1 and 1 or (#u7 < p12 and #u7 or p12);
        u11 = v13;
        PageNumber.Text = v13 .. "/" .. #u7;
        local v14 = u7[v13];
        TextBox.Text = v14.Text;
        Title.Text = "Tutorial: " .. v14.Title;

        if v14.Image then
            Image.Image = v14.Image;
        end;

        if #u7 <= v13 then
            ForwardButton.ImageLabel.ImageTransparency = 0.8;
        else
            ForwardButton.ImageLabel.ImageTransparency = 0.05;
        end;

        if v13 <= 1 then
            BackButton.ImageLabel.ImageTransparency = 0.8;

            return;
        end;

        BackButton.ImageLabel.ImageTransparency = 0.05;
    end;

    local function initArrow(p15, u16, p17) -- Line: 227
        -- upvalues: setFrame (copy), u11 (ref), u6 (ref)
        local ImageLabel = p15:WaitForChild("ImageLabel");
        local Position = ImageLabel.Position;
        local u18 = Position + UDim2.new(u16 * 0.5, 0, 0, 0);
        local v19 = p17 or {};
        table.insert(v19, p15);

        local function bpress() -- Line: 243
            -- upvalues: ImageLabel (copy), u18 (copy), Position (copy), setFrame (ref), u11 (ref), u16 (copy)
            if ImageLabel.ImageTransparency < 0.8 then
                ImageLabel.Position = u18;
                ImageLabel:TweenPosition(Position, "Out", "Quad", 0.25, true);
            end;

            setFrame(u11 + u16);
        end;

        u6[p15.Name .. "Press"] = bpress;

        for _, v in ipairs(v19) do
            v.MouseButton1Click:connect(bpress);
        end;
    end;

    setFrame(1);
    local v20 = require(game.ReplicatedStorage.ClientStatCache):Get().Totals.Honey < 1000;

    if v20 then
        task.spawn(function() -- Line: 277
            task.wait();
            game:GetService("ContentProvider"):PreloadAsync({ script.TutorialImages });
        end);
    end;

    local u21 = false;
    local success, result = pcall(function() -- Line: 297
        -- upvalues: u21 (ref), u10 (copy), u6 (ref)
        u21 = require(script.Parent.GuidedTutorial).Init(u10, u6) == true;
    end);

    if not success then
        warn("The guided tutorial could not start, so the slide show is used: " .. tostring(result));
    end;

    if v20 then
        v20 = not u21;
    end;

    u8.Visible = v20;
    initArrow(BackButton, -1);
    initArrow(ForwardButton, 1, { TextBox, Box.TitleBar, Box.ButtonBlock });
    u8.MouseButton1Click:connect(close);
    CloseButton.MouseButton1Click:connect(close);
    local TutorialButton = u10:WaitForChild("TutorialButton");
    u6.OpenButton = TutorialButton;
    TutorialButton.Visible = true;
    ScreenInfo.ResizeGui(TutorialButton);
    local Size = TutorialButton.Size;
    TutorialButton.MouseButton1Click:connect(function() -- Line: 320
        -- upvalues: u6 (ref), TutorialButton (copy), Size (copy)
        local u22 = false;
        pcall(function() -- Line: 324
            -- upvalues: u22 (ref)
            u22 = require(script.Parent.GuidedTutorial).HelpPressed() == true;
        end);

        if not u22 then
            u6.Open();
        end;

        TutorialButton.Size = TutorialButton.Size + TutorialButton.Size:lerp(UDim2.new(), 0.5);
        TutorialButton:TweenSize(Size, "Out", "Elastic", 0.5, true);
    end);
    require(game.ReplicatedStorage.Gui.MouseoverBox).Register(TutorialButton, "Help");

    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        TutorialButton.Visible = false;

        if u8 then
            u8.Visible = false;
        end;
    end;
end;

function u6.Open() -- Line: 353
    -- upvalues: u8 (ref), u6 (copy), u9 (ref)
    if not u8 then
        return;
    end;

    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        u8.Visible = false;

        return;
    end;

    if u8.Visible then
        return;
    end;

    u8.Visible = true;
    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);
    GamepadUtil.DisableYMenuSelect();
    GamepadUtil.DisableCursor();
    require(game.ReplicatedStorage.CameraTools).DisablePlayerMovement();
    local ContextActionService = game:GetService("ContextActionService");
    ContextActionService:BindAction("TutorialGamepadDForward", function(p23, p24, p25) -- Line: 379
        -- upvalues: u8 (ref), u6 (ref)
        if p24 ~= Enum.UserInputState.Begin or not u8.Visible then
            return Enum.ContextActionResult.Pass;
        end;

        u6.ForwardButtonPress();
    end, false, Enum.KeyCode.DPadRight, Enum.KeyCode.ButtonA);
    ContextActionService:BindAction("TutorialGamepadDBack", function(p26, p27, p28) -- Line: 384
        -- upvalues: u8 (ref), u6 (ref)
        if p27 ~= Enum.UserInputState.Begin or not u8.Visible then
            return Enum.ContextActionResult.Pass;
        end;

        u6.BackButtonPress();
    end, false, Enum.KeyCode.DPadLeft);
    ContextActionService:BindAction("TutorialGamepadExit", function(p29, p30, p31) -- Line: 390
        -- upvalues: u8 (ref), u6 (ref)
        if p30 ~= Enum.UserInputState.Begin or not u8.Visible then
            return Enum.ContextActionResult.Pass;
        end;

        u6.Close();
    end, false, Enum.KeyCode.ButtonB);
    local os_clock_ret = os.clock();
    local u32 = 0;
    local u33 = 0;
    local UserInputService = game:GetService("UserInputService");

    if UserInputService.GamepadEnabled then
        u9 = UserInputService.InputChanged:Connect(function(p34, p35) -- Line: 403
            -- upvalues: os_clock_ret (copy), u32 (ref), u33 (ref), u6 (ref)
            if p34.UserInputType ~= Enum.UserInputType.Gamepad1 then
                return;
            end;

            if p34.KeyCode ~= Enum.KeyCode.Thumbstick1 then
                return;
            end;

            local GuiService = game:GetService("GuiService");

            if GuiService.GuiNavigationEnabled and GuiService.SelectedObject ~= nil then
                return;
            end;

            if game.GamepadService.GamepadCursorEnabled then
                return;
            end;

            local os_clock_ret2 = os.clock();

            if os_clock_ret2 - os_clock_ret < 0.25 then
                return;
            end;

            if os_clock_ret2 - u32 < 0.01 then
                return;
            end;

            u32 = os_clock_ret2;
            local X = p34.Position.X;

            if math.abs(X) < 0.5 then
                u33 = 0;

                return;
            end;

            local math_sign_ret = math.sign(X);

            if math_sign_ret == u33 then
                return;
            end;

            u33 = math_sign_ret;

            if math_sign_ret < 0 then
                u6.BackButtonPress();

                return;
            end;

            u6.ForwardButtonPress();
        end);
    end;
end;

return u6;