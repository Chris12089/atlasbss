-- Decompiled with Potassium's decompiler.

local v1 = {};
local Events = require(game.ReplicatedStorage.Events);
local u2 = nil;
local u3 = false;
local u4 = nil;

local function show(p5, p6) -- Line: 21
    -- upvalues: u2 (ref), u3 (ref), u4 (ref)
    local v7 = require(game.ReplicatedStorage.EggTypes).Get(p6);
    local v8;

    if v7 == nil then
        v8 = false;
    else
        v8 = v7.TreatValue ~= nil;
    end;

    if not u2.Visible then
        u3 = false;
        u2.CancelButton.Text = "Cancel";
        u2.Info.Title.Text = v8 and "Auto-Feeding..." or u4;
        u2.Visible = true;
        require(game.ReplicatedStorage.Gui.BeePopUp).Close();
    end;

    local v9 = not v7 and "jellies" or (v7.PluralDisplayName or v7.DisplayName);
    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
    u2.Info.Count.Text = NumberCommas(p5) .. " " .. v9 .. " " .. (v8 and "fed" or "used");
end;

local function hide() -- Line: 55
    -- upvalues: u2 (ref)
    u2.Visible = false;
end;

function v1.Init(p10) -- Line: 60
    -- upvalues: u2 (ref), u4 (ref), u3 (ref), Events (copy), show (copy)
    u2 = p10:WaitForChild("AutoJellyBox");
    u4 = u2.Info.Title.Text;
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(u2);
    u2.Visible = false;
    u2.CancelButton.MouseButton1Click:Connect(function() -- Line: 70
        -- upvalues: u3 (ref), u2 (ref), Events (ref)
        if u3 then
            return;
        end;

        u3 = true;
        u2.CancelButton.Text = "Cancelling...";
        Events.ClientCall("AutoJellyCancel");
    end);
    Events.ClientListen("AutoJellyProgress", function(p11, p12) -- Line: 78
        -- upvalues: show (ref), u2 (ref)
        if p11 then
            show(p11, p12);

            return;
        end;

        u2.Visible = false;
    end);
end;

return v1;