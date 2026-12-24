-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};
u1.Cache = u2;

function u1.GetCache() -- Line: 20
    -- upvalues: u2 (copy)
    return u2;
end;

function u1.ClientInit() -- Line: 25
    -- upvalues: u2 (copy), u1 (copy)
    local Events = require(game.ReplicatedStorage.Events);
    Events.ClientListen("CyclingShopEvent", function(p3) -- Line: 30
        -- upvalues: u2 (ref), u1 (ref)
        for i, v in pairs(p3) do
            local _ = u2[i];
            u2[i] = v;
            u1.RefreshPhysicalVisualsForBundle(i, v);
        end;
    end);
    Events.ClientCall("CyclingShopEvent");
    task.spawn(function() -- Line: 75
        -- upvalues: u2 (ref), Events (copy)
        while true do
            task.wait(12);

            if next(u2) ~= nil then
                break;
            end;

            warn("CyclingShopTools: no shop offers from the server yet, asking again");
            Events.ClientCall("CyclingShopEvent");
        end;
    end);
end;

function u1.RefreshPhysicalVisualsForBundle(p4, p5) -- Line: 89
    for _, child in ipairs(game.Workspace.Shops:GetChildren()) do
        local Items = child:FindFirstChild("Items");

        if not Items then
            print("no items in shop " .. child.Name);
        end;

        for _, child2 in ipairs(Items:GetChildren()) do
            if child2.ItemType.Value == p4 and child2.ItemCategory.Value == "Bundle" then
                local ImageLabel = child2.SurfaceGui.ImageLabel;

                if p5.Icon then
                    ImageLabel.Image = p5.Icon;
                end;

                if p5.IconCount then
                    local NumberCommas = require(game.ReplicatedStorage.NumberCommas);
                    ImageLabel.AmountLabel.Text = "x" .. NumberCommas(p5.IconCount);
                    ImageLabel.AmountLabel.Visible = true;
                else
                    ImageLabel.AmountLabel.Visible = false;
                end;
            end;
        end;
    end;
end;

function u1.ClientRefresh() -- Line: 134
end;

function u1.GetBundleInfo(p6, p7) -- Line: 142
    -- upvalues: u2 (copy)
    if require(game.ReplicatedStorage.IsClient) then
        return u2[p6];
    end;

    return require(game.ServerStorage.ServerCyclingShopTools).GetBundleInfo(p6, p7);
end;

return u1;