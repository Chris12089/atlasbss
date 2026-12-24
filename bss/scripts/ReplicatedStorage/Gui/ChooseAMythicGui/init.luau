-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;

function u1.Init() -- Line: 11
    -- upvalues: u2 (ref), u3 (ref), u4 (ref)
    if u2 then
        return;
    end;

    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    ScreenInfo.GetScreenGui();
    u2 = script.ChooseAMythicBox;
    u2.Visible = true;
    ScreenInfo.ResizeGui(u2);
    u2.Visible = false;
    local TypesOfRarity = require(game.ReplicatedStorage.BeeTypes):GetTypesOfRarity("Mythic");
    local BeeFaceGui = require(game.ReplicatedStorage.Gui.BeeFaceGui);

    for _, v in ipairs(TypesOfRarity) do
        local Face = BeeFaceGui.GetFace(v, 64, true);
        Face.Name = v .. "Button";
        Face.MouseButton1Click:connect(function() -- Line: 34
            -- upvalues: u3 (ref), u4 (ref), v (copy)
            if not u3 then
                return;
            end;

            u4 = v;
            u3 = nil;
        end);
        Face.Parent = u2.BeeFrame;
    end;
end;

function u1.Open() -- Line: 83
    -- upvalues: u1 (copy), u2 (ref), u3 (ref), u5 (ref), u6 (ref), u7 (ref), u4 (ref)
    u1.Init();

    if u2.Visible then
        return;
    end;

    u3 = true;
    u2.Parent = require(game.ReplicatedStorage.ScreenInfo).GetScreenGui():FindFirstChild("MiscPopUpFrame", true);
    u2.Visible = true;
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.DisablePlayerMovement();
    CameraTools.EnableBlur("ChooseAMythic", function() -- Line: 108
    end);
    local GamepadUtil = require(game.ReplicatedStorage.Gui.GamepadUtil);
    GamepadUtil.DisableYMenuSelect();
    local v8;

    if GamepadUtil.UseGamepadUI() then
        local game_GamepadService = game.GamepadService;
        u5 = game_GamepadService.GamepadCursorEnabled;

        if u5 then
            game_GamepadService:DisableGamepadCursor();
        end;

        local GuiService = game:GetService("GuiService");
        u6 = GuiService.GuiNavigationEnabled;
        u7 = GuiService.SelectedObject;
        GuiService.GuiNavigationEnabled = true;
        GuiService:AddSelectionParent("ChooseAMythicBox", u2);
        u2.SelectionGroup = true;
        GuiService:Select(u2);
        v8 = nil;
    else
        v8 = nil;
    end;

    while v8 == nil do
        while u4 == nil do
            task.wait();
        end;

        if require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Hatch A " .. u4 .. " Bee?") then
            v8 = u4;
            break;
        end;

        u3 = true;
        u4 = nil;
    end;

    u1.Close();

    return v8;
end;

function u1.Close() -- Line: 162
    -- upvalues: u2 (ref), u3 (ref), u4 (ref), u5 (ref), u6 (ref), u7 (ref)
    if not u2 then
        return;
    end;

    if not u2.Visible then
        return;
    end;

    u2.Visible = false;
    u2.Parent = script;
    u3 = nil;
    u4 = nil;
    local CameraTools = require(game.ReplicatedStorage.CameraTools);
    CameraTools.EnablePlayerMovement();
    CameraTools.DisableBlur("ChooseAMythic");

    if game:GetService("UserInputService").GamepadEnabled then
        if u5 then
            game.GamepadService:EnableGamepadCursor(nil);
        end;

        game:GetService("ContextActionService");
        local GuiService = game:GetService("GuiService");
        GuiService:RemoveSelectionGroup("ChooseAMythicBox");
        GuiService.GuiNavigationEnabled = u6;

        if u6 then
            GuiService.SelectedObject = u7;
        else
            GuiService.SelectedObject = nil;
        end;
    end;

    require(game.ReplicatedStorage.Gui.GamepadUtil).EnableYMenuSelect();
end;

return u1;