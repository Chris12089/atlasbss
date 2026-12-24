-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;
local NumberTween = require(game.ReplicatedStorage.NumberTween);
local u3 = false;
local u4 = nil;
local u5 = nil;
local u6 = {};

local function _tweenLiquidPart(u7, u8, u9, p10) -- Line: 15
    -- upvalues: NumberTween (copy)
    local Size = u7.Size;
    local Position = u7.Position;
    local _ = 1 - u7.Transparency;
    NumberTween.new({
        Start = 0,
        Goal = 1,
        Dur = p10 or 2,
        EasingStyle = Enum.EasingStyle.Quint,
        EasingDir = Enum.EasingDirection.Out,

        OnUpdate = function(p11) -- Line: 27, Name: OnUpdate
            -- upvalues: u7 (copy), Size (copy), u9 (copy), Position (copy), u8 (copy)
            u7.Size = Size:Lerp(u9, p11);
            u7.Position = Position:Lerp(u8, p11);
        end
    }):Play();
end;

function u1.GetTagPotData(p12) -- Line: 39
    -- upvalues: u2 (ref)
    return u2[p12].PotData;
end;

function u1.ClaimPotByTag(p13) -- Line: 43
    require(game.ReplicatedStorage.Events).ClientCall("NectarPotClaim", p13);
end;

function u1.InitAppearance(p14, p15, p16, p17) -- Line: 48
    -- upvalues: u2 (ref), _tweenLiquidPart (copy)
    local v18 = u2[p14];
    local Toy = u2[p14].Toy;

    if not Toy then
        return;
    end;

    local Nectar = Toy.NectarJar.Nectar;
    local NectarTypes = require(game.ReplicatedStorage.NectarTypes);

    if not (p15 and p15.Type) then
        local Value = Nectar.ParamsEmpty.Size.Value;
        local Value2 = Nectar.ParamsEmpty.Position.Value;

        if v18.LastSize then
            _tweenLiquidPart(Nectar, Value2, Value, 1);
        end;

        local v19;

        if v18.PotData and v18.PotData.Type then
            v19 = NectarTypes.GetType(v18.PotData.Type);
        else
            v19 = NectarTypes.GetRandomType();
        end;

        local NectarIcon = Toy.Screen.SurfaceGui.NectarIcon;
        NectarIcon.Image = v19.Icon;
        NectarIcon.ImageColor3 = v19.Color;
        Nectar.Color = v19.Color;
        v18.LastSize = Value;
        v18.LastPos = Value2;
        v18.PotData = p15;

        return;
    end;

    local Type = NectarTypes.GetType(p15.Type);

    if not Type then
        print("ERROR no nectar type " .. p15.Type);
    end;

    local NectarIcon = Toy.Screen.SurfaceGui.NectarIcon;
    NectarIcon.Image = Type.Icon;
    NectarIcon.ImageColor3 = Type.Color;
    local Nectar2 = Toy.NectarJar.Nectar;
    Nectar2.Color = Type.Color;

    if p17 then
        local v20 = Toy.Platform.Position + Vector3.new(0, 3, 0);
        local Position = Toy.NectarJar.Lid.Handle.Position;
        require(game.ReplicatedStorage.Gui.ScreenParticles).DrawNectar(p15.Type, v20, p15.Time, Position);
    end;

    local v21 = p15.Time / 86400;
    local Value = Nectar2.ParamsMin.Position.Value;
    local Value2 = Nectar2.ParamsMax.Position.Value;
    local v22 = Nectar2.ParamsMin.Size.Value:Lerp(Nectar2.ParamsMax.Size.Value, v21);
    local v23 = Value:Lerp(Value2, v21);

    if p16 then
        _tweenLiquidPart(Nectar2, v23, v22, 2);
    else
        Nectar2.Size = v22;
        Nectar2.Position = v23;
    end;

    u2[p14].LastSize = v22;
    u2[p14].LastPos = v23;
    u2[p14].PotData = p15;
end;

function u1.Init() -- Line: 143
    -- upvalues: u2 (ref), u1 (copy)
    local v24 = require(game.ReplicatedStorage.ClientStatCache):Get();
    u2 = {
        ["30Zone"] = {
            Toy = game.Workspace.Toys:FindFirstChild("Nectar Pot")
        }
    };
    local v25 = v24.MiscInfo.NectarPots or {};

    for i, _ in pairs(u2) do
        u1.InitAppearance(i, v25[i], false);
    end;

    local Events = require(game.ReplicatedStorage.Events);
    Events.ClientListen("NectarPotStore", function(p26, p27) -- Line: 164
        -- upvalues: u1 (ref)
        u1.InitAppearance(p26, p27, true, true);
    end);
    Events.ClientListen("NectarPotClaim", function(p28, p29) -- Line: 168
        -- upvalues: u1 (ref)
        u1.InitAppearance(p28, nil, true);
    end);
    require(game.ReplicatedStorage.LocalNectarCondenser).Init();
end;

