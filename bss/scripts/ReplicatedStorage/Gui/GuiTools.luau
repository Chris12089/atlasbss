-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = false;
local u3 = nil;
local u4 = nil;

function u1.Init() -- Line: 17
    -- upvalues: u2 (ref), u3 (ref), u4 (ref)
    if u2 then
        return;
    end;

    u2 = true;
    local ScreenGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
    u3 = ScreenGui:WaitForChild("MeterHUD");
    u4 = ScreenGui:WaitForChild("TutorialButton");
end;

function u1.HideAll() -- Line: 39
    -- upvalues: u1 (copy), u3 (ref), u4 (ref)
    u1.Init();
    u3.Visible = false;
    u4.Visible = false;
    require(game.ReplicatedStorage.Activatables).HideButton();
    require(game.ReplicatedStorage.MenuTools).HideRoot();
    local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();

    if Active then
        Active:Hide();
    end;

    require(game.ReplicatedStorage.Gui.TileDisplay).Hide();
    require(game.ReplicatedStorage.Activatables).HideButton();
end;

function u1.ShowAll() -- Line: 68
    -- upvalues: u1 (copy), u3 (ref), u4 (ref)
    u1.Init();
    u3.Visible = true;
    u4.Visible = true;
    local Active = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();

    if Active then
        Active:Reveal();
    end;

    require(game.ReplicatedStorage.MenuTools).ShowRoot();
    require(game.ReplicatedStorage.Activatables).ShowButton();
    require(game.ReplicatedStorage.Gui.TileDisplay).Show();
end;

return u1;