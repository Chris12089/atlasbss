-- Decompiled with Potassium's decompiler.

return {
    Init = function() -- Line: 4, Name: Init
        if game:GetService("Players").LocalPlayer.UserId ~= 1912490 then
            return;
        end;

        local ReplicatedStorage = game:GetService("ReplicatedStorage");
        local TextChatService = game:GetService("TextChatService");
        local StarterGui = game:GetService("StarterGui");
        local Events = require(ReplicatedStorage:WaitForChild("Events"));

        local function DisplaySystemMessage(u1) -- Line: 19
            -- upvalues: TextChatService (copy), StarterGui (copy)
            if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
                local v2 = TextChatService:FindFirstChild("TextChannels") and TextChatService.TextChannels:FindFirstChild("RBXSystem");

                if v2 then
                    local v3 = u1:gsub("<", "&lt;"):gsub(">", "&gt;");
                    v2:DisplaySystemMessage(string.format("<font color=\'#FFAA00\'><b>%s</b></font>", v3));
                end;
            else
                pcall(function() -- Line: 33
                    -- upvalues: StarterGui (ref), u1 (copy)
                    StarterGui:SetCore("ChatMakeSystemMessage", {
                        Text = u1,
                        Color = Color3.fromRGB(255, 170, 0),
                        Font = Enum.Font.SourceSansBold,
                        FontSize = Enum.FontSize.Size18
                    });
                end);
            end;
        end;

        Events.ClientListen("AdminFeedback", function(p4) -- Line: 45
            -- upvalues: DisplaySystemMessage (copy)
            if p4 and type(p4) == "string" then
                DisplaySystemMessage(p4);
            end;
        end);
    end
};