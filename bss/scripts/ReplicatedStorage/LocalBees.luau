-- Decompiled with Potassium's decompiler.

local u1 = {
    GetHideBeesSetting = function() -- Line: 5, Name: GetHideBeesSetting
        return require(game.ReplicatedStorage.ClientStatCache):Get({ "Settings", "HideOtherBees" });
    end
};

function u1.Init() -- Line: 13
    -- upvalues: u1 (copy)
    local UserId = game:GetService("Players").LocalPlayer.UserId;
    local Bees = workspace:FindFirstChild("Bees");
    Bees.ChildAdded:Connect(function(p2) -- Line: 21
        -- upvalues: u1 (ref), Bees (copy), UserId (copy)
        if u1.GetHideBeesSetting() then
            task.wait(0.1);

            if p2.Parent == Bees then
                local OwnerId = p2:FindFirstChild("OwnerId");

                if OwnerId and OwnerId.Value ~= UserId then
                    p2.Parent = game.ReplicatedStorage.LocalBeePartContainer;
                end;
            end;
        end;
    end);

    if u1.GetHideBeesSetting() then
        u1.HideOtherPlayersBees();
    end;
end;

function u1.HideOtherPlayersBees() -- Line: 52
    local UserId = game:GetService("Players").LocalPlayer.UserId;
    local OwnerBeeArrays = require(game.ReplicatedStorage.LocalAnimation.LocalBees).GetOwnerBeeArrays();

    for i, v in pairs(OwnerBeeArrays) do
        if i ~= UserId then
            for _, v2 in ipairs(v) do
                if v2.FlyingEntity then
                    v2.FlyingEntity:Destroy();
                end;
            end;
        end;
    end;
end;

function u1.RevealOtherPlayersBees() -- Line: 93
end;

return u1;