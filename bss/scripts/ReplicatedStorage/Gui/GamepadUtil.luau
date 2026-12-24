-- Decompiled with Potassium's decompiler.

local u1 = {};
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local GamepadService = game:GetService("GamepadService");
local u2 = false;
local u3 = false;
local u4 = {};
local u5 = {};
local u6 = nil;

function u1._unfocusSelectionGroup(p7) -- Line: 22
    -- upvalues: u6 (ref), GuiService (copy), u5 (copy), u1 (copy)
    if not u6 then
        return;
    end;

    if u6 ~= p7 then
        return;
    end;

    u6.Focused = false;

    if u6.OnUnfocus then
        u6.OnUnfocus();
    end;

    GuiService:RemoveSelectionGroup(p7.Name);
    GuiService.GuiNavigationEnabled = false;
    GuiService.SelectedObject = nil;
    u6 = nil;
    table.remove(u5, #u5);

    if #u5 > 0 then
        u1._focusSelectionGroup(u5(#u5));
    end;
end;

function u1._focusSelectionGroup(p8, p9, p10, p11) -- Line: 45
    -- upvalues: GuiService (copy), u6 (ref), u5 (copy), GamepadService (copy)
    if p8.Focused then
        if not p10 or GuiService.SelectedObject == p10 then
            return;
        end;

        GuiService.SelectedObject = p10;

        return;
    end;

    u6 = p8;
    p8.Focused = true;
    table.insert(u5, p8);
    p8.CursorWasEnabledPreFocus = GamepadService.GamepadCursorEnabled;

    if p8.CursorWasEnabledPreFocus then
        GamepadService:DisableGamepadCursor();
    end;

    GuiService.GuiNavigationEnabled = true;
    GuiService:AddSelectionTuple(p8.Name, unpack(p9));

    if p10 then
        GuiService.SelectedObject = p10;
    end;
end;

function u1.FocusSelectionGroup(p12, p13, p14, p15) -- Line: 81
    -- upvalues: u4 (copy), u1 (copy)
    local v16;

    if type(p12) == "string" then
        v16 = u4[p12];
    else
        v16 = p12;
        p12 = nil;
    end;

    if v16 then
        return u1._focusSelectionGroup(v16, p13, p14, p15);
    end;

    local v17 = {
        Focused = false,
        LastSelected = nil,
        Name = p12,
        Selectables = p13,
        OnUnfocus = p15
    };
    u1._focusSelectionGroup(v17, p13, p14, p15);

    return v17;
end;

function u1.UnfocusSelectionGroup(p18) -- Line: 110
end;

function u1.Init() -- Line: 118
    -- upvalues: u3 (ref), GuiService (copy), u2 (ref), UserInputService (copy), u1 (copy), GamepadService (copy)
    u3 = GuiService:IsTenFootInterface();
    u2 = UserInputService.GamepadEnabled;

    if u1.UseGamepadUI() then
        local u19 = false;
        GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled"):Connect(function() -- Line: 134
            -- upvalues: GamepadService (ref), u19 (ref)
            local GamepadCursorEnabled = GamepadService.GamepadCursorEnabled;

            if GamepadCursorEnabled == u19 then
                return;
            end;

            u19 = GamepadCursorEnabled;
            local ContextActionService = game:GetService("ContextActionService");

            if GamepadCursorEnabled then
                ContextActionService:BindAction("CloseGamepadCursorOnB", function(p20, p21, p22) -- Line: 143
                    -- upvalues: GamepadService (ref)
                    if p21 ~= Enum.UserInputState.Begin then
                        return Enum.ContextActionResult.Pass;
                    end;

                    if not GamepadService.GamepadCursorEnabled then
                        return Enum.ContextActionResult.Pass;
                    end;

                    GamepadService:DisableGamepadCursor();
                    print("pressed B to disable gamepad cursor");
                end, false, Enum.KeyCode.ButtonB);

                return;
            end;

            ContextActionService:UnbindAction("CloseGamepadCursorOnB");
        end);
    end;
end;

function u1.UseGamepadUI() -- Line: 174
    -- upvalues: GuiService (copy), UserInputService (copy)
    if require(game.ReplicatedStorage.TestingConsts).GAMEPAD then
        return true;
    end;

    if GuiService:IsTenFootInterface() then
        return true;
    end;

    return UserInputService.GamepadEnabled and not UserInputService.MouseEnabled;
end;

function u1.IsXbox() -- Line: 190
    -- upvalues: u1 (copy), UserInputService (copy)
    if u1.UseGamepadUI() then
        return UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonY) == "ButtonY";
    end;

    return false;
end;

function u1.EnableCursor(p23) -- Line: 199
    -- upvalues: GamepadService (copy)
    GamepadService:EnableGamepadCursor(p23);
end;

function u1.DisableCursor() -- Line: 204
    -- upvalues: GamepadService (copy)
    GamepadService:DisableGamepadCursor();
end;

function u1.CursorEnabled() -- Line: 208
    -- upvalues: GamepadService (copy)
    return GamepadService.GamepadCursorEnabled;
end;

local u24 = false;
local u25 = false;
local u26 = {};
local u27 = {};
local u28 = nil;
local u29 = nil;

function u1.YMenuSelectOn() -- Line: 238
    -- upvalues: u25 (ref), u26 (ref), u29 (ref)
    if u25 then
        return;
    end;

    u25 = true;
    game.GamepadService:DisableGamepadCursor();
    local GuiService2 = game:GetService("GuiService");
    GuiService2.GuiNavigationEnabled = true;
    GuiService2:AddSelectionTuple("yMenuSelect", unpack(u26));

    if u29 then
        GuiService2.SelectedObject = u29;
    end;
end;

function u1.YMenuSelectOff() -- Line: 272
    -- upvalues: u25 (ref), GuiService (copy)
    if not u25 then
        return;
    end;

    u25 = false;
    GuiService:RemoveSelectionGroup("yMenuSelect");
    GuiService.GuiNavigationEnabled = false;
    GuiService.SelectedObject = nil;
end;

function u1._EnableYMenuSelect() -- Line: 284
    -- upvalues: u24 (ref), u25 (ref), u1 (copy)
    if u24 then
        return;
    end;

    u24 = true;
    game:GetService("ContextActionService"):BindAction("yMenuSelectToggle", function(p30, p31, p32) -- Line: 291
        -- upvalues: u25 (ref), u1 (ref)
        if p31 ~= Enum.UserInputState.Begin then
            return;
        end;

        if u25 then
            u1.YMenuSelectOff();

            return;
        end;

        u1.YMenuSelectOn();
    end, false, Enum.KeyCode.ButtonY);
end;

function u1._DisableYMenuSelect() -- Line: 305
    -- upvalues: u24 (ref), u1 (copy)
    if not u24 then
        return;
    end;

    u24 = false;
    u1.YMenuSelectOff();
    game:GetService("ContextActionService"):UnbindAction("yMenuSelectToggle");
end;

function u1.AddYMenuSelectable(u33, p34) -- Line: 321
    -- upvalues: u27 (copy), u26 (ref), u29 (ref), u1 (copy)
    if u27[u33] then
        return;
    end;

    u27[u33] = true;
    table.insert(u26, u33);
    u33.Selectable = true;
    u33.SelectionGained:Connect(function() -- Line: 333
        -- upvalues: u29 (ref), u33 (copy)
        u29 = u33;
    end);
    u33:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 339
        -- upvalues: u33 (copy), u1 (ref)
        if u33.Parent == nil then
            u1.RemoveYMenuSelectable(u33);
        end;
    end);

    if p34 or #u26 == 1 then
        u29 = u33;
    end;
