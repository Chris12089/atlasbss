-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 2, Name: init
    p1.DisplayName = "Gummy Bear";
    p1.TalkReqs = { {
            Type = "Have Items",
            Items = { {
                    Category = "Accessory",
                    Type = "Gummy Mask",
                    Amount = 1
                } },
            Or = {
                Type = "Have Items",
                Items = { {
                        Category = "Accessory",
                        Type = "Gummy Boots",
                        Amount = 1
                    } }
            }
        } };

    local function tpPlayerBack(p2) -- Line: 31
        local Character = p2.Character;

        if not Character then
            return;
        end;

        local SpawnPos = p2:WaitForChild("SpawnPos", 1);

        if SpawnPos and SpawnPos.Value.p.Y > -1000 then
            Character:MoveTo(SpawnPos.Value.Position);

            return;
        end;

        Character:MoveTo(workspace.SpawnLocation.Position + Vector3.new(0, 5, 0));
    end;

    require(game.ReplicatedStorage.Quests.Beesmas2025Quests).InitGummyBear(p1);
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "Our Gummy Army marches forward at a steady, viscous pace", "An inevitable ooze that envelopes all things, uniting us all!", "This glorious gummy world awaits you and your Gummy Bee as well.", "A place where nothing is bitter, and EVERYTHING is sweet!" }
        }
    });
end;