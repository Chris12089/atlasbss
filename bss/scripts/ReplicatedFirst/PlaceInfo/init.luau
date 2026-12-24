-- Decompiled with Potassium's decompiler.

local v1 = {};
local TeleportManager = require(game.ReplicatedStorage.TeleportManager);
local PlaceType = TeleportManager.GetPlaceType();
v1.IsMain = PlaceType == "Main";
v1.IsHiveHub = PlaceType == "Hive Hub";
v1.IsClassicMinigame = PlaceType == "Classic Minigame";
v1.PlaceType = PlaceType;
game.ReplicatedFirst.PlaceType.Value = PlaceType;
script.IsHiveHub.Value = v1.IsHiveHub;
script.IsClassicMinigame.Value = v1.IsClassicMinigame;
v1.IsReleaseGame = TeleportManager.GetExperienceID() == 601130232;
v1.ExperienceID = TeleportManager.GetExperienceID();
v1.ExperienceName = TeleportManager.GetExperienceName();
v1.IsPrivateTest = ({
    ["Test Group"] = true,
    Buzz = true,
    Buzztest2 = true
})[v1.ExperienceName] or false;
v1.IsTestPlace = v1.IsPrivateTest or v1.ExperienceName == "Public Test Realm";
local RunService = game:GetService("RunService");
v1.IsStudio = RunService:IsStudio();

if not RunService:IsClient() then
    local function getServerType() -- Line: 44
        return game.PrivateServerId == "" and "StandardServer" or (game.PrivateServerOwnerId == 0 and "ReservedServer" or "VIPServer");
    end;

    v1.IsPublicServer = (game.PrivateServerId == "" and "StandardServer" or (game.PrivateServerOwnerId == 0 and "ReservedServer" or "VIPServer")) == "StandardServer";
    script.IsPublicServer.Value = v1.IsPublicServer;
end;

return v1;