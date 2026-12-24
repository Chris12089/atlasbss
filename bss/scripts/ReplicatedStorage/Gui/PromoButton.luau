-- Decompiled with Potassium's decompiler.

local v1 = {};
local TimeString = require(game.ReplicatedStorage.TimeString);

function v1.Init(p2) -- Line: 8
    -- upvalues: TimeString (copy)
    local PromoButton = p2:WaitForChild("PromoButton");
    PromoButton.Timer.Text = "";
    local ScreenInfo = require(game.ReplicatedStorage.ScreenInfo);
    ScreenInfo.ResizeGui(PromoButton);
    local PromoPopUp = p2:WaitForChild("PromoPopUp");
    ScreenInfo.ResizeGui(PromoPopUp);
    local Position = PromoPopUp.Position;
    local u3 = PromoPopUp.Position + UDim2.new(1, 0, 0, 0);
    local u4 = false;
    PromoPopUp.Position = u3;
    PromoPopUp.CloseButton.Visible = false;

    local function closePopup() -- Line: 32
        -- upvalues: u4 (ref), PromoPopUp (copy), u3 (copy)
        if not u4 then
            return;
        end;

        u4 = false;
        PromoPopUp.CloseButton.Visible = false;
        PromoPopUp:TweenPosition(u3, "Out", "Quad", 0.2, true);
    end;

    local function openPopup() -- Line: 41
        -- upvalues: u4 (ref), PromoPopUp (copy), Position (copy)
        if u4 then
            return;
        end;

        u4 = true;
        PromoPopUp.Visible = true;
        PromoPopUp.CloseButton.Visible = true;
        PromoPopUp:TweenPosition(Position, "Out", "Quint", 0.3, true);
    end;

    task.spawn(function() -- Line: 49
        -- upvalues: PromoButton (copy), TimeString (ref)
        task.wait(0.5);
        local v5 = require(game.ReplicatedStorage.Events).ClientCall("GetPromoInfo");

        if v5 < 0 then
            PromoButton.Visible = false;

            return;
        end;

        PromoButton.Visible = true;

        while true do
            v5 = v5 - 1;

            if v5 < 0 then
                break;
            end;

            PromoButton.Timer.Text = TimeString(v5);
            task.wait(1);
        end;

        PromoButton.Visible = false;
    end);
    local u6 = {};
    PromoButton.MouseButton1Click:connect(function() -- Line: 79
        -- upvalues: u6 (copy), PromoButton (copy), u4 (ref), PromoPopUp (copy), u3 (copy), Position (copy)
        if u6[PromoButton] then
            return;
        end;

        u6[PromoButton] = true;

        if u4 then
            if u4 then
                u4 = false;
                PromoPopUp.CloseButton.Visible = false;
                PromoPopUp:TweenPosition(u3, "Out", "Quad", 0.2, true);
            end;
        elseif not u4 then
            u4 = true;
            PromoPopUp.Visible = true;
            PromoPopUp.CloseButton.Visible = true;
            PromoPopUp:TweenPosition(Position, "Out", "Quint", 0.3, true);
        end;

        task.wait(0.2);
        u6[PromoButton] = false;
    end);
    PromoPopUp.BuyButton.MouseButton1Click:connect(function() -- Line: 92
        -- upvalues: u6 (copy), PromoPopUp (copy)
        if u6[PromoPopUp.BuyButton] then
            return;
        end;

        u6[PromoPopUp.BuyButton] = true;
        require(game.ReplicatedStorage.Events).ClientCall("PlayerPurchase", "Bear Bee");
        task.wait(0.2);
        u6[PromoPopUp.BuyButton] = false;
    end);
    PromoPopUp.CloseButton.MouseButton1Click:connect(function() -- Line: 101
        -- upvalues: u6 (copy), PromoPopUp (copy), u4 (ref), u3 (copy)
        if u6[PromoPopUp.CloseButton] then
            return;
        end;

        u6[PromoPopUp.CloseButton] = true;

        if u4 then
            u4 = false;
            PromoPopUp.CloseButton.Visible = false;
            PromoPopUp:TweenPosition(u3, "Out", "Quad", 0.2, true);
        end;

        task.wait(0.2);
        u6[PromoPopUp.CloseButton] = false;
    end);
end;

return v1;