function u1.CloseGui() -- Line: 180
    -- upvalues: u4 (ref), u5 (ref)
    if not u4 then
        return;
    end;

    if not u4.Visible then
        return;
    end;

    u4.Visible = false;
    u4.Parent = script;
    u5 = nil;

    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):UnbindAction("NectarPotGamepadCloseButton");
        local GuiService = game:GetService("GuiService");
        GuiService:RemoveSelectionGroup("NectarPotSelection");
        GuiService.GuiNavigationEnabled = false;
        GuiService.SelectedObject = nil;
    end;

    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.EnablePlayerMovement();
    CameraTools.DisableBlur("NectarPot");
    require(game.ReplicatedStorage.Gui.GamepadUtil).EnableYMenuSelect();
end;

function u1.UpdateButtonVisuals() -- Line: 213
    -- upvalues: u6 (copy)
    if not require(game.ReplicatedStorage.ClientStatCache):Get() then
        return;
    end;

    local TimeString = require(game.ReplicatedStorage.TimeString);

    for i, v in pairs(u6) do
        local BuffTile = require(game.ReplicatedStorage.Gui.TileDisplay.BuffTile).GetBuffTile(i .. " Nectar");
        local v30;

        if BuffTile then
            local v31 = require(game.ReplicatedStorage.OsTime)();
            v30 = BuffTile.TimerStart + BuffTile.TimerDur - v31;
        else
            v30 = 0;
        end;

        if v30 < 30 then
            v.Shade.Visible = true;
            v.TextTime.Text = "Empty";
            v.Selectable = false;
        else
            v.Shade.Visible = false;
            local v32 = TimeString(v30, true);
            v.TextTime.Text = v32;
            v.Selectable = true;
        end;
    end;
end;

function u1.OpenGui(p33) -- Line: 263
    -- upvalues: u1 (copy), u4 (ref), u5 (ref)
    u1.InitGui();

    if u4.Visible then
        return;
    end;

    u5 = p33;
    u4.Parent = require(game.ReplicatedStorage.ScreenInfo).GetScreenGui():FindFirstChild("MiscPopUpFrame", true);
    u4.Visible = true;

    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):BindAction("NectarPotGamepadCloseButton", function(p34, p35, p36) -- Line: 277
            -- upvalues: u4 (ref), u1 (ref)
            if p35 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if not u4.Visible then
                return Enum.ContextActionResult.Pass;
            end;

            u1.CloseGui();
        end, false, Enum.KeyCode.ButtonB);
    end;

    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.DisablePlayerMovement();
    CameraTools.EnableBlur("NectarPot", function() -- Line: 286
        -- upvalues: u1 (ref)
        u1.CloseGui();
    end);
    require(game.ReplicatedStorage.Gui.GamepadUtil).DisableYMenuSelect();
    require(game.ReplicatedStorage.ClientStatCache):Update();
    u1.UpdateButtonVisuals();
    task.spawn(function() -- Line: 298
        -- upvalues: u5 (ref), u1 (ref)
        task.wait();

        while u5 do
            task.wait(1);

            if not u5 then
                return;
            end;

            u1.UpdateButtonVisuals();
        end;
    end);
end;

function u1.StoreNectarType(p37) -- Line: 311
    -- upvalues: u5 (ref), u1 (copy)
    if not u5 then
        return;
    end;

    if not require(game.ReplicatedStorage.ClientStatCache):Get() then
        return;
    end;

    local v38 = p37 .. " Nectar";
    local BuffTile = require(game.ReplicatedStorage.Gui.TileDisplay.BuffTile).GetBuffTile(v38);
    local v39;

    if BuffTile then
        local v40 = require(game.ReplicatedStorage.OsTime)();
        v39 = BuffTile.TimerStart + BuffTile.TimerDur - v40;
    else
        v39 = 0;
    end;

    if v39 <= 30 then
        return;
    end;

    if not require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Store your " .. v38 .. " in the Pot for 5 Tickets?", true) then
        return;
    end;

    require(game.ReplicatedStorage.Events).ClientCall("NectarPotStore", u5, p37);
    u1.CloseGui();
end;

function u1.InitGui() -- Line: 355
    -- upvalues: u3 (ref), u4 (ref), u1 (copy), u6 (copy)
    if u3 then
        return;
    end;

    u3 = true;
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    ScreenInfo.GetScreenGui();
    local script_NectarPotGui = script.NectarPotGui;
    script_NectarPotGui.Visible = true;
    ScreenInfo.ResizeGui(script_NectarPotGui);
    script_NectarPotGui.Visible = false;
    u4 = script_NectarPotGui;
    script_NectarPotGui.CloseButton.MouseButton1Click:connect(function() -- Line: 372
        -- upvalues: u1 (ref)
        u1.CloseGui();
    end);
    local NectarTypes = require(game.ReplicatedStorage.NectarTypes);
    local MainScreen = script_NectarPotGui:WaitForChild("MainScreen");

    for i, _ in pairs(NectarTypes.GetTypes()) do
        local v41 = MainScreen:WaitForChild(i .. "Button");
        u6[i] = v41;
        v41.MouseButton1Click:Connect(function() -- Line: 387
            -- upvalues: u1 (ref), i (copy)
            u1.StoreNectarType(i);
        end);
    end;
end;

return u1;