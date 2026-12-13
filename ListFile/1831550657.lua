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
        local CoruLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Coru.lua", "Coru.lua", "TTJYStudioERA@Coru#1.0");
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
                {type = "Button", EN = "No Fog", EN2 = "Remove fog and atmosphere.", TH1 = "ปิดหมอก", TH2 = "ลบหมอกและบรรยากาศ", VN1 = "Tắt sương mù", VN2 = "Xóa sương mù và hiệu ứng khí quyển.", Callback = function()
                    for _, v in ipairs(Lighting:GetDescendants()) do
                        if v:IsA("Atmosphere") then
                            v:Destroy();
                        end;
                    end;
                    Lighting.FogEnd = 100000;
                end};
                {type = "Toggle", EN = "No Render", EN2 = "Change camera subject and disable 3D rendering.", TH1 = "ปิดการ Render", TH2 = "เปลี่ยนกล้องและปิดการ Render 3D", VN1 = "Tắt Render", VN2 = "Đổi camera và tắt kết xuất 3D.", Path = "NoRender", Indicator = "No Render", Callback = function(state)
                    RunService:Set3dRenderingEnabled(not state);
                    local cam = Workspace.CurrentCamera;
                    if cam then
                        cam.CameraSubject = state and VoidPart or (FindFirstChild(cam, "CameraPart") or (Client.Root and Client.Root.Parent and Client.Root) or nil);
                    end;
                end};
                {type = "Toggle", EN = "Full Bright", EN2 = "Make the game brighter and easier to see.", TH1 = "แมพสว่าง", TH2 = "ทำให้แมพสว่างขึ้นและมองเห็นง่ายขึ้น", VN1 = "Sáng toàn map", VN2 = "Làm bản đồ sáng hơn và dễ nhìn hơn.", Path = "FullBright", Indicator = "Full Bright", Callback = function(state)
                    Client.Actions.ApplyFullBright(state);
                end};
                {type = "Toggle", EN = "Float", EN2 = "Make your creature float in the air.", TH1 = "ลอย", TH2 = "ทำให้ตัวละครเดินบนอากาศได้", VN1 = "Đi trên không", VN2 = "Giúp sinh vật lơ lửng trên không.", Path = "Float", Indicator = "Float", Callback = function(state)
                    if not state then Client.FloatPart.Parent = nil; end;
                end};
                {type = "Space"}; {type = "Divider"}; {type = "Space"};
                {type = "Slider", EN = "Teleport Walk Speed", EN2 = "Change the speed of teleport walk.", TH1 = "ความเร็วในการเดินแบบวาร์ป", TH2 = "ปรับความเร็วในการเดินแบบวาร์ป", VN1 = "Tốc độ Teleport Walk", VN2 = "Điều chỉnh tốc độ đi bộ dịch chuyển.", Value = {Min = 1, Max = 50}, Path = "TeleportWalkSpeed"};
                {type = "Toggle", EN = "Enable Teleport Walk", EN2 = "Enable teleport walk for creature.", TH1 = "เปิดใช้งานเดินแบบวาร์ป", TH2 = "เปิดใช้งานเดินโดยการวาร์ปไปเรื่อยๆ", VN1 = "Bật Teleport Walk", VN2 = "Bật đi bộ dịch chuyển cho sinh vật.", Path = "EnableTeleportWalk", Indicator = "Teleport Walk"};
                {type = "Slider", EN = "Gravity", EN2 = "Change the workspace gravity.", TH1 = "แรงโน้มถ่วง", TH2 = "ปรับแรงโน้มถ่วงของแมพ", VN1 = "Trọng lực", VN2 = "Thay đổi trọng lực của thế giới.", Value = {Min = 0, Max = 192.8}, Step = 0.4, Path = "Gravity", Callback = function(value)
                    Workspace.Gravity = value;
                end};
            };
            Creature = {
                {type = "Dropdown", EN = "Select Food", EN2 = "Select food type to auto eat.", TH1 = "เลือกอาหาร", TH2 = "เลือกประเภทอาหารที่จะกิน", VN1 = "Chọn thức ăn", VN2 = "Chọn loại thức ăn để tự động ăn.", Path = "Life/SelectFood", Values = FoodList};
                {type = "Toggle", EN = "Auto Eat", EN2 = "Teleport & eat selected food when hungry.", TH1 = "ออโต้กิน", TH2 = "วาปและกินอาหารอัตโนมัติ", VN1 = "Tự động ăn", VN2 = "Dịch chuyển và ăn thức ăn đã chọn khi đói.", Path = "Life/AutoEat", Indicator = "Auto Eat", Callback = function(state)
                    if state then CoruTask.Handle("CoS-MainMove"); end;
                end};
                {type = "Toggle", EN = "Auto Drink", EN2 = "Drink water from the nearest lake automatically.", TH1 = "ออโต้ดื่มน้ำ", TH2 = "ดื่มน้ำอัตโนมัติ", VN1 = "Tự động uống nước", VN2 = "Tự động uống nước từ hồ gần nhất.", Path = "Life/AutoDrink", Indicator = "Auto Drink", Callback = function(state)
                    if state then CoruTask.Handle("CoS-MainMove"); end;
                end};
                {type = "Space"}; {type = "Divider"}; {type = "Space"};
                {type = "Toggle", EN = "Infinite Stamina", EN2 = "Prevent stamina loss.", TH1 = "สตามิน่าไม่จำกัด", TH2 = "ป้องกันการลดของสตามิน่า", VN1 = "Thể lực vô hạn", VN2 = "Ngăn không cho thể lực bị giảm.", Path = "Stats/InfStamina", Indicator = "Inf Stamina"};
                {type = "Toggle", EN = "Infinite Oxygen", EN2 = "Prevent drowning underwater.", TH1 = "ออกซิเจนไม่จำกัด", TH2 = "หายใจใต้น้ำได้ไม่จำกัด", VN1 = "Oxy vô hạn", VN2 = "Ngăn chết đuối dưới nước.", Path = "Stats/InfOxygen", Indicator = "Inf Oxygen"};
                {type = "Toggle", EN = "Infinite Charge", EN2 = "Prevent charge depletion.", TH1 = "ชาร์จไม่จำกัด", TH2 = "ป้องกันการลดของชาร์จ", VN1 = "Năng lượng vô hạn", VN2 = "Ngăn không cho thanh Charge bị giảm.", Path = "Stats/InfCharge", Indicator = "Inf Charge"};
                {type = "Toggle", EN = "Infinite Moisture", EN2 = "Prevent moisture loss.", TH1 = "ความชื้นไม่จำกัด", TH2 = "ป้องกันการลดของความชื้น", VN1 = "Độ ẩm vô hạn", VN2 = "Ngăn không cho độ ẩm bị giảm.", Path = "Stats/InfMoisture", Indicator = "Inf Moisture"};
                {type = "Space"}; {type = "Divider"}; {type = "Space"};
                {type = "Toggle", EN = "Admin Buff (Godmode)", EN2 = "Apply AdminImmunity attribute.", TH1 = "อมตะ (Admin Buff)", TH2 = "เปิดใช้งานบัพอมตะ", VN1 = "Bất tử (Admin Buff)", VN2 = "Áp dụng thuộc tính miễn nhiễm sát thương.", Path = "Godmode/AdminImmunity", Indicator = "Godmode", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
                {type = "Toggle", EN = "Auto Cower", EN2 = "Keep Cower mood active.", TH1 = "ออโต้ Cower", TH2 = "คงสถานะ Cower ตลอดเวลา", VN1 = "Tự động Cower", VN2 = "Luôn giữ trạng thái Cower.", Path = "Mood/Cower", Indicator = "Auto Cower", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
                {type = "Toggle", EN = "Auto Aggressive", EN2 = "Keep Aggression mood active.", TH1 = "ออโต้ Aggressive", TH2 = "คงสถานะ Aggressive ตลอดเวลา", VN1 = "Tự động Aggressive", VN2 = "Luôn giữ trạng thái Aggressive.", Path = "Mood/Aggressive", Indicator = "Auto Aggressive", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
                {type = "Toggle", EN = "Auto Hide Scent", EN2 = "Keep HideScent buff active.", TH1 = "ออโต้ซ่อนกลิ่น", TH2 = "เปิดบัพซ่อนกลิ่นอัตโนมัติ", VN1 = "Tự động ẩn mùi", VN2 = "Luôn giữ hiệu ứng ẩn mùi.", Path = "Mood/HideScent", Indicator = "Hide Scent", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
            };
            Automation = {
                {type = "Toggle", EN = "Auto Collect Shooms", EN2 = "Teleport & collect shoom piles.", TH1 = "ออโต้เก็บ Shooms", TH2 = "วาปและเก็บกอง Shooms", VN1 = "Tự động nhặt Shooms", VN2 = "Dịch chuyển và nhặt Shooms.", Path = "Shooms", Indicator = "Auto Shooms", Callback = function(state)
                    if state then CoruTask.Handle("CoS-MainMove"); end;
                end};
                {type = "Toggle", EN = "Auto Collect Gacha Tokens", EN2 = "Collect nearby Gacha tokens.", TH1 = "ออโต้เก็บโทเคน Gacha", TH2 = "เก็บโทเคน Gacha อัตโนมัติ", VN1 = "Tự động nhặt Gacha Token", VN2 = "Tự động nhặt Gacha Token gần đó.", Path = "GachaTokens", Indicator = "Auto Tokens", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
                {type = "Button", EN = "Stream Map Entities (Once)", EN2 = "One-shot RequestStreamAroundAsync for unrendered foods & players.", TH1 = "โหลดโหนดอาหารและผู้เล่น", TH2 = "โหลดตำแหน่งอาหารและผู้เล่นครั้งเดียว (ลดปัญหาบัคโหลดแมพ)", VN1 = "Tải thực thể bản đồ (1 lần)", VN2 = "Tải một lần các điểm thức ăn và người chơi chưa render.", Callback = function()
                    tspawn(FarmLib.StreamEntitiesOnce);
                end};
                {type = "Space"}; {type = "Divider"}; {type = "Space"};
                {type = "Dropdown", EN = "Select Farm Food", EN2 = "Select food types to farm or donate.", TH1 = "เลือกอาหารสำหรับฟาร์ม", TH2 = "เลือกประเภทอาหารที่จะฟาร์มหรือโดเนท", VN1 = "Chọn thức ăn farm", VN2 = "Chọn các loại thức ăn để farm hoặc hiến tế.", Path = "Farm/SelectFood", Multi = true, Values = FarmFoodList};
                {type = "Toggle", EN = "Auto Farm Food", EN2 = "Grab selected food and drop at start position.", TH1 = "ออโต้ฟาร์มอาหาร", TH2 = "เก็บอาหารที่เลือกมาวางไว้จุดเริ่มต้น", VN1 = "Tự động farm thức ăn", VN2 = "Nhặt thức ăn đã chọn và thả tại vị trí ban đầu.", Path = "Farm/AutoFarm", Indicator = "Auto Farm", Callback = function(state)
                    if state then CoruTask.Handle("CoS-MainMove"); end;
                end};
                {type = "Toggle", EN = "Auto Donate Shrine", EN2 = "Grab food and donate to available Warden Shrines.", TH1 = "ออโต้โดเนท Shrine", TH2 = "เก็บอาหารไปโดเนทที่ Shrine อัตโนมัติ", VN1 = "Tự động hiến tế Shrine", VN2 = "Nhặt thức ăn và hiến tế cho các Warden Shrine.", Path = "Farm/AutoDonateShrine", Indicator = "Auto Donate", Callback = function(state)
                    if state then CoruTask.Handle("CoS-MainMove"); end;
                end};
            };
            Combat = {
                {type = "Dropdown", EN = "Select Target", EN2 = "Select target for Damage Aura.", TH1 = "เลือกเป้าหมาย", TH2 = "เลือกเป้าหมายสำหรับดาเมจออร่า", VN1 = "Chọn mục tiêu", VN2 = "Chọn mục tiêu cho Damage Aura.", Global = "TargetDropdown", Path = "DMGAura/SelectTarget", Values = {"All"}, RECall = {
                    EN = "Refresh"; TH1 = "รีเฟรช"; VN1 = "Làm mới"; RECall = function()
                        local tbl = {"All"};
                        for _, plr in ipairs(Players:GetPlayers()) do
                            if plr ~= selff then tinsert(tbl, plr.Name); end;
                        end;
                        return tbl;
                    end;
                }};
                {type = "Slider", EN = "Damage Aura Range (Creatures)", EN2 = "Attack range for creatures.", TH1 = "ระยะดาเมจออร่า (สัตว์)", TH2 = "ระยะโจมตีสัตว์รอบตัว", VN1 = "Phạm vi Damage Aura (Sinh vật)", VN2 = "Phạm vi tấn công sinh vật.", Path = "DMGAura/CreatureRange", Value = {Min = 1, Max = 300}};
                {type = "Slider", EN = "Damage Aura Range (Resources)", EN2 = "Attack range for resources.", TH1 = "ระยะดาเมจออร่า (ทรัพยากร)", TH2 = "ระยะตีทรัพยากรรอบตัว", VN1 = "Phạm vi Damage Aura (Tài nguyên)", VN2 = "Phạm vi phá tài nguyên.", Path = "DMGAura/ResourceRange", Value = {Min = 1, Max = 300}};
                {type = "Toggle", EN = "Damage Aura Creatures", EN2 = "Damage selected targets within range.", TH1 = "ดาเมจออร่าสัตว์", TH2 = "ทำดาเมจใส่เป้าหมายในระยะ", VN1 = "Damage Aura Sinh vật", VN2 = "Gây sát thương mục tiêu đã chọn trong phạm vi.", Path = "DMGAura/EnableCreatures", Indicator = "DMG Aura", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
                {type = "Toggle", EN = "Damage Aura Resources", EN2 = "Damage resources within range.", TH1 = "ดาเมจออร่าทรัพยากร", TH2 = "ทำดาเมจใส่ทรัพยากรในระยะ", VN1 = "Damage Aura Tài nguyên", VN2 = "Gây sát thương tài nguyên trong phạm vi.", Path = "DMGAura/EnableResources", Indicator = "Resource Aura", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
                {type = "Space"}; {type = "Divider"}; {type = "Space"};
                {type = "Slider", EN = "Escape Health %", EN2 = "HP % threshold to escape to sky.", TH1 = "% เลือดสำหรับหนี", TH2 = "วาปหนีขึ้นฟ้าเมื่อเลือดต่ำกว่า % นี้", VN1 = "% Máu thoát hiểm", VN2 = "Ngưỡng % máu để dịch chuyển lên trời.", Path = "Death/Escape", Value = {Min = 1, Max = 100}};
                {type = "Slider", EN = "Return Health %", EN2 = "HP % threshold to return back.", TH1 = "% เลือดสำหรับกลับ", TH2 = "วาปกลับเมื่อเลือดฟื้นเกิน % นี้", VN1 = "% Máu quay lại", VN2 = "Ngưỡng % máu để quay về vị trí cũ.", Path = "Death/Return", Value = {Min = 1, Max = 100}};
                {type = "Toggle", EN = "Anti Death", EN2 = "Teleport to safety when low HP and return when healed.", TH1 = "กันตาย", TH2 = "วาปหนีเมื่อเลือดต่ำและกลับเมื่อเลือดเต็ม", VN1 = "Chống chết", VN2 = "Dịch chuyển lên cao khi yếu máu và quay lại khi hồi.", Path = "Death/AntiDeath", Indicator = "Anti Death", Callback = function(state)
                    if state then
                        CoruTask.Handle("CoS-SafeNet");
                    elseif State.HealthSavedPosition then
                        Util.Tp(State.HealthSavedPosition);
                        State.HealthSavedPosition = nil;
                        State.HealthTargetPosition = nil;
                    end;
                end};
                {type = "Space"}; {type = "Divider"}; {type = "Space"};
                {type = "Toggle", EN = "Auto Farm Kills (Risky)", EN2 = "Teleport & kill players one by one (Bannable).", TH1 = "ออโต้ฟาร์มคิล (เสี่ยงแบน)", TH2 = "วาปไล่ตีผู้เล่นทีละคน (เสี่ยงโดนแบน)", VN1 = "Tự động farm Kill (Rủi ro)", VN2 = "Dịch chuyển và hạ từng người chơi (Có thể bị ban).", Path = "Kill/AutoKill", Indicator = "Auto Kill", Callback = function(state)
                    if state then CoruTask.Handle("CoS-MainMove"); end;
                end};
                {type = "Toggle", EN = "Auto Kill Everyone (Risky)", EN2 = "Damage everyone in the server.", TH1 = "ออโต้ตีทุกคน (เสี่ยงแบน)", TH2 = "ทำดาเมจใส่ทุกคนในเซิร์ฟเวอร์", VN1 = "Đánh tất cả mọi người (Rủi ro)", VN2 = "Gây sát thương lên toàn bộ người chơi.", Path = "Kill/AutoKillEveryone", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
                {type = "Toggle", EN = "Auto Destroy All Resources (Risky)", EN2 = "Damage all resources in the server.", TH1 = "ออโต้ตีทรัพยากรทั้งหมด (เสี่ยงแบน)", TH2 = "ทำดาเมจใส่ทรัพยากรทั้งหมดในแมพ", VN1 = "Phá toàn bộ tài nguyên (Rủi ro)", VN2 = "Gây sát thương lên toàn bộ tài nguyên.", Path = "Kill/AutoDestroyResources", Callback = function(state)
                    if state then CoruTask.Handle("CoS-Passive"); end;
                end};
            };
            Teleport = {
                {type = "Toggle", EN = "Auto Teleport (Map)", EN2 = "Teleport automatically when you place a map pin.", TH1 = "ออโต้วาป (แผนที่)", TH2 = "วาปอัตโนมัติเมื่อปักหมุดบนแผนที่", VN1 = "Tự động dịch chuyển (Bản đồ)", VN2 = "Tự động dịch chuyển khi ghim trên bản đồ.", Path = "AutoTeleportMap", Indicator = "Auto TP Map"};
                {type = "Button", EN = "Teleport (Map Pin)", EN2 = "Teleport to the last pinned map location.", TH1 = "วาปไปจุดปักหมุด", TH2 = "วาปไปยังจุดที่ปักหมุดล่าสุด", VN1 = "Dịch chuyển (Ghim bản đồ)", VN2 = "Dịch chuyển đến vị trí vừa ghim.", Callback = function()
                    if State.WayPos then Util.Tp(State.WayPos); end;
                end};
                {type = "Space"};
                {type = "Dropdown", EN = "Select Player", EN2 = "Select player to teleport to.", TH1 = "เลือกผู้เล่น", TH2 = "เลือกผู้เล่นที่จะวาปไปหา", VN1 = "Chọn người chơi", VN2 = "Chọn người chơi để dịch chuyển đến.", Path = "SelectPlayer", Values = {}, RECall = {
                    EN = "Refresh"; TH1 = "รีเฟรช"; VN1 = "Làm mới"; RECall = function()
                        local tbl = {};
                        for _, plr in ipairs(Players:GetPlayers()) do
                            if plr ~= selff then tinsert(tbl, plr.Name); end;
                        end;
                        return tbl;
                    end;
                }};
                {type = "Button", EN = "Teleport To Player", EN2 = "Teleport to the selected player.", TH1 = "วาปไปหาผู้เล่น", TH2 = "วาปไปหาผู้เล่นที่เลือกไว้", VN1 = "Dịch chuyển tới người chơi", VN2 = "Dịch chuyển đến người chơi đã chọn.", Callback = function()
                    local targetName = Config.Teleport and Config.Teleport.SelectPlayer;
                    local targetPlr = targetName and Players:FindFirstChild(targetName);
                    if targetPlr and targetPlr.Character and targetPlr.Character.Parent then
                        Util.Tp(GetPivot(targetPlr.Character));
                    end;
                end};
            };
            ESPTab = {
                {type = "Toggle", EN = "Players ESP", EN2 = "Highlight players and their HP.", TH1 = "ESP ผู้เล่น", TH2 = "แสดงตำแหน่งและเลือดผู้เล่น", VN1 = "ESP Người chơi", VN2 = "Hiển thị vị trí và máu người chơi.", Path = "Enabled/Players", Indicator = "Players ESP", Callback = function(state)
                    if state then CoruTask.Handle("CoS-ESP"); else ESP.Visible("Players", false); end;
                end};
                {type = "Toggle", EN = "Foods ESP", EN2 = "Highlight food sources.", TH1 = "ESP อาหาร", TH2 = "แสดงตำแหน่งอาหาร", VN1 = "ESP Thức ăn", VN2 = "Hiển thị vị trí thức ăn.", Path = "Enabled/Foods", Indicator = "Foods ESP", Callback = function(state)
                    if state then CoruTask.Handle("CoS-ESP"); else ESP.Visible("Foods", false); end;
                end};
                {type = "Toggle", EN = "Lakes ESP", EN2 = "Highlight drinkable water lakes.", TH1 = "ESP แหล่งน้ำ", TH2 = "แสดงตำแหน่งแหล่งน้ำ", VN1 = "ESP Hồ nước", VN2 = "Hiển thị vị trí hồ nước.", Path = "Enabled/Lakes", Indicator = "Lakes ESP", Callback = function(state)
                    if state then CoruTask.Handle("CoS-ESP"); else ESP.Visible("Lakes", false); end;
                end};
                {type = "Toggle", EN = "NPCs ESP", EN2 = "Highlight alive NPCs.", TH1 = "ESP NPCs", TH2 = "แสดงตำแหน่ง NPC ที่ยังมีชีวิต", VN1 = "ESP NPC", VN2 = "Hiển thị NPC còn sống.", Path = "Enabled/NPCs", Indicator = "NPCs ESP", Callback = function(state)
                    if state then CoruTask.Handle("CoS-ESP"); else ESP.Visible("NPCs", false); end;
                end};
                {type = "Toggle", EN = "Gacha Tokens ESP", EN2 = "Highlight Gacha tokens.", TH1 = "ESP โทเคน Gacha", TH2 = "แสดงตำแหน่งโทเคน Gacha", VN1 = "ESP Gacha Token", VN2 = "Hiển thị vị trí Gacha Token.", Path = "Enabled/GachaTokens", Indicator = "Tokens ESP", Callback = function(state)
                    if state then CoruTask.Handle("CoS-ESP"); else ESP.Visible("GachaTokens", false); end;
                end};
                {type = "Space"};
                {type = "Button", EN = "Anti-AFK", EN2 = "Disable AFK kick.", TH1 = "กันโดนเตะ AFK", TH2 = "ปิดระบบเตะเมื่อไม่ขยับ", VN1 = "Chống AFK", VN2 = "Tắt kick khi treo máy.", Callback = Util.AntiAFK};
            };
            Core = {
                {Title = "General", EN = "General", TH1 = "ตั้งค่าทั่วไป", VN1 = "Cài đặt chung", Open = true, dat = {
                    {type = "Dropdown", EN = "Language", EN2 = "Switch UI display language", TH1 = "ภาษา", TH2 = "เปลี่ยนภาษาที่แสดงบน UI", VN1 = "Ngôn ngữ", VN2 = "Chuyển đổi ngôn ngữ hiển thị giao diện", Values = {"English (US)", "Thai", "Vietnamese"}, Path = "Language", Callback = function(lang)
                        if Window and Window.SetLanguage then Window:SetLanguage(lang); end;
                    end};
                    {type = "Keybind", EN = "UI Toggle Key", EN2 = "Key to hide/show the menu.", TH1 = "ปุ่มเปิด/ปิดเมนู", TH2 = "ปุ่มสำหรับซ่อนหรือแสดงเมนู", VN1 = "Phím bật/tắt menu", VN2 = "Phím để ẩn hoặc hiện menu.", Path = "UIKeybind", Callback = function(key)
                        if Window and key and Enum.KeyCode[key] then Window:SetToggleKey(Enum.KeyCode[key]); end;
                    end};
                    {type = "Toggle", EN = "Streamer Mode", EN2 = "Hiding your name from CoreGuis", TH1 = "สตรีมเมอร์โหมด", TH2 = "ซ่อนชื่อจาก CoreGuis", VN1 = "Chế độ Streamer", VN2 = "Ẩn tên của bạn khỏi CoreGuis", Path = "StreamerMode", Indicator = "Streamer Mode", Callback = function(state)
                        SetStreamerMode(state);
                    end};
                    {type = "Toggle", EN = "Log Errors", EN2 = "Write script warnings and errors to error.log", TH1 = "บันทึกข้อผิดพลาด", TH2 = "บันทึกประวัติข้อผิดพลาดลงไฟล์ error.log", VN1 = "Ghi nhật ký lỗi", VN2 = "Ghi cảnh báo và lỗi script vào error.log", Path = "LogErrors"};
                    {type = "Toggle", EN = "Kick On Fatal Error", EN2 = "Kick player instead of warning when fatal loader errors occur", TH1 = "เตะเมื่อเกิดข้อผิดพลาดร้ายแรง", TH2 = "เตะผู้เล่นแทนการแจ้งเตือนเมื่อพบข้อผิดพลาดร้ายแรง", VN1 = "Kick khi gặp lỗi nghiêm trọng", VN2 = "Kick người chơi thay vì cảnh báo khi xảy ra lỗi nghiêm trọng", Path = "KickOnError"};
                }};
                {Title = "Configs", EN = "Configs", TH1 = "จัดการคอนฟิก", VN1 = "Quản lý cấu hình", Open = true, dat = {
                    {type = "Dropdown", EN = "Saved Configs", EN2 = "Select a config from " .. FOLBASE .. "Configs", TH1 = "คอนฟิกที่บันทึกไว้", TH2 = "เลือกคอนฟิกจาก " .. FOLBASE .. "Configs", VN1 = "Cấu hình đã lưu", VN2 = "Chọn cấu hình từ " .. FOLBASE .. "Configs", Global = "ConfigList", SearchBarEnabled = true, AllowNone = true, Values = GetFiles("Configs"), Flag = nil, Callback = function(v)
                        if not v or v == "" then return; end;
                        SetTargetConfig(v);
                        if Windy.ScriptCache.ConfigNameInput then Windy.ScriptCache.ConfigNameInput:Set(CurrentConfig); end;
                    end, RECall = {EN = "Refresh Configs", TH1 = "รีเฟรชรายการคอนฟิก", VN1 = "Làm mới cấu hình", Icon = "refresh-cw", Flag = nil, RECall = function()
                        return RefreshConfigs(false);
                    end}};
                    {type = "Space"};
                    {type = "Input", EN = "Config Name", EN2 = "Config name under " .. FOLBASE .. "Configs", TH1 = "ชื่อไฟล์คอนฟิก", TH2 = "ชื่อไฟล์คอนฟิกภายใต้ " .. FOLBASE .. "Configs", VN1 = "Tên cấu hình", VN2 = "Tên tệp cấu hình trong " .. FOLBASE .. "Configs", Global = "ConfigNameInput", Placeholder = "DefaultUniversal", Value = "DefaultUniversal", Flag = nil, Callback = function(v)
                        SetTargetConfig(v);
                    end};
                    {type = "Toggle", EN = "Save & Load Bindable Keys", EN2 = "Include toggle keybinds when saving or loading config", TH1 = "บันทึกและโหลดปุ่มลัด", TH2 = "รวมปุ่มลัดเมื่อบันทึกหรือโหลดคอนฟิก", VN1 = "Lưu & Tải phím tắt", VN2 = "Bao gồm phím tắt khi lưu hoặc tải cấu hình", Value = true, IsSaveBindableToggle = true, Flag = nil};
                    {type = "Button", EN = "Save Config", TH1 = "บันทึกคอนฟิก", VN1 = "Lưu cấu hình", Icon = "save", Justify = "Center", Color = "Green", IsConfigSave = true, Flag = nil, Callback = function()
                        RefreshConfigs(false);
                    end};
                    {type = "Button", EN = "Load Config", TH1 = "โหลดคอนฟิก", VN1 = "Tải cấu hình", Icon = "upload", Justify = "Center", Color = "Blue", IsConfigLoad = true, Flag = nil};
                    {type = "Button", EN = "Delete Config", TH1 = "ลบคอนฟิก", VN1 = "Xóa cấu hình", Icon = "trash-2", Justify = "Center", Color = "Red", IsConfigDelete = true, Flag = nil, Callback = function()
                        RefreshConfigs(true);
                    end};
                }};
            };
            ESP = {
                {Title = "Global ESP", EN = "Global ESP", TH1 = "ตั้งค่า ESP ทั่วไป", VN1 = "Cài đặt ESP chung", Open = true, dat = {
                    {type = "Dropdown", EN = "ESP Mode", EN2 = "Change global ESP rendering mode.", TH1 = "โหมด ESP", TH2 = "เปลี่ยนรูปแบบการแสดงผล ESP", VN1 = "Chế độ ESP", VN2 = "Thay đổi chế độ hiển thị ESP chung.", Values = {"Box", "Highlight", "2D"}, Path = "Mode", Callback = function(mode)
                        if Config.Loader then Config.Loader.ESPMode = mode; end;
                        ESP.Method(mode);
                    end};
                }};
            };
            ESPCustom = {
                {Title = "Players",      EN = "Players",      TH1 = "ผู้เล่น",     VN1 = "Người chơi",  Class = "Players",     Pointer = "ESP", TextPath = "Players/ShowText",     SizePath = "Players/TextSize",     ScalePath = "Players/TextScale",     ColorPath = "Players/TextColor",     DefaultColor = NodeColors.Players,     Open = true};
                {Title = "Foods",        EN = "Foods",        TH1 = "อาหาร",      VN1 = "Thức ăn",     Class = "Foods",       Pointer = "ESP", TextPath = "Foods/ShowText",       SizePath = "Foods/TextSize",       ScalePath = "Foods/TextScale",       ColorPath = "Foods/TextColor",       DefaultColor = NodeColors.Foods,       Open = false};
                {Title = "Lakes",        EN = "Lakes",        TH1 = "แหล่งน้ำ",   VN1 = "Hồ nước",     Class = "Lakes",       Pointer = "ESP", TextPath = "Lakes/ShowText",       SizePath = "Lakes/TextSize",       ScalePath = "Lakes/TextScale",       ColorPath = "Lakes/TextColor",       DefaultColor = NodeColors.Lakes,       Open = false};
                {Title = "NPCs",         EN = "NPCs",         TH1 = "NPCs",       VN1 = "NPC",         Class = "NPCs",        Pointer = "ESP", TextPath = "NPCs/ShowText",        SizePath = "NPCs/TextSize",        ScalePath = "NPCs/TextScale",        ColorPath = "NPCs/TextColor",        DefaultColor = NodeColors.NPCs,        Open = false};
                {Title = "Gacha Tokens", EN = "Gacha Tokens", TH1 = "โทเคน Gacha", VN1 = "Gacha Token", Class = "GachaTokens", Pointer = "ESP", TextPath = "GachaTokens/ShowText", SizePath = "GachaTokens/TextSize", ScalePath = "GachaTokens/TextScale", ColorPath = "GachaTokens/TextColor", DefaultColor = NodeColors.GachaTokens, Open = false};
            };
            UI = {
                {Title = "Appearance", EN = "Appearance", TH1 = "รูปลักษณ์ UI", VN1 = "Giao diện UI", Open = true, dat = {
                    {type = "Dropdown", EN = "Theme", EN2 = "Switch UI color theme", TH1 = "ธีม", TH2 = "เปลี่ยนธีมสีของ UI", VN1 = "Chủ đề", VN2 = "Đổi bảng màu giao diện UI", SearchBarEnabled = true, Values = {"Dark", "Light", "Rose", "Plant", "Red", "Indigo", "Sky", "Violet", "Amber", "Emerald", "Midnight", "Crimson", "Monokai Pro", "Cotton Candy", "Rainbow"}, Path = "Theme", Callback = function(themeName)
                        Windy:SetTheme(themeName);
                    end};
                    {type = "Toggle", EN = "Window Transparency", EN2 = "Toggle frosted background transparency", TH1 = "ความโปร่งใสของหน้าต่าง", TH2 = "เปิด/ปิดพื้นหลังหน้าต่างแบบโปร่งแสง", VN1 = "Độ trong suốt cửa sổ", VN2 = "Bật/tắt nền cửa sổ trong suốt", Global = "UITransparency", Path = "Transparent", Callback = function(state)
                        Window:ToggleTransparency(state);
                    end};
                    {type = "Toggle", EN = "Acrylic Blur", EN2 = "Toggle glass DepthOfField blur behind window", TH1 = "เบลอพื้นหลังแบบ Acrylic", TH2 = "เปิด/ปิดเอฟเฟกต์เบลอด้านหลังหน้าต่าง", VN1 = "Làm mờ Acrylic", VN2 = "Bật/tắt hiệu ứng làm mờ kính phía sau cửa sổ", Path = "Acrylic", Callback = function(state)
                        Windy:ToggleAcrylic(state);
                        if state and not Window.Transparent and Windy.ScriptCache.UITransparency then Windy.ScriptCache.UITransparency:Set(true); end;
                    end};
                }};
                {Title = "Indicator HUD", EN = "Indicator HUD", TH1 = "แผงสถานะ Indicator", VN1 = "Bảng trạng thái Indicator", Open = true, dat = {
                    {type = "Toggle", EN = "Show Indicator", EN2 = "Display active toggles & keybind pills on screen", TH1 = "แสดงแผง Indicator", TH2 = "แสดงรายการฟังก์ชันที่เปิดใช้งานและปุ่มลัดบนหน้าจอ", VN1 = "Hiện Indicator", VN2 = "Hiển thị các tính năng đang bật và phím tắt trên màn hình", Path = "IndicatorEnabled", Callback = function(state)
                        Windy:SetIndicatorEnabled(state);
                    end};
                    {type = "Dropdown", EN = "Indicator Position", EN2 = "Corner alignment for the active module list", TH1 = "ตำแหน่ง Indicator", TH2 = "เลือกมุมหน้าจอสำหรับแสดงรายการฟังก์ชัน", VN1 = "Vị trí Indicator", VN2 = "Chọn góc màn hình hiển thị danh sách tính năng", Values = {"TopRight", "TopLeft", "BottomRight", "BottomLeft"}, Path = "IndicatorPosition", Callback = function(pos)
                        Windy:SetIndicatorPosition(pos);
                    end};
                }};
                {Title = "Watermark HUD", EN = "Watermark HUD", TH1 = "ลายน้ำ (Watermark)", VN1 = "Hình mờ (Watermark)", Open = true, dat = {
                    {type = "Toggle", EN = "Show Watermark", EN2 = "Show draggable developer HUD (FPS, Ping, User, Time)", TH1 = "แสดงลายน้ำ", TH2 = "แสดงแถบข้อมูลผู้พัฒนาแบบลากได้ (FPS, Ping, ชื่อ, เวลา)", VN1 = "Hiện Watermark", VN2 = "Hiển thị thanh thông tin có thể kéo (FPS, Ping, Tên, Thời gian)", Path = "WatermarkEnabled", Callback = function(state)
                        Windy:SetWatermarkEnabled(state);
                    end};
                    {type = "Dropdown", EN = "Watermark Position", EN2 = "Corner alignment for the watermark bar", TH1 = "ตำแหน่งลายน้ำ", TH2 = "เลือกมุมสำหรับแสดงแถบลายน้ำ", VN1 = "Vị trí Watermark", VN2 = "Chọn góc hiển thị thanh Watermark", Values = {"TopLeft", "TopRight", "BottomLeft", "BottomRight"}, Path = "WatermarkPosition", Callback = function(pos)
                        Windy:SetWatermarkPosition(pos);
                    end};
                    {type = "Input", EN = "Watermark Title", EN2 = "Custom label displayed on the watermark HUD", TH1 = "ชื่อบนลายน้ำ", TH2 = "ข้อความหลักที่แสดงบนแถบลายน้ำ", VN1 = "Tiêu đề Watermark", VN2 = "Nhãn tùy chỉnh hiển thị trên thanh Watermark", Placeholder = "TTJY Studio", Path = "WatermarkTitle", Callback = function(text)
                        Windy:SetWatermarkTitle(text);
                    end};
                    {type = "Toggle", EN = "Record Mode (Hide Name)", EN2 = "Mask Roblox username on watermark and profile card", TH1 = "โหมดอัดวิดีโอ (ซ่อนชื่อ)", TH2 = "ซ่อนชื่อผู้ใช้ Roblox บนลายน้ำและการ์ดโปรไฟล์", VN1 = "Chế độ quay video (Ẩn tên)", VN2 = "Ẩn tên người dùng Roblox trên Watermark và thẻ hồ sơ", Path = "WatermarkRecordMode", Callback = function(state)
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
