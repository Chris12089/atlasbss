-- Decompiled with Potassium's decompiler.

local u1 = {};
require(game.ReplicatedStorage.NumberCommas);
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;

local function makeSession() -- Line: 38
    return {
        Item = nil,
        ItemIndex = 1,
        Amount = 1
    };
end;

function u1.SetItem(p8) -- Line: 51
    -- upvalues: u7 (ref), u3 (ref), u4 (ref), u5 (ref)
    if not u7 then
        return false;
    end;

    local v9 = require(game.ReplicatedStorage.EggTypes).Get(p8);

    if not v9 then
        return false;
    end;

    if not v9.DonatableToWindShrine then
        print("Cannot donate " .. p8 .. " to Wind Shrine");
    end;

    u3.Image = v9.Icon;
    require(game.ReplicatedStorage.Gui.EggBeeFace).Attach(u3, p8);
    u4.Text = v9.DisplayName;
    u7.Item = p8;
    u5:StopHold();
    u5:SetValue(1);
    u5:Refresh();
    u7.Amount = u5:GetValue();
end;

function u1.InitToSession(p10) -- Line: 100
end;

function u1.Confirm() -- Line: 105
    -- upvalues: u7 (ref), u5 (ref)
    if u7 then
        if u5 then
            u5:StopHold();
            u5:Refresh();
        end;

        local Item = u7.Item;
        local Amount = u7.Amount;

        return require(game.ReplicatedStorage.Events).ClientCall("WindShrineDonation", Item, Amount) or { "There was no message from the Wind Shrine", "(Error: Please tell Onett what you donated)" };
    end;
end;

function u1.Init(p11) -- Line: 147
    -- upvalues: u2 (ref), u3 (ref), u4 (ref), u7 (ref), u5 (ref), u6 (ref), u1 (copy)
    u2 = p11:WaitForChild("WindShrineGui");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(u2);
    local Box = u2:WaitForChild("Box");
    local ItemBox = Box:WaitForChild("ItemBox");
    u3 = ItemBox:WaitForChild("ItemImage");
    u4 = ItemBox:WaitForChild("ItemName");
    u7 = {
        Item = nil,
        ItemIndex = 1,
        Amount = 1
    };
    local AmountBox = Box:WaitForChild("AmountBox");

    local function ownedAmount() -- Line: 170
        -- upvalues: u7 (ref)
        if not (u7 and u7.Item) then
            return 0;
        end;

        local v12 = require(game.ReplicatedStorage.ClientStatCache):Get();

        return v12 and v12.Eggs and (v12.Eggs[u7.Item] or 0) or 0;
    end;

    u5 = require(game.ReplicatedStorage.Gui.NumberSelector).Make(AmountBox:WaitForChild("NumberBox"), AmountBox:WaitForChild("AddButton"), AmountBox:WaitForChild("SubtractButton"), 1, function() -- Line: 185
        -- upvalues: u7 (ref)
        local v13;

        if u7 and u7.Item then
            local v14 = require(game.ReplicatedStorage.ClientStatCache):Get();
            v13 = v14 and v14.Eggs and (v14.Eggs[u7.Item] or 0) or 0;
        else
            v13 = 0;
        end;

        return v13 > 0 and 1 or 0;
    end, ownedAmount, function(p15) -- Line: 191
        -- upvalues: u7 (ref)
        if not u7 then
            return;
        end;

        u7.Amount = p15;
    end);
    local EggTypes = require(game.ReplicatedStorage.EggTypes);
    u6 = {};

    for _, v in ipairs(EggTypes:GetOrderedNames()) do
        if EggTypes.Get(v).DonatableToWindShrine then
            table.insert(u6, v);
        end;
    end;

    u1.SetItem(u6[u7.ItemIndex]);
    local RightButton = ItemBox:WaitForChild("RightButton");
    local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);

    local function hasEggType(p16) -- Line: 216
        -- upvalues: ClientStatCache (copy)
        local v17 = ClientStatCache:Get().Eggs[p16];
        local v18;

        if v17 == nil then
            v18 = false;
        else
            v18 = v17 > 0;
        end;

        return v18;
    end;

    local function shiftItem(p19) -- Line: 228
        -- upvalues: u7 (ref), u6 (ref), ClientStatCache (copy), u1 (ref)
        local ItemIndex = u7.ItemIndex;
        local v20 = ItemIndex;

        while true do
            ItemIndex = ItemIndex + p19;
            local v21 = 1 + (ItemIndex - 1) % #u6;
            local v22 = u6[v21];
            local v23 = ClientStatCache:Get().Eggs[v22];
            local v24;

            if v23 == nil then
                v24 = false;
            else
                v24 = v23 > 0;
            end;

            if v24 or v21 == v20 then
                if ItemIndex ~= v20 then
                    u7.ItemIndex = ItemIndex;
                    u1.SetItem(u6[v21]);
                end;

                return;
            end;
        end;
    end;

    RightButton.MouseButton1Click:Connect(function() -- Line: 268
        -- upvalues: shiftItem (copy)
        shiftItem(1);
    end);
    ItemBox:WaitForChild("LeftButton").MouseButton1Click:Connect(function() -- Line: 276
        -- upvalues: shiftItem (copy)
        shiftItem(-1);
    end);
    Box:WaitForChild("CancelButton").MouseButton1Click:Connect(function() -- Line: 292
        -- upvalues: u1 (ref)
        u1.Close();
        require(game.ReplicatedStorage.LocalCameraTools).Call("NPC", "IncrementDialogue", "You canceled the donation");
    end);
    local u25 = false;
    Box:WaitForChild("ConfirmButton").MouseButton1Click:Connect(function() -- Line: 303
        -- upvalues: u25 (ref), u1 (ref)
        if u25 then
            return;
        end;

        u25 = true;
        local v26 = u1.Confirm();
        u1.Close();
        require(game.ReplicatedStorage.LocalCameraTools).Call("NPC", "IncrementDialogue", v26);
        u25 = false;
    end);
