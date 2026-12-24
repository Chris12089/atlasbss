-- Decompiled with Potassium's decompiler.

local u1 = {
    NECTAR_COST = 43200,
    USE_COOLDOWN = 5
};
local u2 = nil;
local u3 = nil;
local u4 = {
    Refreshing = Color3.fromRGB(42, 193, 90),
    Motivating = Color3.fromRGB(165, 60, 240),
    Invigorating = Color3.fromRGB(240, 60, 60),
    Satisfying = Color3.fromRGB(228, 137, 240),
    Comforting = Color3.fromRGB(93, 157, 240)
};

function u1.SetModelToNectarType(p5, p6) -- Line: 22
    -- upvalues: u4 (copy)
    local v7 = game.Workspace.Toys:FindFirstChild("Nectar Condenser");

    if not v7 then
        return;
    end;

    local Type = require(game.ReplicatedStorage.NectarTypes).GetType(p5);

    if not Type then
        return;
    end;

    local FluidModel = v7:FindFirstChild("FluidModel", true);

    if FluidModel then
        FluidModel.Color = u4[p5];
    end;

    local NectarIcon = v7:FindFirstChild("NectarIcon", true);

    if NectarIcon then
        NectarIcon.ImageColor3 = Type.Color;
        NectarIcon.Image = Type.Icon;
    end;

    if p6 then
        local v8 = v7.Platform.Position + Vector3.new(0, 3, 0);
        local WorldPosition = v7:FindFirstChild("NectarPos", true).WorldPosition;
        require(game.ReplicatedStorage.Gui.ScreenParticles).DrawNectar(p5, v8, 43200, WorldPosition);
    end;
end;

function u1.Init() -- Line: 54
    -- upvalues: u1 (copy)
    local v9 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v9 then
        return;
    end;

    local LastNectarCondenserType = v9.MiscInfo.LastNectarCondenserType;

    if not LastNectarCondenserType then
        return;
    end;

    u1.SetModelToNectarType(LastNectarCondenserType, false);
end;

function u1.OpenGui() -- Line: 67
    -- upvalues: u2 (ref), u3 (ref), u1 (copy)
    if u2 then
        return;
    end;

    u2 = script.NectarCondenserGui:Clone();
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    ScreenInfo.ResizeGui(u2);
    u2.Parent = ScreenInfo.GetScreenGui():FindFirstChild("MiscPopUpFrame", true);
    u3 = {};
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
    local NectarTypes = require(game.ReplicatedStorage.NectarTypes);

    for i, _ in pairs(NectarTypes.GetTypes()) do
        local v10 = u2:FindFirstChild(i .. "Button", true);
        u3[i] = v10;
        v10.Visible = false;
        v10.MouseButton1Click:Connect(function() -- Line: 90
            -- upvalues: i (copy), ClientStatCache (copy), u1 (ref)
            local v11 = ClientStatCache:Get();

            if not v11 then
                return;
            end;

            if (v11.Eggs[i .. "Vial"] or 0) < 10 then
                u1.CondenseNectarType(i);

                return;
            end;

            require(game.ReplicatedStorage.Gui.MessagePromptBox).Show("You already have 10 or more " .. i .. " Vials");
        end);
    end;

    u2.CloseButton.MouseButton1Click:connect(function() -- Line: 115
        -- upvalues: u1 (ref)
        u1.CloseGui();
    end);
    local UserInputService = game:GetService("UserInputService");

    if UserInputService.GamepadEnabled then
        game:GetService("ContextActionService"):BindAction("NectarCondenserGamepadCloseButton", function(p12, p13, p14) -- Line: 124
            -- upvalues: u2 (ref), u1 (ref)
            if p13 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if not u2 then
                return Enum.ContextActionResult.Pass;
            end;

            u1.CloseGui();
        end, false, Enum.KeyCode.ButtonB);

        if require(game.ReplicatedStorage.TestingConsts).GAMEPAD or not UserInputService.MouseEnabled then
            game.GamepadService:DisableGamepadCursor();
            local GuiService = game:GetService("GuiService");
            GuiService.GuiNavigationEnabled = true;
            GuiService:AddSelectionParent("NectarCondenserSelection", u2);
            u2.SelectionGroup = true;
            GuiService:Select(u2);
        end;
    end;

    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.DisablePlayerMovement();
    CameraTools.EnableBlur("NectarCondenser", function() -- Line: 144
        -- upvalues: u1 (ref)
        u1.CloseGui();
    end);
    require(game.ReplicatedStorage.Gui.GamepadUtil).DisableYMenuSelect();
    ClientStatCache:Update();
    u1.UpdateButtonVisuals();
    task.spawn(function() -- Line: 155
        -- upvalues: u2 (ref), u1 (ref)
        task.wait();

        while u2 do
            task.wait(1);

            if not u2 then
                return;
            end;

            u1.UpdateButtonVisuals();
        end;
    end);
