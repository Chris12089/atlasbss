-- Decompiled with Potassium's decompiler.

local u2 = {
    Redeem = function(p1) -- Line: 18, Name: Redeem
        require(game.ReplicatedStorage.Events).ClientCall("PromoCodeEvent", p1);
    end
};

function u2.InitBox(p3) -- Line: 24
    -- upvalues: u2 (copy)
    local TextField = p3:WaitForChild("TextField");
    local RedeemButton = p3:WaitForChild("RedeemButton");
    local u4 = false;
    RedeemButton.MouseButton1Click:connect(function() -- Line: 33
        -- upvalues: u4 (ref), TextField (copy), u2 (ref)
        if u4 then
            return;
        end;

        local Text = TextField.Text;

        if not Text then
            print("invalid code");

            return;
        end;

        local string_len_ret = string.len(Text);

        if string_len_ret <= 0 or string_len_ret > 100 then
            print("invalid code");

            return;
        end;

        u4 = true;
        u2.Redeem(Text);
        task.wait(0.4);
        u4 = false;
    end);
end;

return u2;