end;

function u1.RemoveYMenuSelectable(p35) -- Line: 352
    -- upvalues: u27 (copy), u26 (ref), u29 (ref), u25 (ref), u1 (copy)
    if not u27[p35] then
        return;
    end;

    u27[p35] = nil;
    local v36 = {};

    for _, v in ipairs(u26) do
        if v ~= p35 then
            table.insert(v36, v);
        end;
    end;

    u26 = v36;

    if u29 == p35 then
        local v37;

        if #u26 > 0 then
            v37 = u26[1];
        else
            v37 = nil;
        end;

        u29 = v37;
    end;

    if u25 then
        u1.YMenuSelectOff();
        u1.YMenuSelectOn();
    end;
end;

function u1.InitYMenuSelect() -- Line: 380
    -- upvalues: u28 (ref), u1 (copy)
    u28 = require(game.ReplicatedStorage.Utils.RefCounter).new(1, u1._DisableYMenuSelect, u1._EnableYMenuSelect);
    u1._EnableYMenuSelect();
    local game_GamepadService = game.GamepadService;
    game_GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled"):Connect(function() -- Line: 396
        -- upvalues: game_GamepadService (copy), u1 (ref)
        if game_GamepadService.GamepadCursorEnabled then
            u1.YMenuSelectOff();
        end;
    end);
end;

function u1.DisableYMenuSelect() -- Line: 420
    -- upvalues: u28 (ref)
    u28:Inc(1);
end;

function u1.EnableYMenuSelect() -- Line: 426
    -- upvalues: u28 (ref)
    u28:Inc(-1);
end;

return u1;