if not game:IsLoaded() then game.Loaded:Wait(); end;

local GG = GG or (getgenv and getgenv()) or _G or shared;
if not GG then return game:GetService("Players").LocalPlayer:Kick("TTJY_IDGG"); end;
GG.GG = GG.GG or GG;
GG.LoaderSettings = GG.LoaderSettings or {};

local Players = game:GetService("Players");
local Workspace = game:GetService("Workspace");
local RunService = game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local VirtualUser = game:GetService("VirtualUser");
local CoreGui = game:GetService("CoreGui");
local TeleportService = game:GetService("TeleportService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Lighting = game:GetService("Lighting");
local CollectionService = game:GetService("CollectionService");

local LocalPlayer = Players.LocalPlayer;
local HTTPSBASE = "https://";
local FOLBASE = "TTJYStudio/";
local GITBASE2 = "raw.githubusercontent.com/RealTTJY/TTJYHub/refs/heads/main/";

local str = string;
local twait = task.wait;
local tspawn = task.spawn;
local tsort = table.sort;
local tinsert = table.insert;
local tclear = table.clear;
local mfloor, mmax, mmin, msqrt, mclamp, mhuge = math.floor, math.max, math.min, math.sqrt, math.clamp, math.huge;
local v3new, v3zero = Vector3.new, Vector3.zero;
local cfnew, cflookAt = CFrame.new, CFrame.lookAt;
local clock = os.clock;
local emptyfunction = function() end;

local Config = GG.Configs or {};
GG.Configs = Config;
local SetStreamerMode = GG.SetStreamerMode;

local LoadWithVersion = GG.LoadWithVersion or function(_, fileName, selectversion)
    local cacheFile = FOLBASE .. fileName;
    if isfile and isfile(cacheFile) then
        local ok, mod = pcall(function()
            return loadstring(readfile(cacheFile))();
        end);
        if ok and type(mod) == "table" and (not selectversion or mod.Version == selectversion) then
            return mod.Function;
        end;
    end;
    return nil;
end;
GG.LoadWithVersion = LoadWithVersion;

local GetFiles = function(Folder)
    local Branch = FOLBASE .. Folder .. "/";
    if isfolder and makefolder then
        if not isfolder(FOLBASE) then makefolder(FOLBASE); end;
        if not isfolder(Branch) then
            makefolder(Branch);
            twait(0.2);
        end;
    end;
    if not listfiles then return {}; end;
    local Files = listfiles(Branch);
    local Pures = {};
    for i = 1, #Files do
        local File = str.gsub(tostring(Files[i]), "\\", "/");
        local Pure = str.match(File, "([^/]+)$") or str.sub(File, #Branch + 1);
        if Pure ~= "" then
            tinsert(Pures, Pure);
        end;
    end;
    tsort(Pures);
    return Pures;
end;

local parseNumber = function(s)
    s = str.gsub(s or "", ",", "");
    local num, suffix = str.match(s, "([%d%.]+)%s*([KMBTkmbt]?)");
    local n = tonumber(num);
    if not n then return nil; end;
    local mult = ({K = 1e3, M = 1e6, B = 1e9, T = 1e12})[str.upper(suffix)] or 1;
    return n * mult;
end;

local safeRequire = function(mod)
    if not mod then return nil; end;
    local done, ok, res = false, false, nil;
    tspawn(function()
        ok, res = pcall(require, mod);
        done = true;
    end);
    local t0 = clock();
    while not done and (clock() - t0) < 3 do
        twait();
    end;
    return ok and res or nil;
end;

return {
    Version = "TTJYStudioERA@10773487349#1.0";
    Function = function(...)
        if GG._AntScriptStop then
            pcall(GG._AntScriptStop);
        end;

        while not LocalPlayer:GetAttribute("DataReady") do
            LocalPlayer:GetAttributeChangedSignal("DataReady"):Wait();
        end;
        local playerGuiInit = LocalPlayer:WaitForChild("PlayerGui", 30);
        if playerGuiInit then
            playerGuiInit:WaitForChild("AntHUD", 15);
        end;

        local CoruLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Coru.lua", "Coru.lua", "TTJYStudioERA@Coru#1.1");
        local ClientLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Client.lua", "Client.lua", "TTJYStudioERA@Client#1.1");
        local WindyLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "UILibrary/Windy.lua", "Windy.lua", "Windy1.7.0");

        if type(WindyLib) ~= "function" then
            warn("[Ant] Missing Windy.lua in TTJYStudio/Windy.lua");
            return emptyfunction;
        end;

        local CoruTask = CoruLib and CoruLib() or nil;
        local Client = ClientLib and ClientLib({Config = Config, CoruTask = CoruTask}) or nil;

local running = true;
local conns = {};
local POOLED_Y = -500;
local REDEEM_CODES = {"EVOLVE", "QUEEN", "RELEASE", "ANTS"};
local CustomCode = "";

local ClientOrbs = Workspace:WaitForChild("ClientOrbs", 30);
local AntsFolder = Workspace:WaitForChild("Ants", 30);
local CrittersFolder = AntsFolder and AntsFolder:WaitForChild("Critters", 30);
local GameFolder = Workspace:WaitForChild("Game", 30);
local WormsFolder = GameFolder and GameFolder:FindFirstChild("Worms");
local LostEggsFolder = GameFolder and GameFolder:FindFirstChild("LostEggs");

local AntState = ReplicatedStorage:WaitForChild("AntState");
local AntFolder = ReplicatedStorage:WaitForChild("Ant");
local AntConfig = safeRequire(AntFolder:WaitForChild("Config")) or {};
local AntTree = safeRequire(AntFolder:WaitForChild("Tree")) or {};
local AntContent = safeRequire(AntFolder:WaitForChild("Content")) or {};
local AntCosmetics = safeRequire(AntFolder:WaitForChild("Cosmetics")) or {};
local AntZoneData = safeRequire(AntFolder:WaitForChild("ZoneData")) or {};
local AntTowerData = safeRequire(AntFolder:WaitForChild("TowerData")) or {};

local AntRemotes = ReplicatedStorage:WaitForChild("AntRemotes");
local Rem = {};
for _, rName in ipairs({"Evolve", "Rebirth", "ResetAnt", "PickPath", "SetBreed", "RollMutation", "EquipMutation", "HatchPet", "EquipPet", "FusePet", "CosmeticCrate", "CosmeticEquip", "ClaimDaily", "ClaimPlaytime", "ClaimQuest", "ClaimRecord", "ClaimKill", "CommunityClaim", "PassAction", "MoleBuy", "AfkRejoin", "Redeem", "CollectWorm", "Bite", "BitePet", "Ability", "TowerAction", "DungeonAction", "ZoneAction", "BuyUpgrade", "TreeBuy"}) do Rem[rName] = AntRemotes:WaitForChild(rName); end;

local orbList, orbIndex = {}, {};
local critterList, critterIndex = {}, {};
local pvpList, pvpIndex = {}, {};
local wormList, wormIndex = {}, {};
local wormIds = {};
local charParts = {};
local currentChar, currentRoot, currentHum = nil, nil, nil;
local lastMyHp, lastDmgTaken = nil, 0;
local trackedCritter, lastCritterHp, lastDmgDealt = nil, nil, 0;
local cachedStage = mfloor(tonumber(LocalPlayer:GetAttribute("Stage")) or 1);
local cachedWormRain = AntState:GetAttribute("WormRain") == "rain";
local cachedPetSlots = mmax(1, mfloor(tonumber(LocalPlayer:GetAttribute("PetSlots")) or 3));

local addOrb = function(inst)
    if inst:IsA("BasePart") and not orbIndex[inst] then
        local idx = #orbList + 1;
        orbList[idx] = inst;
        orbIndex[inst] = idx;
    end;
end;

local removeOrb = function(inst)
    local idx = orbIndex[inst];
    if not idx then return; end;
    local lastIdx = #orbList;
    local last = orbList[lastIdx];
    orbList[idx] = last;
    if last then
        orbIndex[last] = idx;
    end;
    orbList[lastIdx] = nil;
    orbIndex[inst] = nil;
end;

local addCritter = function(inst)
    if inst:IsA("Model") and not critterIndex[inst] then
        local idx = #critterList + 1;
        critterList[idx] = {
            model = inst;
            root = inst:FindFirstChild("HumanoidRootPart") or inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart");
            id = inst:GetAttribute("EntityId");
        };
        critterIndex[inst] = idx;
    end;
end;

local removeCritter = function(inst)
    local idx = critterIndex[inst];
    if not idx then return; end;
    local lastIdx = #critterList;
    local last = critterList[lastIdx];
    critterList[idx] = last;
    if last then
        critterIndex[last.model] = idx;
    end;
    critterList[lastIdx] = nil;
    critterIndex[inst] = nil;
end;

local addWorm = function(inst)
    if inst:IsA("BasePart") and not wormIndex[inst] then
        local idx = #wormList + 1;
        wormList[idx] = inst;
        wormIndex[inst] = idx;
    end;
end;

local removeWorm = function(inst)
    local idx = wormIndex[inst];
    if not idx then return; end;
    local lastIdx = #wormList;
    local last = wormList[lastIdx];
    wormList[idx] = last;
    if last then
        wormIndex[last] = idx;
    end;
    wormList[lastIdx] = nil;
    wormIndex[inst] = nil;
end;

local addPvpTarget = function(inst)
    if inst:IsA("Model") and not pvpIndex[inst] and inst:GetAttribute("IsCritter") ~= true and not CollectionService:HasTag(inst, "Critter") then
        local idx = #pvpList + 1;
        pvpList[idx] = {
            model = inst;
            root = inst:FindFirstChild("HumanoidRootPart") or inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart");
            id = inst:GetAttribute("EntityId");
        };
        pvpIndex[inst] = idx;
    end;
end;

local removePvpTarget = function(inst)
    local idx = pvpIndex[inst];
    if not idx then return; end;
    local lastIdx = #pvpList;
    local last = pvpList[lastIdx];
    pvpList[idx] = last;
    if last then
        pvpIndex[last.model] = idx;
    end;
    pvpList[lastIdx] = nil;
    pvpIndex[inst] = nil;
end;

do
    if ClientOrbs then
        local initialOrbs = ClientOrbs:GetChildren();
        for i = 1, #initialOrbs do addOrb(initialOrbs[i]); end;
    end;
    if CrittersFolder then
        local initialCritters = CrittersFolder:GetChildren();
        for i = 1, #initialCritters do addCritter(initialCritters[i]); end;
    end;
    if WormsFolder then
        local initialWorms = WormsFolder:GetChildren();
        for i = 1, #initialWorms do addWorm(initialWorms[i]); end;
    end;
    local initialCreatures = CollectionService:GetTagged("Creature");
    for i = 1, #initialCreatures do addPvpTarget(initialCreatures[i]); end;
end;

local bindCharacter = function(char)
    tclear(charParts);
    currentChar = char;
    currentRoot = char and char:FindFirstChild("HumanoidRootPart") or nil;
    currentHum = char and char:FindFirstChildOfClass("Humanoid") or nil;
    if not char then return; end;
    local desc = char:GetDescendants();
    for i = 1, #desc do
        local p = desc[i];
        if p:IsA("BasePart") then
            tinsert(charParts, p);
        end;
    end;
end;

local setCachedCollide = function(state)
    for i = 1, #charParts do
        local p = charParts[i];
        if p and p.Parent and p.CanCollide ~= state then
            p.CanCollide = state;
        end;
    end;
end;

local getClosestOrb = function(ox, oy, oz)
    local bestPos, bestDistSq = nil, mhuge;
    for i = 1, #orbList do
        local pos = orbList[i].Position;
        if pos.Y > POOLED_Y then
            local dx, dy, dz = pos.X - ox, pos.Y - oy, pos.Z - oz;
            local distSq = dx * dx + dy * dy + dz * dz;
            if distSq < bestDistSq then
                bestDistSq = distSq;
                bestPos = pos;
            end;
        end;
    end;
    return bestPos;
end;

local notify = function(title, content, icon, duration)
    if Windy and Windy.Notify then
        Windy:Notify({
            Title = title;
            Content = tostring(content);
            Icon = icon or "info";
            Duration = duration or 4;
        });
    end;
end;

local formatRemoteRes = function(ok, res, fallbackOk)
    if not ok then return "Error: " .. tostring(res); end;
    if type(res) == "table" then
        if res.ok == false then
            return tostring(res.msg or res.error or res.message or res.reason or "Failed");
        end;
        if res.msg or res.message then
            return tostring(res.msg or res.message);
        end;
        return fallbackOk or "Success";
    elseif res ~= nil then
        return tostring(res);
    end;
    return fallbackOk or "Success";
end;

local claimDaily = function(manual)
    local ok, res = pcall(function()
        return Rem.ClaimDaily:InvokeServer();
    end);
    local succeeded = ok and (type(res) ~= "table" or res.ok ~= false);
    if manual or succeeded then
        notify("Daily Reward", formatRemoteRes(ok, res, "Claimed daily reward!"), succeeded and "gift" or "triangle-alert");
    end;
    return ok, res;
end;

local formatRollResult = function(res)
    if res == nil then return "Completed"; end;
    if type(res) == "table" then
        if type(res.results) == "table" then
            local lines = {};
            for i = 1, #res.results do
                local item = res.results[i];
                if type(item) == "table" then
                    local tag = item.new and "[NEW] " or "";
                    local stars = item.stars and (" ★" .. tostring(item.stars)) or "";
                    local refund = item.refund and (" (+" .. tostring(item.refund) .. ")") or "";
                    tinsert(lines, str.format("%s%s [%s%s]%s", tag, tostring(item.key or "?"), tostring(item.rarity or "?"), stars, refund));
                end;
            end;
            if #lines > 0 then
                return table.concat(lines, "\n");
            end;
        end;
        if res.ok == false then
            return tostring(res.error or res.message or res.reason or "Roll failed");
        end;
        local okJson, encoded = pcall(function()
            return HttpService:JSONEncode(res);
        end);
        return okJson and encoded or tostring(res);
    end;
    return tostring(res);
end;

local rollMutation = function(slot)
    local idx = tonumber(slot or (Config.Ant and Config.Ant.MutationIndex)) or 1;
    local ok, res = pcall(function()
        return Rem.RollMutation:InvokeServer(idx);
    end);
    if Windy and Windy.Notify then
        Windy:Notify({
            Title = "Roll Mutation (x" .. tostring(idx) .. ")";
            Content = ok and formatRollResult(res) or ("Error: " .. tostring(res));
            Icon = ok and "dices" or "triangle-alert";
            Duration = 4;
        });
    end;
    return ok, res;
end;

local claimRecord = function(kind)
    local ok, res = pcall(function()
        return Rem.ClaimRecord:InvokeServer(kind or "food");
    end);
    notify("Claim Record (" .. tostring(kind or "food") .. ")", formatRemoteRes(ok, res, "Claimed record!"), ok and "award" or "triangle-alert");
    return ok, res;
end;

local redeemCode = function(code, silent)
    code = str.gsub(tostring(code or ""), "^%s*(.-)%s*$", "%1");
    if code == "" then
        if not silent then notify("Code Redeem", "Please enter a code first.", "triangle-alert"); end;
        return;
    end;
    local ok, res = pcall(function()
        return Rem.Redeem:InvokeServer(code);
    end);
    if not silent then
        notify("Code: " .. code, formatRemoteRes(ok, res, "Redeemed!"), ok and "ticket" or "triangle-alert");
    end;
    return ok, res;
end;

local redeemAllCodes = function()
    local claimed = 0;
    for i = 1, #REDEEM_CODES do
        local ok, res = redeemCode(REDEEM_CODES[i], true);
        if ok and (type(res) ~= "table" or res.ok ~= false) then
            claimed += 1;
        end;
        twait(0.15);
    end;
    notify("Code Redeem", str.format("Processed %d codes (%d succeeded)", #REDEEM_CODES, claimed), "ticket");
end;

local decodeJsonAttr = function(attrName)
    local raw = LocalPlayer:GetAttribute(attrName);
    if type(raw) ~= "string" or raw == "" then return {}; end;
    local ok, decoded = pcall(HttpService.JSONDecode, HttpService, raw);
    return (ok and type(decoded) == "table") and decoded or {};
end;

local moveTowards = function(root, targetPos, dt)
    if Config.Ant and Config.Ant.MoveMode == "Tween" then
        local pos = root.Position;
        local dx, dy, dz = targetPos.X - pos.X, targetPos.Y - pos.Y, targetPos.Z - pos.Z;
        local distSq = dx * dx + dy * dy + dz * dz;
        local clampedDt = mmin(dt or 0.016, 0.033);
        local speed = Config.Ant.TweenSpeed or 180;
        local step = speed * clampedDt;
        if distSq <= 0.04 or distSq <= step * step then
            root.CFrame = root.CFrame:Lerp(cfnew(targetPos), 0.85);
            return true;
        end;
        local invDist = step / msqrt(distSq);
        local nextPos = v3new(pos.X + dx * invDist, pos.Y + dy * invDist, pos.Z + dz * invDist);
        local flatLook = v3new(targetPos.X, nextPos.Y, targetPos.Z);
        if (flatLook - nextPos).Magnitude > 0.05 then
            root.CFrame = root.CFrame:Lerp(cflookAt(nextPos, flatLook), mclamp(clampedDt * 18, 0.2, 0.65));
        else
            root.CFrame = cfnew(nextPos);
        end;
        return false;
    end;
    root.CFrame = cfnew(targetPos);
    return true;
end;

local lostEggsBusy = false;
local collectLostEggsOnce = function()
    if lostEggsBusy then return; end;
    lostEggsBusy = true;
    local foundArr = decodeJsonAttr("LostEggs");
    local found = {};
    for _, v in pairs(foundArr) do
        local idx = tonumber(v);
        if idx then found[idx] = true; end;
    end;
    local collectedNow = 0;
    if (not LostEggsFolder or not LostEggsFolder.Parent) and GameFolder then
        LostEggsFolder = GameFolder:FindFirstChild("LostEggs");
    end;
    if not LostEggsFolder then
        lostEggsBusy = false;
        return;
    end;
    local eggs = LostEggsFolder:GetChildren();
    for i = 1, #eggs do
        if not running then break; end;
        local egg = eggs[i];
        if egg:IsA("BasePart") then
            local idx = tonumber(egg:GetAttribute("EggIndex"));
            if idx and not found[idx] then
                local root = currentRoot;
                if root and root.Parent then
                    if Config.Ant and Config.Ant.MoveMode == "Tween" then
                        while running and root.Parent do
                            root.AssemblyLinearVelocity = Vector3.zero;
                            root.AssemblyAngularVelocity = Vector3.zero;
                            if moveTowards(root, egg.Position, RunService.Heartbeat:Wait()) then
                                break;
                            end;
                        end;
                    else
                        root.AssemblyLinearVelocity = Vector3.zero;
                        root.CFrame = egg.CFrame;
                    end;
                    collectedNow += 1;
                    twait(0.2);
                end;
            end;
        end;
    end;
    lostEggsBusy = false;
    if Windy and Windy.Notify then
        Windy:Notify({
            Title = "Lost Eggs";
            Content = collectedNow > 0 and ("Visited " .. tostring(collectedNow) .. " uncollected Lost Eggs!") or "All Lost Eggs already collected!";
            Icon = "egg";
            Duration = 4;
        });
    end;
end;

local Windy, Window, CurrentConfig = nil, nil, "DefaultAnt";

local SetTargetConfig = function(name)
    name = str.gsub(tostring(name or ""), "[/\\]", "");
    name = str.gsub(name, "%.json$", "");
    if name == "" then name = "DefaultAnt"; end;
    CurrentConfig = name;
    if Window then
        Window:SetConfigName(FOLBASE .. "Configs/" .. CurrentConfig);
    end;
end;

local RefreshConfigs = function(clearSelection)
    local files = GetFiles("Configs");
    local drp = Windy and Windy.ScriptCache and Windy.ScriptCache.ConfigList;
    if drp then
        drp.Values = files;
        if clearSelection then drp:Select(nil); else drp:Refresh(files); end;
    end;
    return files;
end;

local getCritterNames = function()
    local seen, list = {}, {};
    local children = CrittersFolder:GetChildren();
    for i = 1, #children do
        local name = children[i].Name;
        if not seen[name] then
            seen[name] = true;
            tinsert(list, name);
        end;
    end;
    tsort(list);
    return list;
end;

local RefreshCritters = function()
    local names = getCritterNames();
    local drp = Windy and Windy.ScriptCache and Windy.ScriptCache.CritterNameList;
    if drp then
        drp.Values = names;
        drp:Refresh(names);
    end;
    return names;
end;

local getSelectedNames = function(val)
    local set = {};
    if type(val) == "table" then
        for k, v in pairs(val) do
            if type(k) == "number" and type(v) == "string" then
                set[v] = true;
            elseif type(k) == "string" and v == true then
                set[k] = true;
            end;
        end;
    elseif type(val) == "string" and val ~= "" then
        set[val] = true;
    end;
    return set;
end;

local UPGRADE_KEYS = {"Jaws", "Shell", "Legs", "Magnet", "Appetite", "Regen"};
local TREE_BRANCHES = {"SP", "DM", "PW", "LK"};

local getSelectedOrAll = function(val, fallbackList)
    local set = getSelectedNames(val);
    if next(set) ~= nil then return set; end;
    for i = 1, #fallbackList do
        set[fallbackList[i]] = true;
    end;
    return set;
end;

local buyUpgradesOnce = function(manual)
    local selected = getSelectedOrAll(Config.Ant and Config.Ant.SelectedUpgrades, UPGRADE_KEYS);
    local dna = math.max(0, math.floor(tonumber(LocalPlayer:GetAttribute("DNA")) or 0));
    local bought = 0;
    for i = 1, #UPGRADE_KEYS do
        local key = UPGRADE_KEYS[i];
        if selected[key] then
            local info = AntConfig.UpgradeByKey and AntConfig.UpgradeByKey[key];
            local lv = math.floor(tonumber(LocalPlayer:GetAttribute("Up_" .. key)) or 0);
            if info and lv < (info.max or math.huge) then
                local cost = AntConfig.UpgradeCost(key, lv);
                if cost and dna >= cost then
                    local ok, res = pcall(function() return Rem.BuyUpgrade:InvokeServer(key); end);
                    if ok and type(res) == "table" and res.ok then
                        dna -= cost;
                        bought += 1;
                    end;
                end;
            end;
        end;
    end;
    if bought > 0 then
        notify("DNA Upgrades", "Upgraded " .. tostring(bought) .. " stat(s)!", "circle-arrow-up", 3);
    elseif manual then
        notify("DNA Upgrades", "No selected upgrades affordable or already maxed.", "info", 3);
    end;
    return bought;
end;

local buyTreeOnce = function(manual)
    local selected = getSelectedOrAll(Config.Ant and Config.Ant.SelectedBranches, TREE_BRANCHES);
    local ownedArr = decodeJsonAttr("Tree");
    local owned = {};
    for _, id in pairs(ownedArr) do
        if type(id) == "string" then owned[id] = true; end;
    end;
    local dna = math.max(0, math.floor(tonumber(LocalPlayer:GetAttribute("DNA")) or 0));
    local bought = 0;
    local nodes = AntTree.Nodes or {};
    for i = 1, #nodes do
        local node = nodes[i];
        if selected[node.b] and AntTree.StateOf(owned, node.id) == "open" and dna >= (node.cost or 0) then
            local ok, res = pcall(function() return Rem.TreeBuy:InvokeServer(node.id); end);
            if ok and type(res) == "table" and res.ok then
                owned[node.id] = true;
                dna -= (node.cost or 0);
                bought += 1;
            end;
        end;
    end;
    if bought > 0 then
        notify("Skill Tree", "Unlocked " .. tostring(bought) .. " node(s)!", "git-branch", 3);
    elseif manual then
        notify("Skill Tree", "No open nodes affordable in selected branches.", "info", 3);
    end;
    return bought;
end;

local getBreedList = function()
    local list = {};
    if type(AntConfig.Breeds) == "table" then
        for k, v in pairs(AntConfig.Breeds) do
            local key = type(v) == "table" and (v.key or v.name or k) or tostring(v);
            tinsert(list, tostring(key));
        end;
    end;
    tsort(list);
    return list;
end;

local getPathList = function()
    local list = {"Any"};
    local pList = AntContent and AntContent.Paths and AntContent.Paths.List;
    if type(pList) == "table" then
        for _, v in pairs(pList) do
            local key = type(v) == "table" and (v.key or v.name) or tostring(v);
            if key and key ~= "" then tinsert(list, tostring(key)); end;
        end;
    end;
    if #list == 1 then
        list = {"Any", "Brute", "Runner", "Tank", "Forager", "Hunter", "Lucky"};
    end;
    return list;
end;

local getOwnedMutationList = function()
    local muts = decodeJsonAttr("Mutations");
    local list = {};
    for k, _ in pairs(muts) do
        if type(k) == "string" and k ~= "" then tinsert(list, k); end;
    end;
    tsort(list);
    if #list == 0 then tinsert(list, "None"); end;
    return list;
end;

local getEggList = function()
    local list = {};
    local eggs = AntConfig.Pets and AntConfig.Pets.Eggs;
    if type(eggs) == "table" then
        for k, v in pairs(eggs) do
            if type(v) == "table" and v.cost then
                tinsert(list, str.format("%s - %s (%s DNA)", tostring(v.key or k), tostring(v.name or "Egg"), tostring(v.cost)));
            end;
        end;
    end;
    tsort(list);
    if #list == 0 then list = {"1 - COLONY EGG (400 DNA)", "2 - ROYAL EGG (3000 DNA)"}; end;
    return list;
end;

local getCosmeticSlots = function()
    local list = {};
    if type(AntCosmetics.Slots) == "table" then
        for _, s in pairs(AntCosmetics.Slots) do
            if type(s) == "table" and s.key then tinsert(list, tostring(s.key)); end;
        end;
    end;
    if #list == 0 then list = {"Hat", "Face", "Back", "Mouth", "Aura", "Trail"}; end;
    return list;
end;

local getOwnedCosmeticList = function()
    local owned = decodeJsonAttr("CosOwned");
    local list = {};
    for _, k in pairs(owned) do
        if type(k) == "string" and k ~= "" then tinsert(list, k); end;
    end;
    tsort(list);
    if #list == 0 then tinsert(list, "None"); end;
    return list;
end;

local setBreedAction = function()
    local breed = Config.Ant and Config.Ant.SelectedBreed or "Wild";
    local ok, res = pcall(function() return Rem.SetBreed:InvokeServer(breed); end);
    notify("Set Breed (" .. tostring(breed) .. ")", formatRemoteRes(ok, res, "Breed updated!"), ok and "sparkles" or "triangle-alert", 3);
end;

local resetAntAction = function()
    local ok, res = pcall(function() return Rem.ResetAnt:InvokeServer(); end);
    notify("Reset Ant", formatRemoteRes(ok, res, "Ant reset!"), ok and "rotate-ccw" or "triangle-alert", 3);
end;

local equipMutationAction = function()
    local slot = tonumber(Config.Ant and Config.Ant.EquipMutSlot) or 1;
    local mutKey = Config.Ant and Config.Ant.EquipMutKey or "";
    if mutKey == "" or mutKey == "None" then
        return notify("Equip Mutation", "No owned mutation selected.", "triangle-alert", 3);
    end;
    local ok, res = pcall(function() return Rem.EquipMutation:InvokeServer(slot, mutKey); end);
    notify("Equip Mutation", formatRemoteRes(ok, res, "Equipped " .. mutKey .. " in slot " .. slot), ok and "check" or "triangle-alert", 3);
end;

local hatchPetAction = function(manual)
    local raw = Config.Ant and Config.Ant.SelectedEgg or "1";
    local eggKey = tonumber(str.match(tostring(raw), "^(%d+)")) or 1;
    local ok, res = pcall(function() return Rem.HatchPet:InvokeServer(eggKey); end);
    local succeeded = ok and type(res) == "table" and res.ok;
    if succeeded then
        notify("Hatch Pet", "Hatched: " .. tostring(res.pet or "Pet") .. "!", "egg", 3);
    elseif manual then
        notify("Hatch Pet", formatRemoteRes(ok, res, "Failed to hatch"), "triangle-alert", 3);
    end;
    return succeeded;
end;

local equipBestPetsAction = function(manual)
    local ok, res = pcall(function() return Rem.EquipPet:InvokeServer("best"); end);
    if manual or (ok and type(res) == "table" and res.ok) then
        notify("Equip Best Pets", formatRemoteRes(ok, res, "Equipped best pets!"), ok and "paw-print" or "triangle-alert", 3);
    end;
end;

local fuseAllPetsAction = function(manual)
    local owned = decodeJsonAttr("PetsOwned");
    local eqArr = decodeJsonAttr("PetsEquipped");
    local levels = decodeJsonAttr("PetLevels");
    local eqCount = {};
    for _, k in pairs(eqArr) do
        if type(k) == "string" then eqCount[k] = (eqCount[k] or 0) + 1; end;
    end;
    local maxLv = AntConfig.PetMaxLevel and AntConfig.PetMaxLevel() or 5;
    local fused = 0;
    for petKey, count in pairs(owned) do
        local cnt = math.floor(tonumber(count) or 0);
        local lv = math.floor(tonumber(levels[petKey]) or 1);
        if cnt > 0 and lv < maxLv then
            local cost = AntConfig.PetFuseCost and AntConfig.PetFuseCost(lv) or 0;
            local avail = math.max(0, cnt - math.max(1, eqCount[petKey] or 0));
            if cost > 0 and avail >= cost then
                local ok, res = pcall(function() return Rem.FusePet:InvokeServer(petKey); end);
                if ok and type(res) == "table" and res.ok then
                    fused += 1;
                end;
            end;
        end;
    end;
    if fused > 0 then
        notify("Fuse Pets", "Fused " .. tostring(fused) .. " pet(s)!", "sparkles", 3);
    elseif manual then
        notify("Fuse Pets", "No pets ready to fuse.", "info", 3);
    end;
end;

local openCosmeticCrateAction = function(manual)
    local slot = Config.Ant and Config.Ant.CrateSlot or "Hat";
    local ok, res = pcall(function() return Rem.CosmeticCrate:InvokeServer(slot); end);
    local succeeded = ok and type(res) == "table" and res.ok;
    if succeeded then
        notify("Cosmetic Crate (" .. slot .. ")", "Unlocked: " .. tostring(res.key or res.item or "Cosmetic") .. "!", "package", 3);
    elseif manual then
        notify("Cosmetic Crate", formatRemoteRes(ok, res, "Failed to open crate"), "triangle-alert", 3);
    end;
end;

local equipCosmeticAction = function()
    local key = Config.Ant and Config.Ant.EquipCosmeticKey or "";
    if key == "" or key == "None" then
        return notify("Equip Cosmetic", "No cosmetic selected.", "triangle-alert", 3);
    end;
    local item = AntCosmetics.ByKey and AntCosmetics.ByKey[key];
    local slot = (item and item.slot) or (Config.Ant and Config.Ant.CrateSlot) or "Hat";
    local ok, res = pcall(function() return Rem.CosmeticEquip:InvokeServer(slot, key); end);
    notify("Equip Cosmetic", formatRemoteRes(ok, res, "Equipped " .. key), ok and "shirt" or "triangle-alert", 3);
end;

local getMoleItemList = function()
    local list = {};
    local items = AntContent and AntContent.Mole and AntContent.Mole.Items;
    if type(items) == "table" then
        for _, item in pairs(items) do
            if type(item) == "table" and item.key then
                tinsert(list, str.format("%s - %s (%s Worms)", tostring(item.key), tostring(item.name or item.key), tostring(item.cost or 0)));
            end;
        end;
    end;
    if #list == 0 then list = {"Roll - MUTATION ROLL (10 Worms)"}; end;
    return list;
end;

local claimPassAllAction = function(manual)
    local ok, res = pcall(function() return Rem.PassAction:InvokeServer("claimAll"); end);
    local succeeded = ok and type(res) == "table" and res.ok;
    if succeeded then
        notify("Battle Pass", formatRemoteRes(ok, res, "Claimed available pass rewards!"), "award", 3);
    elseif manual then
        notify("Battle Pass", formatRemoteRes(ok, res, "Nothing ready to claim."), "info", 3);
    end;
end;

local buyMoleItemAction = function(manual)
    local raw = Config.Ant and Config.Ant.SelectedMoleItem or "";
    local itemKey = str.match(tostring(raw), "^([^%s%-]+)") or "";
    if itemKey == "" then return; end;
    local items = AntContent and AntContent.Mole and AntContent.Mole.Items;
    local targetItem = nil;
    if type(items) == "table" then
        for _, it in pairs(items) do
            if it.key == itemKey then targetItem = it; break; end;
        end;
    end;
    if targetItem then
        local worms = math.floor(tonumber(LocalPlayer:GetAttribute("Worms")) or 0);
        local bought = decodeJsonAttr("MoleBought");
        if targetItem.once and bought[itemKey] ~= nil then
            if manual then notify("Mole Shop", itemKey .. " already owned!", "info", 3); end;
            return;
        end;
        if worms < (targetItem.cost or 0) then
            if manual then notify("Mole Shop", "Need " .. tostring((targetItem.cost or 0) - worms) .. " more Worms!", "triangle-alert", 3); end;
            return;
        end;
    end;
    local ok, res = pcall(function() return Rem.MoleBuy:InvokeServer(itemKey); end);
    local succeeded = ok and type(res) == "table" and res.ok;
    if succeeded or manual then
        notify("Mole Shop (" .. itemKey .. ")", formatRemoteRes(ok, res, "Purchased " .. itemKey .. "!"), succeeded and "gift" or "triangle-alert", 3);
    end;
end;

local claimKillRewardsAction = function(manual)
    local milestones = AntContent and AntContent.Kills and AntContent.Kills.Milestones;
    if type(milestones) ~= "table" then return; end;
    local kills = math.floor(tonumber(LocalPlayer:GetAttribute("Kills")) or 0);
    local track = decodeJsonAttr("KillTrack");
    local claimed = {};
    if type(track.c) == "table" then
        for _, idx in pairs(track.c) do
            local n = tonumber(idx);
            if n then claimed[n] = true; end;
        end;
    end;
    local count = 0;
    for i = 1, #milestones do
        local m = milestones[i];
        if not claimed[i] and kills >= (m.n or 0) then
            local ok, res = pcall(function() return Rem.ClaimKill:InvokeServer(i); end);
            if ok and type(res) == "table" and res.ok then
                count += 1;
            end;
        end;
    end;
    if count > 0 then
        notify("Kill Milestones", "Claimed " .. tostring(count) .. " kill reward(s)!", "award", 3);
    elseif manual then
        notify("Kill Milestones", "No kill rewards ready to claim.", "info", 3);
    end;
end;

local claimCommunityAction = function()
    if LocalPlayer:GetAttribute("CommunityClaimed") == true then
        return notify("Community Reward", "Already claimed!", "info", 3);
    end;
    local ok, res = pcall(function() return Rem.CommunityClaim:InvokeServer(); end);
    notify("Community Reward", formatRemoteRes(ok, res, "Claimed community reward!"), ok and "gift" or "triangle-alert", 3);
end;

local getZoneList = function()
    local list = {};
    if type(AntZoneData.Zones) == "table" then
        for _, z in pairs(AntZoneData.Zones) do
            if type(z) == "table" and z.key then
                tinsert(list, str.format("%s - %s (%d Rebirths)", tostring(z.key), tostring(z.name or z.key), tonumber(z.minRebirths) or 0));
            end;
        end;
    end;
    if #list == 0 then
        list = {"Main - THE YARD (0 Rebirths)", "Sunflower - SUNFLOWER FIELDS (1 Rebirths)", "Dunes - DUSTY DUNES (8 Rebirths)", "Mushroom - MUSHROOM HOLLOW (25 Rebirths)", "Ember - EMBER CRATER (60 Rebirths)"};
    end;
    return list;
end;

local enterTowerAction = function()
    local tier = math.max(1, math.floor(tonumber(Config.Ant and Config.Ant.TowerTier) or 1));
    local rawMult = tostring(Config.Ant and Config.Ant.TowerMult or "1x");
    local mult = tonumber(str.match(rawMult, "^(%d+)")) or 1;
    local ok, res = pcall(function() return Rem.TowerAction:InvokeServer("enter", tier, mult); end);
    local succeeded = ok and type(res) == "table" and res.ok;
    notify("Tower (Tier " .. tostring(tier) .. " / " .. tostring(mult) .. "x)", formatRemoteRes(ok, res, "Entered Tower!"), succeeded and "castle" or "triangle-alert", 3);
    return ok, res;
end;

local claimTowerDailyAction = function()
    local ok, res = pcall(function() return Rem.TowerAction:InvokeServer("daily"); end);
    notify("Tower Daily Keys", formatRemoteRes(ok, res, "Claimed daily tower keys!"), ok and "gift" or "triangle-alert", 3);
    return ok, res;
end;

local dungeonAction = function(act, silent)
    local ok, res = pcall(function() return Rem.DungeonAction:InvokeServer(act); end);
    local succeeded = ok and type(res) == "table" and res.ok;
    if not silent or succeeded then
        notify("Dungeon (" .. tostring(act) .. ")", formatRemoteRes(ok, res, "Dungeon: " .. tostring(act)), succeeded and "swords" or "triangle-alert", 3);
    end;
    return ok, res;
end;

local travelZoneAction = function()
    local raw = tostring(Config.Ant and Config.Ant.SelectedZone or "Main");
    local zoneKey = str.match(raw, "^([^%s%-]+)") or "Main";
    local ok, res = pcall(function() return Rem.ZoneAction:InvokeServer("travel", zoneKey); end);
    local succeeded = ok and type(res) == "table" and res.ok;
    notify("Zone Travel (" .. zoneKey .. ")", formatRemoteRes(ok, res, "Traveled to " .. zoneKey), succeeded and "compass" or "triangle-alert", 3);
    return ok, res;
end;

local getTargetCritter = function(ox, oy, oz)
    local ant = Config.Ant;
    local byName = ant and ant.CritterMode == "By Name";
    local selected = byName and getSelectedNames(ant.CritterNames) or nil;
    local bestRoot, bestId, bestDistSq = nil, nil, mhuge;
    local serverNow = Workspace:GetServerTimeNow();
    local inSafe = AntConfig.InSafeZone;

    for i = 1, #critterList do
        local entry = critterList[i];
        local c = entry.model;
        if c.Parent and c:GetAttribute("Dead") ~= true and (tonumber(c:GetAttribute("HP")) or 1) > 0 then
            local invisUntil = tonumber(c:GetAttribute("InvisUntil")) or 0;
            if invisUntil <= serverNow and (not byName or (selected and selected[c.Name])) then
                local cRoot = entry.root;
                if not (cRoot and cRoot.Parent) then
                    cRoot = c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart or c:FindFirstChildWhichIsA("BasePart");
                    entry.root = cRoot;
                end;
                if cRoot then
                    local pos = cRoot.Position;
                    if not (inSafe and inSafe(pos)) then
                        local dx, dy, dz = pos.X - ox, pos.Y - oy, pos.Z - oz;
                        local dSq = dx * dx + dy * dy + dz * dz;
                        if dSq < bestDistSq then
                            bestDistSq = dSq;
                            bestRoot = cRoot;
                            if entry.id == nil then
                                entry.id = c:GetAttribute("EntityId");
                            end;
                            bestId = entry.id;
                        end;
                    end;
                end;
            end;
        end;
    end;

    return bestRoot, bestId;
end;

local getPvpPlayerList = function()
    local seen, list = {}, {};
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and not seen[plr.Name] then
            seen[plr.Name] = true;
            tinsert(list, plr.Name);
        end;
    end;
    for i = 1, #pvpList do
        local m = pvpList[i].model;
        if m and m.Parent and m ~= currentChar and not seen[m.Name] then
            seen[m.Name] = true;
            tinsert(list, m.Name);
        end;
    end;
    tsort(list);
    if #list == 0 then list[1] = "None"; end;
    return list;
end;

local getTargetPvp = function(ox, oy, oz)
    local ant = Config.Ant;
    local targetType = ant and ant.PvpTargetType or "Players + Bots";
    local targetMode = ant and ant.PvpTargetMode or "Closest";
    local targetName = ant and ant.PvpTargetName or "";
    local skipShield = not ant or ant.PvpSkipShielded ~= false;
    local skipStronger = not ant or ant.PvpSkipStronger ~= false;
    local myStage = cachedStage;
    local myMaxHp = tonumber(currentChar and currentChar:GetAttribute("MaxHP")) or tonumber(LocalPlayer:GetAttribute("StatHp")) or 0;
    local bestRoot, bestId, bestScore = nil, nil, mhuge;
    local serverNow = Workspace:GetServerTimeNow();
    local inSafe = AntConfig.InSafeZone;
    local myId = LocalPlayer.UserId;

    for i = 1, #pvpList do
        local entry = pvpList[i];
        local c = entry.model;
        if c and c.Parent and c ~= currentChar and c:GetAttribute("Dead") ~= true and c:GetAttribute("IsCritter") ~= true then
            local isBot = c:GetAttribute("IsBot") == true;
            local passType = targetType == "Players + Bots"
                or (targetType == "Players Only" and not isBot)
                or (targetType == "Bots Only" and isBot);
            if passType and (targetMode ~= "By Name" or c.Name == targetName or tostring(c:GetAttribute("DisplayName") or "") == targetName) then
                local hp = tonumber(c:GetAttribute("HP")) or 1;
                local tMaxHp = tonumber(c:GetAttribute("MaxHP")) or hp;
                local tStage = tonumber(c:GetAttribute("Stage")) or 1;
                local evolving = tonumber(c:GetAttribute("Evolving")) or 0;
                local invisUntil = tonumber(c:GetAttribute("InvisUntil")) or 0;
                local shieldUntil = tonumber(c:GetAttribute("ShieldUntil")) or 0;
                local eid = entry.id or c:GetAttribute("EntityId");
                entry.id = eid;
                local weakerOrEqual = not skipStronger or (tStage <= myStage and (myMaxHp <= 0 or tMaxHp <= myMaxHp));
                if hp > 0 and eid ~= nil and eid ~= myId and weakerOrEqual and evolving <= serverNow and invisUntil <= serverNow and (not skipShield or shieldUntil <= serverNow) then
                    local cRoot = entry.root;
                    if not (cRoot and cRoot.Parent) then
                        cRoot = c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart or c:FindFirstChildWhichIsA("BasePart");
                        entry.root = cRoot;
                    end;
                    if cRoot then
                        local pos = cRoot.Position;
                        if not (inSafe and inSafe(pos)) then
                            local dx, dy, dz = pos.X - ox, pos.Y - oy, pos.Z - oz;
                            local dSq = dx * dx + dy * dy + dz * dz;
                            local score = dSq;
                            if targetMode == "Lowest HP" then
                                score = hp * 1e6 + dSq * 0.001;
                            elseif targetMode == "Lowest Stage" then
                                score = (tonumber(c:GetAttribute("Stage")) or 1) * 1e9 + dSq * 0.001;
                            end;
                            if score < bestScore then
                                bestScore = score;
                                bestRoot = cRoot;
                                bestId = eid;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    return bestRoot, bestId;
end;

local PowerUpsFolder = Workspace:FindFirstChild("AntPowerUps");
local POWERUP_KINDS = {"Frenzy", "Jaws", "Magnet", "Shield", "Speed"};
local BOSS_KEYS = {"StagKing", "DuneTitan", "OrchidMantis", "SpiderQueen", "HornetQueen"};
local puBlock = setmetatable({}, {__mode = "k"});
local puTarget, puSince = nil, 0;

local getTargetPowerUp = function(ox, oy, oz)
    if not PowerUpsFolder or not PowerUpsFolder.Parent then
        PowerUpsFolder = Workspace:FindFirstChild("AntPowerUps");
    end;
    if not PowerUpsFolder then return nil; end;
    local selected = getSelectedOrAll(Config.Ant and Config.Ant.PowerUpKinds, POWERUP_KINDS);
    local now = Workspace:GetServerTimeNow();
    local myId = LocalPlayer.UserId;
    local best, bestSq = nil, mhuge;
    local items = PowerUpsFolder:GetChildren();
    for i = 1, #items do
        local p = items[i];
        if p:IsA("BasePart") and not puBlock[p] and tonumber(p:GetAttribute("Owner")) == myId and selected[tostring(p:GetAttribute("Kind"))] and (tonumber(p:GetAttribute("Ends")) or 0) > now then
            local pos = p.Position;
            if pos.Y > POOLED_Y then
                local dx, dy, dz = pos.X - ox, pos.Y - oy, pos.Z - oz;
                local dSq = dx * dx + dy * dy + dz * dz;
                if dSq < bestSq then
                    bestSq = dSq;
                    best = p;
                end;
            end;
        end;
    end;
    return best;
end;

local isGoldenActive = function()
    local now = Workspace:GetServerTimeNow();
    local s = tonumber(AntState:GetAttribute("GoldenStart")) or 0;
    local e = tonumber(AntState:GetAttribute("GoldenEnd")) or 0;
    return s > 0 and now >= s and now < e;
end;

local bossMinStage = 5;
do
    local m = AntFolder:FindFirstChild("RegionBosses");
    if m then
        local r = safeRequire(m);
        if type(r) == "table" and tonumber(r.MinStage) then
            bossMinStage = tonumber(r.MinStage);
        end;
    end;
end;

local getTargetBoss = function(ox, oy, oz)
    local selected = getSelectedOrAll(Config.Ant and Config.Ant.BossSelected, BOSS_KEYS);
    local bestRoot, bestId, bestSq = nil, nil, mhuge;
    for i = 1, #critterList do
        local entry = critterList[i];
        local c = entry.model;
        if c.Parent and c:GetAttribute("IsBoss") == true and c:GetAttribute("Dead") ~= true and (tonumber(c:GetAttribute("HP")) or 1) > 0 and selected[tostring(c:GetAttribute("Species") or c.Name)] and (c:GetAttribute("RegionBoss") == nil or cachedStage >= bossMinStage) then
            local cRoot = entry.root;
            if not (cRoot and cRoot.Parent) then
                cRoot = c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart or c:FindFirstChildWhichIsA("BasePart");
                entry.root = cRoot;
            end;
            if cRoot then
                if entry.id == nil then entry.id = c:GetAttribute("EntityId"); end;
                local pos = cRoot.Position;
                local dx, dy, dz = pos.X - ox, pos.Y - oy, pos.Z - oz;
                local dSq = dx * dx + dy * dy + dz * dz;
                if dSq < bestSq then
                    bestSq = dSq;
                    bestRoot = cRoot;
                    bestId = entry.id;
                end;
            end;
        end;
    end;
    return bestRoot, bestId;
end;

local showCombatComparison = function()
    local myDmgBase = tonumber(LocalPlayer:GetAttribute("StatBite")) or 0;
    local myHp = tonumber(currentChar and currentChar:GetAttribute("HP")) or 0;
    local myMaxHp = tonumber(currentChar and currentChar:GetAttribute("MaxHP")) or tonumber(LocalPlayer:GetAttribute("StatHp")) or 0;
    local maxHitCap = myMaxHp * ((AntConfig.Combat and AntConfig.Combat.MaxHitShare) or 0.34);

    local dmgOut = lastDmgDealt > 0 and lastDmgDealt or myDmgBase;
    local dmgIn = lastDmgTaken > 0 and lastDmgTaken or maxHitCap;
    local dmgInTag = lastDmgTaken > 0 and "measured" or "max cap";

    local eName, eHp, eMaxHp = "None", 0, 0;
    local root = currentRoot;
    if root and root.Parent then
        local cRoot = (Config.Ant and Config.Ant.AutoKillPlayers) and getTargetPvp(root.Position.X, root.Position.Y, root.Position.Z) or nil;
        if not cRoot then
            cRoot = getTargetCritter(root.Position.X, root.Position.Y, root.Position.Z);
        end;
        local model = cRoot and cRoot.Parent;
        if model then
            eName = tostring(model:GetAttribute("DisplayName") or model.Name);
            eHp = tonumber(model:GetAttribute("HP")) or 0;
            eMaxHp = tonumber(model:GetAttribute("MaxHP")) or eHp;
        end;
    end;

    local hitsToKill = (dmgOut > 0 and eHp > 0) and math.ceil(eHp / dmgOut) or 0;
    local hitsToDie = (dmgIn > 0 and myHp > 0) and math.ceil(myHp / dmgIn) or 0;
    local verdict = (eHp <= 0) and "No Target" or (hitsToKill < hitsToDie and "WIN (Safe)" or (hitsToKill == hitsToDie and "CLOSE" or "DANGER"));

    local lines = {
        str.format("You: %.0f / %.0f HP | Dmg: %.1f (Base %.1f)", myHp, myMaxHp, dmgOut, myDmgBase),
        str.format("Taken/hit: %.1f (%s) | Survive: %d hits", dmgIn, dmgInTag, hitsToDie),
        str.format("Enemy: %s (%.0f / %.0f HP)", eName, eHp, eMaxHp),
        str.format("Kill in: %d hits → %s", hitsToKill, verdict),
    };
    notify("Combat Stats", table.concat(lines, "\n"), verdict == "DANGER" and "triangle-alert" or "swords", 7);
end;

local fmtComma = function(n)
    local num = mfloor(tonumber(n) or 0);
    local out = tostring(num);
    while true do
        local nextS, k = str.gsub(out, "^(-?%d+)(%d%d%d)", "%1,%2");
        out = nextS;
        if k == 0 then break; end;
    end;
    return out;
end;

local blackScreenGui = nil;
local savedGfx = nil;
local applyNo3D = function(state)
    pcall(RunService.Set3dRenderingEnabled, RunService, not (state == true));
end;
local applyLowGfx = function(state)
    if state then
        pcall(function()
            if not savedGfx then
                savedGfx = {
                    GlobalShadows = Lighting.GlobalShadows,
                    FogEnd = Lighting.FogEnd,
                    QualityLevel = settings().Rendering.QualityLevel,
                };
            end;
            Lighting.GlobalShadows = false;
            Lighting.FogEnd = 9e9;
            settings().Rendering.QualityLevel = Enum.QualityLevel.Level01;
        end);
    elseif savedGfx then
        pcall(function()
            Lighting.GlobalShadows = savedGfx.GlobalShadows;
            Lighting.FogEnd = savedGfx.FogEnd;
            settings().Rendering.QualityLevel = savedGfx.QualityLevel;
        end);
        savedGfx = nil;
    end;
end;

local blackScreenToken = 0;
local blackScreenStart = 0;
local applyBlackScreen = function(state)
    if state then
        if blackScreenGui and blackScreenGui.Parent then return; end;
        blackScreenToken += 1;
        blackScreenStart = clock();
        local myToken = blackScreenToken;
        pcall(function()
            local sg = Instance.new("ScreenGui");
            sg.Name = "TTJY_BlackScreen";
            sg.IgnoreGuiInset = true;
            sg.DisplayOrder = -1;
            sg.ResetOnSpawn = false;

            local bg = Instance.new("Frame");
            bg.Size = UDim2.new(1, 0, 1, 0);
            bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
            bg.BackgroundTransparency = 0.08;
            bg.BorderSizePixel = 0;
            bg.Parent = sg;

            local stack = Instance.new("Frame");
            stack.Size = UDim2.new(0, 720, 0, 380);
            stack.Position = UDim2.new(0.5, -360, 0.5, -190);
            stack.BackgroundTransparency = 1;
            stack.BorderSizePixel = 0;
            stack.Parent = bg;

            local vlist = Instance.new("UIListLayout");
            vlist.HorizontalAlignment = Enum.HorizontalAlignment.Center;
            vlist.VerticalAlignment = Enum.VerticalAlignment.Center;
            vlist.Padding = UDim.new(0, 7);
            vlist.SortOrder = Enum.SortOrder.LayoutOrder;
            vlist.Parent = stack;

            local logo = Instance.new("ImageLabel");
            logo.Size = UDim2.new(0, 64, 0, 64);
            logo.BackgroundTransparency = 1;
            logo.ScaleType = Enum.ScaleType.Fit;
            logo.LayoutOrder = 1;
            if getcustomasset and isfile and isfile(FOLBASE .. "TTJYStudio.png") then
                local okL, asset = pcall(getcustomasset, FOLBASE .. "TTJYStudio.png");
                if okL and asset then logo.Image = asset; end;
            end;
            logo.Parent = stack;

            local titleLbl = Instance.new("TextLabel");
            titleLbl.Size = UDim2.new(1, 0, 0, 30);
            titleLbl.BackgroundTransparency = 1;
            titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255);
            titleLbl.TextStrokeTransparency = 0.5;
            titleLbl.TextSize = 22;
            titleLbl.Font = Enum.Font.GothamBold;
            titleLbl.Text = "TTJY Studio";
            titleLbl.LayoutOrder = 2;
            titleLbl.Parent = stack;

            local mkIconRow = function(order, iconId, textColor, textSize)
                local row = Instance.new("Frame");
                row.Size = UDim2.new(1, 0, 0, 24);
                row.BackgroundTransparency = 1;
                row.LayoutOrder = order;
                row.Parent = stack;

                local hl = Instance.new("UIListLayout");
                hl.FillDirection = Enum.FillDirection.Horizontal;
                hl.HorizontalAlignment = Enum.HorizontalAlignment.Center;
                hl.VerticalAlignment = Enum.VerticalAlignment.Center;
                hl.Padding = UDim.new(0, 8);
                hl.Parent = row;

                if iconId then
                    local img = Instance.new("ImageLabel");
                    img.Size = UDim2.new(0, 20, 0, 20);
                    img.BackgroundTransparency = 1;
                    img.ScaleType = Enum.ScaleType.Fit;
                    img.Image = iconId;
                    img.Parent = row;
                end;

                local lbl = Instance.new("TextLabel");
                lbl.AutomaticSize = Enum.AutomaticSize.X;
                lbl.Size = UDim2.new(0, 0, 1, 0);
                lbl.BackgroundTransparency = 1;
                lbl.TextColor3 = textColor or Color3.fromRGB(235, 235, 240);
                lbl.TextStrokeTransparency = 0.55;
                lbl.TextSize = textSize or 16;
                lbl.Font = Enum.Font.GothamMedium;
                lbl.RichText = true;
                lbl.Parent = row;
                return lbl;
            end;

            local stageLbl = mkIconRow(3, "rbxassetid://138110376609188", Color3.fromRGB(245, 245, 250), 16);
            local powerLbl = mkIconRow(4, "rbxassetid://117813037784699", Color3.fromRGB(255, 225, 130), 16);
            local dnaLbl = mkIconRow(5, "rbxassetid://101586377348241", Color3.fromRGB(130, 225, 255), 15);
            local rollLbl = mkIconRow(6, "rbxassetid://121524785967808", Color3.fromRGB(220, 195, 255), 15);
            local petLbl = mkIconRow(7, "rbxassetid://84945874223750", Color3.fromRGB(205, 235, 215), 15);
            local killLbl = mkIconRow(8, "rbxassetid://128076570472123", Color3.fromRGB(255, 185, 185), 15);
            local runtimeLbl = mkIconRow(9, nil, Color3.fromRGB(175, 175, 185), 14);

            local refreshHud = function()
                local stage = mfloor(tonumber(LocalPlayer:GetAttribute("Stage")) or 1);
                local rebirths = mfloor(tonumber(LocalPlayer:GetAttribute("Rebirths")) or 0);
                local zone = tostring(LocalPlayer:GetAttribute("Zone") or "Main");
                local ls = LocalPlayer:FindFirstChild("leaderstats");
                local stageName = ls and ls:FindFirstChild("Stage") and tostring(ls.Stage.Value) or tostring(stage);
                local power = tonumber(LocalPlayer:GetAttribute("Power")) or 0;
                local need = tonumber(LocalPlayer:GetAttribute("Need")) or 0;
                local pct = (need > 0) and mmin(100, power / need * 100) or 100;
                local mult = tonumber(LocalPlayer:GetAttribute("PowerMult")) or 1;
                local dna = tonumber(LocalPlayer:GetAttribute("DNA")) or 0;
                local worms = tonumber(LocalPlayer:GetAttribute("Worms")) or 0;
                local tokens = tonumber(LocalPlayer:GetAttribute("RollTokens")) or 0;
                local breed = tostring(LocalPlayer:GetAttribute("Breed") or "Wild");
                local kills = tonumber(LocalPlayer:GetAttribute("Kills")) or 0;
                local lostEggs = decodeJsonAttr("LostEggs");
                local eqPets = decodeJsonAttr("PetsEquipped");
                local ownedPets = decodeJsonAttr("PetsOwned");

                stageLbl.Text = str.format("Stage : %d (%s)  |  Rebirths : %d  |  Zone : %s", stage, stageName, rebirths, zone);
                powerLbl.Text = str.format("Power : %s / %s (%.1f%%)  |  Mult : %.2fx", fmtComma(power), fmtComma(need), pct, mult);
                dnaLbl.Text = str.format("DNA : %s  |  Worms : %s", fmtComma(dna), fmtComma(worms));
                rollLbl.Text = str.format("Roll Tokens : %s  |  Breed : %s  |  Lost Eggs : %d", fmtComma(tokens), breed, #lostEggs);
                petLbl.Text = str.format("Pets : %d / %d  |  Owned : %d", #eqPets, cachedPetSlots, #ownedPets);
                killLbl.Text = str.format("Kills : %s  |  Bite : %s", fmtComma(kills), fmtComma(LocalPlayer:GetAttribute("StatBite")));
                runtimeLbl.Text = str.format("Runtime : %ds", mfloor(clock() - blackScreenStart));
            end;

            sg.Parent = (gethui and gethui()) or CoreGui;
            blackScreenGui = sg;

            tspawn(function()
                while running and blackScreenGui == sg and sg.Parent and myToken == blackScreenToken and (not CoruTask or not CoruTask.CoreDestroyed) do
                    pcall(refreshHud);
                    twait(1.5);
                end;
            end);
        end);
    else
        blackScreenToken += 1;
        if blackScreenGui then
            pcall(function() blackScreenGui:Destroy(); end);
            blackScreenGui = nil;
        end;
    end;
end;

local applyFpsCap = function(val)
    local n = mfloor(tonumber(val) or 0);
    if setfpscap then
        pcall(setfpscap, n > 0 and n or 999);
    end;
end;

local espFolder, espItems = nil, {};

local clearESP = function()
    for m, gui in pairs(espItems) do
        pcall(gui.Destroy, gui);
        espItems[m] = nil;
    end;
end;

local updateESP = function()
    local ant = Config.Ant;
    if not espFolder or not espFolder.Parent then
        espFolder = Instance.new("Folder");
        espFolder.Name = "TTJY_ESP";
        espFolder.Parent = (gethui and gethui()) or CoreGui;
    end;
    local targetType = ant.ESPTarget or "Players + Bots";
    local myMaxHp = tonumber(currentChar and currentChar:GetAttribute("MaxHP")) or tonumber(LocalPlayer:GetAttribute("StatHp")) or 0;
    local seen = {};
    for i = 1, #pvpList do
        local entry = pvpList[i];
        local c = entry.model;
        if c and c.Parent and c ~= currentChar and c:GetAttribute("Dead") ~= true then
            local isBot = c:GetAttribute("IsBot") == true;
            if targetType == "Players + Bots" or (targetType == "Players Only" and not isBot) or (targetType == "Bots Only" and isBot) then
                local root = entry.root;
                if not (root and root.Parent) then
                    root = c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart or c:FindFirstChildWhichIsA("BasePart");
                    entry.root = root;
                end;
                if root then
                    local gui = espItems[c];
                    if not gui then
                        gui = Instance.new("BillboardGui");
                        gui.Name = "ESP";
                        gui.AlwaysOnTop = true;
                        gui.Size = UDim2.fromOffset(260, 34);
                        gui.StudsOffsetWorldSpace = Vector3.new(0, (tonumber(c:GetAttribute("BodyHeight")) or 3) + 3, 0);
                        gui.MaxDistance = 3000;
                        local lbl = Instance.new("TextLabel");
                        lbl.Name = "L";
                        lbl.Size = UDim2.fromScale(1, 1);
                        lbl.BackgroundTransparency = 1;
                        lbl.TextSize = 14;
                        lbl.Font = Enum.Font.GothamBold;
                        lbl.TextStrokeTransparency = 0.4;
                        lbl.Parent = gui;
                        gui.Adornee = root;
                        gui.Parent = espFolder;
                        espItems[c] = gui;
                    elseif gui.Adornee ~= root then
                        gui.Adornee = root;
                    end;
                    local hp = tonumber(c:GetAttribute("HP")) or 0;
                    local maxHp = tonumber(c:GetAttribute("MaxHP")) or hp;
                    local tStage = tonumber(c:GetAttribute("Stage")) or 1;
                    local lbl = gui:FindFirstChild("L");
                    if lbl then
                        lbl.Text = str.format("%s%s [S%d] %s/%s HP (%s)", tostring(c:GetAttribute("DisplayName") or c.Name), isBot and " [BOT]" or "", tStage, fmtComma(hp), fmtComma(maxHp), tostring(c:GetAttribute("Zone") or "?"));
                        local stronger = tStage > cachedStage or (myMaxHp > 0 and maxHp > myMaxHp);
                        lbl.TextColor3 = stronger and Color3.fromRGB(255, 80, 80) or Color3.fromRGB(80, 255, 120);
                    end;
                    seen[c] = true;
                end;
            end;
        end;
    end;
    for m, gui in pairs(espItems) do
        if not seen[m] then
            pcall(gui.Destroy, gui);
            espItems[m] = nil;
        end;
    end;
end;

local MoveMod = {
    origHasPass = nil,
    stateTbl = nil,
    origSprintMult = type(AntConfig.Sprint) == "table" and AntConfig.Sprint.Mult or 1.55,
    origFlyStamina = type(AntConfig.FlyPro) == "table" and AntConfig.FlyPro.StaminaSeconds or 9,
    origFlyStartCost = type(AntConfig.FlyPro) == "table" and AntConfig.FlyPro.StartCost or 0.25,
};
MoveMod.applySprint = function()
    if type(AntConfig.Sprint) == "table" then
        local ant = Config.Ant;
        AntConfig.Sprint.Mult = (ant and ant.InfSprint and tonumber(ant.SprintMult)) or MoveMod.origSprintMult;
    end;
end;
MoveMod.applyFly = function()
    if type(AntConfig.FlyPro) == "table" then
        local ant = Config.Ant;
        if ant and ant.UnlockFly then
            AntConfig.FlyPro.StaminaSeconds = 99999;
            AntConfig.FlyPro.StartCost = 0;
        else
            AntConfig.FlyPro.StaminaSeconds = MoveMod.origFlyStamina;
            AntConfig.FlyPro.StartCost = MoveMod.origFlyStartCost;
        end;
    end;
end;
MoveMod.checkLimitedStock = function()
    local lines = {};
    local attrs = AntState:GetAttributes();
    local keys = {};
    for k, _ in pairs(attrs) do
        local name = str.match(tostring(k), "^Limited_(.+)_Stock$");
        if name then tinsert(keys, name); end;
    end;
    tsort(keys);
    for i = 1, #keys do
        local name = keys[i];
        local stock = tonumber(attrs["Limited_" .. name .. "_Stock"]) or 0;
        local sold = tonumber(attrs["Limited_" .. name .. "_Sold"]) or 0;
        local left = mmax(0, stock - sold);
        tinsert(lines, str.format("%s: %d / %d left", name, left, stock));
    end;
    if #lines == 0 then
        notify("Limited Packs", "No Limited Pack stock data found.", "info", 4);
    else
        notify("Limited Packs Stock", table.concat(lines, "\n"), "package", 7);
    end;
end;

local AutoData = {
    Welcome = GG.WelcomeExport and GG.WelcomeExport() or {
        {type = "Paragraph", EN = "TTJY Studio - Ant", EN2 = "Auto Orb Teleport, Auto Evolve, Auto Rebirth, Mutation, Playtime & Quests."};
    };
    Clients = Client and Client.AutoData or {};
    SmartAuto = {
        {Title = "All-in-One Smart Auto", EN = "All-in-One Smart Auto", TH1 = "ระบบ AUTO อัจฉริยะ (ปุ่มเดียวจบ)", Open = true, dat = {
            {type = "Paragraph", EN = "One Toggle Mode", EN2 = "When enabled: Stage < 3 collects Orbs, Stage >= 3 attacks Critters (+ Ability & Pet Bite). Also enables Auto Evolve, Rebirth, Pick Path, Upgrades, Skill Tree, Worm Rain, Playtime, Quests, Pass, Kill Rewards, Best/Fuse Pets & Anti-AFK.", TH1 = "โหมดปุ่มเดียวทำทุกอย่าง", TH2 = "เลเวล(Stage) < 3 เก็บ Orb, พอถึง 3 ไปตีแมลงแทน พร้อมเปิด Evolve, Rebirth, Path, อัปเกรด, Skill Tree, Worm Rain, รับรางวัลทั้งหมด, ใส่/รวมสัตว์เลี้ยง และกันหลุด AFK ให้อัตโนมัติ"};
            {type = "Toggle", EN = "Enable Smart Auto", EN2 = "Master toggle for all essential automation", TH1 = "เปิด Smart Auto (ปุ่มเดียว)", TH2 = "เปิด/ปิดระบบอัตโนมัติทั้งหมดที่จำเป็น", Path = "SmartAuto", Indicator = "Smart Auto", Callback = function(state)
                if not state then setCachedCollide(true); end;
                notify("Smart Auto", state and "Enabled! Farming Orbs → Critters automatically." or "Disabled.", state and "sparkles" or "info", 3);
            end};
            {type = "Slider", EN = "Switch to Critters at Stage", EN2 = "Collect Orbs below this Stage, attack Critters at or above it (default: 3)", TH1 = "เปลี่ยนไปตีแมลงที่เลเวล (Stage)", TH2 = "ต่ำกว่าค่านี้เก็บ Orb, ถึงค่านี้ไปตีแมลง (ค่าเริ่มต้น 3)", Value = {Min = 1, Max = 16, Step = 1}, Path = "SmartCritterStage"};
            {type = "Toggle", EN = "Low HP → Collect Orbs", EN2 = "When HP drops low while attacking critters, switch to collecting Orbs until HP recovers to 85%", TH1 = "เลือดน้อย → ไปเก็บ Orb แทน", TH2 = "เมื่อเลือดต่ำกว่าที่กำหนดจะหนีไปเก็บ Orb จนเลือดฟื้นถึง 85%", Path = "LowHpOrbFallback", Indicator = "Low HP Orb"};
            {type = "Slider", EN = "Low HP Trigger (%)", EN2 = "Switch to Orbs when HP% drops to or below this value", TH1 = "เกณฑ์เลือดน้อย (%)", TH2 = "เมื่อเลือดต่ำกว่า % นี้จะสลับไปเก็บ Orb", Value = {Min = 10, Max = 80, Step = 5}, Path = "LowHpOrbPct"};
            {type = "Toggle", EN = "Auto Rejoin on Kick", EN2 = "Automatically rejoin the game if kicked or disconnected", TH1 = "เข้าเกมใหม่อัตโนมัติเมื่อโดนเตะ", TH2 = "ดัก ErrorPrompt แล้ว Teleport กลับเข้าแมพเดิมอัตโนมัติ", Path = "AutoRejoin", Indicator = "Auto Rejoin"};
            {type = "Button", EN = "Check Damage vs Enemy HP", TH1 = "คำนวณดาเมจ & เทียบเลือดกับมอน", Icon = "swords", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                tspawn(showCombatComparison);
            end};
        }};
    };
    Farming = {
        {Title = "Orb Collection", EN = "Orb Collection", TH1 = "เก็บ Orb อัตโนมัติ", Open = true, dat = {
            {type = "Dropdown", EN = "Move Mode", EN2 = "Choose between instant TP or smooth Tween", TH1 = "รูปแบบการเคลื่อนที่", TH2 = "เลือก TP (วาปทันที) หรือ Tween (บินเรียบ)", Values = {"TP", "Tween"}, Path = "MoveMode"};
            {type = "Toggle", EN = "Auto Collect Orbs", EN2 = "Move continuously to the closest orb in workspace.ClientOrbs", TH1 = "เก็บ Orb อัตโนมัติ", TH2 = "ไปเก็บ Orb ที่ใกล้ที่สุดต่อเนื่องตามโหมดที่เลือก", Path = "AutoOrbs", Indicator = "Auto Orbs", Callback = function(state)
                if not state then setCachedCollide(true); end;
            end};
            {type = "Slider", EN = "Tween Speed", EN2 = "Movement speed when Move Mode is Tween (studs/sec)", TH1 = "ความเร็ว Tween (studs/s)", TH2 = "ใช้เมื่อเลือกโหมด Tween", Value = {Min = 50, Max = 1000, Step = 25}, Path = "TweenSpeed"};
            {type = "Slider", EN = "Teleport Delay", EN2 = "Delay between teleports in TP mode (0 = every frame)", TH1 = "ดีเลย์การวาป (วินาที)", TH2 = "ใช้เมื่อเลือกโหมด TP (0 = ทุกเฟรม)", Value = {Min = 0, Max = 0.5, Step = 0.01}, Path = "OrbDelay"};
        }};
        {Title = "Critter Farming", EN = "Critter Farming", TH1 = "ตีแมลงอัตโนมัติ (Critters)", Open = true, dat = {
            {type = "Toggle", EN = "Auto Attack Critters", EN2 = "Move to & bite critters in workspace.Ants.Critters", TH1 = "ตีแมลงอัตโนมัติ", TH2 = "เข้าใกล้และกัดแมลงใน workspace.Ants.Critters", Path = "AutoCritters", Indicator = "Auto Critters", Callback = function(state)
                if not state then setCachedCollide(true); end;
            end};
            {type = "Dropdown", EN = "Target Mode", EN2 = "Closest = nearest critter, By Name = selected names only", TH1 = "โหมดเลือกเป้าหมาย", TH2 = "Closest = ใกล้ที่สุด, By Name = เลือกตามชื่อ", Values = {"Closest", "By Name"}, Path = "CritterMode"};
            {type = "Dropdown", EN = "Critter Names", EN2 = "Select critter names from workspace.Ants.Critters", TH1 = "เลือกชื่อแมลง", TH2 = "เลือกได้หลายชื่อ (ใช้เมื่อโหมดเป็น By Name)", Global = "CritterNameList", Multi = true, SearchBarEnabled = true, Values = getCritterNames(), Path = "CritterNames", RECall = {EN = "Refresh Critters", TH1 = "รีเฟรชรายชื่อแมลง", Icon = "refresh-cw", Flag = nil, RECall = function()
                return RefreshCritters();
            end}};
            {type = "Slider", EN = "Bite Delay", EN2 = "Delay between Bite remote calls (server cooldown is 0.55s)", TH1 = "ดีเลย์การกัด (วินาที)", TH2 = "หน่วงเวลาการยิง Bite (เซิร์ฟเวอร์ล็อก Cooldown 0.55 วิ)", Value = {Min = 0.05, Max = 1, Step = 0.05}, Path = "BiteDelay"};
            {type = "Toggle", EN = "Skip Attack Animation", EN2 = "Skip client bite animation & hitstop freeze", TH1 = "ข้ามอนิเมชั่นตอนตี", TH2 = "ตัดอนิเมชั่นกัดและอาการค้าง HitStop ออก", Path = "SkipAttackAnim", Indicator = "Skip Anim"};
            {type = "Toggle", EN = "Attack Behind Target", EN2 = "Position yourself behind the critter and face its back while biting", TH1 = "ตีข้างหลังมอน", TH2 = "ยืนหลังแมลงและหันหน้าเข้าหามันตลอดเวลา", Path = "AttackBehind", Indicator = "Behind"};
            {type = "Toggle", EN = "Auto Safe Distance", EN2 = "Auto-calculate max bite range behind target using BiteRange + BodyRadius", TH1 = "คำนวณระยะตีไกลสุดอัตโนมัติ", TH2 = "ยืนหลังมอนที่ระยะสุดเอื้อมของเรา (BiteRange + BodyRadius - 0.6)", Path = "AutoSweetSpot"};
            {type = "Slider", EN = "Behind Distance", EN2 = "Manual distance behind target (used when Auto Safe Distance is off)", TH1 = "ระยะห่างหลังมอน (manual)", TH2 = "ใช้เมื่อปิดคำนวณระยะอัตโนมัติ", Value = {Min = 1, Max = 15, Step = 0.5}, Path = "BehindDistance"};
        }};
        {Title = "Worm Rain & Lost Eggs", EN = "Worm Rain & Lost Eggs", TH1 = "ฝนหนอน & ไข่ลับ", Open = true, dat = {
            {type = "Toggle", EN = "Auto Collect Worms", EN2 = "Teleport & collect worms automatically during Worm Rain", TH1 = "เก็บหนอนอัตโนมัติ (Worm Rain)", TH2 = "วาปเก็บและยิง CollectWorm ช่วง WormRain", Path = "AutoWorms", Indicator = "Auto Worms"};
            {type = "Toggle", EN = "Auto Collect Lost Eggs", EN2 = "Automatically visit any uncollected Lost Eggs in workspace.Game.LostEggs", TH1 = "เก็บไข่ลับอัตโนมัติ", TH2 = "เช็ก Attribute LostEggs แล้ววาปไปเก็บไข่ที่ยังไม่มี", Path = "AutoLostEggs", Indicator = "Auto Lost Eggs"};
            {type = "Button", EN = "Collect Lost Eggs Once", TH1 = "วาปเก็บไข่ลับทั้งหมดทันที", Icon = "egg", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                tspawn(collectLostEggsOnce);
            end};
        }};
        {Title = "Progression", EN = "Progression", TH1 = "อัปเกรดอัตโนมัติ", Open = true, dat = {
            {type = "Toggle", EN = "Auto Evolve", EN2 = "Automatically invoke Evolve when EvoBar is full", TH1 = "Evolve อัตโนมัติ", TH2 = "เช็ก EvoBar เมื่อเต็มแล้วกด Evolve อัตโนมัติ", Path = "AutoEvolve", Indicator = "Auto Evolve"};
            {type = "Toggle", EN = "Auto Rebirth", EN2 = "Automatically invoke Rebirth when EvoSub reaches N/N", TH1 = "Rebirth อัตโนมัติ", TH2 = "เช็ก EvoSub เมื่อครบ N/N แล้วกด Rebirth อัตโนมัติ", Path = "AutoRebirth", Indicator = "Auto Rebirth"};
        }};
    };
    Upgrades = {
        {Title = "DNA Upgrades", EN = "DNA Upgrades", TH1 = "อัปเกรดด้วย DNA", Open = true, dat = {
            {type = "Dropdown", EN = "Select Upgrades", EN2 = "Choose which DNA upgrades to buy", TH1 = "เลือกสเตตัสที่จะอัป", TH2 = "เลือกได้หลายอัน (Jaws, Shell, Legs, Magnet, Appetite, Regen)", Multi = true, Values = {"Jaws", "Shell", "Legs", "Magnet", "Appetite", "Regen"}, Path = "SelectedUpgrades"};
            {type = "Toggle", EN = "Auto Buy Upgrades", EN2 = "Automatically buy selected upgrades when DNA is enough", TH1 = "ซื้ออัปเกรดอัตโนมัติ", TH2 = "เช็ก DNA แล้วซื้ออัปเกรดที่เลือกให้อัตโนมัติ", Path = "AutoUpgrades", Indicator = "Auto Upgrades"};
            {type = "Button", EN = "Buy Selected Once", TH1 = "กดซื้อที่เลือก 1 รอบ", Icon = "circle-arrow-up", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                tspawn(buyUpgradesOnce, true);
            end};
        }};
        {Title = "Skill Tree", EN = "Skill Tree", TH1 = "สายสกิล (Skill Tree)", Open = true, dat = {
            {type = "Dropdown", EN = "Select Branches", EN2 = "SP = Speed, DM = Damage, PW = Power, LK = Luck", TH1 = "เลือกสายสกิล", TH2 = "SP=เร็ว, DM=ดาเมจ, PW=พลัง, LK=โชค", Multi = true, Values = {"SP", "DM", "PW", "LK"}, Path = "SelectedBranches"};
            {type = "Toggle", EN = "Auto Buy Skill Tree", EN2 = "Automatically buy open nodes in selected branches", TH1 = "อัป Skill Tree อัตโนมัติ", TH2 = "เช็กโหนดที่เปิดอยู่แล้วซื้ออัตโนมัติเมื่อ DNA พอ", Path = "AutoTree", Indicator = "Auto Tree"};
            {type = "Button", EN = "Buy Open Nodes Once", TH1 = "กดอัปโหนดที่เปิด 1 รอบ", Icon = "git-branch", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                tspawn(buyTreeOnce, true);
            end};
        }};
    };
    Mutation = {
        {Title = "Roll Mutation", EN = "Roll Mutation", TH1 = "สุ่ม Mutation", Open = true, dat = {
            {type = "Dropdown", EN = "Mutation Slot", EN2 = "Select roll amount passed to RollMutation (1 or 5)", TH1 = "เลือกจำนวนสุ่ม", TH2 = "เลือก 1 หรือ 5 สำหรับ RollMutation", Values = {"1", "5"}, Path = "MutationIndex"};
            {type = "Button", EN = "Roll Once", TH1 = "สุ่ม 1 ครั้ง", Icon = "dices", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                tspawn(rollMutation);
            end};
            {type = "Toggle", EN = "Auto Roll Mutation", EN2 = "Continuously invoke RollMutation with selected slot", TH1 = "สุ่ม Mutation อัตโนมัติ", TH2 = "สุ่มซ้ำอัตโนมัติตามช่องที่เลือก", Path = "AutoRoll", Indicator = "Auto Roll"};
            {type = "Slider", EN = "Roll Delay", EN2 = "Delay between auto rolls in seconds", TH1 = "ดีเลย์การสุ่ม (วินาที)", TH2 = "หน่วงเวลาแต่ละครั้งที่สุ่ม", Value = {Min = 0.1, Max = 2, Step = 0.05}, Path = "RollDelay"};
        }};
        {Title = "Equip Mutation", EN = "Equip Mutation", TH1 = "สวมใส่ Mutation", Open = true, dat = {
            {type = "Dropdown", EN = "Equip Slot", EN2 = "Target mutation slot (1-4)", TH1 = "ช่องที่ต้องการใส่", TH2 = "เลือกช่อง 1-4", Values = {"1", "2", "3", "4"}, Path = "EquipMutSlot"};
            {type = "Dropdown", EN = "Owned Mutation", EN2 = "Select an owned mutation from your inventory", TH1 = "เลือก Mutation ที่มี", TH2 = "ดึงจาก Attribute Mutations", Global = "OwnedMutationList", SearchBarEnabled = true, Values = getOwnedMutationList(), Path = "EquipMutKey", RECall = {EN = "Refresh Mutations", TH1 = "รีเฟรชรายการ", Icon = "refresh-cw", Flag = nil, RECall = function()
                local list = getOwnedMutationList();
                local drp = Windy and Windy.ScriptCache and Windy.ScriptCache.OwnedMutationList;
                if drp then drp.Values = list; drp:Refresh(list); end;
                return list;
            end}};
            {type = "Button", EN = "Equip Selected Mutation", TH1 = "สวมใส่ Mutation ที่เลือก", Icon = "check", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                tspawn(equipMutationAction);
            end};
        }};
    };
    Evolution = {
        {Title = "Breed & Reset", EN = "Breed & Reset", TH1 = "สายพันธุ์ & รีเซ็ต", Open = true, dat = {
            {type = "Dropdown", EN = "Select Breed", EN2 = "Choose ant breed (must be unlocked)", TH1 = "เลือกสายพันธุ์", TH2 = "เลือกสายพันธุ์มดสำหรับ SetBreed", SearchBarEnabled = true, Values = getBreedList(), Path = "SelectedBreed"};
            {type = "Button", EN = "Apply Breed", TH1 = "เปลี่ยนสายพันธุ์", Icon = "sparkles", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                tspawn(setBreedAction);
            end};
            {type = "Button", EN = "Reset Ant", TH1 = "รีเซ็ตมด (ResetAnt)", Icon = "rotate-ccw", Justify = "Center", Color = "Red", Flag = nil, Callback = function()
                tspawn(resetAntAction);
            end};
        }};
        {Title = "Evolution Path", EN = "Evolution Path", TH1 = "เลือกสายวิวัฒนาการ (Path)", Open = true, dat = {
            {type = "Dropdown", EN = "Preferred Path", EN2 = "Path to auto-pick when offered (Any = first offer)", TH1 = "สายที่ต้องการเลือก", TH2 = "เลือกอัตโนมัติเมื่อมีตัวเลือก Path ขึ้น", Values = getPathList(), Path = "PreferredPath"};
            {type = "Toggle", EN = "Auto Pick Path", EN2 = "Automatically pick evolution path from EvoPath offers", TH1 = "เลือก Path อัตโนมัติ", TH2 = "เช็ก Attribute EvoPath แล้วเลือกให้อัตโนมัติ", Path = "AutoPickPath", Indicator = "Auto Path"};
        }};
    };
    PetsCosmetics = {
        {Title = "Pets", EN = "Pets", TH1 = "สัตว์เลี้ยง (Pets)", Open = true, dat = {
            {type = "Dropdown", EN = "Select Egg", EN2 = "Choose egg to hatch with DNA", TH1 = "เลือกไข่ที่จะสุ่ม", TH2 = "เลือกไข่สำหรับ HatchPet", Values = getEggList(), Path = "SelectedEgg"};
            {type = "Button", EN = "Hatch Once", TH1 = "สุ่มไข่ 1 ครั้ง", Icon = "egg", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                tspawn(hatchPetAction, true);
            end};
            {type = "Toggle", EN = "Auto Hatch Pet", EN2 = "Continuously hatch selected egg", TH1 = "สุ่มไข่อัตโนมัติ", TH2 = "สุ่มไข่ที่เลือกต่อเนื่อง", Path = "AutoHatch", Indicator = "Auto Hatch"};
            {type = "Slider", EN = "Hatch Delay", EN2 = "Delay between hatches (seconds)", TH1 = "ดีเลย์สุ่มไข่ (วินาที)", TH2 = "หน่วงเวลาการสุ่มไข่", Value = {Min = 0.1, Max = 2, Step = 0.05}, Path = "HatchDelay"};
            {type = "Button", EN = "Equip Best Pets", TH1 = "ใส่สัตว์เลี้ยงที่ดีที่สุด", Icon = "paw-print", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                tspawn(equipBestPetsAction, true);
            end};
            {type = "Toggle", EN = "Auto Equip Best Pets", EN2 = "Periodically equip best pets", TH1 = "ใส่ตัวดีที่สุดอัตโนมัติ", TH2 = "กด EquipPet('best') ให้อัตโนมัติ", Path = "AutoBestPets", Indicator = "Auto Best Pets"};
            {type = "Button", EN = "Fuse All Ready Pets", TH1 = "รวมร่างสัตว์เลี้ยงที่พร้อม", Icon = "sparkles", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                tspawn(fuseAllPetsAction, true);
            end};
            {type = "Toggle", EN = "Auto Fuse Pets", EN2 = "Automatically fuse duplicate pets when ready", TH1 = "รวมร่างสัตว์เลี้ยงอัตโนมัติ", TH2 = "รวมร่างตัวซ้ำให้อัตโนมัติเมื่อจำนวนครบ", Path = "AutoFusePets", Indicator = "Auto Fuse"};
        }};
        {Title = "Cosmetics", EN = "Cosmetics", TH1 = "คอสเมติก (Cosmetics)", Open = true, dat = {
            {type = "Dropdown", EN = "Crate Slot", EN2 = "Select slot to open cosmetic crate", TH1 = "เลือกช่องสุ่มกล่อง", TH2 = "เลือกช่องสำหรับ CosmeticCrate", Values = getCosmeticSlots(), Path = "CrateSlot"};
            {type = "Button", EN = "Open Cosmetic Crate", TH1 = "เปิดกล่องคอสเมติก", Icon = "package", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                tspawn(openCosmeticCrateAction, true);
            end};
            {type = "Toggle", EN = "Auto Open Crate", EN2 = "Continuously open cosmetic crate for selected slot", TH1 = "เปิดกล่องอัตโนมัติ", TH2 = "สุ่มเปิดกล่องคอสเมติกต่อเนื่อง", Path = "AutoCrate", Indicator = "Auto Crate"};
            {type = "Dropdown", EN = "Owned Cosmetic", EN2 = "Select an owned cosmetic to equip", TH1 = "เลือกคอสเมติกที่มี", TH2 = "ดึงจาก Attribute CosOwned", Global = "OwnedCosmeticList", SearchBarEnabled = true, Values = getOwnedCosmeticList(), Path = "EquipCosmeticKey", RECall = {EN = "Refresh Cosmetics", TH1 = "รีเฟรชรายการ", Icon = "refresh-cw", Flag = nil, RECall = function()
                local list = getOwnedCosmeticList();
                local drp = Windy and Windy.ScriptCache and Windy.ScriptCache.OwnedCosmeticList;
                if drp then drp.Values = list; drp:Refresh(list); end;
                return list;
            end}};
            {type = "Button", EN = "Equip Selected Cosmetic", TH1 = "สวมใส่คอสเมติกที่เลือก", Icon = "shirt", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                tspawn(equipCosmeticAction);
            end};
        }};
    };
    CombatModes = {
        {Title = "Kill Players (PvP)", EN = "Kill Players (PvP)", TH1 = "ไล่ฆ่าผู้เล่นอื่น (PvP)", Open = true, dat = {
            {type = "Toggle", EN = "Auto Kill Players / Ants", EN2 = "Chase & bite other players or bots outside SafeZone", TH1 = "ไล่ฆ่าคนอื่นอัตโนมัติ", TH2 = "วาป/บินเข้าไปกัดผู้เล่นหรือบอทนอก SafeZone อัตโนมัติ", Path = "AutoKillPlayers", Indicator = "Auto Kill PvP", Callback = function(state)
                if not state then setCachedCollide(true); end;
            end};
            {type = "Dropdown", EN = "Target Type", EN2 = "Choose Players + Bots, Players Only, or Bots Only", TH1 = "ประเภทเป้าหมาย", TH2 = "เลือกว่าจะตีผู้เล่นจริง บอท หรือทั้งหมด", Values = {"Players + Bots", "Players Only", "Bots Only"}, Path = "PvpTargetType"};
            {type = "Dropdown", EN = "Target Mode", EN2 = "Priority when picking an enemy ant/player", TH1 = "โหมดเลือกเป้าหมาย", TH2 = "เลือกใกล้สุด เลือดน้อยสุด Stage ต่ำสุด หรือเจาะจงชื่อ", Values = {"Closest", "Lowest HP", "Lowest Stage", "By Name"}, Path = "PvpTargetMode"};
            {type = "Dropdown", EN = "Target Player Name", EN2 = "Used when Target Mode is By Name", TH1 = "เลือกชื่อเป้าหมาย", TH2 = "ใช้เมื่อเลือกโหมด By Name", Global = "PvpTargetList", SearchBarEnabled = true, AllowNone = true, Values = getPvpPlayerList(), Path = "PvpTargetName", RECall = {EN = "Refresh Players", TH1 = "รีเฟรชรายชื่อ", Icon = "refresh-cw", Flag = nil, RECall = function()
                local list = getPvpPlayerList();
                local drp = Windy and Windy.ScriptCache and Windy.ScriptCache.PvpTargetList;
                if drp then drp.Values = list; drp:Refresh(list); end;
                return list;
            end}};
            {type = "Toggle", EN = "Skip Shielded Targets", EN2 = "Ignore targets with active spawn/safe shield", TH1 = "ข้ามตัวที่มีเกราะป้องกัน", TH2 = "ไม่ไปไล่ตีคนที่เพิ่งเกิดหรือยังมีเกราะ ShieldUntil", Path = "PvpSkipShielded", Indicator = "Skip Shield"};
            {type = "Toggle", EN = "Skip Stronger Targets", EN2 = "Skip players/bots with higher Stage or higher MaxHP than you", TH1 = "ไม่ตีคนที่เก่งกว่า", TH2 = "ข้ามผู้เล่นหรือบอทที่ Stage หรือ MaxHP สูงกว่าเรา", Path = "PvpSkipStronger", Indicator = "No Stronger PvP"};
        }};
        {Title = "Combat Skills", EN = "Combat Skills", TH1 = "สกิลต่อสู้", Open = true, dat = {
            {type = "Toggle", EN = "Auto Ability (Spit)", EN2 = "Automatically fire Ability('Spit', targetPos) while attacking", TH1 = "ใช้สกิลอัตโนมัติ", TH2 = "ยิงสกิลใส่เป้าหมายระหว่างตีแมลง", Path = "AutoAbility", Indicator = "Auto Ability"};
            {type = "Toggle", EN = "Auto Pet Bite", EN2 = "Also fire BitePet for equipped pets while attacking", TH1 = "ให้สัตว์เลี้ยงช่วยกัด", TH2 = "ยิง BitePet ช่วยโจมตี", Path = "AutoBitePet", Indicator = "Auto BitePet"};
        }};
        {Title = "Infinity Tower", EN = "Infinity Tower", TH1 = "หอคอย (Tower)", Open = true, dat = {
            {type = "Slider", EN = "Tower Tier", EN2 = "Select tower tier to enter", TH1 = "ระดับ Tower (Tier)", TH2 = "เลือกระดับชั้นที่จะเข้า", Value = {Min = 1, Max = 50, Step = 1}, Path = "TowerTier"};
            {type = "Dropdown", EN = "Key Multiplier", EN2 = "Choose 1x, 2x, or 5x keys", TH1 = "ตัวคูณกุญแจ", TH2 = "เลือก 1x / 2x / 5x", Values = {"1x (1 Key)", "2x (2 Keys)", "5x (5 Keys)"}, Path = "TowerMult"};
            {type = "Button", EN = "Enter Tower", TH1 = "เข้า Tower", Icon = "castle", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                tspawn(enterTowerAction);
            end};
            {type = "Button", EN = "Claim Daily Tower Keys", TH1 = "รับกุญแจ Tower รายวัน", Icon = "gift", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                tspawn(claimTowerDailyAction);
            end};
        }};
        {Title = "Dungeon & Zones", EN = "Dungeon & Zones", TH1 = "ดันเจี้ยน & ย้ายโซน", Open = true, dat = {
            {type = "Button", EN = "Join Dungeon", TH1 = "เข้าคิวดันเจี้ยน (Join)", Icon = "door-open", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                tspawn(dungeonAction, "join", false);
            end};
            {type = "Button", EN = "Start Dungeon (Go)", TH1 = "เริ่มดันเจี้ยนทันที (Go)", Icon = "swords", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                tspawn(dungeonAction, "go", false);
            end};
            {type = "Button", EN = "Leave Dungeon", TH1 = "ออกจากดันเจี้ยน (Leave)", Icon = "door-open", Justify = "Center", Color = "Red", Flag = nil, Callback = function()
                tspawn(dungeonAction, "leave", false);
            end};
            {type = "Toggle", EN = "Auto Dungeon", EN2 = "Automatically join & start dungeon runs", TH1 = "ลงดันเจี้ยนอัตโนมัติ", TH2 = "กด Join + Go อัตโนมัติเมื่อไม่ได้อยู่ในดัน", Path = "AutoDungeon", Indicator = "Auto Dungeon"};
            {type = "Space"};
            {type = "Dropdown", EN = "Select Zone", EN2 = "Choose a zone to travel to", TH1 = "เลือกโซน", TH2 = "ต้องมี Rebirth ตามเงื่อนไขของโซน", Values = getZoneList(), Path = "SelectedZone"};
            {type = "Button", EN = "Travel to Zone", TH1 = "ย้ายไปโซนที่เลือก", Icon = "compass", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                tspawn(travelZoneAction);
            end};
        }};
        {Title = "Sprint & Fly", EN = "Sprint & Fly", TH1 = "วิ่งเร็ว & บิน (Sprint / Fly)", Open = true, dat = {
            {type = "Toggle", EN = "Infinite Sprint Stamina", EN2 = "Never run out of sprint stamina and apply custom sprint multiplier", TH1 = "วิ่งไม่จำกัดสตามิน่า", TH2 = "สตามิน่าวิ่งไม่ลด และใช้ตัวคูณความเร็ววิ่งที่ตั้งไว้", Path = "InfSprint", Indicator = "Inf Sprint", Callback = function()
                MoveMod.applySprint();
            end};
            {type = "Slider", EN = "Sprint Speed Multiplier", EN2 = "WalkSpeed multiplier while sprinting (default 1.55)", TH1 = "ตัวคูณความเร็ววิ่ง", TH2 = "ค่าเริ่มต้นของเกมคือ 1.55", Value = {Min = 1.5, Max = 4, Step = 0.05}, Path = "SprintMult", Callback = function()
                MoveMod.applySprint();
            end};
            {type = "Toggle", EN = "Unlock Fly & Infinite Fly Stamina", EN2 = "Enable wing flight (Space) without Fly mutation & unlimited fly stamina", TH1 = "ปลดล็อกบิน & บินไม่จำกัด", TH2 = "กด Space บินได้โดยไม่ต้องมีปีก + สตามิน่าบินไม่หมด", Path = "UnlockFly", Indicator = "Inf Fly", Callback = function()
                MoveMod.applyFly();
            end};
        }};
    };
    Rewards = {
        {Title = "Daily & Timed Rewards", EN = "Daily & Timed Rewards", TH1 = "รางวัลรายวันและรายนาที", Open = true, dat = {
            {type = "Toggle", EN = "Auto Claim Daily", EN2 = "Claim daily reward automatically on script start", TH1 = "รับรายวันอัตโนมัติ", TH2 = "ยิง ClaimDaily ทุกครั้งที่เข้าเกม", Path = "AutoDaily", Indicator = "Auto Daily", Callback = function(state)
                if state then tspawn(claimDaily); end;
            end};
            {type = "Button", EN = "Claim Daily Now", TH1 = "รับรางวัลรายวันทันที", Icon = "gift", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                tspawn(claimDaily, true);
            end};
            {type = "Toggle", EN = "Auto Claim Playtime (1-10)", EN2 = "Automatically claim Gift1-Gift10 when label shows DONE!", TH1 = "รับรายนาทีอัตโนมัติ (1-10)", TH2 = "รับเมื่อ Playtime ขึ้น DONE!", Path = "AutoPlaytime", Indicator = "Auto Playtime"};
            {type = "Toggle", EN = "Auto Claim Quests (1-3)", EN2 = "Automatically claim Quest1-Quest3 when completed", TH1 = "รับเควสอัตโนมัติ (1-3)", TH2 = "รับเควสเมื่อทำสำเร็จ (ไม่ใช่ % และยังไม่ CLAIMED)", Path = "AutoQuests", Indicator = "Auto Quests"};
            {type = "Button", EN = "Claim Record (food)", TH1 = "รับโล่ (food)", Icon = "award", Justify = "Center", Flag = nil, Callback = function()
                tspawn(claimRecord, "food");
            end};
            {type = "Button", EN = "Claim Kill Rewards", TH1 = "รับรางวัลยอดคิล", Icon = "award", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                tspawn(claimKillRewardsAction, true);
            end};
            {type = "Toggle", EN = "Auto Claim Kill Rewards", EN2 = "Automatically claim unlocked kill milestones", TH1 = "รับรางวัลยอดคิลอัตโนมัติ", TH2 = "เช็ก Kill Milestones แล้วรับอัตโนมัติ", Path = "AutoClaimKills", Indicator = "Auto Kill"};
            {type = "Button", EN = "Claim Community Reward", TH1 = "รับรางวัลเข้ากลุ่ม", Icon = "gift", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                tspawn(claimCommunityAction);
            end};
        }};
        {Title = "Battle Pass & Mole Shop", EN = "Battle Pass & Mole Shop", TH1 = "Battle Pass & ร้านตุ่น", Open = true, dat = {
            {type = "Button", EN = "Claim All Pass Rewards", TH1 = "รับรางวัล Pass ทั้งหมด", Icon = "award", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                tspawn(claimPassAllAction, true);
            end};
            {type = "Toggle", EN = "Auto Claim Pass", EN2 = "Periodically claim available Battle Pass rewards", TH1 = "รับรางวัล Pass อัตโนมัติ", TH2 = "ยิง PassAction('claimAll') อัตโนมัติ", Path = "AutoClaimPass", Indicator = "Auto Pass"};
            {type = "Dropdown", EN = "Mole Shop Item", EN2 = "Select item to trade Worms for", TH1 = "เลือกของในร้านตุ่น", TH2 = "ใช้ Worms แลกผ่าน MoleBuy", SearchBarEnabled = true, Values = getMoleItemList(), Path = "SelectedMoleItem"};
            {type = "Button", EN = "Buy Mole Item", TH1 = "แลกของที่เลือก", Icon = "gift", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                tspawn(buyMoleItemAction, true);
            end};
            {type = "Toggle", EN = "Auto Buy Mole Item", EN2 = "Automatically buy selected Mole Shop item when Worms suffice", TH1 = "แลกร้านตุ่นอัตโนมัติ", TH2 = "ซื้ออัตโนมัติเมื่อ Worms พอ", Path = "AutoMoleBuy", Indicator = "Auto Mole"};
        }};
        {Title = "Code Redeem", EN = "Code Redeem", TH1 = "ใส่โค้ด", Open = true, dat = {
            {type = "Button", EN = "Redeem All Codes (EVOLVE, QUEEN, RELEASE, ANTS)", TH1 = "ใส่โค้ดทั้งหมด (EVOLVE, QUEEN, RELEASE, ANTS)", Icon = "ticket", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                tspawn(redeemAllCodes);
            end};
            {type = "Input", EN = "Custom Code", EN2 = "Enter a code to redeem", TH1 = "โค้ดเพิ่มเติม", TH2 = "พิมพ์โค้ดที่ต้องการใส่", Placeholder = "ANTS", Value = "", Flag = nil, Callback = function(v)
                CustomCode = v;
            end};
            {type = "Button", EN = "Redeem Custom Code", TH1 = "ใช้โค้ดที่พิมพ์", Icon = "check", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                tspawn(redeemCode, CustomCode);
            end};
        }};
    };
    Events = {
        {Title = "Power-Ups", EN = "Power-Ups", TH1 = "พาวเวอร์อัป", Open = true, dat = {
            {type = "Toggle", EN = "Auto Collect Power-Ups", EN2 = "Fly/TP to your own power-ups in workspace.AntPowerUps before they expire", TH1 = "เก็บพาวเวอร์อัปอัตโนมัติ", TH2 = "ไปเก็บพาวเวอร์อัปที่เป็นของเราก่อนหมดเวลา", Path = "AutoPowerUps", Indicator = "Auto PowerUp"};
            {type = "Dropdown", EN = "Power-Up Kinds", EN2 = "Pick which kinds to collect (empty = all)", TH1 = "ชนิดที่จะเก็บ", TH2 = "เลือกได้หลายอัน (ว่าง = เก็บทั้งหมด)", Multi = true, Values = POWERUP_KINDS, Path = "PowerUpKinds"};
        }};
        {Title = "Golden Hour", EN = "Golden Hour", TH1 = "ช่วง Golden Hour", Open = true, dat = {
            {type = "Toggle", EN = "Golden Hour Notify", EN2 = "Notify when Golden Hour is near, started, or ended", TH1 = "แจ้งเตือน Golden Hour", TH2 = "แจ้งเมื่อใกล้เริ่ม เริ่มแล้ว หรือจบแล้ว", Path = "GoldenNotify", Indicator = "Golden Notify"};
            {type = "Toggle", EN = "Farm Hard During Golden Hour", EN2 = "Auto collect orbs or fight critters only while Golden Hour (x2 DNA & Power) is active", TH1 = "ฟาร์มหนักเฉพาะช่วง Golden Hour", TH2 = "เก็บ Orb หรือตีแมลงอัตโนมัติเฉพาะช่วงที่ได้ DNA/Power x2", Path = "GoldenFarm", Indicator = "Golden Farm"};
        }};
        {Title = "Region Boss", EN = "Region Boss", TH1 = "บอสประจำโซน", Open = true, dat = {
            {type = "Toggle", EN = "Auto Region Boss", EN2 = "Chase & bite region bosses (Stage >= 5) and the Hornet Queen event boss while alive", TH1 = "ไล่ตีบอสอัตโนมัติ", TH2 = "ไปกัดบอสประจำโซน (ต้อง Stage >= 5) และบอสอีเวนต์ Hornet Queen เมื่อมีชีวิตอยู่", Path = "AutoBoss", Indicator = "Auto Boss", Callback = function(state)
                if not state then setCachedCollide(true); end;
            end};
            {type = "Dropdown", EN = "Boss Selection", EN2 = "Pick which bosses to fight (empty = all)", TH1 = "เลือกบอส", TH2 = "เลือกได้หลายอัน (ว่าง = ทุกตัว)", Multi = true, Values = BOSS_KEYS, Path = "BossSelected"};
        }};
        {Title = "Limited Packs (View Only)", EN = "Limited Packs (View Only)", TH1 = "เช็กสต็อก Limited Packs", Open = true, dat = {
            {type = "Button", EN = "Check Limited Stock", TH1 = "เช็กจำนวนคงเหลือ Limited Packs", Icon = "package", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                tspawn(MoveMod.checkLimitedStock);
            end};
        }};
    };
    Visuals = {
        {Title = "ESP", EN = "ESP", TH1 = "มองทะลุ (ESP)", Open = true, dat = {
            {type = "Toggle", EN = "Player / Bot ESP", EN2 = "Show name, Stage, HP and Zone above others (green = weaker, red = stronger)", TH1 = "ESP ผู้เล่น/บอท", TH2 = "แสดงชื่อ Stage HP โซน (เขียว = อ่อนกว่า แดง = เก่งกว่า)", Path = "ESPEnabled", Indicator = "ESP", Callback = function(state)
                if not state then clearESP(); end;
            end};
            {type = "Dropdown", EN = "ESP Targets", EN2 = "Choose Players + Bots, Players Only, or Bots Only", TH1 = "ประเภทที่แสดง", TH2 = "เลือกแสดงผู้เล่น บอท หรือทั้งหมด", Values = {"Players + Bots", "Players Only", "Bots Only"}, Path = "ESPTarget"};
        }};
    };
    Perf = {
        {Title = "Protection", EN = "Protection", TH1 = "ระบบป้องกัน (AFK)", Open = true, dat = {
            {type = "Toggle", EN = "Anti-AFK", EN2 = "Prevent Roblox idle kick automatically", TH1 = "กันหลุด AFK", TH2 = "กันโดนเตะเมื่อเปิดทิ้งไว้นาน", Path = "AntiAFK", Indicator = "Anti-AFK"};
            {type = "Button", EN = "Trigger AfkRejoin", TH1 = "ทดสอบส่ง AfkRejoin", Icon = "rotate-ccw", Justify = "Center", Flag = nil, Callback = function()
                pcall(function() Rem.AfkRejoin:FireServer({}); end);
                notify("AFK Rejoin", "Sent AfkRejoin signal.", "rotate-ccw", 3);
            end};
        }};
        {Title = "Performance / Low-Spec", EN = "Performance / Low-Spec", TH1 = "ประหยัดเครื่อง (Low-Spec)", Open = true, dat = {
            {type = "Toggle", EN = "Disable 3D Rendering (NO_3D)", EN2 = "Turn off 3D world rendering to drastically reduce GPU usage", TH1 = "ปิดเรนเดอร์ 3D (NO_3D)", TH2 = "ปิดการวาดฉาก 3D ลดภาระการ์ดจอมากที่สุด", Path = "PerfNo3D", Indicator = "No 3D", Callback = function(state)
                applyNo3D(state);
            end};
            {type = "Toggle", EN = "Low Graphics (LOW_GFX)", EN2 = "Disable shadows & set lowest quality level", TH1 = "กราฟิกต่ำสุด (LOW_GFX)", TH2 = "ปิดเงาและลดคุณภาพกราฟิกต่ำสุด", Path = "PerfLowGfx", Indicator = "Low GFX", Callback = function(state)
                applyLowGfx(state);
            end};
            {type = "Toggle", EN = "Black Screen Mode (HIDE_GUI)", EN2 = "Cover screen with black overlay to save GPU/CPU while AFK", TH1 = "โหมดจอดำประหยัดเครื่อง", TH2 = "ปิดทับหน้าจอด้วยสีดำเพื่อลดโหลดเครื่องเวลาเปิดบอททิ้งไว้", Path = "PerfBlackScreen", Indicator = "Black Screen", Callback = function(state)
                applyBlackScreen(state);
            end};
            {type = "Slider", EN = "FPS Cap (0 = Uncapped)", EN2 = "Lock FPS to reduce CPU usage (e.g. 3-15 for AFK)", TH1 = "ล็อก FPS (0 = ไม่จำกัด)", TH2 = "จำกัด FPS เพื่อลดกินเครื่อง (เช่น 3-15 ตอนฟาร์มทิ้งไว้)", Value = {Min = 0, Max = 120, Step = 1}, Path = "PerfFpsCap", Callback = function(val)
                applyFpsCap(val);
            end};
        }};
    };
    Core = {
        {Title = "General", EN = "General", TH1 = "ตั้งค่าทั่วไป", Open = true, dat = {
            {type = "Dropdown", EN = "Language", EN2 = "Switch UI display language", TH1 = "ภาษา", TH2 = "เปลี่ยนภาษาที่แสดงบน UI", Values = {"English (US)", "Thai", "Vietnamese"}, Path = "Language", Callback = function(lang)
                if Window and Window.SetLanguage then
                    Window:SetLanguage(lang);
                elseif Windy and Windy.SetLanguage then
                    Windy:SetLanguage(lang);
                end;
            end};
            {type = "Keybind", EN = "UI Toggle Key", EN2 = "Key to hide/show the menu.", TH1 = "ปุ่มเปิด/ปิดเมนู", TH2 = "ปุ่มสำหรับซ่อนหรือแสดงเมนู", Path = "UIKeybind", Callback = function(key)
                if Window and Window.SetToggleKey then
                    Window:SetToggleKey(Enum.KeyCode[key] or Enum.KeyCode.RightControl);
                end;
            end};
            {type = "Toggle", EN = "Streamer Mode", EN2 = "Hiding your name from CoreGuis", TH1 = "สตรีมเมอร์โหมด", TH2 = "ซ่อนชื่อจาก CoreGuis", Path = "StreamerMode", Indicator = "Streamer Mode", Callback = function(state)
                if SetStreamerMode then SetStreamerMode(state); end;
            end};
        }};
        {Title = "Configs", EN = "Configs", TH1 = "จัดการคอนฟิก", Open = true, dat = {
            {type = "Dropdown", EN = "Saved Configs", EN2 = "Select a config from " .. FOLBASE .. "Configs", TH1 = "คอนฟิกที่บันทึกไว้", TH2 = "เลือกคอนฟิกจาก " .. FOLBASE .. "Configs", Global = "ConfigList", SearchBarEnabled = true, AllowNone = true, Values = GetFiles("Configs"), Flag = nil, Callback = function(v)
                if not v or v == "" then return; end;
                SetTargetConfig(v);
                if Windy.ScriptCache.ConfigNameInput then Windy.ScriptCache.ConfigNameInput:Set(CurrentConfig); end;
            end, RECall = {EN = "Refresh Configs", TH1 = "รีเฟรชรายการคอนฟิก", Icon = "refresh-cw", Flag = nil, RECall = function()
                return RefreshConfigs(false);
            end}};
            {type = "Space"};
            {type = "Input", EN = "Config Name", EN2 = "Config name under " .. FOLBASE .. "Configs", TH1 = "ชื่อไฟล์คอนฟิก", TH2 = "ชื่อไฟล์คอนฟิกภายใต้ " .. FOLBASE .. "Configs", Global = "ConfigNameInput", Placeholder = "DefaultAnt", Value = "DefaultAnt", Flag = nil, Callback = function(v)
                SetTargetConfig(v);
            end};
            {type = "Toggle", EN = "Save & Load Bindable Keys", EN2 = "Include toggle keybinds when saving or loading config", TH1 = "บันทึกและโหลดปุ่มลัด", TH2 = "รวมปุ่มลัดเมื่อบันทึกหรือโหลดคอนฟิก", Value = true, IsSaveBindableToggle = true, Flag = nil};
            {type = "Button", EN = "Save Config", TH1 = "บันทึกคอนฟิก", Icon = "save", Justify = "Center", Color = "Green", IsConfigSave = true, Flag = nil, Callback = function()
                RefreshConfigs(false);
            end};
            {type = "Button", EN = "Load Config", TH1 = "โหลดคอนฟิก", Icon = "upload", Justify = "Center", Color = "Blue", IsConfigLoad = true, Flag = nil};
            {type = "Button", EN = "Delete Config", TH1 = "ลบคอนฟิก", Icon = "trash-2", Justify = "Center", Color = "Red", IsConfigDelete = true, Flag = nil, Callback = function()
                RefreshConfigs(true);
            end};
        }};
    };
    UI = {
        {Title = "Appearance", EN = "Appearance", TH1 = "รูปลักษณ์ UI", Open = true, dat = {
            {type = "Dropdown", EN = "Theme", EN2 = "Switch UI color theme", TH1 = "ธีม", TH2 = "เปลี่ยนธีมสีของ UI", SearchBarEnabled = true, Values = {"Dark", "Light", "Rose", "Plant", "Red", "Indigo", "Sky", "Violet", "Amber", "Emerald", "Midnight", "Crimson", "Monokai Pro", "Cotton Candy", "Rainbow"}, Path = "Theme", Callback = function(themeName)
                Windy:SetTheme(themeName);
            end};
            {type = "Toggle", EN = "Window Transparency", EN2 = "Toggle frosted background transparency", TH1 = "ความโปร่งใสของหน้าต่าง", TH2 = "เปิด/ปิดพื้นหลังหน้าต่างแบบโปร่งแสง", Global = "UITransparency", Path = "Transparent", Callback = function(state)
                Window:ToggleTransparency(state);
            end};
            {type = "Toggle", EN = "Acrylic Blur", EN2 = "Toggle glass DepthOfField blur behind window", TH1 = "เบลอพื้นหลังแบบ Acrylic", TH2 = "เปิด/ปิดเอฟเฟกต์เบลอด้านหลังหน้าต่าง", Path = "Acrylic", Callback = function(state)
                Windy:ToggleAcrylic(state);
                if state and not Window.Transparent and Windy.ScriptCache.UITransparency then Windy.ScriptCache.UITransparency:Set(true); end;
            end};
        }};
        {Title = "Indicator HUD", EN = "Indicator HUD", TH1 = "แผงสถานะ Indicator", Open = true, dat = {
            {type = "Toggle", EN = "Show Indicator", EN2 = "Display active toggles & keybind pills on screen", TH1 = "แสดงแผง Indicator", TH2 = "แสดงรายการฟังก์ชันที่เปิดใช้งานและปุ่มลัดบนหน้าจอ", Path = "IndicatorEnabled", Callback = function(state)
                Windy:SetIndicatorEnabled(state);
            end};
            {type = "Dropdown", EN = "Indicator Position", EN2 = "Corner alignment for the active module list", TH1 = "ตำแหน่ง Indicator", TH2 = "เลือกมุมหน้าจอสำหรับแสดงรายการฟังก์ชัน", Values = {"TopRight", "TopLeft", "BottomRight", "BottomLeft"}, Path = "IndicatorPosition", Callback = function(pos)
                Windy:SetIndicatorPosition(pos);
            end};
        }};
        {Title = "Watermark HUD", EN = "Watermark HUD", TH1 = "ลายน้ำ (Watermark)", Open = true, dat = {
            {type = "Toggle", EN = "Show Watermark", EN2 = "Show draggable developer HUD (FPS, Ping, User, Time)", TH1 = "แสดงลายน้ำ", TH2 = "แสดงแถบข้อมูลผู้พัฒนาแบบลากได้ (FPS, Ping, ชื่อ, เวลา)", Path = "WatermarkEnabled", Callback = function(state)
                Windy:SetWatermarkEnabled(state);
            end};
            {type = "Dropdown", EN = "Watermark Position", EN2 = "Corner alignment for the watermark bar", TH1 = "ตำแหน่งลายน้ำ", TH2 = "เลือกมุมสำหรับแสดงแถบลายน้ำ", Values = {"TopLeft", "TopRight", "BottomLeft", "BottomRight"}, Path = "WatermarkPosition", Callback = function(pos)
                Windy:SetWatermarkPosition(pos);
            end};
            {type = "Input", EN = "Watermark Title", EN2 = "Custom label displayed on the watermark HUD", TH1 = "ชื่อบนลายน้ำ", TH2 = "ข้อความหลักที่แสดงบนแถบลายน้ำ", Placeholder = "TTJY Studio", Path = "WatermarkTitle", Callback = function(text)
                Windy:SetWatermarkTitle(text);
            end};
            {type = "Toggle", EN = "Record Mode (Hide Name)", EN2 = "Mask Roblox username on watermark and profile card", TH1 = "โหมดอัดวิดีโอ (ซ่อนชื่อ)", TH2 = "ซ่อนชื่อผู้ใช้ Roblox บนลายน้ำและการ์ดโปรไฟล์", Path = "WatermarkRecordMode", Callback = function(state)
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

    Config.Ant = Config.Ant or {};
    if Config.Ant.SmartAuto == nil then Config.Ant.SmartAuto = false; end;
    if Config.Ant.SmartCritterStage == nil then Config.Ant.SmartCritterStage = 3; end;
    if Config.Ant.LowHpOrbFallback == nil then Config.Ant.LowHpOrbFallback = true; end;
    if Config.Ant.LowHpOrbPct == nil then Config.Ant.LowHpOrbPct = 40; end;
    if Config.Ant.AutoRejoin == nil then Config.Ant.AutoRejoin = true; end;
    if Config.Ant.MoveMode == nil then Config.Ant.MoveMode = "TP"; end;
    if Config.Ant.TweenSpeed == nil then Config.Ant.TweenSpeed = 180; end;
    if Config.Ant.AutoOrbs == nil then Config.Ant.AutoOrbs = false; end;
    if Config.Ant.OrbDelay == nil then Config.Ant.OrbDelay = 0; end;
    if Config.Ant.AutoCritters == nil then Config.Ant.AutoCritters = false; end;
    if Config.Ant.CritterMode == nil then Config.Ant.CritterMode = "Closest"; end;
    if Config.Ant.CritterNames == nil then Config.Ant.CritterNames = {}; end;
    if Config.Ant.BiteDelay == nil then Config.Ant.BiteDelay = 0.55; end;
    if Config.Ant.SkipAttackAnim == nil then Config.Ant.SkipAttackAnim = true; end;
    if Config.Ant.AutoWorms == nil then Config.Ant.AutoWorms = false; end;
    if Config.Ant.AutoLostEggs == nil then Config.Ant.AutoLostEggs = false; end;
    if Config.Ant.AutoEvolve == nil then Config.Ant.AutoEvolve = false; end;
    if Config.Ant.AutoRebirth == nil then Config.Ant.AutoRebirth = false; end;
    if Config.Ant.SelectedUpgrades == nil then Config.Ant.SelectedUpgrades = {"Jaws", "Shell", "Legs", "Magnet", "Appetite", "Regen"}; end;
    if Config.Ant.AutoUpgrades == nil then Config.Ant.AutoUpgrades = false; end;
    if Config.Ant.SelectedBranches == nil then Config.Ant.SelectedBranches = {"SP", "DM", "PW", "LK"}; end;
    if Config.Ant.AutoTree == nil then Config.Ant.AutoTree = false; end;
    if Config.Ant.MutationIndex == nil then Config.Ant.MutationIndex = "1"; end;
    if Config.Ant.AutoRoll == nil then Config.Ant.AutoRoll = false; end;
    if Config.Ant.RollDelay == nil then Config.Ant.RollDelay = 0.25; end;
    if Config.Ant.EquipMutSlot == nil then Config.Ant.EquipMutSlot = "1"; end;
    if Config.Ant.EquipMutKey == nil then Config.Ant.EquipMutKey = "None"; end;
    if Config.Ant.SelectedBreed == nil then Config.Ant.SelectedBreed = tostring(LocalPlayer:GetAttribute("Breed") or "Wild"); end;
    if Config.Ant.PreferredPath == nil then Config.Ant.PreferredPath = "Any"; end;
    if Config.Ant.AutoPickPath == nil then Config.Ant.AutoPickPath = false; end;
    if Config.Ant.SelectedEgg == nil then Config.Ant.SelectedEgg = getEggList()[1]; end;
    if Config.Ant.AutoHatch == nil then Config.Ant.AutoHatch = false; end;
    if Config.Ant.HatchDelay == nil then Config.Ant.HatchDelay = 0.35; end;
    if Config.Ant.AutoBestPets == nil then Config.Ant.AutoBestPets = false; end;
    if Config.Ant.AutoFusePets == nil then Config.Ant.AutoFusePets = false; end;
    if Config.Ant.CrateSlot == nil then Config.Ant.CrateSlot = getCosmeticSlots()[1]; end;
    if Config.Ant.AutoCrate == nil then Config.Ant.AutoCrate = false; end;
    if Config.Ant.EquipCosmeticKey == nil then Config.Ant.EquipCosmeticKey = "None"; end;
    if Config.Ant.AutoDaily == nil then Config.Ant.AutoDaily = true; end;
    if Config.Ant.AutoPlaytime == nil then Config.Ant.AutoPlaytime = false; end;
    if Config.Ant.AutoQuests == nil then Config.Ant.AutoQuests = false; end;
    if Config.Ant.AutoClaimKills == nil then Config.Ant.AutoClaimKills = false; end;
    if Config.Ant.AutoClaimPass == nil then Config.Ant.AutoClaimPass = false; end;
    if Config.Ant.SelectedMoleItem == nil then Config.Ant.SelectedMoleItem = getMoleItemList()[1]; end;
    if Config.Ant.AutoMoleBuy == nil then Config.Ant.AutoMoleBuy = false; end;
    if Config.Ant.AntiAFK == nil then Config.Ant.AntiAFK = true; end;
    if Config.Ant.AutoAbility == nil then Config.Ant.AutoAbility = false; end;
    if Config.Ant.AutoBitePet == nil then Config.Ant.AutoBitePet = false; end;
    if Config.Ant.AttackBehind == nil then Config.Ant.AttackBehind = true; end;
    if Config.Ant.AutoSweetSpot == nil then Config.Ant.AutoSweetSpot = true; end;
    if Config.Ant.BehindDistance == nil then Config.Ant.BehindDistance = 3; end;
    if Config.Ant.TowerTier == nil then Config.Ant.TowerTier = 1; end;
    if Config.Ant.TowerMult == nil then Config.Ant.TowerMult = "1x (1 Key)"; end;
    if Config.Ant.AutoDungeon == nil then Config.Ant.AutoDungeon = false; end;
    if Config.Ant.SelectedZone == nil then Config.Ant.SelectedZone = getZoneList()[1]; end;
    if Config.Ant.AutoKillPlayers == nil then Config.Ant.AutoKillPlayers = false; end;
    if Config.Ant.PvpTargetType == nil then Config.Ant.PvpTargetType = "Players + Bots"; end;
    if Config.Ant.PvpTargetMode == nil then Config.Ant.PvpTargetMode = "Closest"; end;
    if Config.Ant.PvpTargetName == nil then Config.Ant.PvpTargetName = ""; end;
    if Config.Ant.PvpSkipShielded == nil then Config.Ant.PvpSkipShielded = true; end;
    if Config.Ant.PvpSkipStronger == nil then Config.Ant.PvpSkipStronger = true; end;
    if Config.Ant.AutoPowerUps == nil then Config.Ant.AutoPowerUps = false; end;
    if Config.Ant.PowerUpKinds == nil then Config.Ant.PowerUpKinds = table.clone(POWERUP_KINDS); end;
    if Config.Ant.GoldenNotify == nil then Config.Ant.GoldenNotify = true; end;
    if Config.Ant.GoldenFarm == nil then Config.Ant.GoldenFarm = false; end;
    if Config.Ant.AutoBoss == nil then Config.Ant.AutoBoss = false; end;
    if Config.Ant.BossSelected == nil then Config.Ant.BossSelected = table.clone(BOSS_KEYS); end;
    if Config.Ant.ESPEnabled == nil then Config.Ant.ESPEnabled = false; end;
    if Config.Ant.ESPTarget == nil then Config.Ant.ESPTarget = "Players + Bots"; end;
    if Config.Ant.PerfNo3D == nil then Config.Ant.PerfNo3D = false; end;
    if Config.Ant.PerfLowGfx == nil then Config.Ant.PerfLowGfx = false; end;
    if Config.Ant.PerfBlackScreen == nil then Config.Ant.PerfBlackScreen = false; end;
    if Config.Ant.PerfFpsCap == nil then Config.Ant.PerfFpsCap = 0; end;
    if Config.Ant.InfSprint == nil then Config.Ant.InfSprint = false; end;
    if Config.Ant.SprintMult == nil then Config.Ant.SprintMult = MoveMod.origSprintMult; end;
    if Config.Ant.UnlockFly == nil then Config.Ant.UnlockFly = false; end;

    if Client then Client:InitConfig(); end;
end;

local origAnimFns = {};
local antAnimTbl = nil;
do
    local clientFolder = AntFolder and AntFolder:FindFirstChild("Client");
    local stateMod = clientFolder and clientFolder:FindFirstChild("State");
    if stateMod then
        local st = safeRequire(stateMod);
        if type(st) == "table" and type(st.HasPass) == "function" then
            MoveMod.stateTbl = st;
            MoveMod.origHasPass = st.HasPass;
            st.HasPass = function(passKey)
                if running and Config.Ant then
                    if passKey == "InfStamina" and Config.Ant.InfSprint then return true; end;
                    if passKey == "FlyingWings" and Config.Ant.UnlockFly then return true; end;
                end;
                return MoveMod.origHasPass(passKey);
            end;
        end;
    end;
    local regMod = clientFolder and clientFolder:FindFirstChild("Registry");
    if regMod then
        local reg = safeRequire(regMod);
        if type(reg) == "table" and type(reg.Anim) == "table" then
            antAnimTbl = reg.Anim;
            local skipKeys = {"Bite", "Chomp", "Strike", "HitStop"};
            for i = 1, #skipKeys do
                local k = skipKeys[i];
                local orig = antAnimTbl[k];
                if type(orig) == "function" then
                    origAnimFns[k] = orig;
                    antAnimTbl[k] = function(arg1, ...)
                        if running and Config.Ant and Config.Ant.SkipAttackAnim and (arg1 == nil or arg1 == currentChar or arg1 == LocalPlayer.Character) then
                            return;
                        end;
                        return orig(arg1, ...);
                    end;
                end;
            end;
        end;
    end;
end;

local stopAll = function()
    if not running then return; end;
    running = false;
    if antAnimTbl then
        for k, orig in pairs(origAnimFns) do
            antAnimTbl[k] = orig;
        end;
        tclear(origAnimFns);
    end;
    if MoveMod.stateTbl and MoveMod.origHasPass then
        MoveMod.stateTbl.HasPass = MoveMod.origHasPass;
    end;
    if type(AntConfig.Sprint) == "table" then
        AntConfig.Sprint.Mult = MoveMod.origSprintMult;
    end;
    if type(AntConfig.FlyPro) == "table" then
        AntConfig.FlyPro.StaminaSeconds = MoveMod.origFlyStamina;
        AntConfig.FlyPro.StartCost = MoveMod.origFlyStartCost;
    end;
    for i = 1, #conns do
        conns[i]:Disconnect();
    end;
    tclear(conns);
    setCachedCollide(true);
    applyNo3D(false);
    applyLowGfx(false);
    applyBlackScreen(false);
    applyFpsCap(0);
    clearESP();
    if CoruTask then CoruTask.CoreDestroyed = true; end;
    if Client and Client.Actions and Client.Actions.Cleanup then
        Client.Actions.Cleanup();
    end;
    if Window and not Window.Destroyed and Window.Destroy then
        pcall(function() Window:Destroy(); end);
    end;
    Window = nil;
    GG._AntScriptStop = nil;
end;

GG._AntScriptStop = stopAll;

local LSecureUI = function()
    Windy = WindyLib(); GG.Windy = Windy;
    Windy:SetAttachRoot(Config);

    Window = Windy:CreateWindow({
        Title = "Ant";
        Author = "-# TTJYStudioERA@10773487349#1.0 #-";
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

    local allowClient = Client and (not Config.Loader or Config.Loader.AllowClientTab ~= false);
    local Tabs = {
        Welcome = Window:Tab({Title = "Welcome", Icon = "smile"});
        VMain = Window:Section({Title = "Main", Icon = "sparkles", Opened = true});
        VClients = allowClient and Window:Section({Title = "Players", Icon = "layers", Opened = false}) or nil;
        LastDiv = Window:Divider();
        VSettings = Window:Section({Title = "Settings", Icon = "layers", Opened = false});
    };

    local VMain = {
        SmartAuto = Tabs.VMain:Tab({Title = "Smart Auto", Icon = "sparkles"});
        Farming = Tabs.VMain:Tab({Title = "Farming", Icon = "zap"});
        Upgrades = Tabs.VMain:Tab({Title = "Upgrades & Tree", Icon = "circle-arrow-up"});
        Evolution = Tabs.VMain:Tab({Title = "Evolution", Icon = "dna"});
        Mutation = Tabs.VMain:Tab({Title = "Mutation", Icon = "dices"});
        PetsCosmetics = Tabs.VMain:Tab({Title = "Pets & Cosmetics", Icon = "paw-print"});
        CombatModes = Tabs.VMain:Tab({Title = "Combat & Modes", Icon = "swords"});
        Rewards = Tabs.VMain:Tab({Title = "Rewards & Codes", Icon = "gift"});
        Events = Tabs.VMain:Tab({Title = "Events & Boss", Icon = "crown"});
        Visuals = Tabs.VMain:Tab({Title = "ESP", Icon = "eye"});
        Perf = Tabs.VMain:Tab({Title = "Performance & AFK", Icon = "zap"});
    };

    local VClients = allowClient and {
        Client = Tabs.VClients:Tab({Title = "Client", Icon = "user"});
    } or {};

    local VSettings = {
        CoreBHVR = Tabs.VSettings:Tab({Title = "Core Settings", Icon = "settings", IconColor = Color3.fromHex("#ff003c")});
        UIBHVR = Tabs.VSettings:Tab({Title = "UI Settings", Icon = "settings", IconColor = Color3.fromHex("#00ff00")});
    };

    Windy:CreateComponent(Tabs.Welcome, AutoData.Welcome);
    Windy:CreateGroupComponent(VMain.SmartAuto, {AutoData.SmartAuto[1]}, "Ant");
    Windy:CreateGroupComponent(VMain.Farming, {AutoData.Farming[1]}, "Ant");
    Windy:CreateGroupComponent(VMain.Farming, {AutoData.Farming[2]}, "Ant");
    Windy:CreateGroupComponent(VMain.Farming, {AutoData.Farming[3]}, "Ant");
    Windy:CreateGroupComponent(VMain.Farming, {AutoData.Farming[4]}, "Ant");
    Windy:CreateGroupComponent(VMain.Upgrades, {AutoData.Upgrades[1]}, "Ant");
    Windy:CreateGroupComponent(VMain.Upgrades, {AutoData.Upgrades[2]}, "Ant");
    Windy:CreateGroupComponent(VMain.Evolution, {AutoData.Evolution[1]}, "Ant");
    Windy:CreateGroupComponent(VMain.Evolution, {AutoData.Evolution[2]}, "Ant");
    Windy:CreateGroupComponent(VMain.Mutation, {AutoData.Mutation[1]}, "Ant");
    Windy:CreateGroupComponent(VMain.Mutation, {AutoData.Mutation[2]}, "Ant");
    Windy:CreateGroupComponent(VMain.PetsCosmetics, {AutoData.PetsCosmetics[1]}, "Ant");
    Windy:CreateGroupComponent(VMain.PetsCosmetics, {AutoData.PetsCosmetics[2]}, "Ant");
    for i = 1, #AutoData.CombatModes do
        Windy:CreateGroupComponent(VMain.CombatModes, {AutoData.CombatModes[i]}, "Ant");
    end;
    Windy:CreateGroupComponent(VMain.Rewards, {AutoData.Rewards[1]}, "Ant");
    Windy:CreateGroupComponent(VMain.Rewards, {AutoData.Rewards[2]}, "Ant");
    Windy:CreateGroupComponent(VMain.Rewards, {AutoData.Rewards[3]});
    for i = 1, #AutoData.Events do
        Windy:CreateGroupComponent(VMain.Events, {AutoData.Events[i]}, "Ant");
    end;
    Windy:CreateGroupComponent(VMain.Visuals, {AutoData.Visuals[1]}, "Ant");
    Windy:CreateGroupComponent(VMain.Perf, {AutoData.Perf[1]}, "Ant");
    Windy:CreateGroupComponent(VMain.Perf, {AutoData.Perf[2]}, "Ant");

    if VClients.Client then
        Windy:CreateComponent(VClients.Client, AutoData.Clients, "Client");
    end;
    Windy:CreateGroupComponent(VSettings.CoreBHVR, {AutoData.Core[1]}, "Core");
    Windy:CreateGroupComponent(VSettings.CoreBHVR, {AutoData.Core[2]});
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

    Window:SelectTab(2);
    if Window.OnDestroy then
        Window:OnDestroy(stopAll);
    end;
    if Windy.FinishLoad then
        Windy.FinishLoad();
    end;
end;

local LSecureLoad = function()
LSecureConfig();
LSecureUI();
if SetStreamerMode then SetStreamerMode(Config.Core.StreamerMode); end;
if Client then Client:Start(Windy); end;
if Config.Ant.PerfNo3D then applyNo3D(true); end;
if Config.Ant.PerfLowGfx then applyLowGfx(true); end;
if Config.Ant.PerfBlackScreen then applyBlackScreen(true); end;
if (tonumber(Config.Ant.PerfFpsCap) or 0) > 0 then applyFpsCap(Config.Ant.PerfFpsCap); end;
MoveMod.applySprint();
MoveMod.applyFly();
if GG.LoadingSignal then GG.LoadingSignal:Fire(100); end;

bindCharacter(LocalPlayer.Character);
if ClientOrbs then
    tinsert(conns, ClientOrbs.ChildAdded:Connect(addOrb));
    tinsert(conns, ClientOrbs.ChildRemoved:Connect(removeOrb));
end;
if CrittersFolder then
    tinsert(conns, CrittersFolder.ChildAdded:Connect(addCritter));
    tinsert(conns, CrittersFolder.ChildRemoved:Connect(removeCritter));
end;
local bindWormsFolder = function(wf)
    if not wf then return; end;
    WormsFolder = wf;
    local existing = wf:GetChildren();
    for i = 1, #existing do addWorm(existing[i]); end;
    tinsert(conns, wf.ChildAdded:Connect(addWorm));
    tinsert(conns, wf.ChildRemoved:Connect(removeWorm));
end;
if WormsFolder then
    bindWormsFolder(WormsFolder);
end;
if GameFolder then
    tinsert(conns, GameFolder.ChildAdded:Connect(function(child)
        if child.Name == "Worms" then
            bindWormsFolder(child);
        elseif child.Name == "LostEggs" then
            LostEggsFolder = child;
        end;
    end));
end;
tinsert(conns, CollectionService:GetInstanceAddedSignal("Creature"):Connect(addPvpTarget));
tinsert(conns, CollectionService:GetInstanceRemovedSignal("Creature"):Connect(removePvpTarget));
tinsert(conns, LocalPlayer:GetAttributeChangedSignal("Stage"):Connect(function()
    cachedStage = mfloor(tonumber(LocalPlayer:GetAttribute("Stage")) or 1);
end));
tinsert(conns, AntState:GetAttributeChangedSignal("WormRain"):Connect(function()
    cachedWormRain = AntState:GetAttribute("WormRain") == "rain";
end));
tinsert(conns, LocalPlayer:GetAttributeChangedSignal("PetSlots"):Connect(function()
    cachedPetSlots = mmax(1, mfloor(tonumber(LocalPlayer:GetAttribute("PetSlots")) or 3));
end));
tinsert(conns, LocalPlayer.CharacterAdded:Connect(function(char)
    bindCharacter(char);
    currentRoot = char:WaitForChild("HumanoidRootPart", 10);
    currentHum = char:WaitForChild("Humanoid", 10);
end));

tinsert(conns, RunService.Stepped:Connect(function()
    if not running then return; end;
    local ant = Config.Ant;
    if not ant then return; end;
    local smart = ant.SmartAuto;
    local wormActive = (smart or ant.AutoWorms) and cachedWormRain;
    if smart or ant.AutoOrbs or ant.AutoCritters or ant.AutoKillPlayers or ant.AutoBoss or ant.AutoPowerUps or wormActive or lostEggsBusy then
        setCachedCollide(false);
    end;
end));

local lastTp, lastWormSend, lastBite, lastAbility = 0, 0, 0, 0;
local lastSmartPhase = nil;
local attackTargetModel = function(root, dt, cRoot, entityId, ant, smart)
    local cModel = cRoot.Parent;
    if cModel then
        local cHp = tonumber(cModel:GetAttribute("HP"));
        if trackedCritter ~= cModel then
            trackedCritter = cModel;
            lastCritterHp = cHp;
        elseif cHp and lastCritterHp and cHp < lastCritterHp then
            lastDmgDealt = lastCritterHp - cHp;
            lastCritterHp = cHp;
        elseif cHp then
            lastCritterHp = cHp;
        end;
    end;
    root.AssemblyLinearVelocity = v3zero;
    root.AssemblyAngularVelocity = v3zero;
    local cPos = cRoot.Position;
    local targetPos = cPos;
    local myLen = tonumber(currentChar and currentChar:GetAttribute("Length")) or 4;
    local targetLen = tonumber(cModel and cModel:GetAttribute("Length")) or 4;
    local maxReach = (AntConfig.BiteRange and AntConfig.BodyRadius)
        and (AntConfig.BiteRange(myLen) + AntConfig.BodyRadius(targetLen))
        or 10;
    if ant.AttackBehind then
        local dist = ant.BehindDistance or 3;
        if ant.AutoSweetSpot and AntConfig.BiteRange and AntConfig.BodyRadius then
            dist = mmax(1.5, maxReach - 1.8);
        end;
        local back = -cRoot.CFrame.LookVector;
        local flat = v3new(back.X, 0, back.Z);
        if flat.Magnitude > 0.01 then
            targetPos = cPos + flat.Unit * dist;
        else
            targetPos = cPos + v3new(0, 0, dist);
        end;
    end;
    moveTowards(root, targetPos, dt);
    if ant.AttackBehind then
        local myPos = root.Position;
        local lookTarget = v3new(cPos.X, myPos.Y, cPos.Z);
        if (lookTarget - myPos).Magnitude > 0.05 then
            root.CFrame = cflookAt(myPos, lookTarget);
        end;
    end;
    local now = clock();
    local inBiteRange = (cPos - root.Position).Magnitude <= (maxReach + 1.5);
    if inBiteRange and entityId ~= nil and now - lastBite >= (ant.BiteDelay or 0.55) then
        lastBite = now;
        pcall(Rem.Bite.FireServer, Rem.Bite, entityId);
        if smart or ant.AutoBitePet then
            for s = 1, cachedPetSlots do
                pcall(Rem.BitePet.FireServer, Rem.BitePet, s, entityId);
            end;
        end;
    end;
    if (smart or ant.AutoAbility) and now - lastAbility >= 1.5 then
        lastAbility = now;
        pcall(Rem.Ability.FireServer, Rem.Ability, "Spit", cPos);
    end;
end;

tinsert(conns, RunService.Heartbeat:Connect(function(dt)
    if not running or lostEggsBusy then return; end;
    local ant = Config.Ant;
    if not ant then return; end;
    local smart = ant.SmartAuto;
    local stage = cachedStage;
    local switchAt = ant.SmartCritterStage or 3;

    local wantWorms = (smart or ant.AutoWorms) and cachedWormRain;
    local wantPvp = ant.AutoKillPlayers == true;
    local wantPowerUps = ant.AutoPowerUps == true;
    local wantBoss = ant.AutoBoss == true;
    local wantCritters = ant.AutoCritters or (smart and stage >= switchAt);
    local wantOrbs = ant.AutoOrbs or (smart and stage < switchAt);

    if ant.GoldenFarm and isGoldenActive() then
        if stage >= switchAt then
            wantCritters = true;
        else
            wantOrbs = true;
        end;
    end;

    if (wantCritters or wantPvp or wantBoss) and ant.LowHpOrbFallback and currentChar then
        local hp = tonumber(currentChar:GetAttribute("HP")) or 1;
        local maxHp = tonumber(currentChar:GetAttribute("MaxHP")) or 1;
        local pct = (maxHp > 0) and (hp / maxHp * 100) or 100;
        if not ant._lowHpHealing and pct <= (ant.LowHpOrbPct or 40) then
            ant._lowHpHealing = true;
            notify("Low HP", "HP " .. str.format("%.0f%%", pct) .. " → Collecting Orbs until 85%!", "heart", 3);
        elseif ant._lowHpHealing and pct >= 85 then
            ant._lowHpHealing = false;
            notify("HP Recovered", "HP " .. str.format("%.0f%%", pct) .. " → Back to Combat!", "swords", 3);
        end;
        if ant._lowHpHealing then
            wantBoss = false;
            wantPvp = false;
            wantCritters = false;
            wantOrbs = true;
        end;
    else
        ant._lowHpHealing = false;
    end;

    if smart then
        local phase = wantCritters and "critters" or "orbs";
        if phase ~= lastSmartPhase then
            lastSmartPhase = phase;
            notify(
                "Smart Auto",
                phase == "orbs"
                    and ("Stage " .. tostring(stage) .. " < " .. tostring(switchAt) .. " → Collecting Orbs")
                    or ("Stage " .. tostring(stage) .. " ≥ " .. tostring(switchAt) .. " → Attacking Critters"),
                phase == "orbs" and "zap" or "swords",
                3
            );
        end;
    else
        lastSmartPhase = nil;
    end;

    if not wantWorms and not wantPowerUps and not wantBoss and not wantPvp and not wantCritters and not wantOrbs then return; end;

    local root, hum = currentRoot, currentHum;
    if not (root and root.Parent and hum and hum.Parent and hum.Health > 0) then
        if currentChar and currentChar.Parent then
            currentRoot = currentChar:FindFirstChild("HumanoidRootPart");
            currentHum = currentChar:FindFirstChildOfClass("Humanoid");
        end;
        return;
    end;

    if currentChar then
        local curHp = tonumber(currentChar:GetAttribute("HP"));
        if curHp then
            if lastMyHp and curHp < lastMyHp then
                lastDmgTaken = lastMyHp - curHp;
            end;
            lastMyHp = curHp;
        end;
    end;

    if wantWorms then
        local bestWormPos, bestDistSq = nil, mhuge;
        tclear(wormIds);
        local rPos = root.Position;
        local ox, oy, oz = rPos.X, rPos.Y, rPos.Z;
        for i = 1, #wormList do
            local w = wormList[i];
            if w.Parent and not w:GetAttribute("TakenBy") and w:GetAttribute("Dig") ~= true then
                local wId = w:GetAttribute("Id");
                if wId ~= nil then tinsert(wormIds, wId); end;
                local pos = w.Position;
                local dx, dy, dz = pos.X - ox, pos.Y - oy, pos.Z - oz;
                local dSq = dx * dx + dy * dy + dz * dz;
                if dSq < bestDistSq then
                    bestDistSq = dSq;
                    bestWormPos = pos;
                end;
            end;
        end;
        if bestWormPos then
            root.AssemblyLinearVelocity = v3zero;
            root.AssemblyAngularVelocity = v3zero;
            moveTowards(root, bestWormPos, dt);
            local now = clock();
            if #wormIds > 0 and now - lastWormSend >= 0.12 then
                lastWormSend = now;
                pcall(Rem.CollectWorm.FireServer, Rem.CollectWorm, wormIds);
            end;
            return;
        end;
    end;

    if wantPowerUps then
        local rPos = root.Position;
        local pu = getTargetPowerUp(rPos.X, rPos.Y, rPos.Z);
        if pu then
            local now = clock();
            if puTarget ~= pu then
                puTarget = pu;
                puSince = now;
            end;
            if now - puSince > 6 then
                puBlock[pu] = true;
                puTarget = nil;
            else
                root.AssemblyLinearVelocity = v3zero;
                root.AssemblyAngularVelocity = v3zero;
                moveTowards(root, pu.Position, dt);
                return;
            end;
        end;
    end;

    if wantBoss then
        local rPos = root.Position;
        local bRoot, bEntityId = getTargetBoss(rPos.X, rPos.Y, rPos.Z);
        if bRoot then
            attackTargetModel(root, dt, bRoot, bEntityId, ant, smart);
            return;
        end;
    end;

    if wantPvp then
        local rPos = root.Position;
        local pRoot, pEntityId = getTargetPvp(rPos.X, rPos.Y, rPos.Z);
        if pRoot then
            attackTargetModel(root, dt, pRoot, pEntityId, ant, smart);
            return;
        end;
    end;

    if wantCritters then
        local rPos = root.Position;
        local cRoot, entityId = getTargetCritter(rPos.X, rPos.Y, rPos.Z);
        if cRoot then
            attackTargetModel(root, dt, cRoot, entityId, ant, smart);
            return;
        end;
    end;

    if not wantOrbs then return; end;
    if ant.MoveMode ~= "Tween" then
        local delaySec = ant.OrbDelay or 0;
        if delaySec > 0 then
            local now = clock();
            if now - lastTp < delaySec then return; end;
            lastTp = now;
        end;
    end;

    root.AssemblyLinearVelocity = v3zero;
    root.AssemblyAngularVelocity = v3zero;

    local pos = root.Position;
    local tPos = getClosestOrb(pos.X, pos.Y, pos.Z);
    if tPos then
        moveTowards(root, tPos, dt);
    end;
end));

if Config.Ant.AutoDaily then
    tspawn(claimDaily);
end;

tspawn(function()
    local playerGui = LocalPlayer:WaitForChild("PlayerGui");
    local antHud = playerGui:WaitForChild("AntHUD");
    local hudRoot = antHud:WaitForChild("Root");
    local evoLabel = hudRoot:WaitForChild("EvoBar"):WaitForChild("Meter"):WaitForChild("Label");
    local evoSub = hudRoot:WaitForChild("EvoSub");
    if not running then return; end;

    tinsert(conns, AntState:GetAttributeChangedSignal("WormRain"):Connect(function()
        if running and Config.Ant and Config.Ant.AutoWorms and AntState:GetAttribute("WormRain") == "rain" then
            notify("Worm Rain", "Worm Rain started! Collecting worms...", "cloud-rain", 4);
        end;
    end));

    local evoBusy = false;
    local checkEvolve = function()
        if not running or evoBusy or not (Config.Ant and (Config.Ant.SmartAuto or Config.Ant.AutoEvolve)) then return; end;
        local cur = tonumber(LocalPlayer:GetAttribute("Power"));
        local max = tonumber(LocalPlayer:GetAttribute("Need"));
        if not cur or not max then
            local curStr, maxStr = str.match(evoLabel.Text, "([^/]+)/([^/]+)");
            cur, max = parseNumber(curStr), parseNumber(maxStr);
        end;
        if cur and max and max > 0 and cur >= max then
            evoBusy = true;
            local ok, res = pcall(function() return Rem.Evolve:InvokeServer(); end);
            if ok and (type(res) ~= "table" or res.ok ~= false) then
                notify("Auto Evolve", "Evolved successfully!", "sparkles", 3);
            end;
            twait(0.3);
            evoBusy = false;
        end;
    end;

    local pathBusy = false;
    local checkPickPath = function()
        if not running or pathBusy or not (Config.Ant and (Config.Ant.SmartAuto or Config.Ant.AutoPickPath)) then return; end;
        local ep = decodeJsonAttr("EvoPath");
        if type(ep.o) ~= "table" or #ep.o == 0 then return; end;
        local pref = Config.Ant.PreferredPath or "Any";
        local choice = ep.o[1];
        if pref ~= "Any" then
            for _, opt in pairs(ep.o) do
                if opt == pref then choice = opt; break; end;
            end;
        end;
        if choice then
            pathBusy = true;
            local ok, res = pcall(function() return Rem.PickPath:InvokeServer(choice); end);
            if ok and type(res) == "table" and res.ok then
                notify("Auto Path", "Picked path: " .. tostring(choice), "git-branch", 3);
            end;
            twait(0.4);
            pathBusy = false;
        end;
    end;

    local rebirthBusy = false;
    local checkRebirth = function()
        if not running or rebirthBusy or not (Config.Ant and (Config.Ant.SmartAuto or Config.Ant.AutoRebirth)) then return; end;
        local stage = math.floor(tonumber(LocalPlayer:GetAttribute("Stage")) or 1);
        local rebirths = math.max(0, math.floor(tonumber(LocalPlayer:GetAttribute("Rebirths")) or 0));
        local power = tonumber(LocalPlayer:GetAttribute("Power")) or 0;
        local need = tonumber(LocalPlayer:GetAttribute("Need")) or (AntConfig.Need and AntConfig.Need(stage)) or 0;
        local topStage = AntConfig.TopStage and AntConfig.TopStage(rebirths);

        local ready = false;
        if topStage then
            ready = (stage >= topStage) and (power >= need);
        else
            local plain = str.gsub(evoSub.Text or "", "<[^>]+>", "");
            local curStr, maxStr = str.match(plain, "([%d,%.KMBTkmbt]+)%s*/%s*([%d,%.KMBTkmbt]+)");
            local cur, max = parseNumber(curStr), parseNumber(maxStr);
            ready = cur and max and max > 0 and cur >= max and power >= need;
        end;

        if ready then
            rebirthBusy = true;
            local ok, res = pcall(function() return Rem.Rebirth:InvokeServer(); end);
            if ok and (type(res) ~= "table" or res.ok ~= false) then
                notify("Auto Rebirth", "Rebirthed successfully!", "rotate-ccw", 4);
            end;
            twait(0.5);
            rebirthBusy = false;
        end;
    end;

    tinsert(conns, LocalPlayer:GetAttributeChangedSignal("Power"):Connect(function()
        checkEvolve();
        checkRebirth();
    end));
    tinsert(conns, LocalPlayer:GetAttributeChangedSignal("Need"):Connect(function()
        checkEvolve();
        checkRebirth();
    end));
    tinsert(conns, LocalPlayer:GetAttributeChangedSignal("Stage"):Connect(checkRebirth));
    tinsert(conns, LocalPlayer:GetAttributeChangedSignal("Rebirths"):Connect(checkRebirth));
    tinsert(conns, LocalPlayer:GetAttributeChangedSignal("EvoPath"):Connect(checkPickPath));
    tinsert(conns, evoLabel:GetPropertyChangedSignal("Text"):Connect(checkEvolve));
    tinsert(conns, evoSub:GetPropertyChangedSignal("Text"):Connect(checkRebirth));
    checkEvolve();
    checkPickPath();
    checkRebirth();
    tspawn(function()
        while running do
            if Config.Ant and (Config.Ant.SmartAuto or Config.Ant.AutoRebirth) then
                checkRebirth();
            end;
            twait(0.8);
        end;
    end);
end);

tspawn(function()
    while running do
        if Config.Ant and Config.Ant.AutoRoll then
            rollMutation();
            twait(Config.Ant.RollDelay or 0.25);
        else
            twait(0.2);
        end;
    end;
end);

tspawn(function()
    local playerGui = LocalPlayer:WaitForChild("PlayerGui");
    local antRewards = playerGui:WaitForChild("AntRewards");
    local body = antRewards:WaitForChild("Root"):WaitForChild("Window"):WaitForChild("Panel"):WaitForChild("Body");
    local playtimeList = body:WaitForChild("Playtime"):WaitForChild("List");
    local questsList = body:WaitForChild("Quests"):WaitForChild("List");

    local giftCooldown = {};
    local questCooldown = {};
    local giftLabels = {};
    local questLabels = {};

    local refreshGiftLabels = function()
        tclear(giftLabels);
        local desc = playtimeList:GetDescendants();
        for i = 1, #desc do
            local obj = desc[i];
            local giftIdx = tonumber(str.match(obj.Name, "^Gift(%d+)$"));
            if giftIdx and giftIdx >= 1 and giftIdx <= 10 then
                local barHost = obj:FindFirstChild("BarHost");
                local meter = barHost and barHost:FindFirstChild("Meter");
                local lbl = meter and meter:FindFirstChild("Label");
                if lbl then giftLabels[giftIdx] = lbl; end;
            end;
        end;
    end;

    while running do
        local now = clock();
        local ant = Config.Ant;

        if ant and (ant.SmartAuto or ant.AutoPlaytime) then
            local needRefresh = false;
            for g = 1, 10 do
                local lbl = giftLabels[g];
                if not (lbl and lbl.Parent) then needRefresh = true; break; end;
            end;
            if needRefresh then refreshGiftLabels(); end;

            for giftIdx = 1, 10 do
                local lbl = giftLabels[giftIdx];
                if lbl and lbl.Parent and (not giftCooldown[giftIdx] or now - giftCooldown[giftIdx] >= 1) then
                    if str.find(str.upper(lbl.Text or ""), "DONE", 1, true) then
                        giftCooldown[giftIdx] = now;
                        local ok, res = pcall(Rem.ClaimPlaytime.InvokeServer, Rem.ClaimPlaytime, giftIdx);
                        if ok and (type(res) ~= "table" or res.ok ~= false) then
                            notify("Playtime Reward", "Claimed Gift #" .. tostring(giftIdx), "gift", 3);
                        end;
                    end;
                end;
            end;
        end;

        if ant and (ant.SmartAuto or ant.AutoQuests) then
            for q = 1, 3 do
                if not questCooldown[q] or now - questCooldown[q] >= 1 then
                    local lbl = questLabels[q];
                    if not (lbl and lbl.Parent) then
                        local qObj = questsList:FindFirstChild("Quest" .. q);
                        local claimHost = qObj and qObj:FindFirstChild("ClaimHost");
                        local claim = claimHost and claimHost:FindFirstChild("Claim");
                        lbl = claim and claim:FindFirstChild("Label");
                        questLabels[q] = lbl;
                    end;
                    if lbl then
                        local txt = lbl.Text or "";
                        local upper = str.upper(txt);
                        local isClaimed = str.find(upper, "CLAIMED", 1, true) ~= nil;
                        local pct = tonumber(str.match(txt, "^%s*(%d+)%s*%%"));
                        if txt ~= "" and not isClaimed and (pct == nil or pct >= 100) then
                            questCooldown[q] = now;
                            local ok, res = pcall(Rem.ClaimQuest.InvokeServer, Rem.ClaimQuest, q);
                            if ok and (type(res) ~= "table" or res.ok ~= false) then
                                notify("Quest Reward", "Claimed Quest #" .. tostring(q), "check-circle", 3);
                            end;
                        end;
                    end;
                end;
            end;
        end;

        twait(0.5);
    end;
end);

tinsert(conns, LocalPlayer.Idled:Connect(function()
    if running and Config.Ant and (Config.Ant.SmartAuto or Config.Ant.AntiAFK) then
        pcall(function()
            VirtualUser:CaptureController();
            VirtualUser:ClickButton2(Vector2.new());
        end);
    end;
end));

local QueueOnTp = queue_on_teleport or queueonteleport or queue_on_tp or queueontp or (syn and syn.queue_on_teleport);
local QUEUE_INFO = GG.QUEUE_INFO or {};
GG.QUEUE_INFO = QUEUE_INFO;
local LOADER_URL = str.format("%q", HTTPSBASE .. GITBASE2 .. "APIs/Internal.lua");
local LAST_QUEUE_CHUNK = nil;
local QueueInfo = function(flags)
    if not QueueOnTp then return; end;
    local sens = Config.Loader and Config.Loader.SensitivePackage;
    if sens and sens.AllowQueue == false then return; end;
    local q = (type(flags) == "table") and flags or QUEUE_INFO;
    local okCfg, encCfg = pcall(HttpService.JSONEncode, HttpService, Config);
    local okQ, encQ = pcall(HttpService.JSONEncode, HttpService, q);
    local hasCfg = okCfg and type(encCfg) == "string";
    local hasQ = okQ and type(encQ) == "string";
    local chunk = "if not game:IsLoaded() then game.Loaded:Wait(); end;\n"
        .. "local _G2 = (getgenv and getgenv()) or _G or shared;\n"
        .. "if _G2._TTJY_Q then return; end; _G2._TTJY_Q = true;\n"
        .. ((hasCfg or hasQ) and "local _HS = game:GetService(\"HttpService\");\n" or "")
        .. (hasCfg and ("local _oc, _dc = pcall(_HS.JSONDecode, _HS, " .. str.format("%q", encCfg) .. "); if _oc then _G2.Configs = _dc; end;\n") or "")
        .. (hasQ and ("local _oq, _dq = pcall(_HS.JSONDecode, _HS, " .. str.format("%q", encQ) .. "); if _oq then _G2.QUEUE_INFO = _dq; end;\n") or "")
        .. "loadstring(game:HttpGet(" .. LOADER_URL .. "))();";
    if chunk == LAST_QUEUE_CHUNK then return; end;
    LAST_QUEUE_CHUNK = chunk;
    pcall(QueueOnTp, chunk);
end;
local rejoining = false;
local triggerRejoin = function()
    if rejoining or not running or not (Config.Ant and Config.Ant.AutoRejoin) then return; end;
    rejoining = true;
    QueueInfo();
    task.delay(1.5, function()
        local ok = pcall(function()
            TeleportService:Teleport(game.PlaceId, LocalPlayer);
        end);
        if not ok then
            rejoining = false;
        end;
    end);
end;

local promptGui = CoreGui:FindFirstChild("RobloxPromptGui");
local promptOverlay = promptGui and promptGui:FindFirstChild("promptOverlay");
if promptOverlay then
    tinsert(conns, promptOverlay.ChildAdded:Connect(function(child)
        if child.Name == "ErrorPrompt" then
            triggerRejoin();
        end;
    end));
    if promptOverlay:FindFirstChild("ErrorPrompt") then
        triggerRejoin();
    end;
end;

tspawn(function()
    local lastBest, lastFuse, lastPass, lastKill, lastMole, lastDungeon = 0, 0, 0, 0, 0, 0;
    while running do
        if Config.Ant then
            local smart = Config.Ant.SmartAuto;
            if Config.Ant.AutoLostEggs then
                collectLostEggsOnce();
            end;
            if smart or Config.Ant.AutoUpgrades then
                buyUpgradesOnce();
            end;
            if smart or Config.Ant.AutoTree then
                buyTreeOnce();
            end;
            local now = os.clock();
            if (smart or Config.Ant.AutoBestPets) and now - lastBest >= 3 then
                lastBest = now;
                equipBestPetsAction(false);
            end;
            if (smart or Config.Ant.AutoFusePets) and now - lastFuse >= 2 then
                lastFuse = now;
                fuseAllPetsAction(false);
            end;
            if (smart or Config.Ant.AutoClaimPass) and now - lastPass >= 4 then
                lastPass = now;
                claimPassAllAction(false);
            end;
            if (smart or Config.Ant.AutoClaimKills) and now - lastKill >= 3 then
                lastKill = now;
                claimKillRewardsAction(false);
            end;
            if Config.Ant.AutoMoleBuy and now - lastMole >= 2 then
                lastMole = now;
                buyMoleItemAction(false);
            end;
            if Config.Ant.AutoDungeon and now - lastDungeon >= 2 then
                lastDungeon = now;
                local dState = decodeJsonAttr("Dungeon");
                if not dState.st then
                    dungeonAction("join", true);
                    twait(0.3);
                    dungeonAction("go", true);
                elseif dState.st == "lobby" then
                    dungeonAction("go", true);
                end;
            end;
        end;
        twait(0.8);
    end;
end);

tspawn(function()
    while running do
        if Config.Ant and Config.Ant.AutoHatch then
            hatchPetAction(false);
            twait(Config.Ant.HatchDelay or 0.35);
        else
            twait(0.25);
        end;
    end;
end);

tspawn(function()
    while running do
        if Config.Ant and Config.Ant.AutoCrate then
            openCosmeticCrateAction(false);
            twait(0.4);
        else
            twait(0.25);
        end;
    end;
end);


tspawn(function()
    local lastState = nil;
    while running do
        local ant = Config.Ant;
        if ant and ant.GoldenNotify then
            local now = Workspace:GetServerTimeNow();
            local s = tonumber(AntState:GetAttribute("GoldenStart")) or 0;
            local e = tonumber(AntState:GetAttribute("GoldenEnd")) or 0;
            local state = "idle";
            if s > 0 and now >= s and now < e then
                state = "active";
            elseif s > now and s - now <= 600 then
                state = "soon";
            end;
            if state ~= lastState then
                local prev = lastState;
                lastState = state;
                if state == "active" then
                    notify("Golden Hour", "Started! x2 DNA & Power for " .. str.format("%.0f", (e - now) / 60) .. " min", "sparkles", 6);
                elseif state == "soon" then
                    notify("Golden Hour", "Starts in " .. str.format("%.0f", (s - now) / 60) .. " min", "clock", 5);
                elseif prev == "active" then
                    notify("Golden Hour", "Ended.", "info", 4);
                end;
            end;
        end;
        twait(1);
    end;
end);

tspawn(function()
    while running do
        if Config.Ant and Config.Ant.ESPEnabled then
            pcall(updateESP);
        elseif next(espItems) ~= nil then
            clearESP();
        end;
        twait(0.5);
    end;
end);
end;

GG.LSecureLoad = LSecureLoad;
return LSecureLoad;
    end;
};
