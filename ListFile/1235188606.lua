local GG = GG; if not GG then return game:GetService("Players").LocalPlayer:Kick("TTJY_IDGG"); end;

local HTTPSBASE = "https://";
local FOLBASE = "TTJYStudio/";
local GITBASE2 = "raw.githubusercontent.com/RealTTJY/TTJYHub/refs/heads/main/";

local SetStreamerMode = GG.SetStreamerMode;
local LoadWithVersion = GG.LoadWithVersion;
local emptyfunction = function() end;
local Config = GG.Configs;

local str = string;
local twait = task.wait;
local tsort = table.sort;
local tinsert = table.insert;
local mclamp = math.clamp;
local mhuge = math.huge;
local osclock = os.clock;
local V3 = Vector3.new;
local CF = CFrame.new;
local fromRGB = Color3.fromRGB;
local TwInfo = TweenInfo.new;
local LinearStyle = Enum.EasingStyle.Linear;
local DesQueue = game.QueryDescendants;

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local CollectionService = game:GetService("CollectionService");
local Stats = game:GetService("Stats");
local TweenService = game:GetService("TweenService");
local Workspace = game:GetService("Workspace");

local GetFiles = function(Folder, Read)
    local Branch = FOLBASE .. Folder .. "/";
    if not isfolder(FOLBASE) then makefolder(FOLBASE); end;
    if not isfolder(Branch) then
        makefolder(Branch);
        twait(0.2);
    end;

    local Files = listfiles(Branch);
    local Pures = {};
    for i = 1, #Files do
        local File = str.gsub(tostring(Files[i]), "\\", "/");
        local Pure = str.match(File, "([^/]+)$") or str.sub(File, #Branch + 1);
        if Pure == "" then continue; end;
        if Read then return Pure; end;
    tinsert(Pures, Pure);
    end; tsort(Pures);
    return Pures;
end;

return {
    Version = "TTJYStudioERA@1235188606#1.7";
    Function = function(...)
        local CoruLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Coru.lua", "Coru.lua", "TTJYStudioERA@Coru#1.1");
        local ClientLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Client.lua", "Client.lua", "TTJYStudioERA@Client#1.1");
        local ESPLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/ESP.lua", "ESP.lua", "TTJYStudioERA@ESP#1.0");
        local DragonStatsLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/DragonStats.lua", "DragonStats.lua", "TTJYStudioERA@DragonStats#1.0");
        local DAMasLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "Assets/DAMas.lua", "DAMas.lua", "TTJYStudioERA@DAMas#1.2");
        local WindyLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "UILibrary/Windy.lua", "Windy.lua", "Windy1.7.0");

        local CoruTask = CoruLib();
        local Client = ClientLib({Config = Config, CoruTask = CoruTask});
        local ESP = ESPLib({Config = Config, Method = Config.Loader and Config.Loader.ESPMode});
        local DragonStats = DragonStatsLib({Config = Config, Client = Client})
        local Windy, Window, CurrentConfig = nil, nil, "DefaultUniversal";

        GG.ESPF_ChangeMode = ESP.Method;

        local SetTargetConfig = function(name)
            name = str.gsub(tostring(name or ""), "[/\\]", "");
            name = str.gsub(name, "%.json$", "");
            if name == "" then name = "DefaultUniversal"; end;
            CurrentConfig = name;
            Window:SetConfigName(FOLBASE .. "Configs/" .. CurrentConfig);
        end;
        local RefreshConfigs = function(clearSelection)
            local files = GetFiles("Configs");
            local drp = Windy.ScriptCache.ConfigList;
            if drp then
                drp.Values = files;
                if clearSelection then drp:Select(nil); else drp:Refresh(files); end;
            end;
            return files;
        end;

        local selff = Client.Player;
        local DataPing = Stats.Network.ServerStatsItem["Data Ping"];
        local LargeNodeClass, LargeNodesMap, camRef, syncTable, MobAnimator;
        local FishingClient, FishingService, PlayerWrapper, fLastReject;
        local hookfn = hookfunction or replaceclosure or hookfunc;
        local getupvs = getupvalues or debug.getupvalues;
        local CachedObjects, dCache = {}, {};
        local worldSettings = Workspace:FindFirstChild("WorldSettings");
        local worldVal = worldSettings and worldSettings:FindFirstChild("World");
        local CurrentWorld = worldVal and worldVal.Value or "";

        local V3_HOVER = V3(0, 12, 16);
        local V3_MOB_HOVER = V3(0, 10, 14);
        local V3_DROP = V3(0, 3, 0);
        local V3_CAM = V3(0, 2, 0);
        local V3_ESP = V3(5, 5, 5);

        local UnsafePoses = {
            Prehistoric = {
                V3(-746, 31, 602);
                V3(-546, 61, 365);
                V3(-839, 331, -98);
                V3(-278, 410, -907);
            };
            Shinrin = {
                V3(-737, 865, -5322);
                V3(-2964, 278, -1594);
                V3(-2724, 454, -993);
                V3(999, 307, 744);
                V3(1117, 203, 882);
                V3(-399, 867, -5310);
                V3(-254, 202, -733);
                V3(10, 106, -737);
            };
        };
        local AdditionalPoses = {
            Prehistoric = {
                V3(1599, 313, 1026);
            };
        };

        local NodeKeys = {"Food", "Resources", "BoneMeal"};
        local AutoKeys = {"Mobs", "Food", "Resources", "BoneMeal", "Eggs", "Treasure"};
        local NodeColors = {
            Mobs = fromRGB(255, 60, 60);
            Food = fromRGB(255, 165, 0);
            Resources = fromRGB(0, 170, 255);
            BoneMeal = fromRGB(220, 220, 220);
            Eggs = fromRGB(255, 220, 80);
            Treasure = fromRGB(255, 215, 0);
        };

        local Util = {};
        Util.GetPing = function()
            return mclamp(DataPing:GetValue() / 1000, 0, 100);
        end;
        Util.IsNodeSafe = function(pos)
            local list = UnsafePoses[CurrentWorld];
            if not list then return true; end;
            for i = 1, #list do
                if (pos - list[i]).Magnitude < 200 then
                    return false;
                end;
            end;
            return true;
        end;
        Util.IsSynced = function()
            if GG.ForceSync then return true; end;
            if syncTable and syncTable.DataSync then return true; end;
            local rep = ReplicatedStorage:FindFirstChild("_replicationFolder") or ReplicatedStorage:WaitForChild("_replicationFolder", 30);
            local mod = rep and (rep:FindFirstChild("NotificationsClient") or rep:WaitForChild("NotificationsClient", 30));
            if mod then
                local ok, nc = pcall(require, mod);
                if ok and nc and type(nc.Notify) == "function" and getupvs then
                    local okUp, ups = pcall(getupvs, nc.Notify);
                    if okUp and type(ups) == "table" then
                        for i = 1, #ups do
                            local v = ups[i];
                            if type(v) == "table" and rawget(v, "DataSync") then
                                syncTable = v;
                                return true;
                            end;
                        end;
                    end;
                end;
            end;
            return false;
        end;
        Util.WaitForSync = function()
            if not Util.IsSynced() then
                if Windy and Windy.Notify then
                    Windy:Notify({
                        Title = "<font color='rgb(255, 255, 0)'>Syncing</font>",
                        Content = "Script is waiting for game data to be synced.",
                        Icon = "circle-alert",
                        Duration = 20,
                    });
                end;
                if GG.LoadingSignal then
                    GG.LoadingSignal:Fire("Waiting for Data to be synced.");
                end;
                repeat
                    twait(0.1);
                until Util.IsSynced() or CoruTask.CoreDestroyed;
            end;
            local ws = Workspace:FindFirstChild("WorldSettings") or Workspace:WaitForChild("WorldSettings", 10);
            local wVal = ws and (ws:FindFirstChild("World") or ws:WaitForChild("World", 10));
            if wVal then CurrentWorld = wVal.Value; end;
        end;

        local DragonLib = {};
        DragonLib.Resolve = function(self, dragon)
            if dCache.model == dragon and dCache.primary and dCache.primary.Parent and dCache.fireRE and dCache.fireRE.Parent then
                return dCache;
            end;
            local rem = dragon:FindFirstChild("Remotes");
            local data = dragon:FindFirstChild("Data");
            local fire = data and data:FindFirstChild("Fire");
            local cs = data and data:FindFirstChild("CombatStats");
            dCache.model = dragon;
            dCache.primary = dragon.PrimaryPart;
            dCache.flying = data and data:FindFirstChild("Flying");
            dCache.flyRE = rem and rem:FindFirstChild("FlyingRemote");
            dCache.fireRE = rem and rem:FindFirstChild("BreathFireRemote");
            dCache.soundRE = rem and rem:FindFirstChild("PlaySoundRemote");
            dCache.fireVal = fire;
            dCache.fuelVal = fire and fire:FindFirstChild("BreathFuel");
            dCache.biteCd = cs and cs:FindFirstChild("BiteCooldown");
            dCache.biteRad = cs and cs:FindFirstChild("BiteRadius");
            dCache.maxHits = cs and cs:FindFirstChild("MaxHitsPerBiteValue");
            dCache.lastBite = 0;
            return dCache;
        end;
        DragonLib.GetDragon = function(self, noMount)
            local char, hum = Client.Char, Client.Hum;
            if not (char and char.Parent and hum and hum.Parent and hum.Health > 0) then return nil; end;

            local seat = hum.SeatPart;
            local dragon = seat and seat.Parent;
            if dragon and dragon.PrimaryPart then return dragon; end;
            if noMount then return nil; end;

            local folder = char:FindFirstChild("Dragons");
            if not folder then return nil; end;

            local list = folder:GetChildren();
            for i = 1, #list do
                local d = list[i];
                if d:IsA("Model") and d.PrimaryPart then
                    local dSeat = d:FindFirstChild("Seat");
                    if dSeat and dSeat:IsA("Seat") then
                        char:PivotTo(dSeat.CFrame);
                        pcall(dSeat.Sit, dSeat, hum);
                        twait(0.25);
                        if hum.SeatPart == dSeat then return d; end;
                    end;
                end;
            end;
            return nil;
        end;
        DragonLib.EnsureFlying = function(self, dragon)
            local d = self:Resolve(dragon);
            if d.flying and not d.flying.Value and d.flyRE then
                d.flyRE:FireServer(true);
                twait(0.1);
            end;
        end;
        DragonLib.SetBreath = function(self, dragon, wantOn)
            local d = self:Resolve(dragon);
            if not (d.fireRE and d.fireVal and d.fuelVal) then return false, nil; end;

            if not wantOn or d.fuelVal.Value <= 2 then
                if d.fireVal.Value then d.fireRE:FireServer(false); end;
                return false, d.soundRE;
            elseif not d.fireVal.Value then
                d.fireRE:FireServer(true);
            end;
            return d.fireVal.Value, d.soundRE;
        end;
        DragonLib.Bite = function(self, dragon, targets)
            local d = self:Resolve(dragon);
            if not (d.soundRE and targets and #targets > 0) then return false; end;
            local now = osclock();
            local cd = (d.biteCd and d.biteCd.Value) or 3;
            if cd < 0.25 then cd = 0.25; end;
            if (now - (d.lastBite or 0)) < cd then return false; end;
            d.lastBite = now;
            d.soundRE:FireServer("Bite", targets);
            return true;
        end;
        DragonLib.TweenTo = function(self, dragon, targetCF, speed, nodeCfg)
            local primary = dragon.PrimaryPart;
            if not (primary and primary.Parent) then return false; end;

            local dist = (primary.Position - targetCF.Position).Magnitude;
            if dist <= 4 then dragon:PivotTo(targetCF); return true; end;

            local spd = mclamp(speed or 300, 1, 300);
            local tween = TweenService:Create(primary, TwInfo(mclamp(dist / spd, 0.12, 12), LinearStyle), {CFrame = targetCF});
            local done = false;
            local conn = tween.Completed:Connect(function() done = true; end);
            tween:Play();

            while not done and not CoruTask.CoreDestroyed and (not nodeCfg or nodeCfg.AutoCollect or nodeCfg.AutoFish) and dragon.Parent and primary.Parent do
                twait(0.05);
            end;

            if conn then conn:Disconnect(); end;
            if not done then tween:Cancel(); end;
            return done;
        end;

        local DAMas = DAMasLib({Config = Config, Client = Client, CoruTask = CoruTask, DragonLib = DragonLib});

        local FarmLib = {};
        FarmLib.Init = function(self)
            if CoruTask.FarmReady then return; end;
            local rep = ReplicatedStorage:FindFirstChild("_replicationFolder");
            local mod = rep and rep:FindFirstChild("LargeNodeClass");
            if not mod then return; end;

            local ok, cls = pcall(require, mod);
            if ok and cls then
                LargeNodeClass = cls;
                if type(cls.Destroy) == "function" then
                    local okUp, up = pcall(getupvalue, cls.Destroy, 1);
                    if okUp and type(up) == "table" then LargeNodesMap = up; end;
                end; CoruTask.FarmReady = true;
            end;
        end;
        FarmLib.GetCam = function()
            if not (camRef and camRef.Parent) then camRef = Workspace.CurrentCamera; end;
            return camRef;
        end;
        FarmLib.GetNodeTargetPos = function(self, nodeObj, primary)
            if nodeObj and nodeObj.PhaseModels and nodeObj.PhaseValue then
                local pm = nodeObj.PhaseModels[nodeObj.PhaseValue.Value + 1];
                if pm and pm.Hitbox and pm.Hitbox.Parent then return pm.Hitbox.Position; end;
            end;
            return primary.Position;
        end;
        FarmLib.HasNearbyDrops = function(self, nodePos)
            local cam = self:GetCam();
            if not cam then return false; end;
            local list = cam:GetChildren();
            for i = 1, #list do
                local item = list[i];
                if item:IsA("Model") and item.PrimaryPart and (item.PrimaryPart.Position - nodePos).Magnitude <= 80 then
                    return true;
                end;
            end; return false;
        end;
        FarmLib.CollectDrops = function(self, dragon, nodeObj, nodePos, singlePass, nodeCfg)
            DragonLib:EnsureFlying(dragon);
            local speed = (nodeCfg and nodeCfg.FlySpeed) or 300;
            local deadline = singlePass and 0 or (osclock() + 1.5 + Util.GetPing());

            repeat
                local didCollect = false;
                if nodeObj and nodeObj.DropPositions then
                    for phase, dropPos in next, nodeObj.DropPositions do
                        if CoruTask.CoreDestroyed or (nodeCfg and not nodeCfg.AutoCollect) then return; end;
                        if typeof(dropPos) == "Vector3" then
                            didCollect = true;
                            DragonLib:TweenTo(dragon, CF(dropPos + V3_DROP), speed, nodeCfg);
                        end;
                        nodeObj.DropPositions[phase] = nil;
                    end;
                end;

                local cam = self:GetCam();
                if cam then
                    local list = cam:GetChildren();
                    for i = 1, #list do
                        if CoruTask.CoreDestroyed or (nodeCfg and not nodeCfg.AutoCollect) then return; end;
                        local item = list[i];
                        if item:IsA("Model") and item.PrimaryPart then
                            local pos = item.PrimaryPart.Position;
                            if (pos - nodePos).Magnitude <= 80 then
                                didCollect = true;
                                DragonLib:TweenTo(dragon, CF(pos + V3_CAM), speed, nodeCfg);
                            end;
                        end;
                    end;
                end;

                if singlePass or (not didCollect and not self:HasNearbyDrops(nodePos)) then break; end;
                twait(0.05);
            until CoruTask.CoreDestroyed or (nodeCfg and not nodeCfg.AutoCollect) or osclock() >= deadline;
        end;
        FarmLib.GetClosestAliveNode = function(self, folder, dragonPos)
            if not folder then return nil, nil; end;
            local bestObj, bestPrimary, bestDist = nil, nil, mhuge;
            local models = folder:GetChildren();

            for i = 1, #models do
                local model = models[i];
                if model:IsA("Model") then
                    local primary = model.PrimaryPart;
                    if primary then
                        local nodeObj = LargeNodesMap and LargeNodesMap[primary] or nil;
                        local dead = (nodeObj and nodeObj.DeadValue) or primary:FindFirstChild("Dead");
                        if dead and not dead.Value and Util.IsNodeSafe(primary.Position) then
                            local d = (primary.Position - dragonPos).Magnitude;
                            if d < bestDist then
                                bestDist, bestObj, bestPrimary = d, nodeObj, primary;
                            end;
                        end;
                    end;
                end;
            end;
            return bestObj, bestPrimary;
        end;
        FarmLib.RunNodeStep = function(self, folder, nodeCfg)
            if not folder then return false; end;
            local dragon = DragonLib:GetDragon();
            if not dragon then return false; end;

            local nodeObj, primary = self:GetClosestAliveNode(folder, dragon.PrimaryPart.Position);
            if not primary then return false; end;

            if not nodeObj and LargeNodeClass and LargeNodeClass.YieldForNode then
                local ok, res = pcall(LargeNodeClass.YieldForNode, primary);
                if ok then nodeObj = res; end;
            end;

            local deadVal = (nodeObj and nodeObj.DeadValue) or primary:FindFirstChild("Dead");
            local nodePos = primary.Position;

            while nodeCfg.AutoCollect and not CoruTask.CoreDestroyed and primary.Parent and deadVal and not deadVal.Value do
                dragon = DragonLib:GetDragon();
                if not dragon then break; end;

                DragonLib:EnsureFlying(dragon);
                nodePos = primary.Position;
                local targetPos = self:GetNodeTargetPos(nodeObj, primary);

                if (dragon.PrimaryPart.Position - targetPos).Magnitude > 42 then
                    DragonLib:SetBreath(dragon, false);
                    DragonLib:TweenTo(dragon, CF(targetPos + V3_HOVER, targetPos), nodeCfg.FlySpeed, nodeCfg);
                    continue;
                end;

                dragon:PivotTo(CF(dragon.PrimaryPart.Position, targetPos));
                local firing, soundRE = DragonLib:SetBreath(dragon, true);
                if firing and soundRE then
                    soundRE:FireServer("Breath", "Destructibles", primary);
                end;

                if (nodeObj and nodeObj.DropPositions and next(nodeObj.DropPositions) ~= nil) or self:HasNearbyDrops(nodePos) then
                    self:CollectDrops(dragon, nodeObj, nodePos, true, nodeCfg);
                end;
                twait(0.1);
            end;

            dragon = DragonLib:GetDragon(true);
            if dragon then
                DragonLib:SetBreath(dragon, false);
                if deadVal and deadVal.Value and nodeCfg.AutoCollect and not CoruTask.CoreDestroyed then
                    local waitEnd = osclock() + 0.75 + Util.GetPing();
                    while nodeCfg.AutoCollect and not CoruTask.CoreDestroyed and osclock() < waitEnd do
                        if (nodeObj and nodeObj.DropPositions and next(nodeObj.DropPositions) ~= nil) or self:HasNearbyDrops(nodePos) then
                            break;
                        end;
                        twait(0.05);
                    end;
                    self:CollectDrops(dragon, nodeObj, nodePos, false, nodeCfg);
                    local settleEnd = osclock() + Util.GetPing();
                    while nodeCfg.AutoCollect and not CoruTask.CoreDestroyed and osclock() < settleEnd do
                        twait(0.05);
                    end;
                end;
            end;
            return true;
        end;
        FarmLib.UpdateNodeESP = function(self, key)
            local folder = CachedObjects[key];
            if not folder then return; end;
            local col = NodeColors[key];
            local list = folder:GetChildren();

            for i = 1, #list do
                local model = list[i];
                if model:IsA("Model") then
                    local primary = model.PrimaryPart;
                    if primary then
                        local nodeObj = LargeNodesMap and LargeNodesMap[primary] or nil;
                        local dead = (nodeObj and nodeObj.DeadValue) or primary:FindFirstChild("Dead");
                        if dead and not dead.Value then
                            ESP.ESP(key, model, {Color = col, Size = V3_ESP, Text = key});
                        else
                            ESP.Remove(key, model);
                        end;
                    end;
                end;
            end;
            ESP.Visible(key, true);
        end;

        local RenderLib = {};
        RenderLib.Init = function(self)
            if CoruTask.RenderReady then return; end;
            local Interactions = workspace:FindFirstChild("Interactions");
            local Nodes = Interactions and Interactions:FindFirstChild("Nodes");
            if not Interactions or not Nodes then return; end;

            CachedObjects.Eggs = Nodes:FindFirstChild("Eggs");
            CachedObjects.Food = Nodes:FindFirstChild("Food");
            CachedObjects.BoneMeal = Nodes:FindFirstChild("BoneMeal");
            CachedObjects.Treasure = Nodes:FindFirstChild("Treasure");
            CachedObjects.Resources = Nodes:FindFirstChild("Resources");
            CachedObjects.Fishing = Nodes:FindFirstChild("Fishing");
            CachedObjects.MobSpawners = Nodes:FindFirstChild("Mobs");
            CachedObjects.Mobs = Workspace:FindFirstChild("MobFolder");

            self:Start();
        end;
        RenderLib.Start = function(self)
            local ToGo = {
                CachedObjects.Eggs;
                CachedObjects.Food;
                CachedObjects.BoneMeal;
                CachedObjects.Resources;
                CachedObjects.Mobs;
            }; for n=1, #ToGo do
                local folder=ToGo[n]; if folder then
                    folder.ChildAdded:Connect(self.SetPersistent);
                    local CHs=DesQueue(
                        folder,
                        ">Model"
                    ); for i=1, #CHs do
                        local v=CHs[i]; if v.Parent then
                            self.SetPersistent(v);
                        end;
                    end;
                end;
            end; task.spawn(
                self.RenderByTreasures,
                CachedObjects.Treasure
            ); CoruTask.RenderReady = true;
        end;
        RenderLib.SetPersistent = function(object)
            if not object.Parent then return; end;
            object.ModelStreamingMode = Enum.ModelStreamingMode.Persistent;
        end;
        RenderLib.RenderByTreasures = function(folder)
            local selc = Client.Char;
            if not (selc and selc.Parent) then return; end;
            local OriginalCF = selc:GetPivot();
            if folder then
                local Atts = folder:GetAttributes();
                for _, v in pairs(Atts) do
                    if typeof(v) == 'CFrame' then
                        selc:PivotTo(v);
                        twait(0.3);
                    end;
                end;
            end;
            local extraPoses = AdditionalPoses[CurrentWorld];
            if extraPoses then
                for i = 1, #extraPoses do
                    selc:PivotTo(CF(extraPoses[i]));
                    twait(0.3);
                end;
            end;
            selc:PivotTo(OriginalCF);
        end;

        local FishLib = {};
        FishLib.GetCurrentFishParts = function(self)
            local pw = PlayerWrapper and PlayerWrapper.GetClient and PlayerWrapper.GetClient();
            local sf = pw and pw.SettingsFolder;
            local cf = sf and sf:FindFirstChild("CurrentFish");
            local val = cf and cf.Value;
            if type(val) == "string" and val ~= "" then
                local parts = str.split(val, "_/_");
                return parts[2], parts[3];
            end;
            return nil, nil;
        end;
        FishLib.IsLegendaryPotion = function(self, rarityData, rodClient)
            local fishData = rodClient and rodClient.FishData;
            local itemName = fishData and fishData.Name;
            local rarity = (rodClient and rodClient.RarityString)
                or (rarityData and rarityData.Name)
                or (fishData and fishData.Rarity and fishData.Rarity.Name);
            if not itemName or not rarity then
                local curName, curRarity = self:GetCurrentFishParts();
                itemName = itemName or curName;
                rarity = rarity or curRarity;
            end;
            local isPotion = (fishData and fishData.Category == "Potions")
                or (type(itemName) == "string" and str.find(itemName, "Potion", 1, true) ~= nil);
            return isPotion == true and rarity == "Legendary";
        end;
        FishLib.AlignSpin = function(self)
            local pGui = selff:FindFirstChild("PlayerGui");
            local fGui = pGui and pGui:FindFirstChild("FishingGui");
            local cFrame = fGui and fGui:FindFirstChild("ContainerFrame");
            local rFrame = cFrame and cFrame:FindFirstChild("ReelingFrame");
            if not rFrame then return; end;
            local ring = rFrame:FindFirstChild("SpinRingFrame");
            local reel = rFrame:FindFirstChild("SpinReelLabel");
            if ring and reel then
                reel.Rotation = ring.Rotation;
            end;
        end;
        FishLib.Init = function(self)
            if CoruTask.FishReady then return; end;
            local rep = ReplicatedStorage:FindFirstChild("_replicationFolder");
            if not rep then return; end;
            local modFC = rep:FindFirstChild("FishingClient");
            local modFS = rep:FindFirstChild("FishingService");
            local modPW = rep:FindFirstChild("PlayerWrapper");
            if not (modFC and modFS and modPW) then return; end;

            local ok1, fc = pcall(require, modFC);
            local ok2, fs = pcall(require, modFS);
            local ok3, pw = pcall(require, modPW);
            if not (ok1 and ok2 and ok3 and fc and fs and pw) then return; end;

            FishingClient = fc;
            FishingService = fs;
            PlayerWrapper = pw;

            if not (fc.StartCasting and fs.IsFishingWorld and fs.IsFishingWorld()) then
                CoruTask.FishReady = true;
                return;
            end;

            if type(fc.RejectCast) == "function" then
                local origReject;
                local wrappedReject = function(a1, a2, ...)
                    fLastReject = a2;
                    return origReject(a1, a2, ...);
                end;
                if hookfn then
                    origReject = hookfn(fc.RejectCast, wrappedReject);
                else
                    origReject = fc.RejectCast;
                    fc.RejectCast = wrappedReject;
                end;
            end;

            if type(fc.StartFishing) == "function" then
                local origStart;
                local wrappedStart = function(a1, a2, a3)
                    local fishCfg = Config.Automations and Config.Automations.Fish;
                    if not CoruTask.CoreDestroyed and fishCfg and fishCfg.LegendPotionOnly then
                        if not self:IsLegendaryPotion(a2, a3) then
                            task.defer(function()
                                if fc and fc.Fishing then fc:EndFishing(); end;
                            end);
                        end;
                    end;
                    return origStart(a1, a2, a3);
                end;
                if hookfn then
                    origStart = hookfn(fc.StartFishing, wrappedStart);
                else
                    origStart = fc.StartFishing;
                    fc.StartFishing = wrappedStart;
                end;
            end;

            if type(fc.Click) == "function" then
                local origClick;
                local wrappedClick = function(a1, ...)
                    local fishCfg = Config.Automations and Config.Automations.Fish;
                    if not CoruTask.CoreDestroyed and fishCfg and fishCfg.AutoFish then
                        self:AlignSpin();
                    end;
                    return origClick(a1, ...);
                end;
                if hookfn then
                    origClick = hookfn(fc.Click, wrappedClick);
                else
                    origClick = fc.Click;
                    fc.Click = wrappedClick;
                end;
            end;

            if fc.SnaggedSignal then
                fc.SnaggedSignal:Connect(function()
                    local fishCfg = Config.Automations and Config.Automations.Fish;
                    if CoruTask.CoreDestroyed or not (fishCfg and fishCfg.AutoFish) then return; end;
                    if fishCfg.LegendPotionOnly and not self:IsLegendaryPotion(nil, fc.FishingRodClassClient) then
                        task.defer(function()
                            if fc and fc.Fishing then fc:EndFishing(); end;
                        end);
                        return;
                    end;
                    task.spawn(function()
                        twait(0.15);
                        if CoruTask.CoreDestroyed or not (fishCfg and fishCfg.AutoFish) or not fc.Fishing or not fc.Snagged then return; end;
                        fc.ReelSignal:Fire();
                        local deadline = osclock() + 3;
                        while not fc.Reeling and fc.Fishing and osclock() < deadline and not CoruTask.CoreDestroyed and fishCfg.AutoFish do
                            twait(0.05);
                        end;
                        while fc.Reeling and fc.Fishing and not CoruTask.CoreDestroyed and fishCfg.AutoFish do
                            self:AlignSpin();
                            fc:Click();
                            twait(0.05);
                        end;
                    end);
                end);
            end;

            CoruTask.FishReady = true;
        end;
        FishLib.EnsureRod = function(self)
            if not (FishingClient and FishingClient.StartCasting and FishingService and PlayerWrapper) then return false; end;
            if not FishingService.IsFishingWorld() then return false; end;
            if FishingClient.RodHeld then return true; end;

            local char, hum = Client.Char, Client.Hum;
            if not (char and char.Parent and hum and hum.Parent and hum.Health > 0) then return false; end;

            local pw = PlayerWrapper.GetClient();
            if not (pw and pw.HotbarWrapper and FishingService.CanUseRod(pw) == true) then return false; end;
            local rodStat = pw.PlayerData and pw.PlayerData.Tools and pw.PlayerData.Tools:FindFirstChild("FishingRod");
            if not (rodStat and rodStat.Value > 0) then return false; end;

            local hw = pw.HotbarWrapper;
            local slot = hw:IsItemEquipped("FishingRod");
            if not slot then
                slot = hw:GetFirstOpenSlot() or (hw.HotbarItems and hw.HotbarItems:FindFirstChild("1"));
                if not slot then return false; end;
                hw:EquipToSlot(slot, "FishingRod");
                local deadline = osclock() + 3;
                while not (hw.ToolValues[slot] and hw.ToolValues[slot].Value) and osclock() < deadline do
                    twait(0.05);
                end;
            end;

            local tool = hw.ToolValues[slot] and hw.ToolValues[slot].Value;
            if not tool then return false; end;
            if tool.Parent ~= char then
                hum:EquipTool(tool);
                local deadline = osclock() + 2;
                while not FishingClient.RodHeld and osclock() < deadline do
                    twait(0.05);
                end;
            end;
            return FishingClient.RodHeld == true;
        end;
        FishLib.GetCastParams = function(self)
            if FishingService and PlayerWrapper then
                local pw = PlayerWrapper.GetClient();
                if pw then return FishingService.GetCastRaycastParams(pw); end;
            end;
            local rp = RaycastParams.new();
            rp.FilterType = Enum.RaycastFilterType.Exclude;
            local ex = {};
            if Client.Char then tinsert(ex, Client.Char); end;
            local dragon = DragonLib:GetDragon(true);
            if dragon then tinsert(ex, dragon); end;
            rp.FilterDescendantsInstances = ex;
            rp.IgnoreWater = false;
            return rp;
        end;
        FishLib.CheckWaterHit = function(self, pos, params)
            if FishingService and FishingService.GetWaterHit then
                return FishingService.GetWaterHit(pos, params);
            end;
            local hit = Workspace:Raycast(pos + V3(0, 1, 0), V3(0, -3, 0), params);
            if hit and ((hit.Instance == Workspace.Terrain and hit.Material == Enum.Material.Water) or CollectionService:HasTag(hit.Instance, "WaterPart")) then
                return hit;
            end;
            return nil;
        end;
        FishLib.IsSpotCastable = function(self, originCF)
            local params = self:GetCastParams();
            local look = originCF.LookVector;
            local flatLook = V3(look.X, 0, look.Z);
            flatLook = (flatLook.Magnitude < 0.01) and V3(0, 0, -1) or flatLook.Unit;
            local downHit = Workspace:Raycast(originCF.Position + V3(0, 2, 0), V3(0, -35, 0), params);
            if not (downHit and ((downHit.Instance == Workspace.Terrain and downHit.Material == Enum.Material.Water) or CollectionService:HasTag(downHit.Instance, "WaterPart"))) then
                return false;
            end;
            local waterY = downHit.Position.Y;
            for dist = 15, 25, 5 do
                if not self:CheckWaterHit(V3(originCF.Position.X, waterY, originCF.Position.Z) + flatLook * dist, params) then
                    return false;
                end;
            end;
            return true;
        end;
        FishLib.FindZoneTarget = function(self, fromPos)
            local interactions = Workspace:FindFirstChild("Interactions");
            local nodes = interactions and interactions:FindFirstChild("Nodes");
            local folder = CachedObjects.Fishing or (nodes and nodes:FindFirstChild("Fishing"));

            local zones = {};
            if folder then
                local desc = DesQueue(folder, "BasePart");
                for i = 1, #desc do
                    local part = desc[i];
                    if part and part.Parent then
                        tinsert(zones, {part = part, dist = (part.Position - fromPos).Magnitude});
                    end;
                end;
            end;

            if #zones == 0 then
                local waterParts = CollectionService:GetTagged("WaterPart");
                for i = 1, #waterParts do
                    local part = waterParts[i];
                    if part and part:IsA("BasePart") and part.Parent then
                        tinsert(zones, {part = part, dist = (part.Position - fromPos).Magnitude});
                    end;
                end;
            end;

            if #zones == 0 then
                local ce = interactions and interactions:FindFirstChild("ChristmasEvent");
                local ice = ce and ce:FindFirstChild("IceFishing");
                if ice then
                    local desc = DesQueue(ice, "BasePart");
                    for i = 1, #desc do
                        local part = desc[i];
                        if part and part.Parent and (part.Name == "Water" or part.Name == "FishingZone") then
                            tinsert(zones, {part = part, dist = (part.Position - fromPos).Magnitude});
                        end;
                    end;
                end;
            end;

            if #zones == 0 then return nil, false; end;
            tsort(zones, function(a, b) return a.dist < b.dist; end);

            local params = self:GetCastParams();
            local offsets = {V3(0, 0, 0), V3(30, 0, 0), V3(-30, 0, 0), V3(0, 0, 30), V3(0, 0, -30)};
            local dirs = {V3(1, 0, 0), V3(-1, 0, 0), V3(0, 0, 1), V3(0, 0, -1)};
            local probeHeights = {35, 70, 12};

            local probeWater = function(zPos)
                for o = 1, #offsets do
                    local probeXZ = zPos + offsets[o];
                    for h = 1, #probeHeights do
                        local topY = zPos.Y + probeHeights[h];
                        local span = probeHeights[h] + 45;
                        local downHit = Workspace:Raycast(V3(probeXZ.X, topY, probeXZ.Z), V3(0, -span, 0), params);
                        if downHit and ((downHit.Instance == Workspace.Terrain and downHit.Material == Enum.Material.Water) or CollectionService:HasTag(downHit.Instance, "WaterPart")) then
                            for d = 1, #dirs do
                                local dir = dirs[d];
                                if self:CheckWaterHit(downHit.Position + dir * 25, params) then
                                    local stand = downHit.Position + V3(0, 8, 0);
                                    return CFrame.lookAt(stand, stand + dir);
                                end;
                            end;
                            for d = 1, #dirs do
                                local dir = dirs[d];
                                if self:CheckWaterHit(downHit.Position + dir * 12, params) and self:CheckWaterHit(downHit.Position - dir * 12, params) then
                                    local stand = downHit.Position - dir * 12 + V3(0, 8, 0);
                                    return CFrame.lookAt(stand, stand + dir);
                                end;
                            end;
                            return CF(downHit.Position + V3(0, 8, 0));
                        end;
                    end;
                end;
                return nil;
            end;

            for i = 1, math.min(5, #zones) do
                local zPart = zones[i].part;
                local hitCF = probeWater(zPart.Position);
                if not hitCF then
                    pcall(selff.RequestStreamAroundAsync, selff, zPart.Position);
                    hitCF = probeWater(zPart.Position);
                end;
                if hitCF then
                    return hitCF, true;
                end;
            end;

            local topPart = zones[1].part;
            return CF(topPart.Position + V3(0, 30, 0)), false;
        end;
        FishLib.GoToZone = function(self, fishCfg, forceMove)
            local dragon = DragonLib:GetDragon(false);
            local rootModel = dragon or Client.Char;
            local primary = rootModel and rootModel.PrimaryPart;
            if not (primary and primary.Parent) then return false; end;

            if not forceMove and fLastReject ~= "NotWater" and fLastReject ~= "TooFar" and self:IsSpotCastable(primary.CFrame) then
                return true;
            end;

            if dragon then DragonLib:EnsureFlying(dragon); end;
            local speed = (fishCfg and fishCfg.FlySpeed) or 300;
            local targetCF, refined = self:FindZoneTarget(primary.Position);
            if not targetCF then return false; end;

            local moveTo = function(cf)
                if primary and primary.Parent then
                    primary.AssemblyLinearVelocity = V3(0, 0, 0);
                    primary.AssemblyAngularVelocity = V3(0, 0, 0);
                end;
                if forceMove or not dragon then
                    rootModel:PivotTo(cf);
                else
                    DragonLib:TweenTo(dragon, cf, speed, fishCfg);
                end;
            end;

            moveTo(targetCF);

            if not refined and not CoruTask.CoreDestroyed and (forceMove or not fishCfg or fishCfg.AutoFish) then
                twait(0.25);
                local nextCF, nextRefined = self:FindZoneTarget(primary.Position);
                if nextCF and nextRefined then
                    moveTo(nextCF);
                end;
            end;

            fLastReject = nil;
            return true;
        end;
        FishLib.RunStep = function(self, fishCfg)
            if not self:EnsureRod() then twait(0.4); return; end;
            if FishingClient.Fishing then
                if FishingClient.Snagged and not FishingClient.Reeling then
                    FishingClient.ReelSignal:Fire();
                end;
                twait(0.15);
                return;
            end;
            if not self:GoToZone(fishCfg, false) then twait(0.5); return; end;
            if CoruTask.CoreDestroyed or not fishCfg.AutoFish then return; end;
            fLastReject = nil;
            FishingClient:StartCasting();
            twait(0.5);
        end;
        FishLib.Stop = function(self)
            fLastReject = nil;
            if FishingClient and FishingClient.Fishing then
                FishingClient:EndFishing();
            end;
        end;

        local CombatLib = {};
        CombatLib.Init = function(self)
            GG._DA_GodmodeActive = true;
            if GG._DA_GodmodeHooked then return; end;
            local isGodmodeOn = function()
                local cfgs = GG.Configs;
                local dCfg = cfgs and cfgs.Dragon;
                return GG._DA_GodmodeActive == true and dCfg ~= nil and dCfg.Godmode == true;
            end;

            local rep = ReplicatedStorage:FindFirstChild("_replicationFolder");
            if rep then
                local modMP = rep:FindFirstChild("MobProjectile");
                if modMP then
                    local okMP, mp = pcall(require, modMP);
                    if okMP and mp and type(mp.Tick) == "function" then
                        local origTick;
                        local wrappedTick = function(p1, p2)
                            local lpChar = selff and selff.Character;
                            if isGodmodeOn() and p1 and p1.DamageDragons and not p1.HitMobs and not p1.SpecialAttack and p1.Source ~= lpChar then
                                if p1.Destroy then p1:Destroy(); end;
                                return;
                            end;
                            return origTick(p1, p2);
                        end;
                        if hookfn then
                            origTick = hookfn(mp.Tick, wrappedTick);
                        else
                            origTick = mp.Tick;
                            mp.Tick = wrappedTick;
                        end;
                    end;
                end;

                local ws = ReplicatedStorage:FindFirstChild("WorldStorage");
                local assets = ws and ws:FindFirstChild("Assets");
                local modOB = assets and assets:FindFirstChild("OriginsBoss") and rep:FindFirstChild("OriginsBossClassClient");
                if modOB then
                    local okOB, ob = pcall(require, modOB);
                    if okOB and ob and type(ob._hitSelf) == "function" then
                        local origHit;
                        local wrappedHit = function(p1, p2, p3)
                            if isGodmodeOn() then
                                return;
                            end;
                            return origHit(p1, p2, p3);
                        end;
                        if hookfn then
                            origHit = hookfn(ob._hitSelf, wrappedHit);
                        else
                            origHit = ob._hitSelf;
                            ob._hitSelf = wrappedHit;
                        end;
                    end;
                end;
            end;

            GG._DA_GodmodeHooked = true;
        end;

        local mobEspTracked = {};
        local spawnerVisited = {};
        local MobLib = {};
        MobLib.Init = function(self)
            if CoruTask.MobReady then return; end;
            local rep = ReplicatedStorage:FindFirstChild("_replicationFolder");
            local mod = rep and rep:FindFirstChild("MobAnimator");
            if mod then
                local ok, cls = pcall(require, mod);
                if ok and cls then MobAnimator = cls; end;
            end;
            CoruTask.MobReady = true;
        end;
        MobLib.GetAliveMobs = function(self)
            local list = {};
            if MobAnimator and type(MobAnimator.GetAll) == "function" then
                for root, mob in next, MobAnimator.GetAll() do
                    if root and root.Parent and mob.DeadValue and not mob.DeadValue.Value and Util.IsNodeSafe(root.Position) then
                        list[#list + 1] = {
                            root = root;
                            dead = mob.DeadValue;
                            type = mob.MobType or root.Name;
                            extents = mob.Extents;
                        };
                    end;
                end;
                return list;
            end;

            local folder = CachedObjects.Mobs or Workspace:FindFirstChild("MobFolder");
            if not folder then return list; end;
            local models = folder:GetChildren();
            for i = 1, #models do
                local m = models[i];
                if m:IsA("Model") then
                    local root = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart");
                    local dead = root and root:FindFirstChild("Dead");
                    if root and dead and not dead.Value and Util.IsNodeSafe(root.Position) then
                        list[#list + 1] = {
                            root = root;
                            dead = dead;
                            type = m.Name;
                            extents = m:GetExtentsSize();
                        };
                    end;
                end;
            end;
            return list;
        end;
        MobLib.GetClosestAliveMob = function(self, dragonPos)
            local list = self:GetAliveMobs();
            local best, bestDist = nil, mhuge;
            for i = 1, #list do
                local entry = list[i];
                local d = (entry.root.Position - dragonPos).Magnitude;
                if d < bestDist then
                    bestDist, best = d, entry;
                end;
            end;
            return best, list;
        end;
        MobLib.GetBiteTargets = function(self, mobPos, radius, primaryRoot, list)
            local targets = {{"Mobs", primaryRoot}};
            local d = dCache;
            local maxHits = (d and d.maxHits and d.maxHits.Value) or 2;
            if maxHits <= 1 or not list then return targets; end;
            local r = (radius and radius > 25) and radius or 25;
            for i = 1, #list do
                local other = list[i].root;
                if other ~= primaryRoot and other.Parent and (other.Position - mobPos).Magnitude <= r then
                    targets[#targets + 1] = {"Mobs", other};
                    if #targets >= maxHits then break; end;
                end;
            end;
            return targets;
        end;
        MobLib.MoveToSpawner = function(self, dragon, mobCfg)
            local folder = CachedObjects.MobSpawners;
            if not folder then return false; end;
            local parts = folder:GetChildren();
            local now = osclock();
            local bestPart, oldestTime = nil, mhuge;

            for i = 1, #parts do
                local p = parts[i];
                if p:IsA("BasePart") and Util.IsNodeSafe(p.Position) then
                    local lastT = spawnerVisited[p] or 0;
                    if now - lastT >= 5 and lastT < oldestTime then
                        oldestTime, bestPart = lastT, p;
                    end;
                end;
            end;
            if not bestPart then
                for i = 1, #parts do
                    local p = parts[i];
                    if p:IsA("BasePart") and Util.IsNodeSafe(p.Position) then
                        local lastT = spawnerVisited[p] or 0;
                        if lastT < oldestTime then
                            oldestTime, bestPart = lastT, p;
                        end;
                    end;
                end;
            end;
            if not bestPart then return false; end;

            spawnerVisited[bestPart] = now;
            DragonLib:EnsureFlying(dragon);
            DragonLib:TweenTo(dragon, CF(bestPart.Position + V3_MOB_HOVER), mobCfg.FlySpeed, mobCfg);
            return true;
        end;
        MobLib.RunStep = function(self, mobCfg)
            local dragon = DragonLib:GetDragon();
            if not dragon then return false; end;

            local entry, aliveList = self:GetClosestAliveMob(dragon.PrimaryPart.Position);
            if not entry then
                return self:MoveToSpawner(dragon, mobCfg);
            end;

            local root = entry.root;
            local deadVal = entry.dead;
            local mobPos = root.Position;
            local d = DragonLib:Resolve(dragon);
            local biteRad = (d.biteRad and d.biteRad.Value) or 20;
            local reachDist = (biteRad > 28) and biteRad or 28;
            local lastBreath = 0;

            while mobCfg.AutoCollect and not CoruTask.CoreDestroyed and root.Parent and deadVal and not deadVal.Value do
                dragon = DragonLib:GetDragon();
                if not dragon then break; end;

                DragonLib:EnsureFlying(dragon);
                mobPos = root.Position;

                if (dragon.PrimaryPart.Position - mobPos).Magnitude > reachDist then
                    DragonLib:SetBreath(dragon, false);
                    DragonLib:TweenTo(dragon, CF(mobPos + V3_MOB_HOVER, mobPos), mobCfg.FlySpeed, mobCfg);
                    continue;
                end;

                dragon:PivotTo(CF(dragon.PrimaryPart.Position, mobPos));
                DragonLib:Bite(dragon, self:GetBiteTargets(mobPos, reachDist, root, aliveList));

                local now = osclock();
                if now - lastBreath >= 0.25 then
                    local firing, soundRE = DragonLib:SetBreath(dragon, true);
                    if firing and soundRE then
                        lastBreath = now;
                        soundRE:FireServer("Breath", "Mobs", root);
                    end;
                end;
                twait(0.1);
            end;

            dragon = DragonLib:GetDragon(true);
            if dragon then
                DragonLib:SetBreath(dragon, false);
                if deadVal and deadVal.Value and mobCfg.AutoCollect and not CoruTask.CoreDestroyed then
                    local waitEnd = osclock() + 0.5 + Util.GetPing();
                    while mobCfg.AutoCollect and not CoruTask.CoreDestroyed and osclock() < waitEnd do
                        if FarmLib:HasNearbyDrops(mobPos) then break; end;
                        twait(0.05);
                    end;
                    if FarmLib:HasNearbyDrops(mobPos) then
                        FarmLib:CollectDrops(dragon, nil, mobPos, false, mobCfg);
                    end;
                end;
            end;
            return true;
        end;
        MobLib.UpdateESP = function(self)
            local list = self:GetAliveMobs();
            local col = NodeColors.Mobs;
            local seen = {};

            for i = 1, #list do
                local entry = list[i];
                local root = entry.root;
                seen[root] = true;
                mobEspTracked[root] = true;
                ESP.ESP("Mobs", root, {Color = col, Size = entry.extents or V3_ESP, Text = entry.type});
            end;

            for root in next, mobEspTracked do
                if not seen[root] then
                    ESP.Remove("Mobs", root);
                    mobEspTracked[root] = nil;
                end;
            end;
            ESP.Visible("Mobs", true);
        end;

        local EggLib = {
            eggsClient = nil;
            setCollectRE = nil;
            collectEggRE = nil;
            stopCollectRE = nil;
            eggsData = nil;
            maxEggs = 10;
            espTracked = {};
        };
        EggLib.Init = function(self)
            local rep = ReplicatedStorage:FindFirstChild("_replicationFolder");
            if rep and not self.eggsClient then
                local mod = rep:FindFirstChild("EggsClient");
                if mod then
                    local ok, cls = pcall(require, mod);
                    if ok and cls then self.eggsClient = cls; end;
                end;
            end;
            local rRem = ReplicatedStorage:FindFirstChild("Remotes");
            if rRem then
                self.setCollectRE = rRem:FindFirstChild("SetCollectEggRemote");
                self.collectEggRE = rRem:FindFirstChild("CollectEggRemote");
                self.stopCollectRE = rRem:FindFirstChild("StopCollectingEggRemote");
            end;
            local pGui = selff:FindFirstChild("PlayerGui");
            local pdGui = pGui and pGui:FindFirstChild("PlayerDataGui");
            local pData = pdGui and pdGui:FindFirstChild("Data");
            self.eggsData = pData and pData:FindFirstChild("Eggs");
        end;
        EggLib.GetEggsData = function(self)
            if not (self.eggsData and self.eggsData.Parent) then
                local pGui = selff:FindFirstChild("PlayerGui");
                local pdGui = pGui and pGui:FindFirstChild("PlayerDataGui");
                local pData = pdGui and pdGui:FindFirstChild("Data");
                self.eggsData = pData and pData:FindFirstChild("Eggs");
            end;
            return self.eggsData;
        end;
        EggLib.GetMaxEggs = function(self)
            local gp = selff:FindFirstChild("Gamepasses");
            local big = gp and gp:FindFirstChild("BigBackpack");
            if big and big.Value then return 15; end;
            return self.maxEggs;
        end;
        EggLib.IsEggFull = function(self, eggName)
            if not eggName then return false; end;
            local folder = self:GetEggsData();
            local val = folder and folder:FindFirstChild(eggName);
            return val ~= nil and val.Value >= self:GetMaxEggs();
        end;
        EggLib.GetClosestEgg = function(self, dragonPos)
            if not (self.eggsClient and type(self.eggsClient.GetNests) == "function") then return nil; end;
            local best, bestDist = nil, mhuge;
            local nests = self.eggsClient.GetNests();
            for _, nest in next, nests do
                if nest and not nest.Harvested and nest.Model and nest.Model.Parent then
                    local pos = nest.EggPosition or (nest.Model.PrimaryPart and nest.Model.PrimaryPart.Position);
                    if pos and Util.IsNodeSafe(pos) and not self:IsEggFull(nest.EggName) then
                        local d = (dragonPos - pos).Magnitude;
                        if d < bestDist then
                            best, bestDist = nest, d;
                        end;
                    end;
                end;
            end;
            return best;
        end;
        EggLib.RunStep = function(self, eggCfg)
            local dragon = DragonLib:GetDragon();
            if not (dragon and dragon.PrimaryPart) then return false; end;
            local nest = self:GetClosestEgg(dragon.PrimaryPart.Position);
            if not nest then return false; end;
            local pos = nest.EggPosition or (nest.Model and nest.Model.PrimaryPart and nest.Model.PrimaryPart.Position);
            if not pos then return false; end;
            DragonLib:EnsureFlying(dragon);
            local arrived = DragonLib:TweenTo(dragon, CF(pos + V3(0, 6, 0)), eggCfg.FlySpeed or 300, eggCfg);
            if not arrived or not eggCfg.AutoCollect or CoruTask.CoreDestroyed or nest.Harvested then
                return false;
            end;
            if self:IsEggFull(nest.EggName) then return false; end;
            if self.setCollectRE and self.setCollectRE.Parent then
                pcall(self.setCollectRE.InvokeServer, self.setCollectRE, nest.NestIndex);
                local prepEnd = osclock() + 0.35 + Util.GetPing();
                while eggCfg.AutoCollect and not CoruTask.CoreDestroyed and osclock() < prepEnd do
                    twait(0.05);
                end;
            end;
            if not eggCfg.AutoCollect or CoruTask.CoreDestroyed or nest.Harvested then
                if self.stopCollectRE and self.stopCollectRE.Parent then
                    pcall(self.stopCollectRE.FireServer, self.stopCollectRE);
                end;
                return false;
            end;
            if nest._dropEggs then
                pcall(nest._dropEggs, nest);
            elseif self.collectEggRE and self.collectEggRE.Parent then
                pcall(self.collectEggRE.InvokeServer, self.collectEggRE, nest.NestIndex);
            end;
            local waitEnd = osclock() + 1.0 + Util.GetPing();
            while eggCfg.AutoCollect and not CoruTask.CoreDestroyed and osclock() < waitEnd do
                if FarmLib:HasNearbyDrops(pos) then break; end;
                twait(0.05);
            end;
            if FarmLib:HasNearbyDrops(pos) then
                FarmLib:CollectDrops(dragon, nil, pos, false, eggCfg);
            end;
            local settleEnd = osclock() + 0.35 + Util.GetPing();
            while eggCfg.AutoCollect and not CoruTask.CoreDestroyed and osclock() < settleEnd do
                twait(0.05);
            end;
            if self.stopCollectRE and self.stopCollectRE.Parent then
                pcall(self.stopCollectRE.FireServer, self.stopCollectRE);
            end;
            return true;
        end;
        EggLib.UpdateESP = function(self)
            if not (self.eggsClient and type(self.eggsClient.GetNests) == "function") then return; end;
            local col = NodeColors.Eggs;
            local seen = {};
            local nests = self.eggsClient.GetNests();
            for model, nest in next, nests do
                if nest and not nest.Harvested and model and model.Parent then
                    local target = model:FindFirstChild("EggModel") or model.PrimaryPart or model;
                    seen[target] = true;
                    self.espTracked[target] = true;
                    ESP.ESP("Eggs", target, {Color = col, Size = V3_ESP, Text = nest.EggName or "Egg"});
                end;
            end;
            for target in next, self.espTracked do
                if not seen[target] then
                    ESP.Remove("Eggs", target);
                    self.espTracked[target] = nil;
                end;
            end;
            ESP.Visible("Eggs", true);
        end;

        local TreasureLib = {
            chestsFn = nil;
            unlockRE = nil;
            openChestRE = nil;
            espTracked = {};
            skipUntil = {};
        };
        TreasureLib.Init = function(self)
            local rep = ReplicatedStorage:FindFirstChild("_replicationFolder");
            if rep and not self.chestsFn then
                local mod = rep:FindFirstChild("TreasureChestsClient");
                if mod then
                    local ok, cls = pcall(require, mod);
                    if ok and cls and type(cls.SonarStart) == "function" then
                        local ok1, ups1 = pcall(getupvs, cls.SonarStart);
                        if ok1 and type(ups1) == "table" then
                            for _, u1 in next, ups1 do
                                if type(u1) == "function" then
                                    local ok2, ups2 = pcall(getupvs, u1);
                                    if ok2 and type(ups2) == "table" then
                                        for _, u2 in next, ups2 do
                                            if type(u2) == "function" then
                                                local ok3, ups3 = pcall(getupvs, u2);
                                                if ok3 and type(ups3) == "table" then
                                                    for _, u3 in next, ups3 do
                                                        if type(u3) == "table" then
                                                            self.chestsFn = u2;
                                                            break;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            if self.chestsFn then break; end;
                                        end;
                                    end;
                                end;
                                if self.chestsFn then break; end;
                            end;
                        end;
                    end;
                end;
            end;
            local sRem = selff:FindFirstChild("Remotes");
            if sRem then
                self.openChestRE = sRem:FindFirstChild("OpenChestRemote");
            end;
            local rRem = ReplicatedStorage:FindFirstChild("Remotes");
            if rRem then
                self.unlockRE = rRem:FindFirstChild("UnlockTreasureChestRemote");
            end;
        end;
        TreasureLib.GetChests = function(self)
            if not self.chestsFn then return nil; end;
            local ok, ups = pcall(getupvs, self.chestsFn);
            if not (ok and type(ups) == "table") then return nil; end;
            for _, u in next, ups do
                if type(u) == "table" then return u; end;
            end;
            return nil;
        end;
        TreasureLib.GetTreasureFolder = function(self)
            local folder = CachedObjects.Treasure;
            if not (folder and folder.Parent) then
                local inter = Workspace:FindFirstChild("Interactions");
                local nodes = inter and inter:FindFirstChild("Nodes");
                folder = nodes and nodes:FindFirstChild("Treasure");
                CachedObjects.Treasure = folder;
            end;
            return folder;
        end;
        TreasureLib.GetChestPosPart = function(self, chest)
            if chest.PrimaryPart and chest.PrimaryPart.Parent then return chest.PrimaryPart; end;
            if chest.ChestModel and chest.ChestModel.Parent and chest.ChestModel.PrimaryPart then
                return chest.ChestModel.PrimaryPart;
            end;
            local folder = self:GetTreasureFolder();
            return folder and folder:FindFirstChild(tostring(chest.PositionName)) or nil;
        end;
        TreasureLib.GetChestPosition = function(self, chest)
            local part = self:GetChestPosPart(chest);
            if part and part.Parent then return part.Position; end;
            local folder = self:GetTreasureFolder();
            local cf = folder and chest.PositionName and folder:GetAttribute("Position" .. tostring(chest.PositionName));
            return typeof(cf) == "CFrame" and cf.Position or nil;
        end;
        TreasureLib.GetClosestChest = function(self, dragonPos)
            local chests = self:GetChests();
            if not chests then return nil, nil; end;
            local now = osclock();
            local best, bestPos, bestDist = nil, nil, mhuge;
            for i = 1, #chests do
                local chest = chests[i];
                local cVal = chest and chest.ChestValue;
                if cVal and cVal.Parent and not cVal.Value and (self.skipUntil[cVal] or 0) <= now then
                    local pos = self:GetChestPosition(chest);
                    if pos and Util.IsNodeSafe(pos) then
                        local d = (dragonPos - pos).Magnitude;
                        if d < bestDist then
                            best, bestPos, bestDist = chest, pos, d;
                        end;
                    end;
                end;
            end;
            return best, bestPos;
        end;
        TreasureLib.RunStep = function(self, trCfg)
            local dragon = DragonLib:GetDragon();
            if not (dragon and dragon.PrimaryPart) then return false; end;
            local chest, pos = self:GetClosestChest(dragon.PrimaryPart.Position);
            if not (chest and pos) then return false; end;
            DragonLib:EnsureFlying(dragon);
            local arrived = DragonLib:TweenTo(dragon, CF(pos + V3(0, 6, 0)), trCfg.FlySpeed or 300, trCfg);
            if not arrived or not trCfg.AutoCollect or CoruTask.CoreDestroyed then return false; end;
            local cVal = chest.ChestValue;
            if not (cVal and cVal.Parent) or cVal.Value then return false; end;
            if chest.Locked and self.unlockRE and self.unlockRE.Parent then
                local okU, resU = pcall(self.unlockRE.InvokeServer, self.unlockRE, cVal);
                if not (okU and resU == true) then
                    self.skipUntil[cVal] = osclock() + 10;
                    return true;
                end;
            end;
            local prepEnd = osclock() + 0.35 + Util.GetPing();
            while trCfg.AutoCollect and not CoruTask.CoreDestroyed and osclock() < prepEnd do
                twait(0.05);
            end;
            if not trCfg.AutoCollect or CoruTask.CoreDestroyed or cVal.Value then return false; end;
            if self.openChestRE and self.openChestRE.Parent then
                local idx = tonumber(cVal.Name) or cVal.Name;
                local ok, res = pcall(self.openChestRE.InvokeServer, self.openChestRE, idx, chest.IsEventChest ~= nil);
                if ok and res ~= false then
                    local waitEnd = osclock() + 1.5 + Util.GetPing();
                    while trCfg.AutoCollect and not CoruTask.CoreDestroyed and osclock() < waitEnd do
                        if FarmLib:HasNearbyDrops(pos) then break; end;
                        twait(0.05);
                    end;
                    if FarmLib:HasNearbyDrops(pos) then
                        FarmLib:CollectDrops(dragon, nil, pos, false, trCfg);
                    end;
                    local settleEnd = osclock() + 0.35 + Util.GetPing();
                    while trCfg.AutoCollect and not CoruTask.CoreDestroyed and osclock() < settleEnd do
                        twait(0.05);
                    end;
                else
                    self.skipUntil[cVal] = osclock() + 10;
                end;
            end;
            return true;
        end;
        TreasureLib.UpdateESP = function(self)
            local chests = self:GetChests();
            if not chests then return; end;
            local col = NodeColors.Treasure;
            local seen = {};
            for i = 1, #chests do
                local chest = chests[i];
                local cVal = chest and chest.ChestValue;
                if cVal and cVal.Parent and not cVal.Value then
                    local target = (chest.ChestModel and chest.ChestModel.Parent and chest.ChestModel) or self:GetChestPosPart(chest);
                    if target and target.Parent then
                        seen[target] = true;
                        self.espTracked[target] = true;
                        ESP.ESP("Treasure", target, {Color = col, Size = V3_ESP, Text = (chest.ChestData and chest.ChestData.Name) or "Treasure"});
                    end;
                end;
            end;
            for target in next, self.espTracked do
                if not seen[target] then
                    ESP.Remove("Treasure", target);
                    self.espTracked[target] = nil;
                end;
            end;
            ESP.Visible("Treasure", true);
        end;

        local isAnyAutomation = function()
            local auto = Config.Automations;
            if not auto then return false; end;
            for i = 1, #AutoKeys do
                local sub = auto[AutoKeys[i]];
                if sub and sub.AutoCollect == true then return true; end;
            end;
            return false;
        end;
        local runAutomations = function()
            local didWork, auto = false, Config.Automations;
            if auto.Mobs and auto.Mobs.AutoCollect == true then
                if MobLib:RunStep(auto.Mobs) then
                    didWork = true;
                end;
            end;
            if auto.Eggs and auto.Eggs.AutoCollect == true then
                if EggLib:RunStep(auto.Eggs) then
                    didWork = true;
                end;
            end;
            if auto.Treasure and auto.Treasure.AutoCollect == true then
                if TreasureLib:RunStep(auto.Treasure) then
                    didWork = true;
                end;
            end;
            for i = 1, #NodeKeys do
                local key = NodeKeys[i];
                local nodeCfg = auto[key];
                if nodeCfg and nodeCfg.AutoCollect == true then
                    if FarmLib:RunNodeStep(CachedObjects[key], nodeCfg) then
                        didWork = true;
                    end;
                end;
            end;
            return didWork;
        end;

        CoruTask.New("Shared-Automation", function()
            while true do
                if CoruTask.CoreDestroyed or not isAnyAutomation() then
                    local dragon = DragonLib:GetDragon(true);
                    if dragon then DragonLib:SetBreath(dragon, false); end;
                    CoruTask.Close("Shared-Automation");
                    continue;
                end;

                local ok, res = pcall(runAutomations);

                if not ok then
                    warn("[Shared-Automation]", res);
                    twait(0.5);
                elseif not res then
                    local dragon = DragonLib:GetDragon(true);
                    if dragon then DragonLib:SetBreath(dragon, false); end;
                    twait(0.4);
                else
                    twait(0.1);
                end;
            end;
        end);

        local isAnyESP = function()
            local auto = Config.Automations;
            if not auto then return false; end;
            for i = 1, #AutoKeys do
                local sub = auto[AutoKeys[i]];
                if sub and sub.ESP == true then return true; end;
            end;
            return false;
        end;

        local runESP = function()
            local auto = Config.Automations;
            if auto.Mobs and auto.Mobs.ESP == true then
                MobLib:UpdateESP();
            end;
            if auto.Eggs and auto.Eggs.ESP == true then
                EggLib:UpdateESP();
            end;
            if auto.Treasure and auto.Treasure.ESP == true then
                TreasureLib:UpdateESP();
            end;
            for i = 1, #NodeKeys do
                local key = NodeKeys[i];
                local nodeCfg = auto[key];
                if nodeCfg and nodeCfg.ESP == true then
                    FarmLib:UpdateNodeESP(key);
                end;
            end;
        end;

        CoruTask.New("Shared-ESP", function()
            while true do
                if CoruTask.CoreDestroyed or not isAnyESP() then
                    CoruTask.Close("Shared-ESP");
                    continue;
                end;
                local ok, err = pcall(runESP);
                if not ok then warn("[Shared-ESP]", err); end;
                twait(0.25);
            end;
        end);

        CoruTask.New("Unified-Fishing", function()
            while true do
                local fishCfg = Config.Automations and Config.Automations.Fish;
                if CoruTask.CoreDestroyed or not (fishCfg and fishCfg.AutoFish) then
                    FishLib:Stop();
                    CoruTask.Close("Unified-Fishing");
                    continue;
                end;
                local ok, err = pcall(FishLib.RunStep, FishLib, fishCfg);
                if not ok then
                    warn("[Unified-Fishing]", err);
                    twait(0.5);
                end;
            end;
        end);

        local LevelLib = {
            lastBondedDragon = nil;
            ridingClass = nil;
            bondExpRE = nil;
            bondDragonRE = nil;
            dragonsData = nil;
        };
        LevelLib.Init = function(self)
            local rep = ReplicatedStorage:FindFirstChild("_replicationFolder");
            if rep and not self.ridingClass then
                local mod = rep:FindFirstChild("RidingRingClass");
                if mod then
                    local ok, cls = pcall(require, mod);
                    if ok and cls then self.ridingClass = cls; end;
                end;
            end;
            local sRem = selff:FindFirstChild("Remotes");
            if sRem then self.bondExpRE = sRem:FindFirstChild("BondingExpRemote"); end;
            local rRem = ReplicatedStorage:FindFirstChild("Remotes");
            if rRem then
                self.bondDragonRE = rRem:FindFirstChild("BondDragonRemote");
            end;
            local pGui = selff:FindFirstChild("PlayerGui");
            local pdGui = pGui and pGui:FindFirstChild("PlayerDataGui");
            local pData = pdGui and pdGui:FindFirstChild("Data");
            self.dragonsData = pData and pData:FindFirstChild("Dragons");
        end;
        LevelLib.GetDragonDataValue = function(self, dragon)
            if not (self.dragonsData and self.dragonsData.Parent) then
                local pGui = selff:FindFirstChild("PlayerGui");
                local pdGui = pGui and pGui:FindFirstChild("PlayerDataGui");
                local pData = pdGui and pdGui:FindFirstChild("Data");
                self.dragonsData = pData and pData:FindFirstChild("Dragons");
            end;
            return self.dragonsData and self.dragonsData:FindFirstChild(dragon.Name) or nil;
        end;
        LevelLib.StopBond = function(self)
            if self.lastBondedDragon and self.bondDragonRE and self.bondDragonRE.Parent then
                pcall(self.bondDragonRE.FireServer, self.bondDragonRE, self.lastBondedDragon, "Happy");
            end;
            self.lastBondedDragon = nil;
        end;
        LevelLib.RunBond = function(self, dragon)
            if not (self.bondExpRE and self.bondExpRE.Parent) then return; end;
            local dVal = self:GetDragonDataValue(dragon);
            if not dVal then return; end;
            if self.lastBondedDragon ~= dVal and self.bondDragonRE and self.bondDragonRE.Parent then
                self:StopBond();
                self.bondDragonRE:FireServer(dVal);
                self.lastBondedDragon = dVal;
                twait(0.05);
            end;
            self.bondExpRE:FireServer(dVal, "Happy");
        end;
        LevelLib.RunRiding = function(self, dragon, lvlCfg)
            if not self.ridingClass or type(self.ridingClass.GetClosest) ~= "function" then return false; end;
            local primary = dragon.PrimaryPart;
            if not (primary and primary.Parent) then return false; end;
            local mode = (lvlCfg and lvlCfg.RidingMode) or "Flying";
            local ring = self.ridingClass.GetClosest(mode);
            if not (ring and ring.Position) then return false; end;
            if mode == "Flying" then
                DragonLib:EnsureFlying(dragon);
            else
                local d = DragonLib:Resolve(dragon);
                if d.flying and d.flying.Value and d.flyRE then
                    d.flyRE:FireServer(false);
                end;
            end;
            dragon:PivotTo(CF(ring.Position));
            if ring._onTouched then
                pcall(ring._onTouched, ring, primary);
            end;
            return true;
        end;

        CoruTask.New("Unified-Leveling", function()
            while true do
                local lvlCfg = Config.Automations and Config.Automations.Level;
                if CoruTask.CoreDestroyed or not (lvlCfg and (lvlCfg.Bond or lvlCfg.Riding)) then
                    LevelLib:StopBond();
                    CoruTask.Close("Unified-Leveling");
                    continue;
                end;
                local dragon = DragonLib:GetDragon();
                if not dragon then
                    LevelLib:StopBond();
                    twait(0.3);
                    continue;
                end;
                if lvlCfg.Bond then
                    local ok, err = pcall(LevelLib.RunBond, LevelLib, dragon);
                    if not ok then warn("[Unified-Leveling/Bond]", err); end;
                else
                    LevelLib:StopBond();
                end;
                local didRide = false;
                if lvlCfg.Riding then
                    local ok, res = pcall(LevelLib.RunRiding, LevelLib, dragon, lvlCfg);
                    if ok then didRide = res == true; else warn("[Unified-Leveling/Riding]", res); end;
                end;
                twait(didRide and 0.05 or 0.15);
            end;
        end);

        Client:AddOnCharacter(function(_, char)
            DragonStats:AttachCharacter(char);
        end);

        Client:AddOnCleanup(function()
            GG._DA_GodmodeActive = false;
            FishLib:Stop();
            LevelLib:StopBond();
            local dragon = DragonLib:GetDragon(true);
            if dragon then DragonLib:SetBreath(dragon, false); end;
            DragonStats:Cleanup();
            ESP.Cleanup();
        end);

        Client.AutoData[11] = nil;
        Client.AutoData[12] = nil;

        local DragonTabData = {
            {type = "Toggle", EN = "Godmode", EN2 = "Immune to mobs and bosses.", TH1 = "à¸­à¸¡à¸•à¸°", TH2 = "à¸¡à¸­à¸™à¹à¸¥à¸°à¸šà¸­à¸ªà¸šà¸²à¸‡à¸•à¸±à¸§à¸•à¸µà¹„à¸¡à¹ˆà¹€à¸‚à¹‰à¸²", VN1 = "Báº¥t tá»­", VN2 = "Miá»…n nhiá»…m sÃ¡t thÆ°Æ¡ng tá»« quÃ¡i vÃ  boss.", Path = "Godmode", Indicator = "Godmode"};
        };
        for i = 1, #DragonStats.AutoData do
            DragonTabData[#DragonTabData + 1] = DragonStats.AutoData[i];
        end;

        local AutoData = {
            Welcome = GG.WelcomeExport();
            Clients = Client.AutoData;
            Dragon = DragonTabData;
            Fish = {
                {type = "Button", EN = "Teleport To Fishing Zone", EN2 = "Fly to the nearest fishing zone water.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¹‚à¸‹à¸™à¸•à¸à¸›à¸¥à¸²", TH2 = "à¸šà¸´à¸™à¹„à¸›à¸¢à¸±à¸‡à¹à¸«à¸¥à¹ˆà¸‡à¸™à¹‰à¸³à¸ªà¸³à¸«à¸£à¸±à¸šà¸•à¸à¸›à¸¥à¸²à¸—à¸µà¹ˆà¹ƒà¸à¸¥à¹‰à¸—à¸µà¹ˆà¸ªà¸¸à¸”", VN1 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n khu cÃ¢u cÃ¡", VN2 = "Bay Ä‘áº¿n vÃ¹ng nÆ°á»›c cÃ¢u cÃ¡ gáº§n nháº¥t.", Callback = function()
                    task.spawn(function() FishLib:GoToZone(Config.Automations and Config.Automations.Fish, true); end);
                end};
                {type = "Toggle", EN = "Auto Fish", EN2 = "Automatically equip rod, cast, reel, and catch.", TH1 = "à¸•à¸à¸›à¸¥à¸²à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", TH2 = "à¸–à¸·à¸­à¹€à¸šà¹‡à¸” à¸•à¸à¹€à¸šà¹‡à¸” à¹à¸¥à¸°à¸ˆà¸±à¸šà¸›à¸¥à¸²à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", VN1 = "Tá»± Ä‘á»™ng cÃ¢u cÃ¡", VN2 = "Tá»± Ä‘á»™ng cáº§m cáº§n, tháº£ cÃ¢u, kÃ©o cáº§n vÃ  báº¯t cÃ¡.", Path = "AutoFish", Indicator = "Auto Fish", Callback = function(state)
                    if state then
                        CoruTask.Handle("Unified-Fishing");
                    else
                        FishLib:Stop();
                    end;
                end};
                {type = "Toggle", EN = "Legendary Potion Only", EN2 = "Only reel in Legendary Potions and skip other catches.", TH1 = "à¸•à¸à¹€à¸‰à¸žà¸²à¸°à¹‚à¸žà¸Šà¸±à¹ˆà¸™à¸£à¸°à¸”à¸±à¸šà¸•à¸³à¸™à¸²à¸™", TH2 = "à¸ˆà¸±à¸šà¹€à¸‰à¸žà¸²à¸°à¹‚à¸žà¸Šà¸±à¹ˆà¸™à¸£à¸°à¸”à¸±à¸šà¸•à¸³à¸™à¸²à¸™à¹à¸¥à¸°à¸‚à¹‰à¸²à¸¡à¸£à¸²à¸¢à¸à¸²à¸£à¸­à¸·à¹ˆà¸™", VN1 = "Chá»‰ cÃ¢u Thuá»‘c Huyá»n Thoáº¡i", VN2 = "Chá»‰ kÃ©o Thuá»‘c Huyá»n Thoáº¡i vÃ  bá» qua cÃ¡c má»¥c khÃ¡c.", Path = "LegendPotionOnly"};
                {type = "Slider", EN = "Fly Speed", EN2 = "Flight speed when moving to fishing zone (max 300).", TH1 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸šà¸´à¸™", TH2 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸šà¸´à¸™à¹„à¸›à¹‚à¸‹à¸™à¸•à¸à¸›à¸¥à¸² (à¸ªà¸¹à¸‡à¸ªà¸¸à¸” 300)", VN1 = "Tá»‘c Ä‘á»™ bay", VN2 = "Tá»‘c Ä‘á»™ bay khi di chuyá»ƒn Ä‘áº¿n khu cÃ¢u cÃ¡ (tá»‘i Ä‘a 300).", Value = {Min = 50, Max = 300}, Path = "FlySpeed"};
            };
            Mobs = {
                {type = "Toggle", EN = "Auto Farm Mobs", EN2 = "Fly to nearby mobs, attack them, and collect drops.", TH1 = "à¸Ÿà¸²à¸£à¹Œà¸¡à¸¡à¸­à¸™à¸ªà¹€à¸•à¸­à¸£à¹Œà¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", TH2 = "à¸šà¸´à¸™à¹„à¸›à¸•à¸µà¸¡à¸­à¸™à¸ªà¹€à¸•à¸­à¸£à¹Œà¹à¸¥à¸°à¹€à¸à¹‡à¸šà¸‚à¸­à¸‡à¸”à¸£à¸­à¸›à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", VN1 = "Tá»± Ä‘á»™ng farm quÃ¡i", VN2 = "Bay Ä‘áº¿n quÃ¡i gáº§n Ä‘Ã³, táº¥n cÃ´ng vÃ  nháº·t váº­t pháº©m rÆ¡i.", Path = "AutoCollect", Indicator = "Auto Farm Mobs", Callback = function(state)
                    if state then
                        CoruTask.Handle("Shared-Automation");
                    elseif not isAnyAutomation() then
                        local dragon = DragonLib:GetDragon(true);
                        if dragon then DragonLib:SetBreath(dragon, false); end;
                    end;
                end};
                {type = "Slider", EN = "Fly Speed", EN2 = "Flight speed while farming mobs (max 300).", TH1 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸šà¸´à¸™", TH2 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸šà¸´à¸™à¸‚à¸“à¸°à¸Ÿà¸²à¸£à¹Œà¸¡à¸¡à¸­à¸™à¸ªà¹€à¸•à¸­à¸£à¹Œ (à¸ªà¸¹à¸‡à¸ªà¸¸à¸” 300)", VN1 = "Tá»‘c Ä‘á»™ bay", VN2 = "Tá»‘c Ä‘á»™ bay khi farm quÃ¡i (tá»‘i Ä‘a 300).", Value = {Min = 50, Max = 300}, Path = "FlySpeed"};
                {type = "Toggle", EN = "Mobs ESP", EN2 = "Highlight alive mobs.", TH1 = "ESP à¸¡à¸­à¸™à¸ªà¹€à¸•à¸­à¸£à¹Œ", TH2 = "à¹à¸ªà¸”à¸‡à¸•à¸³à¹à¸«à¸™à¹ˆà¸‡à¸¡à¸­à¸™à¸ªà¹€à¸•à¸­à¸£à¹Œà¸—à¸µà¹ˆà¸¢à¸±à¸‡à¹„à¸¡à¹ˆà¸•à¸²à¸¢", VN1 = "ESP QuÃ¡i", VN2 = "ÄÃ¡nh dáº¥u quÃ¡i cÃ²n sá»‘ng.", Path = "ESP", Indicator = "Mobs ESP", Callback = function(state)
                    if state then
                        CoruTask.Handle("Shared-ESP");
                    else
                        ESP.Visible("Mobs", false);
                    end;
                end};
            };
            Food = {
                {type = "Toggle", EN = "Auto Farm Food", EN2 = "Fly to nearby food nodes, break them, and collect drops.", TH1 = "à¸Ÿà¸²à¸£à¹Œà¸¡à¸­à¸²à¸«à¸²à¸£à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", TH2 = "à¸šà¸´à¸™à¹„à¸›à¸•à¸µà¹‚à¸«à¸™à¸”à¸­à¸²à¸«à¸²à¸£à¹à¸¥à¸°à¹€à¸à¹‡à¸šà¸‚à¸­à¸‡à¸”à¸£à¸­à¸›à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", VN1 = "Tá»± Ä‘á»™ng farm thá»©c Äƒn", VN2 = "Bay Ä‘áº¿n Ä‘iá»ƒm thá»©c Äƒn gáº§n Ä‘Ã³, phÃ¡ há»§y vÃ  nháº·t váº­t pháº©m rÆ¡i.", Path = "AutoCollect", Indicator = "Auto Farm Food", Callback = function(state)
                    if state then
                        CoruTask.Handle("Shared-Automation");
                    elseif not isAnyAutomation() then
                        local dragon = DragonLib:GetDragon(true);
                        if dragon then DragonLib:SetBreath(dragon, false); end;
                    end;
                end};
                {type = "Slider", EN = "Fly Speed", EN2 = "Flight speed while farming food (max 300).", TH1 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸šà¸´à¸™", TH2 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸šà¸´à¸™à¸‚à¸“à¸°à¸Ÿà¸²à¸£à¹Œà¸¡à¸­à¸²à¸«à¸²à¸£ (à¸ªà¸¹à¸‡à¸ªà¸¸à¸” 300)", VN1 = "Tá»‘c Ä‘á»™ bay", VN2 = "Tá»‘c Ä‘á»™ bay khi farm thá»©c Äƒn (tá»‘i Ä‘a 300).", Value = {Min = 50, Max = 300}, Path = "FlySpeed"};
                {type = "Toggle", EN = "Food ESP", EN2 = "Highlight alive food nodes.", TH1 = "ESP à¸­à¸²à¸«à¸²à¸£", TH2 = "à¹à¸ªà¸”à¸‡à¸•à¸³à¹à¸«à¸™à¹ˆà¸‡à¹‚à¸«à¸™à¸”à¸­à¸²à¸«à¸²à¸£à¸—à¸µà¹ˆà¸¢à¸±à¸‡à¹„à¸¡à¹ˆà¸•à¸²à¸¢", VN1 = "ESP Thá»©c Äƒn", VN2 = "ÄÃ¡nh dáº¥u cÃ¡c Ä‘iá»ƒm thá»©c Äƒn chÆ°a bá»‹ phÃ¡.", Path = "ESP", Indicator = "Food ESP", Callback = function(state)
                    if state then
                        CoruTask.Handle("Shared-ESP");
                    else
                        ESP.Visible("Food", false);
                    end;
                end};
            };
            Resources = {
                {type = "Toggle", EN = "Auto Farm Resources", EN2 = "Fly to nearby resources nodes, break them, and collect drops.", TH1 = "à¸Ÿà¸²à¸£à¹Œà¸¡à¸—à¸£à¸±à¸žà¸¢à¸²à¸à¸£à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", TH2 = "à¸šà¸´à¸™à¹„à¸›à¸•à¸µà¹‚à¸«à¸™à¸”à¸—à¸£à¸±à¸žà¸¢à¸²à¸à¸£à¹à¸¥à¸°à¹€à¸à¹‡à¸šà¸‚à¸­à¸‡à¸”à¸£à¸­à¸›à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", VN1 = "Tá»± Ä‘á»™ng farm tÃ i nguyÃªn", VN2 = "Bay Ä‘áº¿n Ä‘iá»ƒm tÃ i nguyÃªn gáº§n Ä‘Ã³, phÃ¡ há»§y vÃ  nháº·t váº­t pháº©m rÆ¡i.", Path = "AutoCollect", Indicator = "Auto Farm Resources", Callback = function(state)
                    if state then
                        CoruTask.Handle("Shared-Automation");
                    elseif not isAnyAutomation() then
                        local dragon = DragonLib:GetDragon(true);
                        if dragon then DragonLib:SetBreath(dragon, false); end;
                    end;
                end};
                {type = "Slider", EN = "Fly Speed", EN2 = "Flight speed while farming resources (max 300).", TH1 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸šà¸´à¸™", TH2 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸šà¸´à¸™à¸‚à¸“à¸°à¸Ÿà¸²à¸£à¹Œà¸¡à¸—à¸£à¸±à¸žà¸¢à¸²à¸à¸£ (à¸ªà¸¹à¸‡à¸ªà¸¸à¸” 300)", VN1 = "Tá»‘c Ä‘á»™ bay", VN2 = "Tá»‘c Ä‘á»™ bay khi farm tÃ i nguyÃªn (tá»‘i Ä‘a 300).", Value = {Min = 50, Max = 300}, Path = "FlySpeed"};
                {type = "Toggle", EN = "Resources ESP", EN2 = "Highlight alive resources nodes.", TH1 = "ESP à¸—à¸£à¸±à¸žà¸¢à¸²à¸à¸£", TH2 = "à¹à¸ªà¸”à¸‡à¸•à¸³à¹à¸«à¸™à¹ˆà¸‡à¹‚à¸«à¸™à¸”à¸—à¸£à¸±à¸žà¸¢à¸²à¸à¸£à¸—à¸µà¹ˆà¸¢à¸±à¸‡à¹„à¸¡à¹ˆà¸•à¸²à¸¢", VN1 = "ESP TÃ i nguyÃªn", VN2 = "ÄÃ¡nh dáº¥u cÃ¡c Ä‘iá»ƒm tÃ i nguyÃªn chÆ°a bá»‹ phÃ¡.", Path = "ESP", Indicator = "Resources ESP", Callback = function(state)
                    if state then
                        CoruTask.Handle("Shared-ESP");
                    else
                        ESP.Visible("Resources", false);
                    end;
                end};
            };
            BoneMeal = {
                {type = "Toggle", EN = "Auto Farm Bone Meal", EN2 = "Fly to nearby bone meal nodes, break them, and collect drops.", TH1 = "à¸Ÿà¸²à¸£à¹Œà¸¡à¸à¸£à¸°à¸”à¸¹à¸à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", TH2 = "à¸šà¸´à¸™à¹„à¸›à¸•à¸µà¹‚à¸«à¸™à¸”à¸à¸£à¸°à¸”à¸¹à¸à¹à¸¥à¸°à¹€à¸à¹‡à¸šà¸‚à¸­à¸‡à¸”à¸£à¸­à¸›à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", VN1 = "Tá»± Ä‘á»™ng farm bá»™t xÆ°Æ¡ng", VN2 = "Bay Ä‘áº¿n Ä‘iá»ƒm bá»™t xÆ°Æ¡ng gáº§n Ä‘Ã³, phÃ¡ há»§y vÃ  nháº·t váº­t pháº©m rÆ¡i.", Path = "AutoCollect", Indicator = "Auto Farm Bone Meal", Callback = function(state)
                    if state then
                        CoruTask.Handle("Shared-Automation");
                    elseif not isAnyAutomation() then
                        local dragon = DragonLib:GetDragon(true);
                        if dragon then DragonLib:SetBreath(dragon, false); end;
                    end;
                end};
                {type = "Slider", EN = "Fly Speed", EN2 = "Flight speed while farming bone meal (max 300).", TH1 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸šà¸´à¸™", TH2 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸šà¸´à¸™à¸‚à¸“à¸°à¸Ÿà¸²à¸£à¹Œà¸¡à¸à¸£à¸°à¸”à¸¹à¸ (à¸ªà¸¹à¸‡à¸ªà¸¸à¸” 300)", VN1 = "Tá»‘c Ä‘á»™ bay", VN2 = "Tá»‘c Ä‘á»™ bay khi farm bá»™t xÆ°Æ¡ng (tá»‘i Ä‘a 300).", Value = {Min = 50, Max = 300}, Path = "FlySpeed"};
                {type = "Toggle", EN = "Bone Meal ESP", EN2 = "Highlight alive bone meal nodes.", TH1 = "ESP à¸à¸£à¸°à¸”à¸¹à¸", TH2 = "à¹à¸ªà¸”à¸‡à¸•à¸³à¹à¸«à¸™à¹ˆà¸‡à¹‚à¸«à¸™à¸”à¸à¸£à¸°à¸”à¸¹à¸à¸—à¸µà¹ˆà¸¢à¸±à¸‡à¹„à¸¡à¹ˆà¸•à¸²à¸¢", VN1 = "ESP Bá»™t xÆ°Æ¡ng", VN2 = "ÄÃ¡nh dáº¥u cÃ¡c Ä‘iá»ƒm bá»™t xÆ°Æ¡ng chÆ°a bá»‹ phÃ¡.", Path = "ESP", Indicator = "Bone Meal ESP", Callback = function(state)
                    if state then
                        CoruTask.Handle("Shared-ESP");
                    else
                        ESP.Visible("BoneMeal", false);
                    end;
                end};
            };
            Eggs = {
                {type = "Toggle", EN = "Auto Collect Eggs", EN2 = "Fly to nearby egg nests and collect them (skips 10/10 full egg types).", TH1 = "à¹€à¸à¹‡à¸šà¹„à¸‚à¹ˆà¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", TH2 = "à¸šà¸´à¸™à¹„à¸›à¹€à¸à¹‡à¸šà¹„à¸‚à¹ˆà¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´ (à¸‚à¹‰à¸²à¸¡à¸Šà¸™à¸´à¸”à¸—à¸µà¹ˆà¸„à¸£à¸š 10/10 à¹à¸¥à¹‰à¸§)", VN1 = "Tá»± Ä‘á»™ng nháº·t trá»©ng", VN2 = "Bay Ä‘áº¿n cÃ¡c á»• trá»©ng gáº§n Ä‘Ã³ vÃ  nháº·t (bá» qua loáº¡i Ä‘Ã£ Ä‘á»§ 10/10).", Path = "AutoCollect", Indicator = "Auto Collect Eggs", Callback = function(state)
                    if state then
                        CoruTask.Handle("Shared-Automation");
                    end;
                end};
                {type = "Slider", EN = "Fly Speed", EN2 = "Flight speed while collecting eggs (max 300).", TH1 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸šà¸´à¸™", TH2 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸šà¸´à¸™à¸‚à¸“à¸°à¹€à¸à¹‡à¸šà¹„à¸‚à¹ˆ (à¸ªà¸¹à¸‡à¸ªà¸¸à¸” 300)", VN1 = "Tá»‘c Ä‘á»™ bay", VN2 = "Tá»‘c Ä‘á»™ bay khi nháº·t trá»©ng (tá»‘i Ä‘a 300).", Value = {Min = 50, Max = 300}, Path = "FlySpeed"};
                {type = "Toggle", EN = "Eggs ESP", EN2 = "Highlight active egg nests.", TH1 = "ESP à¹„à¸‚à¹ˆ", TH2 = "à¹à¸ªà¸”à¸‡à¸•à¸³à¹à¸«à¸™à¹ˆà¸‡à¸£à¸±à¸‡à¹„à¸‚à¹ˆà¸—à¸µà¹ˆà¸¢à¸±à¸‡à¹„à¸¡à¹ˆà¸–à¸¹à¸à¹€à¸à¹‡à¸š", VN1 = "ESP Trá»©ng", VN2 = "ÄÃ¡nh dáº¥u cÃ¡c á»• trá»©ng Ä‘ang hoáº¡t Ä‘á»™ng.", Path = "ESP", Indicator = "Eggs ESP", Callback = function(state)
                    if state then
                        CoruTask.Handle("Shared-ESP");
                    else
                        ESP.Visible("Eggs", false);
                    end;
                end};
            };
            Treasure = {
                {type = "Toggle", EN = "Auto Collect Treasures", EN2 = "Fly to nearby treasure chests, unlock them, and collect drops.", TH1 = "à¹€à¸à¹‡à¸šà¸ªà¸¡à¸šà¸±à¸•à¸´à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", TH2 = "à¸šà¸´à¸™à¹„à¸›à¹€à¸›à¸´à¸”à¸«à¸µà¸šà¸ªà¸¡à¸šà¸±à¸•à¸´à¹à¸¥à¸°à¹€à¸à¹‡à¸šà¸‚à¸­à¸‡à¸”à¸£à¸­à¸›à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", VN1 = "Tá»± Ä‘á»™ng nháº·t kho bÃ¡u", VN2 = "Bay Ä‘áº¿n rÆ°Æ¡ng kho bÃ¡u gáº§n Ä‘Ã³, má»Ÿ khÃ³a vÃ  nháº·t váº­t pháº©m rÆ¡i.", Path = "AutoCollect", Indicator = "Auto Collect Treasures", Callback = function(state)
                    if state then
                        CoruTask.Handle("Shared-Automation");
                    end;
                end};
                {type = "Slider", EN = "Fly Speed", EN2 = "Flight speed while collecting treasures (max 300).", TH1 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸šà¸´à¸™", TH2 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¸šà¸´à¸™à¸‚à¸“à¸°à¹€à¸à¹‡à¸šà¸ªà¸¡à¸šà¸±à¸•à¸´ (à¸ªà¸¹à¸‡à¸ªà¸¸à¸” 300)", VN1 = "Tá»‘c Ä‘á»™ bay", VN2 = "Tá»‘c Ä‘á»™ bay khi nháº·t kho bÃ¡u (tá»‘i Ä‘a 300).", Value = {Min = 50, Max = 300}, Path = "FlySpeed"};
                {type = "Toggle", EN = "Treasures ESP", EN2 = "Highlight active treasure chests.", TH1 = "ESP à¸ªà¸¡à¸šà¸±à¸•à¸´", TH2 = "à¹à¸ªà¸”à¸‡à¸•à¸³à¹à¸«à¸™à¹ˆà¸‡à¸«à¸µà¸šà¸ªà¸¡à¸šà¸±à¸•à¸´à¸—à¸µà¹ˆà¸¢à¸±à¸‡à¹„à¸¡à¹ˆà¸–à¸¹à¸à¹€à¸›à¸´à¸”", VN1 = "ESP Kho bÃ¡u", VN2 = "ÄÃ¡nh dáº¥u cÃ¡c rÆ°Æ¡ng kho bÃ¡u Ä‘ang hoáº¡t Ä‘á»™ng.", Path = "ESP", Indicator = "Treasures ESP", Callback = function(state)
                    if state then
                        CoruTask.Handle("Shared-ESP");
                    else
                        ESP.Visible("Treasure", false);
                    end;
                end};
            };
            Level = {
                {type = "Toggle", EN = "Auto Bond", EN2 = "Automatically bond with your current dragon for Bond EXP (no petting mode required).", TH1 = "à¹€à¸žà¸´à¹ˆà¸¡à¸„à¸§à¸²à¸¡à¸œà¸¹à¸à¸žà¸±à¸™à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", TH2 = "à¹€à¸žà¸´à¹ˆà¸¡à¸„à¹ˆà¸²à¸„à¸§à¸²à¸¡à¸œà¸¹à¸à¸žà¸±à¸™à¸à¸±à¸šà¸¡à¸±à¸‡à¸à¸£à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´ (à¹„à¸¡à¹ˆà¸•à¹‰à¸­à¸‡à¹€à¸‚à¹‰à¸²à¹‚à¸«à¸¡à¸”à¸¥à¸¹à¸šà¸«à¸±à¸§)", VN1 = "Tá»± Ä‘á»™ng gáº¯n káº¿t", VN2 = "Tá»± Ä‘á»™ng tÄƒng Ä‘iá»ƒm gáº¯n káº¿t vá»›i rá»“ng hiá»‡n táº¡i (khÃ´ng cáº§n vÃ o cháº¿ Ä‘á»™ vuá»‘t ve).", Path = "Bond", Indicator = "Auto Bond", Callback = function(state)
                    if state then
                        CoruTask.Handle("Unified-Leveling");
                    else
                        LevelLib:StopBond();
                    end;
                end};
                {type = "Dropdown", EN = "Riding Mode", EN2 = "Select ring type for Auto Riding.", TH1 = "à¹‚à¸«à¸¡à¸”à¸à¸²à¸£à¸‚à¸µà¹ˆ", TH2 = "à¹€à¸¥à¸·à¸­à¸à¸›à¸£à¸°à¹€à¸ à¸—à¸§à¸‡à¹à¸«à¸§à¸™à¸ªà¸³à¸«à¸£à¸±à¸šà¸‚à¸µà¹ˆà¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", VN1 = "Cháº¿ Ä‘á»™ cÆ°á»¡i", VN2 = "Chá»n loáº¡i vÃ²ng cho Tá»± Ä‘á»™ng cÆ°á»¡i.", Values = {"Flying", "Ground"}, Path = "RidingMode"};
                {type = "Toggle", EN = "Auto Riding", EN2 = "Instantly teleport through riding rings for Riding EXP.", TH1 = "à¹€à¸žà¸´à¹ˆà¸¡à¸£à¸°à¸”à¸±à¸šà¸à¸²à¸£à¸‚à¸µà¹ˆà¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", TH2 = "à¸§à¸²à¸›à¸œà¹ˆà¸²à¸™à¸§à¸‡à¹à¸«à¸§à¸™à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´à¹€à¸žà¸·à¹ˆà¸­à¹€à¸žà¸´à¹ˆà¸¡à¸„à¹ˆà¸² Riding", VN1 = "Tá»± Ä‘á»™ng cÆ°á»¡i", VN2 = "Tá»± Ä‘á»™ng dá»‹ch chuyá»ƒn qua vÃ²ng cÆ°á»¡i Ä‘á»ƒ nháº­n EXP Riding.", Path = "Riding", Indicator = "Auto Riding", Callback = function(state)
                    if state then CoruTask.Handle("Unified-Leveling"); end;
                end};
            };
            Core = {
                {Title = "General", EN = "General", TH1 = "à¸•à¸±à¹‰à¸‡à¸„à¹ˆà¸²à¸—à¸±à¹ˆà¸§à¹„à¸›", VN1 = "CÃ i Ä‘áº·t chung", Open = true, dat = {
                    {type = "Dropdown", EN = "Language", EN2 = "Switch UI display language", TH1 = "à¸ à¸²à¸©à¸²", TH2 = "à¹€à¸›à¸¥à¸µà¹ˆà¸¢à¸™à¸ à¸²à¸©à¸²à¸—à¸µà¹ˆà¹à¸ªà¸”à¸‡à¸šà¸™ UI", VN1 = "NgÃ´n ngá»¯", VN2 = "Chuyá»ƒn Ä‘á»•i ngÃ´n ngá»¯ hiá»ƒn thá»‹ giao diá»‡n", Values = {"English (US)", "Thai", "Vietnamese"}, Path = "Language", Callback = function(lang)
                        if Window and Window.SetLanguage then
                            Window:SetLanguage(lang);
                        elseif Windy and Windy.SetLanguage then
                            Windy:SetLanguage(lang);
                        end;
                    end};
                    {type = "Keybind", EN = "UI Toggle Key", EN2 = "Key to hide/show the menu.", TH1 = "à¸›à¸¸à¹ˆà¸¡à¹€à¸›à¸´à¸”/à¸›à¸´à¸”à¹€à¸¡à¸™à¸¹", TH2 = "à¸›à¸¸à¹ˆà¸¡à¸ªà¸³à¸«à¸£à¸±à¸šà¸‹à¹ˆà¸­à¸™à¸«à¸£à¸·à¸­à¹à¸ªà¸”à¸‡à¹€à¸¡à¸™à¸¹", VN1 = "PhÃ­m báº­t/táº¯t menu", VN2 = "PhÃ­m Ä‘á»ƒ áº©n hoáº·c hiá»‡n menu.", Path = "UIKeybind", Callback = function(key)
                        if Window and Window.SetToggleKey then
                            Window:SetToggleKey(Enum.KeyCode[key] or Enum.KeyCode.RightControl);
                        end;
                    end};
                    {type = "Toggle", EN = "Streamer Mode", EN2 = "Hiding your name from CoreGuis", TH1 = "à¸ªà¸•à¸£à¸µà¸¡à¹€à¸¡à¸­à¸£à¹Œà¹‚à¸«à¸¡à¸”", TH2 = "à¸‹à¹ˆà¸­à¸™à¸Šà¸·à¹ˆà¸­à¸ˆà¸²à¸ CoreGuis", VN1 = "Cháº¿ Ä‘á»™ Streamer", VN2 = "áº¨n tÃªn cá»§a báº¡n khá»i CoreGuis", Path = "StreamerMode", Indicator = "Streamer Mode", Callback = function(state)
                        if SetStreamerMode then SetStreamerMode(state); end;
                    end};
                    {type = "Toggle", EN = "Log Errors", EN2 = "Write script warnings and errors to error.log", TH1 = "à¸šà¸±à¸™à¸—à¸¶à¸à¸‚à¹‰à¸­à¸œà¸´à¸”à¸žà¸¥à¸²à¸”", TH2 = "à¸šà¸±à¸™à¸—à¸¶à¸à¸›à¸£à¸°à¸§à¸±à¸•à¸´à¸‚à¹‰à¸­à¸œà¸´à¸”à¸žà¸¥à¸²à¸”à¸¥à¸‡à¹„à¸Ÿà¸¥à¹Œ error.log", VN1 = "Ghi nháº­t kÃ½ lá»—i", VN2 = "Ghi cáº£nh bÃ¡o vÃ  lá»—i script vÃ o error.log", Path = "LogErrors"};
                    {type = "Toggle", EN = "Kick On Fatal Error", EN2 = "Kick player instead of warning when fatal loader errors occur", TH1 = "à¹€à¸•à¸°à¹€à¸¡à¸·à¹ˆà¸­à¹€à¸à¸´à¸”à¸‚à¹‰à¸­à¸œà¸´à¸”à¸žà¸¥à¸²à¸”à¸£à¹‰à¸²à¸¢à¹à¸£à¸‡", TH2 = "à¹€à¸•à¸°à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™à¹à¸—à¸™à¸à¸²à¸£à¹à¸ˆà¹‰à¸‡à¹€à¸•à¸·à¸­à¸™à¹€à¸¡à¸·à¹ˆà¸­à¸žà¸šà¸‚à¹‰à¸­à¸œà¸´à¸”à¸žà¸¥à¸²à¸”à¸£à¹‰à¸²à¸¢à¹à¸£à¸‡", VN1 = "Kick khi gáº·p lá»—i nghiÃªm trá»ng", VN2 = "Kick ngÆ°á»i chÆ¡i thay vÃ¬ cáº£nh bÃ¡o khi xáº£y ra lá»—i nghiÃªm trá»ng", Path = "KickOnError"};
                }};
                {Title = "Configs", EN = "Configs", TH1 = "à¸ˆà¸±à¸”à¸à¸²à¸£à¸„à¸­à¸™à¸Ÿà¸´à¸", VN1 = "Quáº£n lÃ½ cáº¥u hÃ¬nh", Open = true, dat = {
                    {type = "Dropdown", EN = "Saved Configs", EN2 = "Select a config from " .. FOLBASE .. "Configs", TH1 = "à¸„à¸­à¸™à¸Ÿà¸´à¸à¸—à¸µà¹ˆà¸šà¸±à¸™à¸—à¸¶à¸à¹„à¸§à¹‰", TH2 = "à¹€à¸¥à¸·à¸­à¸à¸„à¸­à¸™à¸Ÿà¸´à¸à¸ˆà¸²à¸ " .. FOLBASE .. "Configs", VN1 = "Cáº¥u hÃ¬nh Ä‘Ã£ lÆ°u", VN2 = "Chá»n cáº¥u hÃ¬nh tá»« " .. FOLBASE .. "Configs", Global = "ConfigList", SearchBarEnabled = true, AllowNone = true, Values = GetFiles("Configs"), Flag = nil, Callback = function(v)
                        if not v or v == "" then return; end;
                        SetTargetConfig(v);
                        if Windy.ScriptCache.ConfigNameInput then Windy.ScriptCache.ConfigNameInput:Set(CurrentConfig); end;
                    end, RECall = {EN = "Refresh Configs", TH1 = "à¸£à¸µà¹€à¸Ÿà¸£à¸Šà¸£à¸²à¸¢à¸à¸²à¸£à¸„à¸­à¸™à¸Ÿà¸´à¸", VN1 = "LÃ m má»›i cáº¥u hÃ¬nh", Icon = "refresh-cw", Flag = nil, RECall = function()
                        return RefreshConfigs(false);
                    end}};
                    {type = "Space"};
                    {type = "Input", EN = "Config Name", EN2 = "Config name under " .. FOLBASE .. "Configs", TH1 = "à¸Šà¸·à¹ˆà¸­à¹„à¸Ÿà¸¥à¹Œà¸„à¸­à¸™à¸Ÿà¸´à¸", TH2 = "à¸Šà¸·à¹ˆà¸­à¹„à¸Ÿà¸¥à¹Œà¸„à¸­à¸™à¸Ÿà¸´à¸à¸ à¸²à¸¢à¹ƒà¸•à¹‰ " .. FOLBASE .. "Configs", VN1 = "TÃªn cáº¥u hÃ¬nh", VN2 = "TÃªn tá»‡p cáº¥u hÃ¬nh trong " .. FOLBASE .. "Configs", Global = "ConfigNameInput", Placeholder = "DefaultUniversal", Value = "DefaultUniversal", Flag = nil, Callback = function(v)
                        SetTargetConfig(v);
                    end};
                    {type = "Toggle", EN = "Save & Load Bindable Keys", EN2 = "Include toggle keybinds when saving or loading config", TH1 = "à¸šà¸±à¸™à¸—à¸¶à¸à¹à¸¥à¸°à¹‚à¸«à¸¥à¸”à¸›à¸¸à¹ˆà¸¡à¸¥à¸±à¸”", TH2 = "à¸£à¸§à¸¡à¸›à¸¸à¹ˆà¸¡à¸¥à¸±à¸”à¹€à¸¡à¸·à¹ˆà¸­à¸šà¸±à¸™à¸—à¸¶à¸à¸«à¸£à¸·à¸­à¹‚à¸«à¸¥à¸”à¸„à¸­à¸™à¸Ÿà¸´à¸", VN1 = "LÆ°u & Táº£i phÃ­m táº¯t", VN2 = "Bao gá»“m phÃ­m táº¯t khi lÆ°u hoáº·c táº£i cáº¥u hÃ¬nh", Value = true, IsSaveBindableToggle = true, Flag = nil};
                    {type = "Button", EN = "Save Config", TH1 = "à¸šà¸±à¸™à¸—à¸¶à¸à¸„à¸­à¸™à¸Ÿà¸´à¸", VN1 = "LÆ°u cáº¥u hÃ¬nh", Icon = "save", Justify = "Center", Color = "Green", IsConfigSave = true, Flag = nil, Callback = function()
                        RefreshConfigs(false);
                    end};
                    {type = "Button", EN = "Load Config", TH1 = "à¹‚à¸«à¸¥à¸”à¸„à¸­à¸™à¸Ÿà¸´à¸", VN1 = "Táº£i cáº¥u hÃ¬nh", Icon = "upload", Justify = "Center", Color = "Blue", IsConfigLoad = true, Flag = nil};
                    {type = "Button", EN = "Delete Config", TH1 = "à¸¥à¸šà¸„à¸­à¸™à¸Ÿà¸´à¸", VN1 = "XÃ³a cáº¥u hÃ¬nh", Icon = "trash-2", Justify = "Center", Color = "Red", IsConfigDelete = true, Flag = nil, Callback = function()
                        RefreshConfigs(true);
                    end};
                }};
            };
            ESP = {
                {Title = "Global ESP", EN = "Global ESP", TH1 = "à¸•à¸±à¹‰à¸‡à¸„à¹ˆà¸² ESP à¸—à¸±à¹ˆà¸§à¹„à¸›", VN1 = "CÃ i Ä‘áº·t ESP chung", Open = true, dat = {
                    {type = "Dropdown", EN = "ESP Mode", EN2 = "Change global ESP rendering mode.", TH1 = "à¹‚à¸«à¸¡à¸” ESP", TH2 = "à¹€à¸›à¸¥à¸µà¹ˆà¸¢à¸™à¸£à¸¹à¸›à¹à¸šà¸šà¸à¸²à¸£à¹à¸ªà¸”à¸‡à¸œà¸¥ ESP", VN1 = "Cháº¿ Ä‘á»™ ESP", VN2 = "Thay Ä‘á»•i cháº¿ Ä‘á»™ hiá»ƒn thá»‹ ESP chung.", Values = {"Box", "Highlight", "2D"}, Path = "Mode", Callback = function(mode)
                        if Config.Loader then Config.Loader.ESPMode = mode; end;
                        ESP.Method(mode);
                    end};
                }};
            };
            ESPCustom = {
                {Title = "Mobs",      EN = "Mobs",      TH1 = "à¸¡à¸­à¸™à¸ªà¹€à¸•à¸­à¸£à¹Œ", VN1 = "QuÃ¡i",      Class = "Mobs",      Pointer = "ESP", TextPath = "Mobs/ShowText",      SizePath = "Mobs/TextSize",      ScalePath = "Mobs/TextScale",      ColorPath = "Mobs/TextColor",      DefaultColor = NodeColors.Mobs,      Open = true};
                {Title = "Food",      EN = "Food",      TH1 = "à¸­à¸²à¸«à¸²à¸£",     VN1 = "Thá»©c Äƒn",   Class = "Food",      Pointer = "ESP", TextPath = "Food/ShowText",      SizePath = "Food/TextSize",      ScalePath = "Food/TextScale",      ColorPath = "Food/TextColor",      DefaultColor = NodeColors.Food,      Open = false};
                {Title = "Resources", EN = "Resources", TH1 = "à¸—à¸£à¸±à¸žà¸¢à¸²à¸à¸£",  VN1 = "TÃ i nguyÃªn", Class = "Resources", Pointer = "ESP", TextPath = "Resources/ShowText", SizePath = "Resources/TextSize", ScalePath = "Resources/TextScale", ColorPath = "Resources/TextColor", DefaultColor = NodeColors.Resources, Open = false};
                {Title = "Bone Meal", EN = "Bone Meal", TH1 = "à¸à¸£à¸°à¸”à¸¹à¸",    VN1 = "Bá»™t xÆ°Æ¡ng", Class = "BoneMeal",  Pointer = "ESP", TextPath = "BoneMeal/ShowText",  SizePath = "BoneMeal/TextSize",  ScalePath = "BoneMeal/TextScale",  ColorPath = "BoneMeal/TextColor",  DefaultColor = NodeColors.BoneMeal,  Open = false};
            };
            UI = {
                {Title = "Appearance", EN = "Appearance", TH1 = "à¸£à¸¹à¸›à¸¥à¸±à¸à¸©à¸“à¹Œ UI", VN1 = "Giao diá»‡n UI", Open = true, dat = {
                    {type = "Dropdown", EN = "Theme", EN2 = "Switch UI color theme", TH1 = "à¸˜à¸µà¸¡", TH2 = "à¹€à¸›à¸¥à¸µà¹ˆà¸¢à¸™à¸˜à¸µà¸¡à¸ªà¸µà¸‚à¸­à¸‡ UI", VN1 = "Chá»§ Ä‘á»", VN2 = "Äá»•i báº£ng mÃ u giao diá»‡n UI", SearchBarEnabled = true, Values = {"Dark", "Light", "Rose", "Plant", "Red", "Indigo", "Sky", "Violet", "Amber", "Emerald", "Midnight", "Crimson", "Monokai Pro", "Cotton Candy", "Rainbow"}, Path = "Theme", Callback = function(themeName)
                        Windy:SetTheme(themeName);
                    end};
                    {type = "Toggle", EN = "Window Transparency", EN2 = "Toggle frosted background transparency", TH1 = "à¸„à¸§à¸²à¸¡à¹‚à¸›à¸£à¹ˆà¸‡à¹ƒà¸ªà¸‚à¸­à¸‡à¸«à¸™à¹‰à¸²à¸•à¹ˆà¸²à¸‡", TH2 = "à¹€à¸›à¸´à¸”/à¸›à¸´à¸”à¸žà¸·à¹‰à¸™à¸«à¸¥à¸±à¸‡à¸«à¸™à¹‰à¸²à¸•à¹ˆà¸²à¸‡à¹à¸šà¸šà¹‚à¸›à¸£à¹ˆà¸‡à¹à¸ªà¸‡", VN1 = "Äá»™ trong suá»‘t cá»­a sá»•", VN2 = "Báº­t/táº¯t ná»n cá»­a sá»• trong suá»‘t", Global = "UITransparency", Path = "Transparent", Callback = function(state)
                        Window:ToggleTransparency(state);
                    end};
                    {type = "Toggle", EN = "Acrylic Blur", EN2 = "Toggle glass DepthOfField blur behind window", TH1 = "à¹€à¸šà¸¥à¸­à¸žà¸·à¹‰à¸™à¸«à¸¥à¸±à¸‡à¹à¸šà¸š Acrylic", TH2 = "à¹€à¸›à¸´à¸”/à¸›à¸´à¸”à¹€à¸­à¸Ÿà¹€à¸Ÿà¸à¸•à¹Œà¹€à¸šà¸¥à¸­à¸”à¹‰à¸²à¸™à¸«à¸¥à¸±à¸‡à¸«à¸™à¹‰à¸²à¸•à¹ˆà¸²à¸‡", VN1 = "LÃ m má» Acrylic", VN2 = "Báº­t/táº¯t hiá»‡u á»©ng lÃ m má» kÃ­nh phÃ­a sau cá»­a sá»•", Path = "Acrylic", Callback = function(state)
                        Windy:ToggleAcrylic(state);
                        if state and not Window.Transparent and Windy.ScriptCache.UITransparency then Windy.ScriptCache.UITransparency:Set(true); end;
                    end};
                }};
                {Title = "Indicator HUD", EN = "Indicator HUD", TH1 = "à¹à¸œà¸‡à¸ªà¸–à¸²à¸™à¸° Indicator", VN1 = "Báº£ng tráº¡ng thÃ¡i Indicator", Open = true, dat = {
                    {type = "Toggle", EN = "Show Indicator", EN2 = "Display active toggles & keybind pills on screen", TH1 = "à¹à¸ªà¸”à¸‡à¹à¸œà¸‡ Indicator", TH2 = "à¹à¸ªà¸”à¸‡à¸£à¸²à¸¢à¸à¸²à¸£à¸Ÿà¸±à¸‡à¸à¹Œà¸Šà¸±à¸™à¸—à¸µà¹ˆà¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™à¹à¸¥à¸°à¸›à¸¸à¹ˆà¸¡à¸¥à¸±à¸”à¸šà¸™à¸«à¸™à¹‰à¸²à¸ˆà¸­", VN1 = "Hiá»‡n Indicator", VN2 = "Hiá»ƒn thá»‹ cÃ¡c tÃ­nh nÄƒng Ä‘ang báº­t vÃ  phÃ­m táº¯t trÃªn mÃ n hÃ¬nh", Path = "IndicatorEnabled", Callback = function(state)
                        Windy:SetIndicatorEnabled(state);
                    end};
                    {type = "Dropdown", EN = "Indicator Position", EN2 = "Corner alignment for the active module list", TH1 = "à¸•à¸³à¹à¸«à¸™à¹ˆà¸‡ Indicator", TH2 = "à¹€à¸¥à¸·à¸­à¸à¸¡à¸¸à¸¡à¸«à¸™à¹‰à¸²à¸ˆà¸­à¸ªà¸³à¸«à¸£à¸±à¸šà¹à¸ªà¸”à¸‡à¸£à¸²à¸¢à¸à¸²à¸£à¸Ÿà¸±à¸‡à¸à¹Œà¸Šà¸±à¸™", VN1 = "Vá»‹ trÃ­ Indicator", VN2 = "Chá»n gÃ³c mÃ n hÃ¬nh hiá»ƒn thá»‹ danh sÃ¡ch tÃ­nh nÄƒng", Values = {"TopRight", "TopLeft", "BottomRight", "BottomLeft"}, Path = "IndicatorPosition", Callback = function(pos)
                        Windy:SetIndicatorPosition(pos);
                    end};
                }};
                {Title = "Watermark HUD", EN = "Watermark HUD", TH1 = "à¸¥à¸²à¸¢à¸™à¹‰à¸³ (Watermark)", VN1 = "HÃ¬nh má» (Watermark)", Open = true, dat = {
                    {type = "Toggle", EN = "Show Watermark", EN2 = "Show draggable developer HUD (FPS, Ping, User, Time)", TH1 = "à¹à¸ªà¸”à¸‡à¸¥à¸²à¸¢à¸™à¹‰à¸³", TH2 = "à¹à¸ªà¸”à¸‡à¹à¸–à¸šà¸‚à¹‰à¸­à¸¡à¸¹à¸¥à¸œà¸¹à¹‰à¸žà¸±à¸’à¸™à¸²à¹à¸šà¸šà¸¥à¸²à¸à¹„à¸”à¹‰ (FPS, Ping, à¸Šà¸·à¹ˆà¸­, à¹€à¸§à¸¥à¸²)", VN1 = "Hiá»‡n Watermark", VN2 = "Hiá»ƒn thá»‹ thanh thÃ´ng tin cÃ³ thá»ƒ kÃ©o (FPS, Ping, TÃªn, Thá»i gian)", Path = "WatermarkEnabled", Callback = function(state)
                        Windy:SetWatermarkEnabled(state);
                    end};
                    {type = "Dropdown", EN = "Watermark Position", EN2 = "Corner alignment for the watermark bar", TH1 = "à¸•à¸³à¹à¸«à¸™à¹ˆà¸‡à¸¥à¸²à¸¢à¸™à¹‰à¸³", TH2 = "à¹€à¸¥à¸·à¸­à¸à¸¡à¸¸à¸¡à¸ªà¸³à¸«à¸£à¸±à¸šà¹à¸ªà¸”à¸‡à¹à¸–à¸šà¸¥à¸²à¸¢à¸™à¹‰à¸³", VN1 = "Vá»‹ trÃ­ Watermark", VN2 = "Chá»n gÃ³c hiá»ƒn thá»‹ thanh Watermark", Values = {"TopLeft", "TopRight", "BottomLeft", "BottomRight"}, Path = "WatermarkPosition", Callback = function(pos)
                        Windy:SetWatermarkPosition(pos);
                    end};
                    {type = "Input", EN = "Watermark Title", EN2 = "Custom label displayed on the watermark HUD", TH1 = "à¸Šà¸·à¹ˆà¸­à¸šà¸™à¸¥à¸²à¸¢à¸™à¹‰à¸³", TH2 = "à¸‚à¹‰à¸­à¸„à¸§à¸²à¸¡à¸«à¸¥à¸±à¸à¸—à¸µà¹ˆà¹à¸ªà¸”à¸‡à¸šà¸™à¹à¸–à¸šà¸¥à¸²à¸¢à¸™à¹‰à¸³", VN1 = "TiÃªu Ä‘á» Watermark", VN2 = "NhÃ£n tÃ¹y chá»‰nh hiá»ƒn thá»‹ trÃªn thanh Watermark", Placeholder = "TTJY Studio", Path = "WatermarkTitle", Callback = function(text)
                        Windy:SetWatermarkTitle(text);
                    end};
                    {type = "Toggle", EN = "Record Mode (Hide Name)", EN2 = "Mask Roblox username on watermark and profile card", TH1 = "à¹‚à¸«à¸¡à¸”à¸­à¸±à¸”à¸§à¸´à¸”à¸µà¹‚à¸­ (à¸‹à¹ˆà¸­à¸™à¸Šà¸·à¹ˆà¸­)", TH2 = "à¸‹à¹ˆà¸­à¸™à¸Šà¸·à¹ˆà¸­à¸œà¸¹à¹‰à¹ƒà¸Šà¹‰ Roblox à¸šà¸™à¸¥à¸²à¸¢à¸™à¹‰à¸³à¹à¸¥à¸°à¸à¸²à¸£à¹Œà¸”à¹‚à¸›à¸£à¹„à¸Ÿà¸¥à¹Œ", VN1 = "Cháº¿ Ä‘á»™ quay video (áº¨n tÃªn)", VN2 = "áº¨n tÃªn ngÆ°á»i dÃ¹ng Roblox trÃªn Watermark vÃ  tháº» há»“ sÆ¡", Path = "WatermarkRecordMode", Callback = function(state)
                        Windy:SetWatermarkRecordMode(state);
                        if Window.User and Window.User.SetAnonymous then Window.User:SetAnonymous(state); end;
                    end};
                }};
            };
        };

        local LSecureConfig = function()
            Config.Core = Config.Core or {};
            if Config.Core.Language == nil then Config.Core.Language = (Config.Loader and Config.Loader.ThaiLanguage and "Thai") or "English (US)"; end;
            if Config.Core.UIKeybind == nil then Config.Core.UIKeybind = (Config.Loader and Config.Loader.UIKeybind) or "RightControl"; end;
            if Config.Core.StreamerMode == nil then Config.Core.StreamerMode = (Config.Loader and Config.Loader.StreamerMode == true) or false; end;
            if Config.Core.LogErrors == nil then Config.Core.LogErrors = not (Config.Loader and Config.Loader.LogErrors == false); end;
            if Config.Core.KickOnError == nil then Config.Core.KickOnError = not (Config.Loader and Config.Loader.KickOnError == false); end;

            Config.UI = Config.UI or {};
            if Config.UI.Theme == nil then Config.UI.Theme = "Dark"; end;
            if Config.UI.Transparent == nil then Config.UI.Transparent = false; end;
            if Config.UI.Acrylic == nil then Config.UI.Acrylic = false; end;
            if Config.UI.IndicatorEnabled == nil then Config.UI.IndicatorEnabled = true; end;
            if Config.UI.IndicatorPosition == nil then Config.UI.IndicatorPosition = "TopRight"; end;
            if Config.UI.WatermarkEnabled == nil then Config.UI.WatermarkEnabled = false; end;
            if Config.UI.WatermarkPosition == nil then Config.UI.WatermarkPosition = "TopLeft"; end;
            if Config.UI.WatermarkTitle == nil then Config.UI.WatermarkTitle = "TTJY Studio"; end;
            if Config.UI.WatermarkRecordMode == nil then Config.UI.WatermarkRecordMode = false; end;

            Config.Automations = Config.Automations or {};
            Config.Automations.Fish = Config.Automations.Fish or {};
            if Config.Automations.Fish.AutoFish == nil then Config.Automations.Fish.AutoFish = false; end;
            if Config.Automations.Fish.LegendPotionOnly == nil then Config.Automations.Fish.LegendPotionOnly = false; end;
            if Config.Automations.Fish.FlySpeed == nil then Config.Automations.Fish.FlySpeed = 300; end;
            Config.Automations.Fish.FlySpeed = mclamp(Config.Automations.Fish.FlySpeed, 50, 300);

            Config.Automations.Level = Config.Automations.Level or {};
            if Config.Automations.Level.Bond == nil then Config.Automations.Level.Bond = false; end;
            if Config.Automations.Level.Riding == nil then Config.Automations.Level.Riding = false; end;
            if Config.Automations.Level.RidingMode == nil then Config.Automations.Level.RidingMode = "Flying"; end;

            for i = 1, #AutoKeys do
                local key = AutoKeys[i];
                local tbl = Config.Automations[key];
                if type(tbl) ~= "table" then tbl = {}; Config.Automations[key] = tbl; end;
                if tbl.AutoCollect == nil then tbl.AutoCollect = false; end;
                if tbl.ESP == nil then tbl.ESP = false; end;
                if tbl.FlySpeed == nil then tbl.FlySpeed = 300; end;
                tbl.FlySpeed = mclamp(tbl.FlySpeed, 50, 300);
            end;

            Config.ESP = Config.ESP or {};
            if Config.ESP.Mode == nil then Config.ESP.Mode = (Config.Loader and Config.Loader.ESPMode) or "Box"; end;
            ESP:InitConfig(AutoData.ESPCustom);
            ESP.Method(Config.ESP.Mode);

            DragonStats:InitConfig();
            Config.Dragon = Config.Dragon or {};
            if Config.Dragon.Godmode == nil then Config.Dragon.Godmode = false; end;
            Client:InitConfig();
        end;

        local LSecureUI = function()
            Windy = WindyLib(); GG.Windy = Windy;
            Windy:SetAttachRoot(Config);

            Window = Windy:CreateWindow({
                Title = "Dragon Adventure";
                Author = "-# TTJYStudioERA@1235188606#1.6 #-";
                Folder = "TTJYStudio";
                Size = UDim2.new(0, 620, 0, 480);
                MinSize = Vector2.new(560, 350);
                MaxSize = Vector2.new(880, 620);
                SideBarWidth = 200;
                Topbar = {Height = 52, ButtonsType = "Mac"};
                User = {Enabled = false, Anonymous = false, Callback = emptyfunction};
                Theme = Config.UI.Theme;
                Transparent = Config.UI.Transparent;
                NewElements = true;
                HideSearchBar = false;
                ScrollBarEnabled = true;
                HidePanelBackground = false;
                AutoScale = true;
                Resizable = true;
                ToggleKey = Enum.KeyCode[Config.Core.UIKeybind] or Enum.KeyCode.RightControl;
                OpenButton = {
                    Title = "TTJY Studio";
                    Icon = "sparkles";
                    Enabled = true;
                    Draggable = true;
                    OnlyMobile = false;
                    CornerRadius = UDim.new(1, 0);
                    StrokeThickness = 2;
                    Color = ColorSequence.new(Color3.fromHex("#ff003c"), Color3.fromHex("#800000"));
                };
            }); if not Window then return; end;

            SetTargetConfig(CurrentConfig);

            local Tabs = {
                Welcome = Window:Tab({Title="Welcome", Icon="smile"});
                VClients = Window:Section({Title="Players", Icon="layers", Opened = false});
                VAutomation = Window:Section({Title="Automations", Icon="layers", Opened = false});
                VEvents = Window:Section({Title="Events", Icon="sparkles"});
                LastDiv = Window:Divider();
                VSettings = Window:Section({Title="Settings", Icon="layers", Opened = false});
            };

            local VClients = {
                Client = Tabs.VClients:Tab({Title="Client", Icon="user"});
                Dragon = Tabs.VClients:Tab({Title="Dragon", Icon="flame"});
            };
            
            local VAutomations = {
                Level = Tabs.VAutomation:Tab({Title = "Leveling", Icon = "star"});
                Fish = Tabs.VAutomation:Tab({Title = "Fishing", Icon = "fish"});
                Mobs = Tabs.VAutomation:Tab({Title = "Mobs", Icon = "swords"});
                Food = Tabs.VAutomation:Tab({Title = "Food", Icon = "apple"});
                Resources = Tabs.VAutomation:Tab({Title = "Resources", Icon = "pickaxe"});
                BoneMeal = Tabs.VAutomation:Tab({Title = "Bone Meal", Icon = "bone"});
                Eggs = Tabs.VAutomation:Tab({Title = "Eggs", Icon = "egg"});
                Treasure = Tabs.VAutomation:Tab({Title = "Treasures", Icon = "gem"});
            };

            local VEvents = {
                Christmas = Tabs.VEvents:Tab({Title = "Christmas", Icon = "gift"});
            };

            local VSettings = {
                CoreBHVR = Tabs.VSettings:Tab({Title = "Core Settings", Icon = "settings", IconColor = Color3.fromHex("#ff003c")});
                ESPBHVR = Tabs.VSettings:Tab({Title = "ESP Settings", Icon = "settings", IconColor = Color3.fromHex("#001aff")});
                UIBHVR = Tabs.VSettings:Tab({Title = "UI Settings", Icon = "settings", IconColor = Color3.fromHex("#00ff00")});
                WebhookBHVR = Tabs.VSettings:Tab({Title = "Webhook Settings", Icon = "settings", IconColor = Color3.fromHex("#8400ff")});
            };

            Windy:CreateComponent(Tabs.Welcome, AutoData.Welcome);
            Windy:CreateComponent(VClients.Client, AutoData.Clients, "Client");
            Windy:CreateComponent(VClients.Dragon, AutoData.Dragon, "Dragon");
            Windy:CreateComponent(VAutomations.Level, AutoData.Level, "Automations/Level");
            Windy:CreateComponent(VAutomations.Fish, AutoData.Fish, "Automations/Fish");
            Windy:CreateComponent(VAutomations.Mobs, AutoData.Mobs, "Automations/Mobs");
            Windy:CreateComponent(VAutomations.Food, AutoData.Food, "Automations/Food");
            Windy:CreateComponent(VAutomations.Resources, AutoData.Resources, "Automations/Resources");
            Windy:CreateComponent(VAutomations.BoneMeal, AutoData.BoneMeal, "Automations/BoneMeal");
            Windy:CreateComponent(VAutomations.Eggs, AutoData.Eggs, "Automations/Eggs");
            Windy:CreateComponent(VAutomations.Treasure, AutoData.Treasure, "Automations/Treasure");
            Windy:CreateGroupComponent(VSettings.CoreBHVR, {AutoData.Core[1]}, "Core");
            Windy:CreateGroupComponent(VSettings.CoreBHVR, {AutoData.Core[2]});
            Windy:CreateGroupComponent(VSettings.ESPBHVR, AutoData.ESP, "ESP");
            ESP:DynamicU(Windy, VSettings.ESPBHVR, AutoData.ESPCustom);
            Windy:CreateGroupComponent(VSettings.UIBHVR, {AutoData.UI[1]}, "UI");
            Windy:CreateGroupComponent(VSettings.UIBHVR, {AutoData.UI[2]}, "UI");
            Windy:CreateGroupComponent(VSettings.UIBHVR, {AutoData.UI[3]}, "UI");

            DAMas.BuildUI(VEvents.Christmas);

            Windy:SetTheme(Config.UI.Theme);
            Window:SetLanguage(Config.Core.Language);
            Window:ToggleTransparency(Config.UI.Transparent);
            Windy:ToggleAcrylic(Config.UI.Acrylic);
            Windy:SetIndicatorEnabled(Config.UI.IndicatorEnabled);
            Windy:SetIndicatorPosition(Config.UI.IndicatorPosition);
            Windy:SetWatermarkEnabled(Config.UI.WatermarkEnabled);
            Windy:SetWatermarkPosition(Config.UI.WatermarkPosition);
            Windy:SetWatermarkTitle(Config.UI.WatermarkTitle);
            Windy:SetWatermarkRecordMode(Config.UI.WatermarkRecordMode);

            Window:SelectTab(1);
            if Window.OnDestroy then
                Window:OnDestroy(Client.Actions.Cleanup);
            end;
            if Windy.FinishLoad then
                Windy.FinishLoad();
            end;
        end;

        local LSecureLoad = function()
            if Window then
                local oldWin = Window;
                Window = nil; Windy = nil;
                Client:Cleanup();
                if not oldWin.Destroyed and oldWin.Destroy then
                    oldWin:Destroy();
                end;
            end;
            LSecureConfig(); LSecureUI();
            SetStreamerMode(Config.Core.StreamerMode);
            Util.WaitForSync();
            Client:Start(Windy);
            RenderLib:Init();
            FarmLib:Init();
            MobLib:Init();
            FishLib:Init();
            CombatLib:Init();
            LevelLib:Init();
            EggLib:Init();
            TreasureLib:Init();
            if Config.Automations.Level and (Config.Automations.Level.Bond or Config.Automations.Level.Riding) then
                CoruTask.Handle("Unified-Leveling");
            end;
            if Config.Automations.Fish and Config.Automations.Fish.AutoFish then
                CoruTask.Handle("Unified-Fishing");
            end;
            if isAnyAutomation() then
                CoruTask.Handle("Shared-Automation");
            end;
            if isAnyESP() then
                CoruTask.Handle("Shared-ESP");
            end;

            GG.LoadingSignal:Fire(100);
        end;

        GG.LSecureLoad = LSecureLoad;
        return LSecureLoad;
    end;
};