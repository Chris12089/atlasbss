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
                    } },
                Or = {
                    Type = "Have Items",
                    Items = { {
                            Category = "Collector",
                            Type = "Gummyballer",
                            Amount = 1
                        } }
                }
            }
        } };

    local function tpPlayerBack(p2) -- Line: 39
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

    p1:AddOverrideEvent({
        Type = "Options",
        StartReqs = { {
                Type = "Quest Is In Progress",
                Quest = "GummyBearXmas26"
            } },
        Start = {
            Say = { "A new year, a GOO YEAR, has begun!", "Your goo year\'s resolution: Prepare the beacon at once." }
        },
        Options = {
            {
                Text = "Talk to Gummy Bear."
            },
            {
                Text = "Return to your hive.",
                ActionTag = "GBTeleportToHive",
                Action = tpPlayerBack,
                Response = {
                    Say = { "Back to work, soldier!" }
                }
            }
        }
    });
    require(game.ReplicatedStorage.Quests.Beesmas2026Quests).InitGummyBear(p1);
    p1:AddOverrideEvent({
        Type = "Options",
        Start = {
            Say = { "A beekeeper approaches, Gummy Bee!" }
        },
        Options = {
            {
                Text = "Talk to Gummy Bear."
            },
            {
                Text = "Return to your hive.",
                ActionTag = "GBTeleportToHive",
                Action = tpPlayerBack,
                Response = {
                    Say = { "Back to work, soldier!" }
                }
            }
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "Our Gummy Army marches forward at a steady, viscous pace", "An inevitable ooze that envelopes all things, uniting us all!", "This glorious gummy world awaits you and your Gummy Bee as well.", "A place where nothing is bitter, and EVERYTHING is sweet!" }
        }
    });
end;