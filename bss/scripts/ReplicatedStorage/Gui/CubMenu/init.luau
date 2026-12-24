-- Decompiled with Potassium's decompiler.

local v1 = {};
local Menus = require(game.ReplicatedStorage.Menus);
local CubSkins = require(game.ReplicatedStorage.Cubs.CubSkins);
local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
local ClientStatCache = require(game.ReplicatedStorage.ClientStatCache);
local StatTools = require(game.ReplicatedStorage.StatTools);
require(game.ReplicatedStorage.Gui.MouseoverBox);
local u2 = script.CubSkinRow:Clone();
ScreenInfo.ResizeGui(u2);
local u3 = script.TitleBar:Clone();
ScreenInfo.ResizeGui(u3);
local u4 = script.EquippedRow:Clone();
ScreenInfo.ResizeGui(u4);
local u5 = script.YourCubRow:Clone();
ScreenInfo.ResizeGui(u5);
local u6 = script.ErrorBar:Clone();
ScreenInfo.ResizeGui(u6);
local u7 = script.PadBar:Clone();
ScreenInfo.ResizeGui(u7);
local u8 = script.SkinEquipNotice:Clone();
ScreenInfo.ResizeGui(u8);
local u9 = nil;
local u10 = nil;

function v1.Create() -- Line: 55
    -- upvalues: Menus (copy), u10 (ref), u3 (copy), u9 (ref), u5 (copy), ClientStatCache (copy), StatTools (copy), CubSkins (copy), u6 (copy), u7 (copy), u4 (copy), u2 (copy), u8 (copy)
    local u11 = Menus.Make("CubConsole", script.MenuColor.Value);
    u10 = u11;
    u11.RowsUnsized = true;
    u11.ForceVerticalScrollBarVisible = true;
    u11.BlockMouse = true;
    u11.AddRow(function() -- Line: 66
        return {
            TitleBar = {
                Name = "Cub Console",
                Color = script.MenuColor.Value
            }
        };
    end);

    local function pushSubtitle(u12, u13) -- Line: 78
        -- upvalues: u11 (copy), u3 (ref)
        u11.AddRow(function() -- Line: 80
            -- upvalues: u13 (copy), u3 (ref), u12 (copy)
            if u13 and not u13() then
                return nil;
            end;

            local v14 = u3:Clone();
            v14.Size = UDim2.new(0, v14.Size.X.Offset, 0, v14.Size.Y.Offset * 1.25);
            v14.Title.Text = u12;
            v14.Title.TextSize = v14.Title.TextSize * 1.25;

            return v14;
        end);
    end;

    local u15 = nil;
    local u16 = "Your Cub Buddy:";
    u11.AddRow(function() -- Line: 80
        -- upvalues: u15 (copy), u3 (ref), u16 (copy)
        if u15 and not u15() then
            return nil;
        end;

        local v17 = u3:Clone();
        v17.Size = UDim2.new(0, v17.Size.X.Offset, 0, v17.Size.Y.Offset * 1.25);
        v17.Title.Text = u16;
        v17.Title.TextSize = v17.Title.TextSize * 1.25;

        return v17;
    end);

    local function submitName(p18, p19) -- Line: 103
        -- upvalues: u9 (ref), u5 (ref), ClientStatCache (ref), StatTools (ref)
        if not u9 then
            return;
        end;

        u5:Clone();
        local v20 = ClientStatCache:Get();
        local EquippedCubFile = StatTools.GetEquippedCubFile(v20);

        if not p18 then
            if EquippedCubFile then
                u9.Text = EquippedCubFile.Name or "N/A";
            end;

            return;
        end;

        local Text = u9.Text;
        local string_len_ret = string.len(Text);
        local v21 = nil;

        if string_len_ret <= 0 then
            v21 = "Name cannot be empty";
        elseif string_len_ret > 16 then
            v21 = "Name cannot exceed " .. 16 .. " characters";
        end;

        if not v21 then
            require(game.ReplicatedStorage.Events).ClientCall("PlayerCubCommand", "RenameCub", {
                Name = Text
            });

            return;
        end;

        require(game.ReplicatedStorage.AlertBoxes):Push(v21, nil, "Red");

        if EquippedCubFile then
            u9.Text = EquippedCubFile.Name or "N/A";
        end;
    end;

    u11.AddRow(function() -- Line: 155
        -- upvalues: u5 (ref), ClientStatCache (ref), StatTools (ref), u9 (ref), CubSkins (ref), submitName (copy)
        local v22 = u5:Clone();
        local v23 = ClientStatCache:Get();
        local EquippedCubFile = StatTools.GetEquippedCubFile(v23);
        u9 = nil;

        if not EquippedCubFile then
            return nil;
        end;

        u9 = v22.NameFrame.TextField;
        u9.AutoLocalize = false;

        if EquippedCubFile then
            local v24 = require(game.ReplicatedStorage.AgeString)(EquippedCubFile.Age);
            v22.AgeFrame.AgeLabel.Text = v24;
            v22.AgeFrame.AgeLabel.TextScaled = string.len(v24) > 8;
            v22.SkinFrame.SkinLabel.Text = "Skin: " .. EquippedCubFile.Skin .. " Cub";
            v22.NameFrame.TextField.Text = EquippedCubFile.Name or "N/A";
            local Type = CubSkins.GetType(EquippedCubFile.Skin);
            v22.Icon.Image = Type.Thumbnail;
        end;

        u9.FocusLost:Connect(submitName);

        return v22;
    end);
    u11.AddRow(function() -- Line: 195
        -- upvalues: u5 (ref), ClientStatCache (ref), StatTools (ref), u6 (ref)
        u5:Clone();
        local v25 = ClientStatCache:Get();

        if StatTools.GetEquippedCubFile(v25) then
            return nil;
        end;

        return u6:Clone();
    end);
    u11.AddRow(function() -- Line: 210
        -- upvalues: u7 (ref)
        return u7:Clone();
    end);

    local function u27() -- Line: 218
        -- upvalues: u5 (ref), ClientStatCache (ref), StatTools (ref)
        u5:Clone();
        local v26 = ClientStatCache:Get();

        if v26 then
            return StatTools.GetEquippedCubFile(v26) ~= nil;
        end;

        return nil;
    end;

    local u28 = "Options:";
    u11.AddRow(function() -- Line: 80
        -- upvalues: u27 (copy), u3 (ref), u28 (copy)
        if u27 and not u27() then
            return nil;
        end;

        local v29 = u3:Clone();
        v29.Size = UDim2.new(0, v29.Size.X.Offset, 0, v29.Size.Y.Offset * 1.25);
        v29.Title.Text = u28;
        v29.Title.TextSize = v29.Title.TextSize * 1.25;

        return v29;
    end);
    u11.AddRow(function() -- Line: 228
        -- upvalues: u5 (ref), ClientStatCache (ref), StatTools (ref), u4 (ref)
        u5:Clone();
        local u30 = ClientStatCache:Get();

        if not u30 then
            return nil;
        end;

        if not StatTools.GetEquippedCubFile(u30) then
            return nil;
        end;

        local u31 = u4:Clone();

        if StatTools.CubIsActive(u30) then
            u31.ButtonOff.BackgroundTransparency = 0.7;
        else
            u31.ButtonOn.BackgroundTransparency = 0.7;
        end;

        local u32 = false;
        u31.ButtonOn.MouseButton1Click:Connect(function() -- Line: 251
            -- upvalues: u32 (ref), u31 (copy), u30 (copy)
            if u32 then
                return;
            end;

            u32 = true;
            u31.ButtonOn.BackgroundTransparency = 0;
            u31.ButtonOff.BackgroundTransparency = 0.7;
            require(game.ReplicatedStorage.Events).ClientCall("PlayerCubCommand", "SetActive", {
                Active = true
            });
            u30.Cubs.Active = true;
            task.wait(0.2);
            u32 = false;
        end);
        local u33 = false;
        u31.ButtonOff.MouseButton1Click:Connect(function() -- Line: 269
            -- upvalues: u33 (ref), u31 (copy), u30 (copy)
            if u33 then
                return;
            end;

            u33 = true;
            u31.ButtonOff.BackgroundTransparency = 0;
            u31.ButtonOn.BackgroundTransparency = 0.7;
            require(game.ReplicatedStorage.Events).ClientCall("PlayerCubCommand", "SetActive", {
                Active = false
            });
            u30.Cubs.Active = false;
            task.wait(0.2);
            u33 = false;
        end);

        return u31;
    end);
    u11.AddRow(function() -- Line: 291
        -- upvalues: u5 (ref), ClientStatCache (ref), StatTools (ref), u7 (ref)
        u5:Clone();
        local v34 = ClientStatCache:Get();

        if not v34 then
            return nil;
        end;

        if StatTools.GetEquippedCubFile(v34) then
            return u7:Clone();
        end;

        return nil;
    end);
    local OrderedTypes = CubSkins.GetOrderedTypes();

    local function skinBox(p35, p36) -- Line: 317
        -- upvalues: u2 (ref), ClientStatCache (ref), StatTools (ref)
        local v37 = u2:Clone();
        v37.Title.Text = p35.Name .. " Cub";
        local DescText = v37.DescFrame.DescText;
        local Description = p35.Description;

        if type(Description) == "function" then
            Description = Description();
        end;

        DescText.Text = Description;
        DescText.TextScaled = p35.DescTextScaled;

        if p35.DisplayTag then
            v37.TagFrame.TagText.Text = p35.DisplayTag;
            v37.TagFrame.Visible = true;
        else
            v37.TagFrame.Visible = false;
        end;

        v37.Shadeout.Visible = not p36;
        local v38 = false;
        local v39 = ClientStatCache:Get();

        if not v39 then
            return nil;
        end;

        local EquippedCubFile = StatTools.GetEquippedCubFile(v39);

        if EquippedCubFile then
            v38 = EquippedCubFile.Skin == p35.Name;
        end;

        v37.EquippedTag.Visible = v38;
        v37.Icon.Image = p35.Thumbnail;
        v37.EquipButton.Visible = false;

        if p36 then
            return v37;
        end;

        v37.EquipButton.Visible = false;

        return v37;
    end;

    local u40 = nil;
    local u41 = "Your Skins:";
    u11.AddRow(function() -- Line: 80
        -- upvalues: u40 (copy), u3 (ref), u41 (copy)
        if u40 and not u40() then
            return nil;
        end;

        local v42 = u3:Clone();
        v42.Size = UDim2.new(0, v42.Size.X.Offset, 0, v42.Size.Y.Offset * 1.25);
        v42.Title.Text = u41;
        v42.Title.TextSize = v42.Title.TextSize * 1.25;

        return v42;
    end);
    u11.AddRow(function() -- Line: 440
        -- upvalues: u8 (ref)
        return u8:Clone();
    end);
    u11.AddRow(function() -- Line: 445
        -- upvalues: ClientStatCache (ref), StatTools (ref), u6 (ref)
        local v43 = ClientStatCache:Get();

        if not v43 then
            return nil;
        end;

        local CubInfo = StatTools.GetCubInfo(v43);

        if CubInfo then
            CubInfo = #CubInfo.Skins > 0;
        end;

        if CubInfo then
            return nil;
        end;

        local v44 = u6:Clone();
        v44.Title.Text = " ( You don\'t have any skins )";

        return v44;
    end);

    for _, v in ipairs(OrderedTypes) do
        u11.AddRow(function() -- Line: 467
            -- upvalues: ClientStatCache (ref), StatTools (ref), v (copy), skinBox (copy)
            local v45 = ClientStatCache:Get();

            if not v45 then
                return nil;
            end;

            if StatTools.HasCubSkin(v45, v.Name) then
                return skinBox(v, true);
            end;

            return nil;
        end);
    end;

    u11.AddRow(function() -- Line: 481
        -- upvalues: u7 (ref)
        return u7:Clone();
    end);
    local u46 = nil;
    local u47 = "Unowned Skins:";
    u11.AddRow(function() -- Line: 80
        -- upvalues: u46 (copy), u3 (ref), u47 (copy)
        if u46 and not u46() then
            return nil;
        end;

        local v48 = u3:Clone();
        v48.Size = UDim2.new(0, v48.Size.X.Offset, 0, v48.Size.Y.Offset * 1.25);
        v48.Title.Text = u47;
        v48.Title.TextSize = v48.Title.TextSize * 1.25;

        return v48;
    end);

    for _, v in ipairs(OrderedTypes) do
        u11.AddRow(function() -- Line: 493
            -- upvalues: ClientStatCache (ref), StatTools (ref), v (copy), skinBox (copy)
            local v49 = ClientStatCache:Get();

            if not v49 then
                return nil;
            end;

            if StatTools.HasCubSkin(v49, v.Name) then
                return nil;
            end;

            return skinBox(v, false);
        end);
    end;

    u11.AddRow(function() -- Line: 507
        -- upvalues: ClientStatCache (ref), StatTools (ref), OrderedTypes (copy), u6 (ref)
        local v50 = ClientStatCache:Get();
        local CubInfo = StatTools.GetCubInfo(v50);

        if not CubInfo then
            return nil;
        end;

        if #CubInfo.Skins < #OrderedTypes then
            return nil;
        end;

        local v51 = u6:Clone();
        v51.Title.Text = " ( You own all the skins )";

        return v51;
    end);
    u11.AddRow(function() -- Line: 525
        -- upvalues: u7 (ref)
        return u7:Clone();
    end);

    return u11;
end;

function v1.Update() -- Line: 541
    -- upvalues: u10 (ref), u9 (ref)
    if not u10 then
        return;
    end;

    if not u10.IsOpen then
        return;
    end;

    if u9 and u9:IsFocused() then
        return;
    end;

    u10.ConstructContent();
end;

return v1;