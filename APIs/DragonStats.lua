return {
    Version = "TTJYStudioERA@DragonStats#1.0";
    Function = function(opts)
        opts = opts or {};

        local Players = game:GetService("Players");

        local Config = opts.Config;
        local Client = opts.Client;

        local twait = task.wait;
        local tclear = table.clear;
        local mabs = math.abs;
        local mclamp = math.clamp;
        local mfloor = math.floor;

        local STAT_DEFS = {
            {Key = "BiteCooldown",         Folder = "CombatStats",   Min = 0,   Max = 10,   Step = 0.1, Default = 3,    EN = "Bite Cooldown",          TH = "คูลดาวน์การกัด"};
            {Key = "BiteRadius",           Folder = "CombatStats",   Min = 1,   Max = 500,  Step = 1,   Default = 30,   EN = "Bite Radius",            TH = "ระยะการกัด"};
            {IsSpace = true};
            {Key = "BoostFlyDashCooldown", Folder = "MovementStats", Min = 0,   Max = 10,   Step = 0.1, Default = 0,    EN = "Boost Fly Dash Cooldown", TH = "คูลดาวน์พุ่งบินเร่งความเร็ว"};
            {Key = "BoostSpeed",           Folder = "M ovementStats", Min = 0,   Max = 500,  Step = 1,   Default = 0,    EN = "Boost Speed",             TH = "ความเร็วตอนบูสต์"};
            {Key = "BoostSpeedAdd",        Folder = "MovementStats", Min = 0,   Max = 500,  Step = 1,   Default = 0,    EN = "Boost Speed Add",         TH = "ความเร็วบูสต์เพิ่มเติม"};
            {Key = "BoostSpeedMultiplier", Folder = "MovementStats", Min = 0,   Max = 500,  Step = 1,   Default = 100,  EN = "Boost Speed Multiplier",  TH = "ตัวคูณความเร็วบูสต์"};
            {Key = "Dash3TimeUseCooldown", Folder = "MovementStats", Min = 0,   Max = 15,   Step = 0.1, Default = 4.5,  EN = "Dash 3-Use Cooldown",     TH = "คูลดาวน์แดชครบ 3 ครั้ง"};
            {Key = "DashCooldown",         Folder = "MovementStats", Min = 0,   Max = 10,   Step = 0.1, Default = 0.4,  EN = "Dash Cooldown",           TH = "คูลดาวน์แดช"};
            {Key = "DashForce",            Folder = "MovementStats", Min = 0,   Max = 50,   Step = 0.5, Default = 2,    EN = "Dash Force",              TH = "แรงแดช"};
            {Key = "FlyDashCooldown",      Folder = "MovementStats", Min = 0,   Max = 10,   Step = 0.1, Default = 0.4,  EN = "Fly Dash Cooldown",       TH = "คูลดาวน์พุ่งตอนบิน"};
            {Key = "FlySpeed",             Folder = "MovementStats", Min = 1,   Max = 300,  Step = 1,   Default = 33,   EN = "Fly Speed",               TH = "ความเร็วในการบิน"};
            {Key = "FlyTurnSpeed",         Folder = "MovementStats", Min = 0.1, Max = 10,   Step = 0.1, Default = 0.4,  EN = "Fly Turn Speed",          TH = "ความเร็วการเลี้ยวตอนบิน"};
            {Key = "JumpCooldown",         Folder = "MovementStats", Min = 0,   Max = 10,   Step = 0.1, Default = 0.5,  EN = "Jump Cooldown",           TH = "คูลดาวน์กระโดด"};
            {Key = "JumpForce",            Folder = "MovementStats", Min = 0,   Max = 50,   Step = 0.5, Default = 1,    EN = "Jump Force",              TH = "แรงกระโดด"};
            {Key = "TrackRadius",          Folder = "MovementStats", Min = 1,   Max = 2000, Step = 1,   Default = 336,  EN = "Track Radius",            TH = "ระยะติดตาม"};
            {Key = "TurnSpeed",            Folder = "MovementStats", Min = 0.1, Max = 10,   Step = 0.1, Default = 0.3,  EN = "Turn Speed",              TH = "ความเร็วในการเลี้ยว"};
            {Key = "WalkSpeed",            Folder = "MovementStats", Min = 1,   Max = 300,  Step = 1,   Default = 27,   EN = "Walk Speed",              TH = "ความเร็วในการเดิน"};
            {Key = "WalkSpeedMultiplier",  Folder = "MovementStats", Min = 0.1, Max = 10,   Step = 0.1, Default = 0.2,  EN = "Walk Speed Multiplier",   TH = "ตัวคูณความเร็วเดิน"};
        };

        local StatByKey = {};
        for i = 1, #STAT_DEFS do
            local def = STAT_DEFS[i];
            if def.Key then StatByKey[def.Key] = def; end;
        end;

        local GameDefaults = {};
        local AppliedValues = {};
        local UserEdited = {};
        local TrackedByKey = {};
        local TrackedConns = {};
        local CharConns = {};
        local AttachedDragons = {};
        local LastDragonName, MountedDragon, SilentSync = nil, nil, false;

        local function formatVal(def, raw)
            local v = mclamp(tonumber(raw) or def.Default, def.Min, def.Max);
            if def.Step >= 1 then return mfloor(v + 0.5); end;
            return mfloor(v * 100 + 0.5) / 100;
        end;

        local function syncSliderUI(key, val)
            local GG = (getgenv and getgenv()) or _G;
            local windy = GG and GG.Windy;
            local cache = windy and windy.ScriptCache;
            local elem = cache and cache["DragonStat_" .. key];
            if elem and elem.Set then
                SilentSync = true;
                elem:Set(val);
                SilentSync = false;
            end;
        end;

        local function writeStatValue(valObj, key, rawVal)
            local def = StatByKey[key];
            if not (valObj and valObj.Parent and def) then return; end;
            local target = rawVal;
            if valObj:IsA("IntValue") then
                target = mfloor(target + 0.5);
            end;
            AppliedValues[valObj] = target;
            valObj.Value = target;
        end;

        local ctx = {
            Defaults = {};
            AutoData = {};
        };

        function ctx:ApplyStat(key)
            local dCfg = Config and Config.Dragon;
            if not dCfg then return; end;
            local bucket = TrackedByKey[key];
            if not bucket then return; end;

            local targetVal = dCfg[key];
            local defVal = self.Defaults[key];
            if targetVal == nil then return; end;

            local edited = (defVal == nil) or (mabs(targetVal - defVal) >= 1e-4);
            UserEdited[key] = edited or nil;

            for valObj in next, bucket do
                if valObj and valObj.Parent then
                    if MountedDragon and not valObj:IsDescendantOf(MountedDragon) then
                        continue;
                    end;
                    if edited then
                        writeStatValue(valObj, key, targetVal);
                    elseif GameDefaults[valObj] ~= nil then
                        writeStatValue(valObj, key, GameDefaults[valObj]);
                        AppliedValues[valObj] = nil;
                    end;
                else
                    bucket[valObj] = nil;
                    GameDefaults[valObj] = nil;
                    AppliedValues[valObj] = nil;
                end;
            end;
        end;

        function ctx:RestoreAll()
            for valObj, defVal in next, GameDefaults do
                if valObj and valObj.Parent and defVal ~= nil then
                    AppliedValues[valObj] = defVal;
                    valObj.Value = defVal;
                end;
            end;
            tclear(UserEdited);
        end;

        local function detachDragon(dragon)
            local conns = TrackedConns[dragon];
            if conns then
                for i = 1, #conns do
                    if conns[i] then conns[i]:Disconnect(); end;
                end;
                TrackedConns[dragon] = nil;
            end;
            AttachedDragons[dragon] = nil;
            if MountedDragon == dragon then MountedDragon = nil; end;

            for key, bucket in next, TrackedByKey do
                for valObj in next, bucket do
                    if not valObj.Parent or valObj:IsDescendantOf(dragon) then
                        bucket[valObj] = nil;
                        GameDefaults[valObj] = nil;
                        AppliedValues[valObj] = nil;
                    end;
                end;
            end;
        end;

        local function hookStatObject(dragon, def, valObj)
            local key = def.Key;
            local conns = TrackedConns[dragon];
            if not conns then return; end;

            local bucket = TrackedByKey[key];
            if not bucket then
                bucket = {};
                TrackedByKey[key] = bucket;
            end;
            if bucket[valObj] then return; end;
            bucket[valObj] = true;

            GameDefaults[valObj] = valObj.Value;
            ctx.Defaults[key] = valObj.Value;

            conns[#conns + 1] = valObj:GetPropertyChangedSignal("Value"):Connect(function()
                local cur = valObj.Value;
                local expected = AppliedValues[valObj];
                if expected ~= nil and mabs(cur - expected) < 1e-4 then
                    return;
                end;

                GameDefaults[valObj] = cur;
                ctx.Defaults[key] = cur;

                local dCfg = Config and Config.Dragon;
                if UserEdited[key] and dCfg and dCfg[key] ~= nil then
                    writeStatValue(valObj, key, dCfg[key]);
                elseif dCfg then
                    local formatted = formatVal(def, cur);
                    dCfg[key] = formatted;
                    syncSliderUI(key, formatted);
                end;
            end);

            local dCfg = Config and Config.Dragon;
            if UserEdited[key] and dCfg and dCfg[key] ~= nil and (not MountedDragon or MountedDragon == dragon) then
                writeStatValue(valObj, key, dCfg[key]);
            end;
        end;

        local function attachFolder(dragon, folder)
            local folderName = folder.Name;
            local conns = TrackedConns[dragon];
            if not conns then return; end;

            for i = 1, #STAT_DEFS do
                local def = STAT_DEFS[i];
                if def.Folder == folderName then
                    local valObj = folder:FindFirstChild(def.Key);
                    if valObj and valObj:IsA("ValueBase") then
                        hookStatObject(dragon, def, valObj);
                    end;
                end;
            end;

            conns[#conns + 1] = folder.ChildAdded:Connect(function(child)
                local def = StatByKey[child.Name];
                if def and def.Folder == folderName and child:IsA("ValueBase") then
                    hookStatObject(dragon, def, child);
                end;
            end);
        end;

        local function attachData(dragon, data)
            local conns = TrackedConns[dragon];
            if not conns then return; end;

            local cs = data:FindFirstChild("CombatStats");
            if cs then attachFolder(dragon, cs); end;
            local ms = data:FindFirstChild("MovementStats");
            if ms then attachFolder(dragon, ms); end;

            conns[#conns + 1] = data.ChildAdded:Connect(function(child)
                if child.Name == "CombatStats" or child.Name == "MovementStats" then
                    attachFolder(dragon, child);
                end;
            end);
        end;

        local function attachDragon(dragon)
            if not (dragon and dragon.Parent and dragon:IsA("Model")) then return; end;
            if AttachedDragons[dragon] then return; end;
            AttachedDragons[dragon] = true;

            local conns = {};
            TrackedConns[dragon] = conns;

            conns[#conns + 1] = dragon.AncestryChanged:Connect(function(_, newParent)
                if not newParent then detachDragon(dragon); end;
            end);

            local data = dragon:FindFirstChild("Data");
            if data then
                attachData(dragon, data);
            else
                conns[#conns + 1] = dragon.ChildAdded:Connect(function(child)
                    if child.Name == "Data" then
                        attachData(dragon, child);
                    end;
                end);
            end;
        end;

        local function syncDefaultsForDragon(dragon, resetEdited)
            local data = dragon and dragon:FindFirstChild("Data");
            if not data then return; end;
            local dCfg = Config and Config.Dragon;

            for i = 1, #STAT_DEFS do
                local def = STAT_DEFS[i];
                if def.Key then
                    local key = def.Key;
                    local folder = data:FindFirstChild(def.Folder);
                    local valObj = folder and folder:FindFirstChild(key);
                    if valObj and valObj:IsA("ValueBase") then
                        local defVal = GameDefaults[valObj];
                        if defVal == nil then
                            defVal = valObj.Value;
                            GameDefaults[valObj] = defVal;
                        end;
                        ctx.Defaults[key] = defVal;
                        if resetEdited then
                            UserEdited[key] = nil;
                            if dCfg then
                                local formatted = formatVal(def, defVal);
                                dCfg[key] = formatted;
                                syncSliderUI(key, formatted);
                            end;
                        elseif UserEdited[key] and dCfg and dCfg[key] ~= nil then
                            writeStatValue(valObj, key, dCfg[key]);
                        end;
                    end;
                end;
            end;
        end;

        local function onSeatChanged(char, hum)
            local seat = hum and hum.SeatPart;
            if not seat then
                MountedDragon = nil;
                return;
            end;

            local dragonsFolder = char:FindFirstChild("Dragons");
            local dragon = seat.Parent;
            if not (dragon and dragon:IsA("Model") and dragonsFolder and dragon:IsDescendantOf(dragonsFolder)) then
                MountedDragon = nil;
                return;
            end;

            MountedDragon = dragon;
            attachDragon(dragon);

            local sameDragon = (LastDragonName ~= nil and dragon.Name == LastDragonName);
            LastDragonName = dragon.Name;
            syncDefaultsForDragon(dragon, not sameDragon);
        end;

        local function hookDragonsFolder(folder)
            if not (folder and folder.Parent) then return; end;
            local list = folder:GetChildren();
            for i = 1, #list do
                attachDragon(list[i]);
            end;
            CharConns[#CharConns + 1] = folder.ChildAdded:Connect(function(child)
                twait(0.05);
                if child.Parent then attachDragon(child); end;
            end);
            CharConns[#CharConns + 1] = folder.ChildRemoved:Connect(function(child)
                detachDragon(child);
            end);
        end;

        function ctx:AttachCharacter(char)
            for i = 1, #CharConns do
                if CharConns[i] then CharConns[i]:Disconnect(); end;
            end;
            tclear(CharConns);
            for dragon in next, AttachedDragons do
                detachDragon(dragon);
            end;
            MountedDragon = nil;
            if not (char and char.Parent) then return; end;

            local dragons = char:FindFirstChild("Dragons");
            if dragons then
                hookDragonsFolder(dragons);
            else
                CharConns[#CharConns + 1] = char.ChildAdded:Connect(function(child)
                    if child.Name == "Dragons" then
                        hookDragonsFolder(child);
                    end;
                end);
            end;

            local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 5);
            if hum and char.Parent then
                CharConns[#CharConns + 1] = hum:GetPropertyChangedSignal("SeatPart"):Connect(function()
                    onSeatChanged(char, hum);
                end);
                onSeatChanged(char, hum);
            end;
        end;

        function ctx:InitConfig()
            Config.Dragon = Config.Dragon or {};
            local dCfg = Config.Dragon;

            local lp = (Client and Client.Player) or Players.LocalPlayer;
            local char = (Client and Client.Char and Client.Char.Parent and Client.Char) or (lp and lp.Character);
            local hum = char and char:FindFirstChildOfClass("Humanoid");
            local seat = hum and hum.SeatPart;
            local dragons = char and char.Parent and char:FindFirstChild("Dragons");
            local activeDragon = (seat and dragons and seat.Parent and seat.Parent:IsDescendantOf(dragons) and seat.Parent)
                or (dragons and dragons:FindFirstChildOfClass("Model"));
            local data = activeDragon and activeDragon:FindFirstChild("Data");
            if activeDragon then LastDragonName = activeDragon.Name; end;

            for i = 1, #STAT_DEFS do
                local def = STAT_DEFS[i];
                if def.Key then
                    local key = def.Key;
                    local folder = data and data:FindFirstChild(def.Folder);
                    local valObj = folder and folder:FindFirstChild(key);
                    if valObj and valObj:IsA("ValueBase") then
                        ctx.Defaults[key] = valObj.Value;
                    elseif ctx.Defaults[key] == nil then
                        ctx.Defaults[key] = def.Default;
                    end;

                    local defFormatted = formatVal(def, ctx.Defaults[key]);
                    if dCfg[key] == nil then
                        dCfg[key] = defFormatted;
                        UserEdited[key] = nil;
                    else
                        dCfg[key] = formatVal(def, dCfg[key]);
                        UserEdited[key] = (mabs(dCfg[key] - defFormatted) >= 1e-4) or nil;
                    end;
                end;
            end;
        end;

        function ctx:Cleanup()
            self:RestoreAll();
            for i = 1, #CharConns do
                if CharConns[i] then CharConns[i]:Disconnect(); end;
            end;
            tclear(CharConns);
            for dragon in next, AttachedDragons do
                detachDragon(dragon);
            end;
            MountedDragon = nil;
            tclear(AppliedValues);
        end;

        for i = 1, #STAT_DEFS do
            local def = STAT_DEFS[i];
            if def.IsSpace then
                ctx.AutoData[#ctx.AutoData + 1] = {type = "Space"};
            else
                local key = def.Key;
                ctx.AutoData[#ctx.AutoData + 1] = {
                    type = "Slider";
                    Global = "DragonStat_" .. key;
                    EN = def.EN;
                    EN2 = "Set dragon " .. def.EN .. ".";
                    TH1 = def.TH;
                    TH2 = "ปรับค่า " .. def.TH .. " ของมังกร";
                    Step = def.Step;
                    Value = {Min = def.Min, Max = def.Max};
                    Path = key;
                    Callback = function()
                        if SilentSync then return; end;
                        ctx:ApplyStat(key);
                    end;
                };
            end;
        end;

        return ctx;
    end;
};
