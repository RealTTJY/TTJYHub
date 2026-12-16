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
local tspawn = task.spawn;
local tdefer = task.defer;
local tsort = table.sort;
local tinsert = table.insert;
local tfind = table.find;
local mclamp = math.clamp;
local osclock = os.clock;
local V3 = Vector3.new;
local CF = CFrame.new;
local fromRGB = Color3.fromRGB;

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Lighting = game:GetService("Lighting");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Stats = game:GetService("Stats");
local Workspace = game:GetService("Workspace");

local GetPivot = Workspace.GetPivot;
local PivotTo = Workspace.PivotTo;
local GetAttribute = game.GetAttribute;
local SetAttribute = game.SetAttribute;
local FindFirstChild = game.FindFirstChild;
local FindFirstChildOfClass = game.FindFirstChildOfClass;
local WaitForChild = game.WaitForChild;
local DesQueue = game.QueryDescendants;
local GetServerTimeNow = Workspace.GetServerTimeNow;

local CF030 = CF(0, 3, 0);
local CFRHY = CF(0, 100, 0);
local PERSISTENT = Enum.ModelStreamingMode.Persistent;

local SHRINES = {
    Garra = CF(3277, 381, 1520);
    Ardor = CF(779, 203, -3425);
    Angelic = CF(2143, 185, -1522);
    Verdant = CF(309, 332, 2240);
    Hellion = CF(-1286, 233, 380);
    Novus = CF(1133, 859, 818);
    Boreal = CF(-2259, 381, -1060);
    Eigion = CF(1012, -509, 514);
    Shadow = CF(237, 384, -135);
};

local NodeColors = {
    Players = fromRGB(255, 60, 60);
    Foods = fromRGB(60, 255, 100);
    Lakes = fromRGB(60, 170, 255);
    NPCs = fromRGB(255, 220, 60);
    GachaTokens = fromRGB(200, 80, 255);
};

