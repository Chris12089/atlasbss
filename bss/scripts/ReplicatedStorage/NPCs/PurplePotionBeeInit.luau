-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1, Name: init
    local v2 = {};

    for i = 1, 100 do
        local v3 = { "abba ", "sooo ", "now ", "enter ", "yeah ", "that ", "me ", "sun ", "pass ", "YA HEAR" };
        local v4 = v3[math.random(#v3)] .. " " .. v3[math.random(#v3)] .. ".";
        table.insert(v2, v4);
        local _ = i;
    end;

    p1:AddEvent({
        Quest = {
            Name = "Purple Potion Bee: The Quest",
            Tasks = { {
                    Type = "Collect Tokens",
                    Tag = "Gummy Star",
                    Amount = 1234
                }, {
                    Type = "Collect Tokens",
                    Tag = "Blue Bomb",
                    Amount = 50000
                }, {
                    Type = "Pop Bubbles",
                    Amount = 123456
                } },
            Rewards = { {
                    Category = "Honey",
                    Amount = 666666666666666
                }, {
                    Category = "Eggs",
                    Type = "Micro-Converter",
                    Amount = 1000,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "PurplePotion",
                    Amount = 1,
                    IgnoreCap = true
                }, {
                    Category = "Eggs",
                    Type = "StarTreat",
                    Amount = 15,
                    IgnoreCap = true
                }, {
                    Category = "Buff",
                    Type = "Pollen Boost",
                    Amount = 288
                }, {
                    Category = "Buff",
                    Type = "Conversion Boost",
                    Amount = 192
                }, {
                    Category = "Buff",
                    Type = "Honeyday Event",
                    Amount = 1
                } }
        },
        Start = {
            Say = { "@3524ttg0u9t", "I\'m not one to dabble in rabble", "Anmd you can" }
        },
        Ongoing = {
            Say = { "I know deep down that Science Bear is right,", "But I just can\'t help but feel like the Clover Field is lucky!", "I mean, why else would people fixate on four leaf clovers?", "Come back when you\'ve collected 100,000 pollen from the Clover Field." }
        },
        Finish = {
            Say = v2
        }
    });
    p1:AddEvent({
        Type = "Repeat Dialogue",
        Ongoing = {
            Say = { "get the buzz out of my face right now so help me", "You aren\'t special", "Drink me for x1.5 Red and Blue pollen, Glue Buffs, and more." }
        }
    });
end;