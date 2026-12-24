-- Decompiled with Potassium's decompiler.

return {
    Run = function() -- Line: 4, Name: Run
        local DataStore = require(game.ServerStorage.DataStore);
        DataStore.GetDataStore("TestStore827984");
        local script_TestSavableClass = require(script.TestSavableClass);
        local v1 = {
            Pets = { script_TestSavableClass.new("Sam", 12), script_TestSavableClass.new("Panda", 10) }
        };
        v1.Pets[2]:SetAge(11);
        local HttpService = game:GetService("HttpService");
        local v2 = HttpService:JSONEncode(v1);
        print("str before: \n" .. v2);
        local v3, v4 = DataStore.WaitUntilSave("TestStore827984", 12345, v1);

        if not v3 then
            error("could not save: " .. v4);
        end;

        task.wait(2);
        local v5, v6 = DataStore.Load("TestStore827984", 12345);

        if not v5 then
            error("could not load");
        end;

        local v7 = HttpService:JSONEncode(v6);
        print("str afterr: \n" .. v7);
        v6.Pets[1] = script_TestSavableClass.new(nil, nil, v6.Pets[1]);
        v6.Pets[2] = script_TestSavableClass.new(nil, nil, v6.Pets[2]);
        v6.Pets[1]:SetAge(1);
        local v8 = HttpService:JSONEncode(v6);
        print("str after2: \n" .. v8);
    end
};