end;

function u1.Open() -- Line: 324
    -- upvalues: u7 (ref), u1 (copy), u6 (ref), u2 (ref)
    u7 = {
        Item = nil,
        ItemIndex = 1,
        Amount = 1
    };
    u1.SetItem(u6[u7.ItemIndex]);
    u2.Visible = true;
    require(game.ReplicatedStorage.Gui.GamepadUtil).DisableYMenuSelect();
    local UserInputService = game:GetService("UserInputService");

    if UserInputService.GamepadEnabled then
        game:GetService("ContextActionService"):BindAction("WindShrineGamepadCloseButton", function(p27, p28, p29) -- Line: 337
            -- upvalues: u2 (ref), u1 (ref)
            if p28 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            if not u2.Visible then
                return Enum.ContextActionResult.Pass;
            end;

            u1.Close();
            require(game.ReplicatedStorage.LocalCameraTools).Call("NPC", "IncrementDialogue", "You canceled the donation");
        end, false, Enum.KeyCode.ButtonB);

        if require(game.ReplicatedStorage.TestingConsts).GAMEPAD or not UserInputService.MouseEnabled then
            game.GamepadService:DisableGamepadCursor();
            local GuiService = game:GetService("GuiService");
            GuiService.GuiNavigationEnabled = true;
            GuiService:AddSelectionParent("WindShrineSelection", u2);
            u2.SelectionGroup = true;
            GuiService:Select(u2);
        end;
    end;
end;

function u1.Close() -- Line: 361
    -- upvalues: u2 (ref), u5 (ref)
    if not u2.Visible then
        return;
    end;

    u2.Visible = false;

    if u5 then
        u5:StopHold();
    end;

    require(game.ReplicatedStorage.Gui.GamepadUtil).EnableYMenuSelect();

    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):UnbindAction("WindShrineGamepadCloseButton");
        local GuiService = game:GetService("GuiService");
        GuiService:RemoveSelectionGroup("WindShrineSelection");
        GuiService.GuiNavigationEnabled = false;
        GuiService.SelectedObject = nil;
    end;
end;

return u1;