local FoodList = {"Grass", "Carcass", "Ribs", "Algae", "Grapes", "Seaweed", "Fruit"};
local FarmFoodList = {"Grass", "Carcass", "Algae", "Grapes", "Seaweed", "Fruit"};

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
    Version = "TTJYStudioERA@1831550657#1.5";
    Function = function(rxsa,...)
        local CoruLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Coru.lua", "Coru.lua", "TTJYStudioERA@Coru#1.1");
        local ClientLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Client.lua", "Client.lua", "TTJYStudioERA@Client#1.1");
        local ESPLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/ESP.lua", "ESP.lua", "TTJYStudioERA@ESP#1.0");
        local QuestLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/CoSQuest.lua", "CoSQuest.lua", "TTJYStudioERA@CoSQuest#1.1");
        local CoSMasLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "Assets/CoSMas.lua", "CoSMas.lua", "TTJYStudioERA@CoSMas#1.0");
        local WindyLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "UILibrary/Windy.lua", "Windy.lua", "Windy1.7.0");

        local CoruTask = CoruLib();
        local Client = ClientLib({Config = Config, CoruTask = CoruTask, AllowNoHumanoid = true});
        local ESP = ESPLib({Config = Config, Method = Config.Loader and Config.Loader.ESPMode});
        local Quest = QuestLib({Config = Config, CoruTask = CoruTask, Client = Client});
        local CoSMas = CoSMasLib({Config = Config, CoruTask = CoruTask, Client = Client});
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
        local PSG = WaitForChild(selff, "PlayerGui", 9e9);
        local PSS = WaitForChild(selff, "PlayerScripts", 9e9);
        local ControlModule = require(WaitForChild(WaitForChild(PSS, "PlayerModule", 9e9), "ControlModule", 9e9));
        local VoidPart = Instance.new("Part");
        VoidPart.Anchored = true;
        VoidPart.Transparency = 1;
        VoidPart.CanCollide = false;
        local origGravity = Workspace.Gravity;
        local DataPing = Stats.Network.ServerStatsItem["Data Ping"];
        local Ping = 0.1;
        local hookfn = hookfunction or replaceclosure or hookfunc;
        local getupvs = getupvalues or debug.getupvalues;
        local getupv = getupvalue or debug.getupvalue;

        local Sonar, RE, Mods = nil, nil, nil;

        local Nodes = {
            Foods = nil;
            Resources = nil;
            WaterOctree = nil;
            NPCs = nil;
            ProxActions = nil;
            Shooms = nil;
            Shrines = {};
            ActiveShrines = {};
        };

        local State = {
            WayPos = nil;
            CharacterData = nil;
            PlayerWrapper = nil;
            CurrentSlot = nil;
            Ailment = nil;
            DataFt = nil;
            IsEating = false;
            ShrinePersistent = false;
            HealthSavedPosition = nil;
            HealthTargetPosition = nil;
            DAC = 0;
            DAR = 0;
            SkyPart = nil;
            AntiAFKDone = false;
        };

        local Util = {};
        Util.GetPing = function()
            return Ping;
        end;
        Util.WaitPing = function(t)
            return t + mclamp(Util.GetPing(), 0, 1.5);
        end;
        Util.Dist = function(pos)
            local root = (Client.Root and Client.Root.Parent and Client.Root) or (Client.Char and Client.Char.Parent and FindFirstChild(Client.Char, "HumanoidRootPart"));
            if not root then return math.huge; end;
            return (root.Position - pos).Magnitude;
        end;
        Util.Tp = function(cf, cd)
            local char = Client.Char;
            if char and char.Parent and cf then
                PivotTo(char, cf);
            end;
            if cd then twait(cd); end;
        end;
        Util.EnsureSkyPart = function()
            if State.SkyPart and State.SkyPart.Parent then return State.SkyPart; end;
            local p = Instance.new("Part");
            p.Name = "TTJY_SkyPlatform";
            p.Anchored = true;
            p.Size = V3(100, 10, 100);
            p.CFrame = CF(-3877, 3980, 3459);
            p.Parent = Workspace;
            State.SkyPart = p;
            return p;
        end;
        Util.WaitForSync = function()
            local fadeGui = FindFirstChild(PSG, "FadeGui");
            local fadeFrame = fadeGui and FindFirstChild(fadeGui, "FadeFrame");
            if fadeFrame and fadeFrame.Visible then
                fadeFrame:GetPropertyChangedSignal("Visible"):Wait();
            end;
        end;
        Util.InitSonar = function()
            if Mods then return; end;
            Sonar = require(WaitForChild(ReplicatedStorage, "Sonar", 9e9));
            local Remotes = WaitForChild(ReplicatedStorage, "Remotes", 9e9);

            RE = {
                Food = WaitForChild(Remotes, "Food", 9e9);
                Drink = WaitForChild(Remotes, "DrinkRemote", 9e9);
                HideScent = WaitForChild(Remotes, "HideScent", 9e9);
                Drop = WaitForChild(Remotes, "Drop", 9e9);
                FoodPickup = WaitForChild(Remotes, "FoodPickup", 9e9);
                FoodChunk = WaitForChild(Remotes, "FoodChunk", 9e9);
                StateAilment = WaitForChild(Remotes, "StateAilment", 9e9);
                WardenOffering = WaitForChild(Remotes, "WardenOffering", 9e9);
                ResourceDamage = WaitForChild(Remotes, "ResourceDamageRemote", 9e9);
                CharactersDamage = WaitForChild(Remotes, "CharactersDamageRemote", 9e9);
            };

            Mods = {
                StaminaPool = Sonar("StaminaPool");
                OxygenPool = Sonar("OxygenPool");
                ChargePool = Sonar("ChargePool");
                MoisturePool = Sonar("MoisturePool");
                StaminaTracker = Sonar("StaminaTracker");
                ShoomPile = Sonar("ShoomPile");
                Food = Sonar("Food");
                DrinkableWater = Sonar("DrinkableWater");
                WaypointClient = Sonar("WaypointClient");
                ClientNPC = Sonar("ClientNPC");
                ResourceDestructible = Sonar("ResourceDestructible");
                ProximityMenu = Sonar("ProximityMenu");
                Constants = Sonar("Constants");
            };
        end;
        Util.InitNodes = function()
            if Mods.Food and Mods.Food.GetFoodFromModel and getupv then
                Nodes.Foods = getupv(Mods.Food.GetFoodFromModel, 1);
            end;
            if Mods.DrinkableWater and Mods.DrinkableWater.getWaterNearby and getupv then
                Nodes.WaterOctree = getupv(Mods.DrinkableWater.getWaterNearby, 1);
            end;
            if Mods.ResourceDestructible and Mods.ResourceDestructible.Destroy and getupv then
                Nodes.Resources = getupv(Mods.ResourceDestructible.Destroy, 1);
            end;
            if Mods.ClientNPC and Mods.ClientNPC.GetFromModel and getupv then
                Nodes.NPCs = getupv(Mods.ClientNPC.GetFromModel, 1);
            end;
            if Mods.ProximityMenu and Mods.ProximityMenu.Destroy and getupv then
                Nodes.ProxActions = getupv(Mods.ProximityMenu.Destroy, 1);
            end;
            if Mods.ShoomPile then
                Nodes.Shooms = Mods.ShoomPile.ALL_SHOOM_PILES;
            end;
        end;
        Util.ShrineValidate = function()
            if State.ShrineValidated then return; end;
            State.ShrineValidated = true;
            local interactions = FindFirstChild(Workspace, "Interactions");
            local shrineFolder = interactions and FindFirstChild(interactions, "Warden Shrines");
            if not shrineFolder then return; end;

            local makePersistent = function(v, retry)
                if not v or v.ClassName ~= "MeshPart" or Nodes.Shrines[v] then return; end;
                Nodes.Shrines[v] = true;

                local folder = v.Parent;
                if not folder then return; end;
                local model = FindFirstChild(folder, folder.Name);
                if not (model and model:IsA("Model")) then
                    model = Instance.new("Model");
                    model.Name = folder.Name;
                    model.ModelStreamingMode = PERSISTENT;
                    model.Parent = folder;
                elseif model.ModelStreamingMode ~= PERSISTENT then
                    model.ModelStreamingMode = PERSISTENT;
                end;

                if not retry then
                    v.Parent = model;
                else
                    tspawn(function()
                        for _ = 1, 20 do
                            twait();
                            if not v.Parent then break; end;
                            pcall(function() v.Parent = model; end);
                            if v.Parent == model then break; end;
                        end;
                    end);
                end;
            end;

            for _, folder in ipairs(DesQueue(shrineFolder, ">Folder")) do
                local part = FindFirstChildOfClass(folder, "MeshPart");
                if part then makePersistent(part, false); end;
                folder.ChildAdded:Connect(function(child)
                    makePersistent(child, true);
                end);
            end;
        end;
        Util.InitHooks = function()
            if GG._COS_Hooked or not hookfn then return; end;
            GG._COS_Hooked = true;

            if Mods.StaminaPool and Mods.StaminaPool.Increment then
                local oStam; oStam = hookfn(Mods.StaminaPool.Increment, function(self, amount)
                    local stats = Config.Creature and Config.Creature.Stats;
                    if stats and stats.InfStamina and amount < 0 then
                        return oStam(self, 100);
                    end;
                    return oStam(self, amount);
                end);
            end;
            if Mods.OxygenPool and Mods.OxygenPool.TryDecrement then
                local oOxy; oOxy = hookfn(Mods.OxygenPool.TryDecrement, function(self)
                    local stats = Config.Creature and Config.Creature.Stats;
                    if stats and stats.InfOxygen then
                        if self.Reset then self:Reset(); end;
                        return;
                    end;
                    return oOxy(self);
                end);
            end;
            if Mods.ChargePool and Mods.ChargePool.TryDecrement then
                local oCharge; oCharge = hookfn(Mods.ChargePool.TryDecrement, function(self, ...)
                    local stats = Config.Creature and Config.Creature.Stats;
                    if stats and stats.InfCharge then
                        return;
                    end;
                    return oCharge(self, ...);
                end);
            end;
            if Mods.MoisturePool and Mods.MoisturePool.TryDecrement then
                local oMoist; oMoist = hookfn(Mods.MoisturePool.TryDecrement, function(self, ...)
                    local stats = Config.Creature and Config.Creature.Stats;
                    if stats and stats.InfMoisture then
                        return;
                    end;
                    return oMoist(self, ...);
                end);
            end;
            if Mods.WaypointClient and Mods.WaypointClient.GetGroundPosition then
                local oWay; oWay = hookfn(Mods.WaypointClient.GetGroundPosition, function(pos)
                    State.WayPos = CF(pos);
                    if Config.Teleport and Config.Teleport.AutoTeleportMap then
                        tdefer(function()
                            Util.Tp(State.WayPos);
                        end);
                    end;
                    return oWay(pos);
                end);
            end;
        end;
        Util.TryBindCharacter = function(char)
            if not (char and char.Parent) then return false; end;
            local gData = FindFirstChild(char, "Data");
            local ailment = FindFirstChild(char, "Ailments");
            if gData then
                State.DataFt = GetAttribute(gData, "ft");
            end;
            if ailment then State.Ailment = ailment; end;

            local tracker = Mods and Mods.StaminaTracker and Mods.StaminaTracker.GetTracker and Mods.StaminaTracker.GetTracker(char);
            if tracker and not tracker.Destroyed and tracker.Data and tracker.Data.Model == char then
                local cd = tracker.Data;
                local pw = cd.PlayerWrapper;
                State.CharacterData = cd;
                State.PlayerWrapper = pw;
                State.CurrentSlot = pw and pw.GetCurrentSlot and pw:GetCurrentSlot() or nil;
                return State.CharacterData ~= nil and State.CurrentSlot ~= nil;
            end;

            local pw = Mods and Mods.PlayerWrapper and Mods.PlayerWrapper.GetClient and Mods.PlayerWrapper:GetClient();
            local cc = pw and pw.GetCurrentCharacter and pw:GetCurrentCharacter();
            if cc and cc.Model == char and cc.CharacterData then
                State.CharacterData = cc.CharacterData;
                State.PlayerWrapper = pw;
                State.CurrentSlot = pw.GetCurrentSlot and pw:GetCurrentSlot() or nil;
                return State.CharacterData ~= nil and State.CurrentSlot ~= nil;
            end;
            return false;
        end;
        Util.AttachCharacter = function(char)
            State.CharacterData = nil;
            State.PlayerWrapper = nil;
            State.CurrentSlot = nil;
            State.Ailment = nil;
            State.DataFt = nil;
            State.IsEating = false;
            State.HealthSavedPosition = nil;
            State.HealthTargetPosition = nil;
            if not (char and char.Parent) then return; end;

            tspawn(function()
                local gData = WaitForChild(char, "Data", 10);
                local ailment = WaitForChild(char, "Ailments", 10);
                if CoruTask.CoreDestroyed or Client.Char ~= char or not char.Parent then return; end;

                if gData then
                    State.DataFt = GetAttribute(gData, "ft");
                    gData:GetAttributeChangedSignal("ft"):Connect(function()
                        if Client.Char == char then
                            State.DataFt = GetAttribute(gData, "ft");
                        end;
                    end);
                end;
                State.Ailment = ailment;

                while not CoruTask.CoreDestroyed and Client.Char == char and char.Parent do
                    if Util.TryBindCharacter(char) then return; end;
                    twait(0.5);
                end;
            end);
        end;
        Util.AntiAFK = function()
            if State.AntiAFKDone then return; end;
            State.AntiAFKDone = true;
            local cs = FindFirstChild(PSG, "ClientScripts");
            local helper = cs and FindFirstChild(cs, "AntiAFKClientHelper");
            if helper then helper.Enabled = false; end;
            if getconnections then
                for _, v in ipairs(getconnections(selff.Idled)) do
                    v:Disable();
                end;
            end;
        end;

        local FarmLib = {};
        FarmLib.IsMaxFood = function(slot, maxFood)
            if not (slot and maxFood) then return false; end;
            local food = FindFirstChild(slot, "Food");
            return food and food.Value >= maxFood or false;
        end;
        FarmLib.IsMaxThirst = function(slot, maxWater)
            if not (slot and maxWater) then return false; end;
            local water = FindFirstChild(slot, "Water");
            return water and water.Value >= maxWater or false;
        end;
        FarmLib.GetBestLake = function()
            local octree = Nodes.WaterOctree;
            if not octree then return nil; end;
            local nearest, minDist = nil, math.huge;
            local all = octree:GetAllNodes();
            for i = 1, #all do
                local node = all[i];
                local obj = node and node._object;
                if obj and obj.WaterPosition and obj.Model and obj.Model.Parent then
                    if obj.Model.Parent.Name == "MagicalLakes" or GetAttribute(obj.Model, "FakeWater") then continue; end;
                    if GetAttribute(obj.Model, "IsPoisoned") or GetAttribute(obj.Model, "Sickly") or GetAttribute(obj.Model, "Corrupted") then continue; end;
                    local water = GetAttribute(obj.Model, "Water") or 0;
                    if water >= 20 then
                        local d = Util.Dist(obj.WaterPosition);
                        if not nearest or d < minDist then
                            minDist = d;
                            nearest = obj;
                        end;
                    end;
                end;
            end;
            return nearest;
        end;
        FarmLib.AutoEat = function()
            local life = Config.Creature and Config.Creature.Life;
            if not (life and life.AutoEat and type(life.SelectFood) == "string") then return; end;
            local cd, slot, ft = State.CharacterData, State.CurrentSlot, State.DataFt;
            if not (cd and cd.GetWithModifiers and slot and ft and Nodes.Foods) then return; end;

            local maxFood = cd:GetWithModifiers("Appetite");
            if FarmLib.IsMaxFood(slot, maxFood) then return; end;

            local list = {};
            for obj, data in pairs(Nodes.Foods) do
                if typeof(obj) == "Instance" and obj.Parent and not str.find(obj.Name, "Corrupted") then
                    if str.find(obj.Name, life.SelectFood) and data.Model then
                        tinsert(list, {Model = data.Model, Diet = data.Diet});
                    end;
                end;
            end;

            for i = 1, #list do
                if not (Config.Creature.Life.AutoEat and not CoruTask.CoreDestroyed) then break; end;
                local item = list[i];
                local model = item.Model;
                if model and model.Parent and (item.Diet == ft or ft == "Omnivore") then
                    local pos = GetPivot(model);
                    State.IsEating = true;
                    while not FarmLib.IsMaxFood(slot, maxFood) and Config.Creature.Life.AutoEat and not CoruTask.CoreDestroyed do
                        local val = GetAttribute(model, "Value") or 0;
                        if val <= 0 then break; end;
                        if Util.Dist(pos.Position) >= 50 then Util.Tp(pos, 0.3); end;
                        twait(0.7);
                        RE.Food:FireServer(model);
                    end;
                    State.IsEating = false;
                end;
            end;
        end;
        FarmLib.AutoDrink = function()
            local life = Config.Creature and Config.Creature.Life;
            if not (life and life.AutoDrink) then return; end;
            local cd, slot, pw = State.CharacterData, State.CurrentSlot, State.PlayerWrapper;
            if not (cd and cd.GetWithModifiers and slot and pw) then return; end;

            local maxHydrate = cd:GetWithModifiers("ThirstAppetite");
            if FarmLib.IsMaxThirst(slot, maxHydrate) then return; end;

            local lake = FarmLib.GetBestLake();
            local closest = lake and lake.Model;
            if not closest then return; end;

            if Util.Dist(lake.WaterPosition) >= 40 then
                pcall(function() selff:RequestStreamAroundAsync(lake.WaterPosition); end);
                Util.Tp(CF(lake.WaterPosition), 0.4);
            end;

            local cc = pw.GetCurrentCharacter and pw:GetCurrentCharacter();
            if cc and cc.StartDrink then
                if not cc.Eating and not cc:StartDrink(closest) then
                    RE.Drink:FireServer(closest);
                end;
                while not FarmLib.IsMaxThirst(slot, maxHydrate) and Config.Creature.Life.AutoDrink and not CoruTask.CoreDestroyed do
                    local water = GetAttribute(closest, "Water") or 0;
                    if water < 20 then break; end;
                    if not cc.Eating and not cc:StartDrink(closest) then
                        RE.Drink:FireServer(closest);
                    end;
                    twait(0.8);
                end;
                if cc.Eating and cc.StopEatDrink then cc:StopEatDrink(); end;
            else
                while not FarmLib.IsMaxThirst(slot, maxHydrate) and Config.Creature.Life.AutoDrink and not CoruTask.CoreDestroyed do
                    local water = GetAttribute(closest, "Water") or 0;
                    if water < 20 then break; end;
                    RE.Drink:FireServer(closest);
                    twait(Util.WaitPing(1.6));
                end;
            end;
        end;
        FarmLib.AutoShooms = function()
            if not (Nodes.Shooms and Config.Automation.Shooms) then return; end;
            for obj, data in pairs(Nodes.Shooms) do
                if not Config.Automation.Shooms or CoruTask.CoreDestroyed then break; end;
                if obj and obj.Parent and data.IsHidden and not data:IsHidden() then
                    Util.Tp(GetPivot(obj) * CF030, Util.WaitPing(0.3));
                    if data.ProximityMenu and data.ProximityMenu.Actions and data.ProximityMenu.Actions[1] then
                        data.ProximityMenu.Actions[1].Run();
                    end;
                end;
            end;
        end;
        FarmLib.AutoGachaToken = function()
            if not (Nodes.ProxActions and Config.Automation.GachaTokens) then return; end;
            for data in pairs(Nodes.ProxActions) do
                if not Config.Automation.GachaTokens or CoruTask.CoreDestroyed then break; end;
                if data.Object and data.Object.Parent and str.find(data.Object.Name, "Token") then
                    twait(0.3);
                    if data.Actions and data.Actions[1] then
                        data.Actions[1].Run();
                    end;
                end;
            end;
        end;
        FarmLib.MatchesFood = function(name, whitelist)
            if tfind(whitelist, name) then return true; end;
            if str.find(name, "Grapes") and tfind(whitelist, "Grapes") then return true; end;
            if str.find(name, "Seaweed") and tfind(whitelist, "Seaweed") then return true; end;
            if str.find(name, "Carcass") and tfind(whitelist, "Carcass") then return true; end;
            return false;
        end;
        FarmLib.GrabFood = function(char, v)
            if (GetAttribute(char, "HeldCount") or 0) >= 1 then return true; end;
            local model = v and v.Model;
            if not (model and model.Parent) then return false; end;
            if (GetAttribute(model, "Value") or 0) < 15 then return false; end;
            if v.IsBeingHeld and v:IsBeingHeld() then return false; end;

            Util.Tp(GetPivot(model), Util.WaitPing(0.7));
            if not (model.Parent and (GetAttribute(model, "Value") or 0) >= 15) then return false; end;
            if v.IsBeingHeld and v:IsBeingHeld() then return false; end;

            local ok, res = pcall(function()
                if not (v.FoodData and v.FoodData.GrabModel) then
                    return RE.FoodPickup:InvokeServer(model);
                end;
                return RE.FoodChunk:InvokeServer(model);
            end);
            local deadline = osclock() + Util.WaitPing(1.0);
            while (GetAttribute(char, "HeldCount") or 0) < 1 and osclock() < deadline do
                twait(0.05);
            end;
            return (GetAttribute(char, "HeldCount") or 0) >= 1 or (ok and res ~= nil and res ~= false);
        end;
        FarmLib.AutoFarmFood = function()
            local farmCfg = Config.Automation and Config.Automation.Farm;
            local whitelist = farmCfg and farmCfg.SelectFood;
            if not (farmCfg and farmCfg.AutoFarm and type(whitelist) == "table" and #whitelist > 0) then return; end;
            local char = Client.Char;
            if not (char and char.Parent and Nodes.Foods) then return; end;

            if (GetAttribute(char, "HeldCount") or 0) >= 1 then
                RE.Drop:FireServer();
            end;

            local tbl = {};
            for obj, data in pairs(Nodes.Foods) do
                if typeof(obj) == "Instance" and obj.Parent and not str.find(obj.Name, "Corrupted") then
                    if data.FoodData and (data.FoodData.GrabModel or data.FoodData.Grabbable) then
                        if FarmLib.MatchesFood(obj.Name, whitelist) and data.IsBeingHeldByPlayer and not data:IsBeingHeldByPlayer() then
                            tinsert(tbl, data);
                        end;
                    end;
                end;
            end;

            local startPos = GetPivot(char);
            for i = 1, #tbl do
                if not (farmCfg.AutoFarm and not CoruTask.CoreDestroyed) then break; end;
                if FarmLib.GrabFood(char, tbl[i]) then
                    Util.Tp(startPos, Util.WaitPing(0.3));
                    RE.Drop:FireServer();
                    twait(Util.WaitPing(0.3));
                end;
            end;
        end;
        FarmLib.InCooldown = function(name)
            local shrineName = name:gsub("Tablet$", "");
            if shrineName == "Rabbit" then shrineName = "Verdant"; end;
            local dataGui = FindFirstChild(PSG, "PlayerDataGui") or FindFirstChild(PSG, "Data");
            if dataGui and dataGui.Name == "PlayerDataGui" then dataGui = FindFirstChild(dataGui, "Data"); end;
            local shrines = dataGui and FindFirstChild(dataGui, "WardenShrines");
            local cooldowns = shrines and FindFirstChild(shrines, "Cooldowns");
            local lastCompleted = cooldowns and FindFirstChild(cooldowns, shrineName .. "LastCompleted");
            if not lastCompleted then return false; end;
            local cdSeconds = (Mods and Mods.Constants and Mods.Constants.ShrineCooldown) or 1800;
            return GetServerTimeNow(Workspace) < lastCompleted.Value + cdSeconds;
        end;
        FarmLib.GetShrineFolder = function()
            local interactions = FindFirstChild(Workspace, "Interactions");
            return interactions and FindFirstChild(interactions, "Warden Shrines") or nil;
        end;
        FarmLib.IsShrineLoaded = function(folder, shrineKey)
            local sub = folder and FindFirstChild(folder, shrineKey);
            if not sub then return false; end;
            if FindFirstChildOfClass(sub, "MeshPart") then return true; end;
            local model = FindFirstChild(sub, shrineKey);
            return model and FindFirstChildOfClass(model, "MeshPart") ~= nil or false;
        end;
        FarmLib.InitShrines = function()
            if State.ShrinePersistent then return; end;
            local folder = FarmLib.GetShrineFolder();
            if not folder then return; end;

            local pending = 0;
            for shrineKey, pos in pairs(SHRINES) do
                if FindFirstChild(folder, shrineKey) and not FarmLib.IsShrineLoaded(folder, shrineKey) then
                    pending += 1;
                    tspawn(function()
                        pcall(function() selff:RequestStreamAroundAsync(pos.Position); end);
                        pending -= 1;
                    end);
                end;
            end;
            local deadline = osclock() + 8;
            while pending > 0 and osclock() < deadline do
                twait(0.1);
            end;

            local allLoaded = true;
            for shrineKey, pos in pairs(SHRINES) do
                if FindFirstChild(folder, shrineKey) and not FarmLib.IsShrineLoaded(folder, shrineKey) then
                    pcall(function() selff:RequestStreamAroundAsync(pos.Position); end);
                    twait(0.2);
                    if not FarmLib.IsShrineLoaded(folder, shrineKey) then
                        allLoaded = false;
                    end;
                end;
            end;
            State.ShrinePersistent = allLoaded;
        end;
        FarmLib.GetNextAvailableShrine = function()
            local folder = FarmLib.GetShrineFolder();
            for shrineKey, pos in pairs(SHRINES) do
                if (not folder or FindFirstChild(folder, shrineKey)) and not FarmLib.InCooldown(shrineKey) then
                    return shrineKey, pos;
                end;
            end;
            return nil, nil;
        end;
        FarmLib.AutoDonate = function()
            local farmCfg = Config.Automation and Config.Automation.Farm;
            local whitelist = farmCfg and farmCfg.SelectFood;
            if not (farmCfg and farmCfg.AutoDonateShrine and type(whitelist) == "table" and #whitelist > 0) then return; end;
            local char = Client.Char;
            if not (char and char.Parent and Nodes.Foods) then return; end;
            if State.PlayerWrapper and State.PlayerWrapper.GetTotalOwnedSpecies and State.PlayerWrapper:GetTotalOwnedSpecies() < 20 then return; end;

            FarmLib.InitShrines();
            local nextShrine = FarmLib.GetNextAvailableShrine();
            if not nextShrine then return; end;

            if (GetAttribute(char, "HeldCount") or 0) >= 1 then
                RE.Drop:FireServer();
            end;

            local tbl = {};
            for obj, data in pairs(Nodes.Foods) do
                if typeof(obj) == "Instance" and obj.Parent then
                    if str.find(obj.Name, "Grass") or str.find(obj.Name, "Algae") or str.find(obj.Name, "Corrupted") then continue; end;
                    if data.FoodData and (data.FoodData.GrabModel or data.FoodData.Grabbable) then
                        if FarmLib.MatchesFood(obj.Name, whitelist) and data.IsBeingHeldByPlayer and not data:IsBeingHeldByPlayer() then
                            tinsert(tbl, data);
                        end;
                    end;
                end;
            end;

            for i = 1, #tbl do
                if not (farmCfg.AutoDonateShrine and not CoruTask.CoreDestroyed) then break; end;
                local shrineKey, shrineCF = FarmLib.GetNextAvailableShrine();
                if not shrineKey then break; end;

                if FarmLib.GrabFood(char, tbl[i]) then
                    Util.Tp(shrineCF, Util.WaitPing(0.4));
                    pcall(function() RE.WardenOffering:InvokeServer(shrineKey); end);
                    twait(Util.WaitPing(0.3));
                end;
            end;
        end;
        FarmLib.StreamEntitiesOnce = function()
            local count = 0; if Nodes.Foods then
                for obj in pairs(Nodes.Foods) do
                    if typeof(obj) == "Instance" and obj.Parent and not FindFirstChildOfClass(obj, "BasePart") then
                        if obj.ModelStreamingMode ~= PERSISTENT then obj.ModelStreamingMode = PERSISTENT; end;
                        pcall(function() selff:RequestStreamAroundAsync(GetPivot(obj).Position); end);
                        count += 1;
                        if count >= 60 then break; end;
                    end;
                end;
            end; for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= selff and plr.Character and plr.Character.Parent and not FindFirstChild(plr.Character, "HumanoidRootPart") then
                    if plr.Character.ModelStreamingMode ~= PERSISTENT then plr.Character.ModelStreamingMode = PERSISTENT; end;
                    pcall(function() selff:RequestStreamAroundAsync(GetPivot(plr.Character).Position); end);
                end;
            end;
        end;

        local CombatLib = {};
        CombatLib.DMGAuraCreature = function(forceDist, onlyTarget)
            local dmgCfg = Config.Combat and Config.Combat.DMGAura;
            local killCfg = Config.Combat and Config.Combat.Kill;
            if killCfg and killCfg.AutoKill and not onlyTarget then return; end;
            if osclock() - State.DAC < 0.7 then return; end;
            State.DAC = osclock() + mclamp(Util.GetPing(), 0, 1.5);

            local distance = forceDist or (dmgCfg and dmgCfg.CreatureRange) or 100;
            local targets = {};
            if onlyTarget then
                if onlyTarget.Parent and Util.Dist(GetPivot(onlyTarget).Position) <= distance then
                    tinsert(targets, onlyTarget);
                end;
            else
                local selected = dmgCfg and dmgCfg.SelectTarget or "All";
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= selff and plr.Character and plr.Character.Parent then
                        if selected == "All" or selected == plr.Name then
                            if Util.Dist(GetPivot(plr.Character).Position) <= distance then
                                tinsert(targets, plr.Character);
                            end;
                        end;
                    end;
                end;
            end;
            if #targets > 0 then
                RE.CharactersDamage:FireServer(targets, nil);
            end;
        end;
        CombatLib.DMGAuraResource = function(forceDist)
            if not Nodes.Resources then return; end;
            if osclock() - State.DAR < 0.7 then return; end;
            State.DAR = osclock() + mclamp(Util.GetPing(), 0, 1.5);

            local dmgCfg = Config.Combat and Config.Combat.DMGAura;
            local distance = forceDist or (dmgCfg and dmgCfg.ResourceRange) or 100;
            local targets = {};
            for obj, data in pairs(Nodes.Resources) do
                if obj and obj.Parent and data.CanDamage and data:CanDamage() then
                    if Util.Dist(GetPivot(obj).Position) <= distance then
                        tinsert(targets, obj);
                    end;
                end;
            end;
            if #targets > 0 then
                RE.ResourceDamage:FireServer(targets);
            end;
        end;
        CombatLib.HealthSafeNet = function()
            local char = Client.Char;
            local cd = State.CharacterData;
            local deathCfg = Config.Combat and Config.Combat.Death;
            if not (char and char.Parent and cd and cd.GetHealthRatio and deathCfg and deathCfg.AntiDeath) then return; end;

            local pct = cd:GetHealthRatio() * 100;
            local curPos = GetPivot(char);
            if pct < deathCfg.Escape then
                local sky = Util.EnsureSkyPart();
                local targetPos = State.HealthTargetPosition;
                if not targetPos then
                    State.HealthSavedPosition = curPos;
                    targetPos = CF(curPos.X, 4000, curPos.Z);
                    sky.CFrame = CF(curPos.X, 3980, curPos.Z);
                    State.HealthTargetPosition = targetPos;
                end;
                if Util.Dist(targetPos.Position) > 100 and not State.IsEating then
                    Util.Tp(targetPos, 0.3);
                end;
            elseif State.HealthSavedPosition and pct > deathCfg.Return then
                Util.Tp(State.HealthSavedPosition);
                State.HealthSavedPosition = nil;
                State.HealthTargetPosition = nil;
            end;
        end;
        CombatLib.AutoKill = function()
            local char = Client.Char;
            local killCfg = Config.Combat and Config.Combat.Kill;
            if not (char and char.Parent and killCfg and killCfg.AutoKill) then return; end;

            for _, plr in ipairs(Players:GetPlayers()) do
                if plr == selff then continue; end;
                local targetChar = plr.Character;
                if not (targetChar and targetChar.Parent and killCfg.AutoKill and not CoruTask.CoreDestroyed) then continue; end;
                twait(Util.WaitPing(1.2));
                while targetChar.Parent and char.Parent and killCfg.AutoKill and not CoruTask.CoreDestroyed and not State.HealthSavedPosition do
                    Util.Tp(GetPivot(targetChar) * CFRHY, Util.WaitPing(0.3));
                    if not (targetChar.Parent and char.Parent and killCfg.AutoKill and not CoruTask.CoreDestroyed and not State.HealthSavedPosition) then break; end;
                    CombatLib.DMGAuraCreature(120, targetChar);
                end;
            end;
        end;

        local V3_ESP = V3(6, 6, 6);
        local ESPRender = {};
        ESPRender.Run = function()
            local espCfg = Config.ESP;
            local enabled = espCfg and espCfg.Enabled;
            if not enabled then return; end;

            if enabled.Players then
                local col = espCfg.Players and espCfg.Players.TextColor or NodeColors.Players;
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= selff and plr.Character and plr.Character.Parent then
                        local dataFolder = FindFirstChild(plr.Character, "Data");
                        local hp = dataFolder and GetAttribute(dataFolder, "h");
                        local maxHp = dataFolder and GetAttribute(dataFolder, "mh");
                        local label = plr.Name .. (hp and maxHp and ("\n" .. tostring(hp) .. "/" .. tostring(maxHp)) or "");
                        local espObj = ESP.ESP("Players", plr.Character, {Color = col, Size = V3_ESP, Text = label});
                        if espObj and espObj.Label then espObj.Label.Text = label; end;
                    end;
                end;
                ESP.Visible("Players", true);
            end;
            if enabled.Foods and Nodes.Foods then
                local col = espCfg.Foods and espCfg.Foods.TextColor or NodeColors.Foods;
                for obj in pairs(Nodes.Foods) do
                    if typeof(obj) == "Instance" and obj.Parent then
                        ESP.ESP("Foods", obj, {Color = col, Size = V3_ESP, Text = obj.Name});
                    end;
                end;
                ESP.Visible("Foods", true);
            end;
            if enabled.Lakes and Nodes.WaterOctree then
                local col = espCfg.Lakes and espCfg.Lakes.TextColor or NodeColors.Lakes;
                local all = Nodes.WaterOctree:GetAllNodes();
                for i = 1, #all do
                    local obj = all[i] and all[i]._object;
                    if obj and obj.Model and obj.Model.Parent then
                        ESP.ESP("Lakes", obj.Model, {Color = col, Size = V3_ESP, Text = "Water"});
                    end;
                end;
                ESP.Visible("Lakes", true);
            end;
            if enabled.NPCs and Nodes.NPCs then
                local col = espCfg.NPCs and espCfg.NPCs.TextColor or NodeColors.NPCs;
                for obj, data in pairs(Nodes.NPCs) do
                    if typeof(obj) == "Instance" and obj.Parent then
                        if not data.IsDead then
                            ESP.ESP("NPCs", obj, {Color = col, Size = V3_ESP, Text = data.Data and data.Data.Name or obj.Name});
                        else
                            ESP.Remove("NPCs", obj);
                        end;
                    end;
                end;
                ESP.Visible("NPCs", true);
            end;
            if enabled.GachaTokens and Nodes.ProxActions then
                local col = espCfg.GachaTokens and espCfg.GachaTokens.TextColor or NodeColors.GachaTokens;
                for data in pairs(Nodes.ProxActions) do
                    if data.Object and data.Object.Parent and str.find(data.Object.Name, "Token") then
                        ESP.ESP("GachaTokens", data.Object, {Color = col, Size = V3_ESP, Text = "Gacha Token"});
                    end;
                end;
                ESP.Visible("GachaTokens", true);
            end;
        end;

        local isAnyCreature = function()
            local c = Config.Creature;
            if not c then return false; end;
            return (c.Godmode and c.Godmode.AdminImmunity)
                or (c.Mood and (c.Mood.Cower or c.Mood.Aggressive or c.Mood.HideScent));
        end;
        local isAnyAutomation = function()
            local a = Config.Automation;
            if not a then return false; end;
            return a.Shooms or a.GachaTokens or (a.Farm and (a.Farm.AutoFarm or a.Farm.AutoDonateShrine));
        end;
        local isAnyCombat = function()
            local cb = Config.Combat;
            if not cb then return false; end;
            return (cb.DMGAura and (cb.DMGAura.EnableCreatures or cb.DMGAura.EnableResources))
                or (cb.Kill and (cb.Kill.AutoKill or cb.Kill.AutoKillEveryone or cb.Kill.AutoDestroyResources));
        end;
        local isAnyESP = function()
            local e = Config.ESP and Config.ESP.Enabled;
            if not e then return false; end;
            return e.Players or e.Foods or e.Lakes or e.NPCs or e.GachaTokens;
        end;

        local ensureBoundState = function()
            local char = Client.Char;
            if not (char and char.Parent) then return; end;
            local stale = (not State.CharacterData)
                or (State.CharacterData.Model and State.CharacterData.Model ~= char)
                or (not State.CurrentSlot)
                or (not State.Ailment)
                or (State.Ailment.Parent ~= char);
            if stale then
                Util.TryBindCharacter(char);
            end;
        end;

        CoruTask.New("CoS-MainMove", function()
            while true do
                local life = Config.Creature and Config.Creature.Life;
                if CoruTask.CoreDestroyed or not (isAnyAutomation() or (life and (life.AutoEat or life.AutoDrink)) or (Config.Combat and Config.Combat.Kill and Config.Combat.Kill.AutoKill)) then
                    CoruTask.Close("CoS-MainMove");
                    continue;
                end;
                local ok, err = pcall(function()
                    ensureBoundState();
                    if not (Config.AutoQuest and Config.AutoQuest.Enabled) then
                        FarmLib.AutoShooms();
                        FarmLib.AutoEat();
                        FarmLib.AutoDrink();
                        FarmLib.AutoFarmFood();
                        FarmLib.AutoDonate();
                        CombatLib.AutoKill();
                    end;
                end);
                if not ok then warn("[CoS-MainMove]", err); end;
                twait(1);
            end;
        end);

        CoruTask.New("CoS-SafeNet", function()
            while true do
                if CoruTask.CoreDestroyed or not (Config.Combat and Config.Combat.Death and Config.Combat.Death.AntiDeath) then
                    CoruTask.Close("CoS-SafeNet");
                    continue;
                end;
                pcall(CombatLib.HealthSafeNet);
                twait(0.08);
            end;
        end);

        CoruTask.New("CoS-Passive", function()
            while true do
                if CoruTask.CoreDestroyed or not (isAnyCreature() or isAnyCombat() or (Config.Automation and Config.Automation.GachaTokens)) then
                    CoruTask.Close("CoS-Passive");
                    continue;
                end;
                local ok, err = pcall(function()
                    ensureBoundState();
                    local cd = State.CharacterData;
                    local liveChar = (Client.Char and Client.Char.Parent and Client.Char) or selff.Character;
                    local ailment = (liveChar and FindFirstChild(liveChar, "Ailments")) or State.Ailment;
                    if Config.Automation and Config.Automation.GachaTokens then
                        FarmLib.AutoGachaToken();
                    end;
                    if ailment and ailment.Parent then
                        local god = Config.Creature and Config.Creature.Godmode and Config.Creature.Godmode.AdminImmunity and not Quest:IsResetting();
                        if god and GetAttribute(ailment, "AdminImmunity") ~= 100 then
                            SetAttribute(ailment, "AdminImmunity", 100);
                        elseif not god and GetAttribute(ailment, "AdminImmunity") ~= nil then
                            SetAttribute(ailment, "AdminImmunity", nil);
                        end;
                    end;
                    if cd then
                        local mood = Config.Creature and Config.Creature.Mood;
                        if mood then
                            if mood.Cower and not (cd.HasAilment and cd:HasAilment("Cower")) then
                                RE.StateAilment:FireServer("Cower");
                            end;
                            if mood.Aggressive and not (cd.HasAilment and cd:HasAilment("Aggression")) then
                                RE.StateAilment:FireServer("Aggression");
                            end;
                            if mood.HideScent and not (cd.HasAilment and cd:HasAilment("HideScent")) then
                                RE.HideScent:FireServer();
                            end;
                        end;
                    end;
                    local cb = Config.Combat;
                    if cb then
                        local autoKillOn = cb.Kill and cb.Kill.AutoKill;
                        if not autoKillOn then
                            if cb.DMGAura and cb.DMGAura.EnableCreatures then CombatLib.DMGAuraCreature(); end;
                            if cb.Kill and cb.Kill.AutoKillEveryone then CombatLib.DMGAuraCreature(100000); end;
                        end;
                        if cb.DMGAura and cb.DMGAura.EnableResources then CombatLib.DMGAuraResource(); end;
                        if cb.Kill and cb.Kill.AutoDestroyResources then CombatLib.DMGAuraResource(100000); end;
                    end;
                end);
                if not ok then warn("[CoS-Passive]", err); end;
                twait(0.1);
            end;
        end);

        CoruTask.New("CoS-ESP", function()
            while true do
                if CoruTask.CoreDestroyed or not isAnyESP() then
                    CoruTask.Close("CoS-ESP");
                    continue;
                end;
                pcall(ESPRender.Run);
                twait(0.25);
            end;
        end);

        CoruTask.New("CoS-Quest", function()
            while true do
                local aq = Config.AutoQuest;
                if CoruTask.CoreDestroyed or not (aq and (aq.Enabled or aq.AutoSkipTutorial)) then
                    CoruTask.Close("CoS-Quest");
                    continue;
                end; if rxsa==201 then
                    Quest:RunStep();
                end;
                twait((aq and aq.LoopDelay) or 0.8);
            end;
        end);

        Client:AddOnStepped(function()
            local netPing = selff:GetNetworkPing();
            if type(netPing) == "number" and netPing >= 0 and netPing < 5 then
                Ping = netPing;
            elseif DataPing then
                local v = DataPing:GetValue() / 1000;
                if v >= 0 and v < 5 then Ping = v; end;
            end;
        end);
        Client:AddOnHeartbeat(function(_, delta)
            local char = Client.Char;
            local cam = Workspace.CurrentCamera;
            if Config.Client.EnableTeleportWalk and char and char.Parent and cam and cam.Parent then
                local dir = ControlModule:GetMoveVector();
                if dir.Magnitude > 0 then
                    local moveDir = cam.CFrame.LookVector * -dir.Z + cam.CFrame.RightVector * dir.X;
                    char:TranslateBy(moveDir * (Config.Client.TeleportWalkSpeed or 1) * delta * 10);
                end;
            end;
        end);
        Client:AddOnCharacter(function(_, char)
            Util.AttachCharacter(char);
        end);
        Client:AddOnCleanup(function()
            if State.SkyPart then State.SkyPart:Destroy(); State.SkyPart = nil; end;
            RunService:Set3dRenderingEnabled(true);
            Workspace.Gravity = origGravity;
            local cam = Workspace.CurrentCamera;
            if cam and cam.CameraSubject == VoidPart then
                cam.CameraSubject = FindFirstChild(cam, "CameraPart") or (Client.Root and Client.Root.Parent and Client.Root) or nil;
            end;
            ESP.Cleanup();
        end);

        local AutoData = {
            Welcome = GG.WelcomeExport();
            Clients = {
                {type = "Button", EN = "No Fog", EN2 = "Remove fog and atmosphere.", TH1 = "à¸›à¸´à¸”à¸«à¸¡à¸­à¸", TH2 = "à¸¥à¸šà¸«à¸¡à¸­à¸à¹à¸¥à¸°à¸šà¸£à¸£à¸¢à¸²à¸à¸²à¸¨", VN1 = "Táº¯t sÆ°Æ¡ng mÃ¹", VN2 = "XÃ³a sÆ°Æ¡ng mÃ¹ vÃ  hiá»‡u á»©ng khÃ­ quyá»ƒn.", Callback = function()
                    for _, v in ipairs(Lighting:GetDescendants()) do
                        if v:IsA("Atmosphere") then
                            v:Destroy();
                        end;
                    end;
                    Lighting.FogEnd = 100000;
                end};
                {type = "Toggle", EN = "No Render", EN2 = "Change camera subject and disable 3D rendering.", TH1 = "à¸›à¸´à¸”à¸à¸²à¸£ Render", TH2 = "à¹€à¸›à¸¥à¸µà¹ˆà¸¢à¸™à¸à¸¥à¹‰à¸­à¸‡à¹à¸¥à¸°à¸›à¸´à¸”à¸à¸²à¸£ Render 3D", VN1 = "Táº¯t Render", VN2 = "Äá»•i camera vÃ  táº¯t káº¿t xuáº¥t 3D.", Path = "NoRender", Indicator = "No Render", Callback = function(state)
                    RunService:Set3dRenderingEnabled(not state);
                    local cam = Workspace.CurrentCamera;
                    if cam then
                        cam.CameraSubject = state and VoidPart or (FindFirstChild(cam, "CameraPart") or (Client.Root and Client.Root.Parent and Client.Root) or nil);
                    end;
                end};
                {type = "Toggle", EN = "Full Bright", EN2 = "Make the game brighter and easier to see.", TH1 = "à¹à¸¡à¸žà¸ªà¸§à¹ˆà¸²à¸‡", TH2 = "à¸—à¸³à¹ƒà¸«à¹‰à¹à¸¡à¸žà¸ªà¸§à¹ˆà¸²à¸‡à¸‚à¸¶à¹‰à¸™à¹à¸¥à¸°à¸¡à¸­à¸‡à¹€à¸«à¹‡à¸™à¸‡à¹ˆà¸²à¸¢à¸‚à¸¶à¹‰à¸™", VN1 = "SÃ¡ng toÃ n map", VN2 = "LÃ m báº£n Ä‘á»“ sÃ¡ng hÆ¡n vÃ  dá»… nhÃ¬n hÆ¡n.", Path = "FullBright", Indicator = "Full Bright", Callback = function(state)
                    Client.Actions.ApplyFullBright(state);
                end};
                {type = "Toggle", EN = "Float", EN2 = "Make your creature float in the air.", TH1 = "à¸¥à¸­à¸¢", TH2 = "à¸—à¸³à¹ƒà¸«à¹‰à¸•à¸±à¸§à¸¥à¸°à¸„à¸£à¹€à¸”à¸´à¸™à¸šà¸™à¸­à¸²à¸à¸²à¸¨à¹„à¸”à¹‰", VN1 = "Äi trÃªn khÃ´ng", VN2 = "GiÃºp sinh váº­t lÆ¡ lá»­ng trÃªn khÃ´ng.", Path = "Float", Indicator = "Float", Callback = function(state)
                    if not state then Client.FloatPart.Parent = nil; end;
                end};
                {type = "Space"}; {type = "Divider"}; {type = "Space"};
                {type = "Slider", EN = "Teleport Walk Speed", EN2 = "Change the speed of teleport walk.", TH1 = "à¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¹€à¸”à¸´à¸™à¹à¸šà¸šà¸§à¸²à¸£à¹Œà¸›", TH2 = "à¸›à¸£à¸±à¸šà¸„à¸§à¸²à¸¡à¹€à¸£à¹‡à¸§à¹ƒà¸™à¸à¸²à¸£à¹€à¸”à¸´à¸™à¹à¸šà¸šà¸§à¸²à¸£à¹Œà¸›", VN1 = "Tá»‘c Ä‘á»™ Teleport Walk", VN2 = "Äiá»u chá»‰nh tá»‘c Ä‘á»™ Ä‘i bá»™ dá»‹ch chuyá»ƒn.", Value = {Min = 1, Max = 50}, Path = "TeleportWalkSpeed"};
                {type = "Toggle", EN = "Enable Teleport Walk", EN2 = "Enable teleport walk for creature.", TH1 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™à¹€à¸”à¸´à¸™à¹à¸šà¸šà¸§à¸²à¸£à¹Œà¸›", TH2 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™à¹€à¸”à¸´à¸™à¹‚à¸”à¸¢à¸à¸²à¸£à¸§à¸²à¸£à¹Œà¸›à¹„à¸›à¹€à¸£à¸·à¹ˆà¸­à¸¢à¹†", VN1 = "Báº­t Teleport Walk", VN2 = "Báº­t Ä‘i bá»™ dá»‹ch chuyá»ƒn cho sinh váº­t.", Path = "EnableTeleportWalk", Indicator = "Teleport Walk"};
                {type = "Slider", EN = "Gravity", EN2 = "Change the workspace gravity.", TH1 = "à¹à¸£à¸‡à¹‚à¸™à¹‰à¸¡à¸–à¹ˆà¸§à¸‡", TH2 = "à¸›à¸£à¸±à¸šà¹à¸£à¸‡à¹‚à¸™à¹‰à¸¡à¸–à¹ˆà¸§à¸‡à¸‚à¸­à¸‡à¹à¸¡à¸ž", VN1 = "Trá»ng lá»±c", VN2 = "Thay Ä‘á»•i trá»ng lá»±c cá»§a tháº¿ giá»›i.", Value = {Min = 0, Max = 192.8}, Step = 0.4, Path = "Gravity", Callback = function(value)
                    Workspace.Gravity = value;
                end};
            };
            Creature = {
                {type = "Dropdown", EN = "Select Food", EN2 = "Select food type to auto eat.", TH1 = "à¹€à¸¥à¸·à¸­à¸à¸­à¸²à¸«à¸²à¸£", TH2 = "à¹€à¸¥à¸·à¸­à¸à¸›à¸£à¸°à¹€à¸ à¸—à¸­à¸²à¸«à¸²à¸£à¸—à¸µà¹ˆà¸ˆà¸°à¸à¸´à¸™", VN1 = "Chá»n thá»©c Äƒn", VN2 = "Chá»n loáº¡i thá»©c Äƒn Ä‘á»ƒ tá»± Ä‘á»™ng Äƒn.", Path = "Life/SelectFood", Values = FoodList};
                {type = "Toggle", EN = "Auto Eat", EN2 = "Teleport & eat selected food when hungry.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸à¸´à¸™", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¸à¸´à¸™à¸­à¸²à¸«à¸²à¸£à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", VN1 = "Tá»± Ä‘á»™ng Äƒn", VN2 = "Dá»‹ch chuyá»ƒn vÃ  Äƒn thá»©c Äƒn Ä‘Ã£ chá»n khi Ä‘Ã³i.", Path = "Life/AutoEat", Indicator = "Auto Eat", Callback = function(state)
                    if state then CoruTask.Handle("CoS-MainMove"); end;
                end};
                {type = "Toggle", EN = "Auto Drink", EN2 = "Drink water from the nearest lake automatically.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸”à¸·à¹ˆà¸¡à¸™à¹‰à¸³", TH2 = "à¸”à¸·à¹ˆà¸¡à¸™à¹‰à¸³à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", VN1 = "Tá»± Ä‘á»™ng uá»‘ng nÆ°á»›c", VN2 = "Tá»± Ä‘á»™ng uá»‘ng nÆ°á»›c tá»« há»“ gáº§n nháº¥t.", Path = "Life/AutoDrink", Indicator = "Auto Drink", Callback = function(state)
                    if state then CoruTask.Handle("CoS-MainMove"); end;
                end};
                {type = "Space"}; {type = "Divider"}; {type = "Space"};
                {type = "Toggle", EN = "Infinite Stamina", EN2 = "Prevent stamina loss.", TH1 = "à¸ªà¸•à¸²à¸¡à¸´à¸™à¹ˆà¸²à¹„à¸¡à¹ˆà¸ˆà¸³à¸à¸±à¸”", TH2 = "à¸›à¹‰à¸­à¸‡à¸à¸±à¸™à¸à¸²à¸£à¸¥à¸”à¸‚à¸­à¸‡à¸ªà¸•à¸²à¸¡à¸´à¸™à¹ˆà¸²", VN1 = "Thá»ƒ lá»±c vÃ´ háº¡n", VN2 = "NgÄƒn khÃ´ng cho thá»ƒ lá»±c bá»‹ giáº£m.", Path = "Stats/InfStamina", Indicator = "Inf Stamina"};
                {type = "Toggle", EN = "Infinite Oxygen", EN2 = "Prevent drowning underwater.", TH1 = "à¸­à¸­à¸à¸‹à¸´à¹€à¸ˆà¸™à¹„à¸¡à¹ˆà¸ˆà¸³à¸à¸±à¸”", TH2 = "à¸«à¸²à¸¢à¹ƒà¸ˆà¹ƒà¸•à¹‰à¸™à¹‰à¸³à¹„à¸”à¹‰à¹„à¸¡à¹ˆà¸ˆà¸³à¸à¸±à¸”", VN1 = "Oxy vÃ´ háº¡n", VN2 = "NgÄƒn cháº¿t Ä‘uá»‘i dÆ°á»›i nÆ°á»›c.", Path = "Stats/InfOxygen", Indicator = "Inf Oxygen"};
                {type = "Toggle", EN = "Infinite Charge", EN2 = "Prevent charge depletion.", TH1 = "à¸Šà¸²à¸£à¹Œà¸ˆà¹„à¸¡à¹ˆà¸ˆà¸³à¸à¸±à¸”", TH2 = "à¸›à¹‰à¸­à¸‡à¸à¸±à¸™à¸à¸²à¸£à¸¥à¸”à¸‚à¸­à¸‡à¸Šà¸²à¸£à¹Œà¸ˆ", VN1 = "NÄƒng lÆ°á»£ng vÃ´ háº¡n", VN2 = "NgÄƒn khÃ´ng cho thanh Charge bá»‹ giáº£m.", Path = "Stats/InfCharge", Indicator = "Inf Charge"};
                {type = "Toggle", EN = "Infinite Moisture", EN2 = "Prevent moisture loss.", TH1 = "à¸„à¸§à¸²à¸¡à¸Šà¸·à¹‰à¸™à¹„à¸¡à¹ˆà¸ˆà¸³à¸à¸±à¸”", TH2 = "à¸›à¹‰à¸­à¸‡à¸à¸±à¸™à¸à¸²à¸£à¸¥à¸”à¸‚à¸­à¸‡à¸„à¸§à¸²à¸¡à¸Šà¸·à¹‰à¸™", VN1 = "Äá»™ áº©m vÃ´ háº¡n", VN2 = "NgÄƒn khÃ´ng cho Ä‘á»™ áº©m bá»‹ giáº£m.", Path = "Stats/InfMoisture", Indicator = "Inf Moisture"};
                {type = "Space"}; {type = "Divider"}; {type = "Space"};
                {type = "Toggle", EN = "Admin Buff (Godmode)", EN2 = "Apply AdminImmunity attribute.", TH1 = "à¸­à¸¡à¸•à¸° (Admin Buff)", TH2 = "à¹€à¸›à¸´à¸”à¹ƒà¸Šà¹‰à¸‡à¸²à¸™à¸šà¸±à¸žà¸­à¸¡à¸•à¸°", VN1 = "Báº¥t tá»­ (Admin Buff)", VN2 = "Ãp dá»¥ng thuá»™c tÃ­nh miá»…n nhiá»…m sÃ¡t thÆ°Æ¡ng.", Path = "Godmode/AdminImmunity", Indicator = "Godmode", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
                {type = "Toggle", EN = "Auto Cower", EN2 = "Keep Cower mood active.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰ Cower", TH2 = "à¸„à¸‡à¸ªà¸–à¸²à¸™à¸° Cower à¸•à¸¥à¸­à¸”à¹€à¸§à¸¥à¸²", VN1 = "Tá»± Ä‘á»™ng Cower", VN2 = "LuÃ´n giá»¯ tráº¡ng thÃ¡i Cower.", Path = "Mood/Cower", Indicator = "Auto Cower", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
                {type = "Toggle", EN = "Auto Aggressive", EN2 = "Keep Aggression mood active.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰ Aggressive", TH2 = "à¸„à¸‡à¸ªà¸–à¸²à¸™à¸° Aggressive à¸•à¸¥à¸­à¸”à¹€à¸§à¸¥à¸²", VN1 = "Tá»± Ä‘á»™ng Aggressive", VN2 = "LuÃ´n giá»¯ tráº¡ng thÃ¡i Aggressive.", Path = "Mood/Aggressive", Indicator = "Auto Aggressive", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
                {type = "Toggle", EN = "Auto Hide Scent", EN2 = "Keep HideScent buff active.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸‹à¹ˆà¸­à¸™à¸à¸¥à¸´à¹ˆà¸™", TH2 = "à¹€à¸›à¸´à¸”à¸šà¸±à¸žà¸‹à¹ˆà¸­à¸™à¸à¸¥à¸´à¹ˆà¸™à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", VN1 = "Tá»± Ä‘á»™ng áº©n mÃ¹i", VN2 = "LuÃ´n giá»¯ hiá»‡u á»©ng áº©n mÃ¹i.", Path = "Mood/HideScent", Indicator = "Hide Scent", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
            };
            Automation = {
                {type = "Toggle", EN = "Auto Collect Shooms", EN2 = "Teleport & collect shoom piles.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸à¹‡à¸š Shooms", TH2 = "à¸§à¸²à¸›à¹à¸¥à¸°à¹€à¸à¹‡à¸šà¸à¸­à¸‡ Shooms", VN1 = "Tá»± Ä‘á»™ng nháº·t Shooms", VN2 = "Dá»‹ch chuyá»ƒn vÃ  nháº·t Shooms.", Path = "Shooms", Indicator = "Auto Shooms", Callback = function(state)
                    if state then CoruTask.Handle("CoS-MainMove"); end;
                end};
                {type = "Toggle", EN = "Auto Collect Gacha Tokens", EN2 = "Collect nearby Gacha tokens.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹€à¸à¹‡à¸šà¹‚à¸—à¹€à¸„à¸™ Gacha", TH2 = "à¹€à¸à¹‡à¸šà¹‚à¸—à¹€à¸„à¸™ Gacha à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", VN1 = "Tá»± Ä‘á»™ng nháº·t Gacha Token", VN2 = "Tá»± Ä‘á»™ng nháº·t Gacha Token gáº§n Ä‘Ã³.", Path = "GachaTokens", Indicator = "Auto Tokens", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
                {type = "Button", EN = "Stream Map Entities (Once)", EN2 = "One-shot RequestStreamAroundAsync for unrendered foods & players.", TH1 = "à¹‚à¸«à¸¥à¸”à¹‚à¸«à¸™à¸”à¸­à¸²à¸«à¸²à¸£à¹à¸¥à¸°à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™", TH2 = "à¹‚à¸«à¸¥à¸”à¸•à¸³à¹à¸«à¸™à¹ˆà¸‡à¸­à¸²à¸«à¸²à¸£à¹à¸¥à¸°à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™à¸„à¸£à¸±à¹‰à¸‡à¹€à¸”à¸µà¸¢à¸§ (à¸¥à¸”à¸›à¸±à¸à¸«à¸²à¸šà¸±à¸„à¹‚à¸«à¸¥à¸”à¹à¸¡à¸ž)", VN1 = "Táº£i thá»±c thá»ƒ báº£n Ä‘á»“ (1 láº§n)", VN2 = "Táº£i má»™t láº§n cÃ¡c Ä‘iá»ƒm thá»©c Äƒn vÃ  ngÆ°á»i chÆ¡i chÆ°a render.", Callback = function()
                    tspawn(FarmLib.StreamEntitiesOnce);
                end};
                {type = "Space"}; {type = "Divider"}; {type = "Space"};
                {type = "Dropdown", EN = "Select Farm Food", EN2 = "Select food types to farm or donate.", TH1 = "à¹€à¸¥à¸·à¸­à¸à¸­à¸²à¸«à¸²à¸£à¸ªà¸³à¸«à¸£à¸±à¸šà¸Ÿà¸²à¸£à¹Œà¸¡", TH2 = "à¹€à¸¥à¸·à¸­à¸à¸›à¸£à¸°à¹€à¸ à¸—à¸­à¸²à¸«à¸²à¸£à¸—à¸µà¹ˆà¸ˆà¸°à¸Ÿà¸²à¸£à¹Œà¸¡à¸«à¸£à¸·à¸­à¹‚à¸”à¹€à¸™à¸—", VN1 = "Chá»n thá»©c Äƒn farm", VN2 = "Chá»n cÃ¡c loáº¡i thá»©c Äƒn Ä‘á»ƒ farm hoáº·c hiáº¿n táº¿.", Path = "Farm/SelectFood", Multi = true, Values = FarmFoodList};
                {type = "Toggle", EN = "Auto Farm Food", EN2 = "Grab selected food and drop at start position.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸Ÿà¸²à¸£à¹Œà¸¡à¸­à¸²à¸«à¸²à¸£", TH2 = "à¹€à¸à¹‡à¸šà¸­à¸²à¸«à¸²à¸£à¸—à¸µà¹ˆà¹€à¸¥à¸·à¸­à¸à¸¡à¸²à¸§à¸²à¸‡à¹„à¸§à¹‰à¸ˆà¸¸à¸”à¹€à¸£à¸´à¹ˆà¸¡à¸•à¹‰à¸™", VN1 = "Tá»± Ä‘á»™ng farm thá»©c Äƒn", VN2 = "Nháº·t thá»©c Äƒn Ä‘Ã£ chá»n vÃ  tháº£ táº¡i vá»‹ trÃ­ ban Ä‘áº§u.", Path = "Farm/AutoFarm", Indicator = "Auto Farm", Callback = function(state)
                    if state then CoruTask.Handle("CoS-MainMove"); end;
                end};
                {type = "Toggle", EN = "Auto Donate Shrine", EN2 = "Grab food and donate to available Warden Shrines.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¹‚à¸”à¹€à¸™à¸— Shrine", TH2 = "à¹€à¸à¹‡à¸šà¸­à¸²à¸«à¸²à¸£à¹„à¸›à¹‚à¸”à¹€à¸™à¸—à¸—à¸µà¹ˆ Shrine à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", VN1 = "Tá»± Ä‘á»™ng hiáº¿n táº¿ Shrine", VN2 = "Nháº·t thá»©c Äƒn vÃ  hiáº¿n táº¿ cho cÃ¡c Warden Shrine.", Path = "Farm/AutoDonateShrine", Indicator = "Auto Donate", Callback = function(state)
                    if state then CoruTask.Handle("CoS-MainMove"); end;
                end};
            };
            Combat = {
                {type = "Dropdown", EN = "Select Target", EN2 = "Select target for Damage Aura.", TH1 = "à¹€à¸¥à¸·à¸­à¸à¹€à¸›à¹‰à¸²à¸«à¸¡à¸²à¸¢", TH2 = "à¹€à¸¥à¸·à¸­à¸à¹€à¸›à¹‰à¸²à¸«à¸¡à¸²à¸¢à¸ªà¸³à¸«à¸£à¸±à¸šà¸”à¸²à¹€à¸¡à¸ˆà¸­à¸­à¸£à¹ˆà¸²", VN1 = "Chá»n má»¥c tiÃªu", VN2 = "Chá»n má»¥c tiÃªu cho Damage Aura.", Global = "TargetDropdown", Path = "DMGAura/SelectTarget", Values = {"All"}, RECall = {
                    EN = "Refresh"; TH1 = "à¸£à¸µà¹€à¸Ÿà¸£à¸Š"; VN1 = "LÃ m má»›i"; RECall = function()
                        local tbl = {"All"};
                        for _, plr in ipairs(Players:GetPlayers()) do
                            if plr ~= selff then tinsert(tbl, plr.Name); end;
                        end;
                        return tbl;
                    end;
                }};
                {type = "Slider", EN = "Damage Aura Range (Creatures)", EN2 = "Attack range for creatures.", TH1 = "à¸£à¸°à¸¢à¸°à¸”à¸²à¹€à¸¡à¸ˆà¸­à¸­à¸£à¹ˆà¸² (à¸ªà¸±à¸•à¸§à¹Œ)", TH2 = "à¸£à¸°à¸¢à¸°à¹‚à¸ˆà¸¡à¸•à¸µà¸ªà¸±à¸•à¸§à¹Œà¸£à¸­à¸šà¸•à¸±à¸§", VN1 = "Pháº¡m vi Damage Aura (Sinh váº­t)", VN2 = "Pháº¡m vi táº¥n cÃ´ng sinh váº­t.", Path = "DMGAura/CreatureRange", Value = {Min = 1, Max = 300}};
                {type = "Slider", EN = "Damage Aura Range (Resources)", EN2 = "Attack range for resources.", TH1 = "à¸£à¸°à¸¢à¸°à¸”à¸²à¹€à¸¡à¸ˆà¸­à¸­à¸£à¹ˆà¸² (à¸—à¸£à¸±à¸žà¸¢à¸²à¸à¸£)", TH2 = "à¸£à¸°à¸¢à¸°à¸•à¸µà¸—à¸£à¸±à¸žà¸¢à¸²à¸à¸£à¸£à¸­à¸šà¸•à¸±à¸§", VN1 = "Pháº¡m vi Damage Aura (TÃ i nguyÃªn)", VN2 = "Pháº¡m vi phÃ¡ tÃ i nguyÃªn.", Path = "DMGAura/ResourceRange", Value = {Min = 1, Max = 300}};
                {type = "Toggle", EN = "Damage Aura Creatures", EN2 = "Damage selected targets within range.", TH1 = "à¸”à¸²à¹€à¸¡à¸ˆà¸­à¸­à¸£à¹ˆà¸²à¸ªà¸±à¸•à¸§à¹Œ", TH2 = "à¸—à¸³à¸”à¸²à¹€à¸¡à¸ˆà¹ƒà¸ªà¹ˆà¹€à¸›à¹‰à¸²à¸«à¸¡à¸²à¸¢à¹ƒà¸™à¸£à¸°à¸¢à¸°", VN1 = "Damage Aura Sinh váº­t", VN2 = "GÃ¢y sÃ¡t thÆ°Æ¡ng má»¥c tiÃªu Ä‘Ã£ chá»n trong pháº¡m vi.", Path = "DMGAura/EnableCreatures", Indicator = "DMG Aura", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
                {type = "Toggle", EN = "Damage Aura Resources", EN2 = "Damage resources within range.", TH1 = "à¸”à¸²à¹€à¸¡à¸ˆà¸­à¸­à¸£à¹ˆà¸²à¸—à¸£à¸±à¸žà¸¢à¸²à¸à¸£", TH2 = "à¸—à¸³à¸”à¸²à¹€à¸¡à¸ˆà¹ƒà¸ªà¹ˆà¸—à¸£à¸±à¸žà¸¢à¸²à¸à¸£à¹ƒà¸™à¸£à¸°à¸¢à¸°", VN1 = "Damage Aura TÃ i nguyÃªn", VN2 = "GÃ¢y sÃ¡t thÆ°Æ¡ng tÃ i nguyÃªn trong pháº¡m vi.", Path = "DMGAura/EnableResources", Indicator = "Resource Aura", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
                {type = "Space"}; {type = "Divider"}; {type = "Space"};
                {type = "Slider", EN = "Escape Health %", EN2 = "HP % threshold to escape to sky.", TH1 = "% à¹€à¸¥à¸·à¸­à¸”à¸ªà¸³à¸«à¸£à¸±à¸šà¸«à¸™à¸µ", TH2 = "à¸§à¸²à¸›à¸«à¸™à¸µà¸‚à¸¶à¹‰à¸™à¸Ÿà¹‰à¸²à¹€à¸¡à¸·à¹ˆà¸­à¹€à¸¥à¸·à¸­à¸”à¸•à¹ˆà¸³à¸à¸§à¹ˆà¸² % à¸™à¸µà¹‰", VN1 = "% MÃ¡u thoÃ¡t hiá»ƒm", VN2 = "NgÆ°á»¡ng % mÃ¡u Ä‘á»ƒ dá»‹ch chuyá»ƒn lÃªn trá»i.", Path = "Death/Escape", Value = {Min = 1, Max = 100}};
                {type = "Slider", EN = "Return Health %", EN2 = "HP % threshold to return back.", TH1 = "% à¹€à¸¥à¸·à¸­à¸”à¸ªà¸³à¸«à¸£à¸±à¸šà¸à¸¥à¸±à¸š", TH2 = "à¸§à¸²à¸›à¸à¸¥à¸±à¸šà¹€à¸¡à¸·à¹ˆà¸­à¹€à¸¥à¸·à¸­à¸”à¸Ÿà¸·à¹‰à¸™à¹€à¸à¸´à¸™ % à¸™à¸µà¹‰", VN1 = "% MÃ¡u quay láº¡i", VN2 = "NgÆ°á»¡ng % mÃ¡u Ä‘á»ƒ quay vá» vá»‹ trÃ­ cÅ©.", Path = "Death/Return", Value = {Min = 1, Max = 100}};
                {type = "Toggle", EN = "Anti Death", EN2 = "Teleport to safety when low HP and return when healed.", TH1 = "à¸à¸±à¸™à¸•à¸²à¸¢", TH2 = "à¸§à¸²à¸›à¸«à¸™à¸µà¹€à¸¡à¸·à¹ˆà¸­à¹€à¸¥à¸·à¸­à¸”à¸•à¹ˆà¸³à¹à¸¥à¸°à¸à¸¥à¸±à¸šà¹€à¸¡à¸·à¹ˆà¸­à¹€à¸¥à¸·à¸­à¸”à¹€à¸•à¹‡à¸¡", VN1 = "Chá»‘ng cháº¿t", VN2 = "Dá»‹ch chuyá»ƒn lÃªn cao khi yáº¿u mÃ¡u vÃ  quay láº¡i khi há»“i.", Path = "Death/AntiDeath", Indicator = "Anti Death", Callback = function(state)
                    if state then
                        CoruTask.Handle("CoS-SafeNet");
                    elseif State.HealthSavedPosition then
                        Util.Tp(State.HealthSavedPosition);
                        State.HealthSavedPosition = nil;
                        State.HealthTargetPosition = nil;
                    end;
                end};
                {type = "Space"}; {type = "Divider"}; {type = "Space"};
                {type = "Toggle", EN = "Auto Farm Kills (Risky)", EN2 = "Teleport & kill players one by one (Bannable).", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸Ÿà¸²à¸£à¹Œà¸¡à¸„à¸´à¸¥ (à¹€à¸ªà¸µà¹ˆà¸¢à¸‡à¹à¸šà¸™)", TH2 = "à¸§à¸²à¸›à¹„à¸¥à¹ˆà¸•à¸µà¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™à¸—à¸µà¸¥à¸°à¸„à¸™ (à¹€à¸ªà¸µà¹ˆà¸¢à¸‡à¹‚à¸”à¸™à¹à¸šà¸™)", VN1 = "Tá»± Ä‘á»™ng farm Kill (Rá»§i ro)", VN2 = "Dá»‹ch chuyá»ƒn vÃ  háº¡ tá»«ng ngÆ°á»i chÆ¡i (CÃ³ thá»ƒ bá»‹ ban).", Path = "Kill/AutoKill", Indicator = "Auto Kill", Callback = function(state)
                    if state then CoruTask.Handle("CoS-MainMove"); end;
                end};
                {type = "Toggle", EN = "Auto Kill Everyone (Risky)", EN2 = "Damage everyone in the server.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸•à¸µà¸—à¸¸à¸à¸„à¸™ (à¹€à¸ªà¸µà¹ˆà¸¢à¸‡à¹à¸šà¸™)", TH2 = "à¸—à¸³à¸”à¸²à¹€à¸¡à¸ˆà¹ƒà¸ªà¹ˆà¸—à¸¸à¸à¸„à¸™à¹ƒà¸™à¹€à¸‹à¸´à¸£à¹Œà¸Ÿà¹€à¸§à¸­à¸£à¹Œ", VN1 = "ÄÃ¡nh táº¥t cáº£ má»i ngÆ°á»i (Rá»§i ro)", VN2 = "GÃ¢y sÃ¡t thÆ°Æ¡ng lÃªn toÃ n bá»™ ngÆ°á»i chÆ¡i.", Path = "Kill/AutoKillEveryone", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
                {type = "Toggle", EN = "Auto Destroy All Resources (Risky)", EN2 = "Damage all resources in the server.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸•à¸µà¸—à¸£à¸±à¸žà¸¢à¸²à¸à¸£à¸—à¸±à¹‰à¸‡à¸«à¸¡à¸” (à¹€à¸ªà¸µà¹ˆà¸¢à¸‡à¹à¸šà¸™)", TH2 = "à¸—à¸³à¸”à¸²à¹€à¸¡à¸ˆà¹ƒà¸ªà¹ˆà¸—à¸£à¸±à¸žà¸¢à¸²à¸à¸£à¸—à¸±à¹‰à¸‡à¸«à¸¡à¸”à¹ƒà¸™à¹à¸¡à¸ž", VN1 = "PhÃ¡ toÃ n bá»™ tÃ i nguyÃªn (Rá»§i ro)", VN2 = "GÃ¢y sÃ¡t thÆ°Æ¡ng lÃªn toÃ n bá»™ tÃ i nguyÃªn.", Path = "Kill/AutoDestroyResources", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
            };
            Teleport = {
                {type = "Toggle", EN = "Auto Teleport (Map)", EN2 = "Teleport automatically when you place a map pin.", TH1 = "à¸­à¸­à¹‚à¸•à¹‰à¸§à¸²à¸› (à¹à¸œà¸™à¸—à¸µà¹ˆ)", TH2 = "à¸§à¸²à¸›à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´à¹€à¸¡à¸·à¹ˆà¸­à¸›à¸±à¸à¸«à¸¡à¸¸à¸”à¸šà¸™à¹à¸œà¸™à¸—à¸µà¹ˆ", VN1 = "Tá»± Ä‘á»™ng dá»‹ch chuyá»ƒn (Báº£n Ä‘á»“)", VN2 = "Tá»± Ä‘á»™ng dá»‹ch chuyá»ƒn khi ghim trÃªn báº£n Ä‘á»“.", Path = "AutoTeleportMap", Indicator = "Auto TP Map"};
                {type = "Button", EN = "Teleport (Map Pin)", EN2 = "Teleport to the last pinned map location.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸ˆà¸¸à¸”à¸›à¸±à¸à¸«à¸¡à¸¸à¸”", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸¢à¸±à¸‡à¸ˆà¸¸à¸”à¸—à¸µà¹ˆà¸›à¸±à¸à¸«à¸¡à¸¸à¸”à¸¥à¹ˆà¸²à¸ªà¸¸à¸”", VN1 = "Dá»‹ch chuyá»ƒn (Ghim báº£n Ä‘á»“)", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n vá»‹ trÃ­ vá»«a ghim.", Callback = function()
                    if State.WayPos then Util.Tp(State.WayPos); end;
                end};
                {type = "Space"};
                {type = "Dropdown", EN = "Select Player", EN2 = "Select player to teleport to.", TH1 = "à¹€à¸¥à¸·à¸­à¸à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™", TH2 = "à¹€à¸¥à¸·à¸­à¸à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™à¸—à¸µà¹ˆà¸ˆà¸°à¸§à¸²à¸›à¹„à¸›à¸«à¸²", VN1 = "Chá»n ngÆ°á»i chÆ¡i", VN2 = "Chá»n ngÆ°á»i chÆ¡i Ä‘á»ƒ dá»‹ch chuyá»ƒn Ä‘áº¿n.", Path = "SelectPlayer", Values = {}, RECall = {
                    EN = "Refresh"; TH1 = "à¸£à¸µà¹€à¸Ÿà¸£à¸Š"; VN1 = "LÃ m má»›i"; RECall = function()
                        local tbl = {};
                        for _, plr in ipairs(Players:GetPlayers()) do
                            if plr ~= selff then tinsert(tbl, plr.Name); end;
                        end;
                        return tbl;
                    end;
                }};
                {type = "Button", EN = "Teleport To Player", EN2 = "Teleport to the selected player.", TH1 = "à¸§à¸²à¸›à¹„à¸›à¸«à¸²à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™", TH2 = "à¸§à¸²à¸›à¹„à¸›à¸«à¸²à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™à¸—à¸µà¹ˆà¹€à¸¥à¸·à¸­à¸à¹„à¸§à¹‰", VN1 = "Dá»‹ch chuyá»ƒn tá»›i ngÆ°á»i chÆ¡i", VN2 = "Dá»‹ch chuyá»ƒn Ä‘áº¿n ngÆ°á»i chÆ¡i Ä‘Ã£ chá»n.", Callback = function()
                    local targetName = Config.Teleport and Config.Teleport.SelectPlayer;
                    local targetPlr = targetName and Players:FindFirstChild(targetName);
                    if targetPlr and targetPlr.Character and targetPlr.Character.Parent then
                        Util.Tp(GetPivot(targetPlr.Character));
                    end;
                end};
            };
            ESPTab = {
                {type = "Toggle", EN = "Players ESP", EN2 = "Highlight players and their HP.", TH1 = "ESP à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™", TH2 = "à¹à¸ªà¸”à¸‡à¸•à¸³à¹à¸«à¸™à¹ˆà¸‡à¹à¸¥à¸°à¹€à¸¥à¸·à¸­à¸”à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™", VN1 = "ESP NgÆ°á»i chÆ¡i", VN2 = "Hiá»ƒn thá»‹ vá»‹ trÃ­ vÃ  mÃ¡u ngÆ°á»i chÆ¡i.", Path = "Enabled/Players", Indicator = "Players ESP", Callback = function(state)
                    if state then CoruTask.Handle("CoS-ESP"); else ESP.Visible("Players", false); end;
                end};
                {type = "Toggle", EN = "Foods ESP", EN2 = "Highlight food sources.", TH1 = "ESP à¸­à¸²à¸«à¸²à¸£", TH2 = "à¹à¸ªà¸”à¸‡à¸•à¸³à¹à¸«à¸™à¹ˆà¸‡à¸­à¸²à¸«à¸²à¸£", VN1 = "ESP Thá»©c Äƒn", VN2 = "Hiá»ƒn thá»‹ vá»‹ trÃ­ thá»©c Äƒn.", Path = "Enabled/Foods", Indicator = "Foods ESP", Callback = function(state)
                    if state then CoruTask.Handle("CoS-ESP"); else ESP.Visible("Foods", false); end;
                end};
                {type = "Toggle", EN = "Lakes ESP", EN2 = "Highlight drinkable water lakes.", TH1 = "ESP à¹à¸«à¸¥à¹ˆà¸‡à¸™à¹‰à¸³", TH2 = "à¹à¸ªà¸”à¸‡à¸•à¸³à¹à¸«à¸™à¹ˆà¸‡à¹à¸«à¸¥à¹ˆà¸‡à¸™à¹‰à¸³", VN1 = "ESP Há»“ nÆ°á»›c", VN2 = "Hiá»ƒn thá»‹ vá»‹ trÃ­ há»“ nÆ°á»›c.", Path = "Enabled/Lakes", Indicator = "Lakes ESP", Callback = function(state)
                    if state then CoruTask.Handle("CoS-ESP"); else ESP.Visible("Lakes", false); end;
                end};
                {type = "Toggle", EN = "NPCs ESP", EN2 = "Highlight alive NPCs.", TH1 = "ESP NPCs", TH2 = "à¹à¸ªà¸”à¸‡à¸•à¸³à¹à¸«à¸™à¹ˆà¸‡ NPC à¸—à¸µà¹ˆà¸¢à¸±à¸‡à¸¡à¸µà¸Šà¸µà¸§à¸´à¸•", VN1 = "ESP NPC", VN2 = "Hiá»ƒn thá»‹ NPC cÃ²n sá»‘ng.", Path = "Enabled/NPCs", Indicator = "NPCs ESP", Callback = function(state)
                    if state then CoruTask.Handle("CoS-ESP"); else ESP.Visible("NPCs", false); end;
                end};
                {type = "Toggle", EN = "Gacha Tokens ESP", EN2 = "Highlight Gacha tokens.", TH1 = "ESP à¹‚à¸—à¹€à¸„à¸™ Gacha", TH2 = "à¹à¸ªà¸”à¸‡à¸•à¸³à¹à¸«à¸™à¹ˆà¸‡à¹‚à¸—à¹€à¸„à¸™ Gacha", VN1 = "ESP Gacha Token", VN2 = "Hiá»ƒn thá»‹ vá»‹ trÃ­ Gacha Token.", Path = "Enabled/GachaTokens", Indicator = "Tokens ESP", Callback = function(state)
                    if state then CoruTask.Handle("CoS-ESP"); else ESP.Visible("GachaTokens", false); end;
                end};
                {type = "Space"};
                {type = "Button", EN = "Anti-AFK", EN2 = "Disable AFK kick.", TH1 = "à¸à¸±à¸™à¹‚à¸”à¸™à¹€à¸•à¸° AFK", TH2 = "à¸›à¸´à¸”à¸£à¸°à¸šà¸šà¹€à¸•à¸°à¹€à¸¡à¸·à¹ˆà¸­à¹„à¸¡à¹ˆà¸‚à¸¢à¸±à¸š", VN1 = "Chá»‘ng AFK", VN2 = "Táº¯t kick khi treo mÃ¡y.", Callback = Util.AntiAFK};
            };
            Core = {
                {Title = "General", EN = "General", TH1 = "à¸•à¸±à¹‰à¸‡à¸„à¹ˆà¸²à¸—à¸±à¹ˆà¸§à¹„à¸›", VN1 = "CÃ i Ä‘áº·t chung", Open = true, dat = {
                    {type = "Dropdown", EN = "Language", EN2 = "Switch UI display language", TH1 = "à¸ à¸²à¸©à¸²", TH2 = "à¹€à¸›à¸¥à¸µà¹ˆà¸¢à¸™à¸ à¸²à¸©à¸²à¸—à¸µà¹ˆà¹à¸ªà¸”à¸‡à¸šà¸™ UI", VN1 = "NgÃ´n ngá»¯", VN2 = "Chuyá»ƒn Ä‘á»•i ngÃ´n ngá»¯ hiá»ƒn thá»‹ giao diá»‡n", Values = {"English (US)", "Thai", "Vietnamese"}, Path = "Language", Callback = function(lang)
                        if Window and Window.SetLanguage then Window:SetLanguage(lang); end;
                    end};
                    {type = "Keybind", EN = "UI Toggle Key", EN2 = "Key to hide/show the menu.", TH1 = "à¸›à¸¸à¹ˆà¸¡à¹€à¸›à¸´à¸”/à¸›à¸´à¸”à¹€à¸¡à¸™à¸¹", TH2 = "à¸›à¸¸à¹ˆà¸¡à¸ªà¸³à¸«à¸£à¸±à¸šà¸‹à¹ˆà¸­à¸™à¸«à¸£à¸·à¸­à¹à¸ªà¸”à¸‡à¹€à¸¡à¸™à¸¹", VN1 = "PhÃ­m báº­t/táº¯t menu", VN2 = "PhÃ­m Ä‘á»ƒ áº©n hoáº·c hiá»‡n menu.", Path = "UIKeybind", Callback = function(key)
                        if Window and key and Enum.KeyCode[key] then Window:SetToggleKey(Enum.KeyCode[key]); end;
                    end};
                    {type = "Toggle", EN = "Streamer Mode", EN2 = "Hiding your name from CoreGuis", TH1 = "à¸ªà¸•à¸£à¸µà¸¡à¹€à¸¡à¸­à¸£à¹Œà¹‚à¸«à¸¡à¸”", TH2 = "à¸‹à¹ˆà¸­à¸™à¸Šà¸·à¹ˆà¸­à¸ˆà¸²à¸ CoreGuis", VN1 = "Cháº¿ Ä‘á»™ Streamer", VN2 = "áº¨n tÃªn cá»§a báº¡n khá»i CoreGuis", Path = "StreamerMode", Indicator = "Streamer Mode", Callback = function(state)
                        SetStreamerMode(state);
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
                {Title = "Players",      EN = "Players",      TH1 = "à¸œà¸¹à¹‰à¹€à¸¥à¹ˆà¸™",     VN1 = "NgÆ°á»i chÆ¡i",  Class = "Players",     Pointer = "ESP", TextPath = "Players/ShowText",     SizePath = "Players/TextSize",     ScalePath = "Players/TextScale",     ColorPath = "Players/TextColor",     DefaultColor = NodeColors.Players,     Open = true};
                {Title = "Foods",        EN = "Foods",        TH1 = "à¸­à¸²à¸«à¸²à¸£",      VN1 = "Thá»©c Äƒn",     Class = "Foods",       Pointer = "ESP", TextPath = "Foods/ShowText",       SizePath = "Foods/TextSize",       ScalePath = "Foods/TextScale",       ColorPath = "Foods/TextColor",       DefaultColor = NodeColors.Foods,       Open = false};
                {Title = "Lakes",        EN = "Lakes",        TH1 = "à¹à¸«à¸¥à¹ˆà¸‡à¸™à¹‰à¸³",   VN1 = "Há»“ nÆ°á»›c",     Class = "Lakes",       Pointer = "ESP", TextPath = "Lakes/ShowText",       SizePath = "Lakes/TextSize",       ScalePath = "Lakes/TextScale",       ColorPath = "Lakes/TextColor",       DefaultColor = NodeColors.Lakes,       Open = false};
                {Title = "NPCs",         EN = "NPCs",         TH1 = "NPCs",       VN1 = "NPC",         Class = "NPCs",        Pointer = "ESP", TextPath = "NPCs/ShowText",        SizePath = "NPCs/TextSize",        ScalePath = "NPCs/TextScale",        ColorPath = "NPCs/TextColor",        DefaultColor = NodeColors.NPCs,        Open = false};
                {Title = "Gacha Tokens", EN = "Gacha Tokens", TH1 = "à¹‚à¸—à¹€à¸„à¸™ Gacha", VN1 = "Gacha Token", Class = "GachaTokens", Pointer = "ESP", TextPath = "GachaTokens/ShowText", SizePath = "GachaTokens/TextSize", ScalePath = "GachaTokens/TextScale", ColorPath = "GachaTokens/TextColor", DefaultColor = NodeColors.GachaTokens, Open = false};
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

            Config.Creature = Config.Creature or {};
            Config.Creature.Life = Config.Creature.Life or {};
            if Config.Creature.Life.SelectFood == nil then Config.Creature.Life.SelectFood = "Grass"; end;
            if Config.Creature.Life.AutoEat == nil then Config.Creature.Life.AutoEat = false; end;
            if Config.Creature.Life.AutoDrink == nil then Config.Creature.Life.AutoDrink = false; end;
            Config.Creature.Stats = Config.Creature.Stats or {};
            if Config.Creature.Stats.InfStamina == nil then Config.Creature.Stats.InfStamina = false; end;
            if Config.Creature.Stats.InfOxygen == nil then Config.Creature.Stats.InfOxygen = false; end;
            if Config.Creature.Stats.InfCharge == nil then Config.Creature.Stats.InfCharge = false; end;
            if Config.Creature.Stats.InfMoisture == nil then Config.Creature.Stats.InfMoisture = false; end;
            Config.Creature.Godmode = Config.Creature.Godmode or {};
            if Config.Creature.Godmode.AdminImmunity == nil then Config.Creature.Godmode.AdminImmunity = false; end;
            Config.Creature.Mood = Config.Creature.Mood or {};
            if Config.Creature.Mood.Cower == nil then Config.Creature.Mood.Cower = false; end;
            if Config.Creature.Mood.Aggressive == nil then Config.Creature.Mood.Aggressive = false; end;
            if Config.Creature.Mood.HideScent == nil then Config.Creature.Mood.HideScent = false; end;

            Config.Automation = Config.Automation or {};
            if Config.Automation.Shooms == nil then Config.Automation.Shooms = false; end;
            if Config.Automation.GachaTokens == nil then Config.Automation.GachaTokens = false; end;
            Config.Automation.Farm = Config.Automation.Farm or {};
            if Config.Automation.Farm.SelectFood == nil then Config.Automation.Farm.SelectFood = {"Carcass", "Fruit", "Seaweed", "Grapes"}; end;
            if Config.Automation.Farm.AutoFarm == nil then Config.Automation.Farm.AutoFarm = false; end;
            if Config.Automation.Farm.AutoDonateShrine == nil then Config.Automation.Farm.AutoDonateShrine = false; end;

            Config.Combat = Config.Combat or {};
            Config.Combat.DMGAura = Config.Combat.DMGAura or {};
            if Config.Combat.DMGAura.SelectTarget == nil then Config.Combat.DMGAura.SelectTarget = "All"; end;
            if Config.Combat.DMGAura.CreatureRange == nil then Config.Combat.DMGAura.CreatureRange = 100; end;
            if Config.Combat.DMGAura.ResourceRange == nil then Config.Combat.DMGAura.ResourceRange = 100; end;
            if Config.Combat.DMGAura.EnableCreatures == nil then Config.Combat.DMGAura.EnableCreatures = false; end;
            if Config.Combat.DMGAura.EnableResources == nil then Config.Combat.DMGAura.EnableResources = false; end;
            Config.Combat.Death = Config.Combat.Death or {};
            if Config.Combat.Death.Escape == nil then Config.Combat.Death.Escape = 30; end;
            if Config.Combat.Death.Return == nil then Config.Combat.Death.Return = 80; end;
            if Config.Combat.Death.AntiDeath == nil then Config.Combat.Death.AntiDeath = false; end;
            Config.Combat.Kill = Config.Combat.Kill or {};
            if Config.Combat.Kill.AutoKill == nil then Config.Combat.Kill.AutoKill = false; end;
            if Config.Combat.Kill.AutoKillEveryone == nil then Config.Combat.Kill.AutoKillEveryone = false; end;
            if Config.Combat.Kill.AutoDestroyResources == nil then Config.Combat.Kill.AutoDestroyResources = false; end;

            Config.Teleport = Config.Teleport or {};
            if Config.Teleport.AutoTeleportMap == nil then Config.Teleport.AutoTeleportMap = false; end;

            Config.ESP = Config.ESP or {};
            if Config.ESP.Mode == nil then Config.ESP.Mode = (Config.Loader and Config.Loader.ESPMode) or "Box"; end;
            Config.ESP.Enabled = Config.ESP.Enabled or {};
            if Config.ESP.Enabled.Players == nil then Config.ESP.Enabled.Players = false; end;
            if Config.ESP.Enabled.Foods == nil then Config.ESP.Enabled.Foods = false; end;
            if Config.ESP.Enabled.Lakes == nil then Config.ESP.Enabled.Lakes = false; end;
            if Config.ESP.Enabled.NPCs == nil then Config.ESP.Enabled.NPCs = false; end;
            if Config.ESP.Enabled.GachaTokens == nil then Config.ESP.Enabled.GachaTokens = false; end;
            ESP:InitConfig(AutoData.ESPCustom);
            ESP.Method(Config.ESP.Mode);

            Client:InitConfig();
            if Config.Client.NoRender == nil then Config.Client.NoRender = false; end;
            if Config.Client.Gravity == nil then Config.Client.Gravity = origGravity; end;
            Quest:InitConfig();
            CoSMas:InitConfig();
        end;

        local LSecureUI = function()
            Windy = WindyLib(); GG.Windy = Windy;
            Windy:SetAttachRoot(Config);

            Window = Windy:CreateWindow({
                Title = "Creatures of Sonaria";
                Author = "-# TTJYStudioERA@1831550657#1.5 #-";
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
                Welcome = Window:Tab({Title = "Welcome", Icon = "smile"});
                VClients = Window:Section({Title = "Players", Icon = "layers", Opened = false});
                VAutomation = Window:Section({Title = "Automations", Icon = "layers", Opened = false});
                VEvents = Window:Section({Title = "Events", Icon = "sparkles", Opened = false});
                LastDiv = Window:Divider();
                VSettings = Window:Section({Title = "Settings", Icon = "layers", Opened = false});
            };

            local VClients = {
                Client = Tabs.VClients:Tab({Title = "Client", Icon = "user"});
                Creature = Tabs.VClients:Tab({Title = "Creature", Icon = "flame"});
            };

            local VAutomations = {
                Farming = Tabs.VAutomation:Tab({Title = "Farming", Icon = "sprout"});
                Combat = Tabs.VAutomation:Tab({Title = "Combat", Icon = "swords"});
                AutoQuest = Tabs.VAutomation:Tab({Title = "Auto Quest", Icon = "scroll-text"});
                AFKFarm = Tabs.VAutomation:Tab({Title = "AFK Farm", Icon = "user-round-check"});
                Teleport = Tabs.VAutomation:Tab({Title = "Teleport", Icon = "map-pin"});
                ESP = Tabs.VAutomation:Tab({Title = "ESP", Icon = "eye"});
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
            Windy:CreateComponent(VClients.Creature, AutoData.Creature, "Creature");
            Windy:CreateComponent(VAutomations.Farming, AutoData.Automation, "Automation");
            Windy:CreateComponent(VAutomations.Combat, AutoData.Combat, "Combat");
            Windy:CreateComponent(VAutomations.AutoQuest, Quest.AutoData, "AutoQuest");
            Windy:CreateComponent(VAutomations.Teleport, AutoData.Teleport, "Teleport");
            Windy:CreateComponent(VAutomations.ESP, AutoData.ESPTab, "ESP");
            Windy:CreateComponent(VEvents.Christmas, CoSMas.AutoData, "Christmas");
            Windy:CreateGroupComponent(VSettings.CoreBHVR, {AutoData.Core[1]}, "Core");
            Windy:CreateGroupComponent(VSettings.CoreBHVR, {AutoData.Core[2]});
            Windy:CreateGroupComponent(VSettings.ESPBHVR, AutoData.ESP, "ESP");
            ESP:DynamicU(Windy, VSettings.ESPBHVR, AutoData.ESPCustom);
            Windy:CreateGroupComponent(VSettings.UIBHVR, {AutoData.UI[1]}, "UI");
            Windy:CreateGroupComponent(VSettings.UIBHVR, {AutoData.UI[2]}, "UI");
            Windy:CreateGroupComponent(VSettings.UIBHVR, {AutoData.UI[3]}, "UI");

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
            if GG._COS_Cleanup then
                pcall(GG._COS_Cleanup);
                GG._COS_Cleanup = nil;
                twait(0.15);
            end;
            if Window then
                local oldWin = Window;
                Window = nil; Windy = nil;
                CoruTask.CoreDestroyed = true;
                Client:Cleanup();
                if not oldWin.Destroyed and oldWin.Destroy then
                    oldWin:Destroy();
                end;
                twait(0.15);
            end;
            CoruTask.CoreDestroyed = nil;
            GG._COS_Cleanup = function()
                CoruTask.CoreDestroyed = true;
                Client:Cleanup();
                local oldWin = Window;
                Window = nil; Windy = nil;
                if oldWin and not oldWin.Destroyed and oldWin.Destroy then
                    pcall(function() oldWin:Destroy(); end);
                end;
            end;
            LSecureConfig(); LSecureUI();
            SetStreamerMode(Config.Core.StreamerMode);
            Util.WaitForSync();
            Util.InitSonar();
            Util.InitNodes();
            Util.ShrineValidate();
            Util.InitHooks();
            Client:Start(Windy);
            Workspace.Gravity = Config.Client.Gravity or origGravity;
            if Config.Client.NoRender then
                RunService:Set3dRenderingEnabled(false);
                local cam = Workspace.CurrentCamera;
                if cam then cam.CameraSubject = VoidPart; end;
            end;
            Quest:Bind({Util = Util, RE = RE, Mods = Mods, Nodes = Nodes, State = State});
            CoSMas:Bind({Util = Util, RE = RE, Mods = Mods, Nodes = Nodes, State = State});
            if Client.Char and Client.Char.Parent then
                Util.AttachCharacter(Client.Char);
            end;
            local life = Config.Creature and Config.Creature.Life;
            if isAnyAutomation() or (life and (life.AutoEat or life.AutoDrink)) or (Config.Combat and Config.Combat.Kill and Config.Combat.Kill.AutoKill) then
                CoruTask.Handle("CoS-MainMove");
            end;
            if Config.Combat and Config.Combat.Death and Config.Combat.Death.AntiDeath then
                CoruTask.Handle("CoS-SafeNet");
            end;
            if isAnyCreature() or isAnyCombat() or (Config.Automation and Config.Automation.GachaTokens) then
                CoruTask.Handle("CoS-Passive");
            end;
            if isAnyESP() then
                CoruTask.Handle("CoS-ESP");
            end;
            if Config.AutoQuest and (Config.AutoQuest.Enabled or Config.AutoQuest.AutoSkipTutorial) and rxsa==201 then
                CoruTask.Handle("CoS-Quest");
            end;
            if CoSMas.IsActive() then
                CoruTask.Handle("CoSMas-Loop");
            end;

            if GG.LoadingSignal then GG.LoadingSignal:Fire(100); end;
        end;

        GG.LSecureLoad = LSecureLoad;
        return LSecureLoad;
    end;
};