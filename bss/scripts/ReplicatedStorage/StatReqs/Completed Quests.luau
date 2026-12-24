-- Decompiled with Potassium's decompiler.

return {
    Description = function(p1) -- Line: 7, Name: Description
        if p1.Name then
            local v2 = require(game.ReplicatedStorage.Quests):Get(p1.Name);

            if v2 then
                return "Complete \"" .. (v2.DisplayName or p1.Name) .. "\"";
            end;

            return "error: no quest named " .. tostring(p1.Name);
        end;

        local v3 = p1.Amount or 1;
        local v4 = "Complete " .. require(game.ReplicatedStorage.NumberCommas)(v3) .. " ";

        if p1.Pool then
            v4 = v4 .. p1.Pool .. " ";
        elseif p1.TotalTag then
            if p1.VisiblePoolName then
                v4 = v4 .. p1.VisiblePoolName .. " ";
            else
                v4 = v4 .. p1.TotalTag .. " ";
            end;
        end;

        local v5 = v4 .. "Quest";

        if v3 > 1 then
            v5 = v5 .. "s";
        end;

        return v5;
    end,

    ProgressDescription = function(p6, p7) -- Line: 46, Name: ProgressDescription
        if p6.Name then
            return "";
        end;

        local v8 = p6.Amount or 1;
        require(game.ReplicatedStorage.NumberCommas);
        local v9;

        if p6.TotalTag then
            v9 = require(game.ReplicatedStorage.StatTools).GetTotal(p7, p6.TotalTag);
        else
            local QuestPoolCounts = p7.Totals.QuestPoolCounts;

            if not QuestPoolCounts then
                QuestPoolCounts = {};
                p7.Totals.QuestPoolCount = QuestPoolCounts;
            end;

            v9 = QuestPoolCounts[p6.Pool] or 0;
        end;

        return "(" .. v9 .. "/" .. v8 .. ")";
    end,

    Check = function(p10, p11) -- Line: 84, Name: Check
        local Quests = p10.Quests;
        local v12 = not Quests and p10.Name and { p10.Name } or Quests;

        if v12 then
            for _, v in ipairs(v12) do
                if not require(game.ReplicatedStorage.Quests):FlaggedComplete(v, p11) then
                    return false;
                end;
            end;

            return true;
        end;

        local v13 = 0;

        if p10.Pool then
            local QuestPoolCounts = p11.Totals.QuestPoolCounts;

            if not QuestPoolCounts then
                QuestPoolCounts = {};
                p11.Totals.QuestPoolCount = QuestPoolCounts;
            end;

            v13 = QuestPoolCounts[p10.Pool] or 0;
        elseif p10.TotalTag then
            v13 = require(game.ReplicatedStorage.StatTools).GetTotal(p11, p10.TotalTag);
        end;

        return (p10.Amount or 1) <= v13;
    end
};