-- Decompiled with Potassium's decompiler.

return {
    InitChat = function() -- Line: 6, Name: InitChat
        local StarterGui = game:GetService("StarterGui");
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true);
        require(game.ReplicatedStorage.Gui.AdminFeedbackListener).Init();
        task.spawn(function() -- Line: 18
            -- upvalues: StarterGui (copy)
            task.wait();

            while true do
                local success, result = pcall(function() -- Line: 22
                    -- upvalues: StarterGui (ref)
                    StarterGui:SetCore("ChatActive", false);
                end);

                if success then
                    break;
                end;

                print(result);
                task.wait(0.15);
            end;

            local v1;

            while true do
                v1 = StarterGui:GetCore("ChatWindowSize");

                if v1 then
                    break;
                end;

                task.wait(0.15);
            end;

            require(game.ReplicatedStorage.ScreenInfo).GetTileScale();
            local UDim2_new_ret = UDim2.new(1 - v1.X.Scale, 0, 0, 0);
            game.StarterGui:SetCore("ChatWindowPosition", UDim2_new_ret);
            StarterGui:SetCore("ChatActive", true);
        end);
    end
};