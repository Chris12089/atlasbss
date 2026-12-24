-- Decompiled with Potassium's decompiler.

local v1 = {};
local EmotePos = script.EmotePart.EmotePos;
local u2 = {
    Happy = {
        Texture = script.TextureHappy.Texture
    },
    Sad = {
        Texture = script.TextureSad.Texture
    }
};
local UDim2_new_ret = UDim2.new(0, 0, 0, 0);
local UDim2_new_ret2 = UDim2.new(1, 0, 1, 0);

function v1.Run(u3, p4) -- Line: 35
    -- upvalues: u2 (copy), EmotePos (copy), UDim2_new_ret (copy), UDim2_new_ret2 (copy)
    local v5 = u2[p4];

    if not v5 then
        return;
    end;

    if not (u3 and u3.Parent) then
        return;
    end;

    local u6 = EmotePos:Clone();
    u6.Parent = u3;
    u6.Position = Vector3.new(0, -1, 0);
    local Image = u6.Gui.Image;
    Image.Image = v5.Texture;
    Image.Size = UDim2_new_ret;
    Image:TweenSize(UDim2_new_ret2, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1.5, true, function(p7) -- Line: 76
        -- upvalues: u3 (copy), Image (copy), UDim2_new_ret (ref), u6 (copy)
        if p7 == Enum.TweenStatus.Canceled then
            return;
        end;

        task.wait(2);

        if not (u3 and u3.Parent) then
            return;
        end;

        Image:TweenSize(UDim2_new_ret, Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.4, true, function() -- Line: 86
            -- upvalues: u6 (ref)
            u6:Destroy();
        end);
    end);
end;

return v1;