end;

function u1.UpdateButtonVisuals() -- Line: 167
    -- upvalues: u3 (ref)
    if not u3 then
        return;
    end;

    if not require(game.ReplicatedStorage.ClientStatCache):Get() then
        return;
    end;

    local TimeString = require(game.ReplicatedStorage.TimeString);
    require(game.ReplicatedStorage.NectarTypes).GetTypes();

    for i, v in pairs(u3) do
        v.Visible = true;
        local BuffTile = require(game.ReplicatedStorage.Gui.TileDisplay.BuffTile).GetBuffTile(i .. " Nectar");
        local v15;

        if BuffTile then
            local v16 = require(game.ReplicatedStorage.OsTime)();
            v15 = BuffTile.TimerStart + BuffTile.TimerDur - v16;
        else
            v15 = 0;
        end;

        local v17 = TimeString(v15, true);
        v.TextTime.Text = v17;

        if v15 < 43200 then
            v.Shade.Visible = true;
            v.Selectable = false;

            if v15 < 1 then
                v.TextTime.Text = "Empty";
            end;
        else
            v.Shade.Visible = false;
            v.Selectable = true;
        end;
    end;
end;

function u1.CloseGui() -- Line: 226
    -- upvalues: u2 (ref), u3 (ref)
    if not u2 then
        return;
    end;

    u2:Destroy();
    u2 = nil;
    u3 = nil;
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.EnablePlayerMovement();
    CameraTools.DisableBlur("NectarCondenser");
    require(game.ReplicatedStorage.Gui.GamepadUtil).EnableYMenuSelect();
end;

function u1.ToggleGui() -- Line: 243
    -- upvalues: u2 (ref), u1 (copy)
    if u2 then
        u1.CloseGui();

        return;
    end;

    u1.OpenGui();
end;

function u1.CondenseNectarType(p18) -- Line: 253
    -- upvalues: u1 (copy)
    local v19 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v19 then
        return;
    end;

    if not require(game.ReplicatedStorage.NectarTypes).GetType(p18) then
        return;
    end;

    local v20 = p18 .. " Nectar";
    local BuffTile = require(game.ReplicatedStorage.Gui.TileDisplay.BuffTile).GetBuffTile(v20);
    local v21;

    if BuffTile then
        local v22 = require(game.ReplicatedStorage.OsTime)();
        v21 = BuffTile.TimerStart + BuffTile.TimerDur - v22;
    else
        v21 = 0;
    end;

    if v21 < 43200 then
        return;
    end;

    v19.MiscInfo.LastNectarCondenserType = p18;
    u1.SetModelToNectarType(p18, true);

    if not require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Convert 12 hours of " .. v20 .. " into a " .. p18 .. " Vial?", true) then
        return;
    end;

    require(game.ReplicatedStorage.Events).ClientCall("NectarCondenser", p18);
    u1.CloseGui();
end;

return u1;