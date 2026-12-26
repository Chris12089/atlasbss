-- Decompiled with Potassium's decompiler.

task.wait();
require(game.ReplicatedStorage.RainbowPartAnimator).Init();
task.spawn(function() -- Line: 12
    task.wait();
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();

    if not v1 then
        return;
    end;

    if require(game.ReplicatedStorage.StatTools).HasFlag(v1, "CutVines") and game.Workspace.Toys:FindFirstChild("Vines") then
        game.Workspace.Toys.Vines.Vines:Destroy();
    end;
end);
task.spawn(function() -- Line: 29
    task.wait();

    if require(game.ReplicatedFirst.PlaceInfo).PlaceType ~= "Main" then
        return;
    end;

    local workspace_Sprouts = workspace.Sprouts;
    local WTs = game.Workspace.Particles:WaitForChild("WTs");

    local function makeInvisible(p2) -- Line: 46
        p2.Transparency = 1;

        if p2.Name ~= "Sprout" then
            return;
        end;

        p2.PointLight.Enabled = false;
        p2.GuiPos.Gui.Enabled = false;
        p2.Sparkles.Enabled = false;
    end;

    local function makeVisible(p3, p4) -- Line: 54
        p3.Transparency = p4;

        if p3.Name ~= "Sprout" then
            return;
        end;

        p3.PointLight.Enabled = true;
        p3.GuiPos.Gui.Enabled = true;
        p3.Sparkles.Enabled = true;
    end;

    local v5 = {};

    for _, child in ipairs(workspace_Sprouts:GetChildren()) do
        if not child:FindFirstChild("RainbowTag") then
            v5[child] = child.Transparency;
            child.Transparency = 1;

            if child.Name == "Sprout" then
                child.PointLight.Enabled = false;
                child.GuiPos.Gui.Enabled = false;
                child.Sparkles.Enabled = false;
            end;
        end;
    end;

    for _, child in ipairs(WTs:GetChildren()) do
        v5[child] = child.Transparency;
        child.Transparency = 1;

        if child.Name == "Sprout" then
            child.PointLight.Enabled = false;
            child.GuiPos.Gui.Enabled = false;
            child.Sparkles.Enabled = false;
        end;
    end;

    local v6 = tick() + 300;

    while true do
        task.wait(0.05);

        if v6 < tick() then
            break;
        end;

        for i, _ in pairs(v5) do
            if i.Parent then
                i.Transparency = 1;

                if i.Name == "Sprout" then
                    i.PointLight.Enabled = false;
                    i.GuiPos.Gui.Enabled = false;
                    i.Sparkles.Enabled = false;
                end;
            end;
        end;
    end;

    for i, v in pairs(v5) do
        if i.Parent then
            i.Transparency = v;

            if i.Name == "Sprout" then
                i.PointLight.Enabled = true;
                i.GuiPos.Gui.Enabled = true;
                i.Sparkles.Enabled = true;
            end;
        end;
    end;
end);