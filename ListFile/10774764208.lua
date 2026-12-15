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
local tsort = table.sort;
local tinsert = table.insert;
local tclear = table.clear;
local mfloor = math.floor;
local osclock = os.clock;

local CoreGui = game:GetService("CoreGui");
local Lighting = game:GetService("Lighting");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local VirtualUser = game:GetService("VirtualUser");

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
    Version = "TTJYStudioERA@10774764208#1.3";
    Function = function(...)
        local CoruLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Coru.lua", "Coru.lua", "TTJYStudioERA@Coru#1.0");
        local ClientLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Client.lua", "Client.lua", "TTJYStudioERA@Client#1.1");
        local WindyLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "UILibrary/Windy.lua", "Windy.lua", "Windy1.7.0");

        local CoruTask = CoruLib();
        local Client = ClientLib({Config = Config, CoruTask = CoruTask});
        local Windy, Window, CurrentConfig = nil, nil, "DefaultUniversal";

        local SetTargetConfig = function(name)
            name = str.gsub(tostring(name or ""), "[/\\]", "");
            name = str.gsub(name, "%.json$", "");
            if name == "" then name = "DefaultUniversal"; end;
            CurrentConfig = name;
            if Window and Window.SetConfigName then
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

        local selff = Client.Player or Players.LocalPlayer;
        local RemotesFolder = ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage:WaitForChild("Remotes", 15);
        local SharedFolder = ReplicatedStorage:FindFirstChild("Shared") or ReplicatedStorage:WaitForChild("Shared", 15);
        local RemoteCache, Conns = {}, {};

        local safeRequire = function(mod)
            if not mod then return nil; end;
            local done, ok, res = false, false, nil;
            tspawn(function()
                ok, res = pcall(require, mod);
                done = true;
            end);
            local t0 = osclock();
            while not done and (osclock() - t0) < 3 do
                twait();
            end;
            return ok and res or nil;
        end;

        local ClientFolder = ReplicatedStorage:FindFirstChild("Client");
        local DefsMod = SharedFolder and safeRequire(SharedFolder:FindFirstChild("Defs")) or nil;
        local MetaMod = SharedFolder and safeRequire(SharedFolder:FindFirstChild("Meta")) or nil;
        local EquipMod = SharedFolder and safeRequire(SharedFolder:FindFirstChild("Equip")) or nil;
        local PetsMod = SharedFolder and safeRequire(SharedFolder:FindFirstChild("Pets")) or nil;
        local TavernMod = SharedFolder and safeRequire(SharedFolder:FindFirstChild("Tavern")) or nil;
        local BondMod = SharedFolder and safeRequire(SharedFolder:FindFirstChild("Bond")) or nil;
        local TokenShopMod = SharedFolder and safeRequire(SharedFolder:FindFirstChild("TokenShop")) or nil;
        local ElementsMod = SharedFolder and safeRequire(SharedFolder:FindFirstChild("Elements")) or nil;
        local RamenMod = SharedFolder and safeRequire(SharedFolder:FindFirstChild("Ramen")) or nil;
        local StoryMod = SharedFolder and safeRequire(SharedFolder:FindFirstChild("Story")) or nil;
        local SkillTreeMod = SharedFolder and safeRequire(SharedFolder:FindFirstChild("SkillTree")) or nil;
        local PlayerDataMod = ClientFolder and safeRequire(ClientFolder:FindFirstChild("PlayerData")) or nil;

        local GetRemote = function(name)
            local cached = RemoteCache[name];
            if cached and cached.Parent then return cached; end;
            if not RemotesFolder then
                RemotesFolder = ReplicatedStorage:FindFirstChild("Remotes");
                if not RemotesFolder then return nil; end;
            end;
            local rem = RemotesFolder:FindFirstChild(name);
            if rem then RemoteCache[name] = rem; end;
            return rem;
        end;

        local notify = function(title, content, icon, duration)
            if Windy and Windy.Notify then
                Windy:Notify({
                    Title = title,
                    Content = tostring(content),
                    Icon = icon or "bell",
                    Duration = duration or 3,
                });
            end;
        end;

        local fmtComma = function(n)
            local num = mfloor(tonumber(n) or 0);
            local s = tostring(num);
            local out = s;
            while true do
                local nextS, k = str.gsub(out, "^(-?%d+)(%d%d%d)", "%1,%2");
                out = nextS;
                if k == 0 then break; end;
            end;
            return out;
        end;

        local formatRes = function(ok, res, fallbackOk)
            if not ok then return "Error: " .. tostring(res); end;
            if type(res) == "table" then
                if res.msg then return tostring(res.msg); end;
                if res.ok then return fallbackOk or "Success!"; end;
                return "Failed";
            end;
            return fallbackOk or tostring(res or "Done");
        end;

        local safeInvoke = function(remoteName, title, icon, silent, ...)
            local remote = GetRemote(remoteName);
            if not remote then
                if not silent then notify(title, "Missing remote: " .. remoteName, "triangle-alert", 3); end;
                return false, "Missing remote";
            end;
            local ok, res = pcall(remote.InvokeServer, remote, ...);
            local succeeded = ok and (type(res) ~= "table" or res.ok ~= false);
            if not silent or succeeded then
                notify(title, formatRes(ok, res, title .. " OK!"), succeeded and (icon or "check-circle") or "triangle-alert", 3);
            end;
            return ok, res;
        end;

        local safeFire = function(remoteName, ...)
            local remote = GetRemote(remoteName);
            if not remote then return false; end;
            return pcall(remote.FireServer, remote, ...);
        end;

        local getSkillTrees = function()
            local list = {"All"};
            local seen = {All = true};
            if type(SkillTreeMod) == "table" and type(SkillTreeMod.Trees) == "table" then
                local tmp = {};
                for k in pairs(SkillTreeMod.Trees) do
                    local s = tostring(k);
                    if not seen[s] then
                        seen[s] = true;
                        tinsert(tmp, s);
                    end;
                end;
                tsort(tmp);
                for i = 1, #tmp do tinsert(list, tmp[i]); end;
            end;
            if #list == 1 then
                local defaults = {"fighter", "tank", "ranged", "support", "healer"};
                for i = 1, #defaults do tinsert(list, defaults[i]); end;
            end;
            return list;
        end;

        local getSpeedOptions = function()
            local list = {"1", "1.5", "2", "3"};
            if type(DefsMod) == "table" and type(DefsMod.Speeds) == "table" then
                local tmp = {};
                for _, v in ipairs(DefsMod.Speeds) do
                    tinsert(tmp, tostring(v));
                end;
                if #tmp > 0 then list = tmp; end;
            end;
            return list;
        end;

        local startStoryAction = function(silent)
            local apl = Config.APL;
            local stage = mfloor(tonumber(apl and apl.StoryStage) or 1);
            local diff = mfloor(tonumber(apl and apl.StoryDiff) or 1);
            return safeInvoke("Story", "Story (" .. stage .. " / D" .. diff .. ")", "map", silent, "start", stage, diff);
        end;

        local startDungeonSoloAction = function(silent)
            local dungeon = GetRemote("Dungeon");
            if not dungeon then return false, "Missing remote"; end;
            local ok, res = pcall(dungeon.InvokeServer, dungeon, "solo", nil);
            if ok then
                twait(0.25);
                return safeInvoke("Dungeon", "Dungeon Solo", "swords", silent, "begin");
            end;
            return ok, res;
        end;

        local startRaidAction = function(silent)
            local raid = GetRemote("Raid");
            if not raid then return false, "Missing remote"; end;
            local ok, res = pcall(raid.InvokeServer, raid, "create");
            if ok then
                twait(0.25);
                return safeInvoke("Raid", "Raid", "flame", silent, "start");
            end;
            return ok, res;
        end;

        local getUnitEvo = function(data, key)
            if type(DefsMod) == "table" and type(DefsMod.KitEvo) == "function" and type(data) == "table" then
                local okE, evo = pcall(DefsMod.KitEvo, data, key);
                if okE and evo ~= nil then return evo; end;
            end;
            if type(data) == "table" and type(data.evo) == "table" and data.evo[key] ~= nil then
                return data.evo[key];
            end;
            return false;
        end;

        local getUnitMaxLevel = function(data, key)
            if type(MetaMod) == "table" and type(MetaMod.FighterStats) == "function" and type(data) == "table" then
                local okS, st = pcall(MetaMod.FighterStats, data, key);
                if okS and type(st) == "table" and tonumber(st.cap) then
                    return mfloor(tonumber(st.cap));
                end;
            end;
            if type(DefsMod) == "table" then
                if type(DefsMod.MaxLevel) == "function" then
                    local okM, m = pcall(DefsMod.MaxLevel, data, key);
                    if okM and tonumber(m) then return mfloor(tonumber(m)); end;
                elseif tonumber(DefsMod.MaxLevel) then
                    return mfloor(tonumber(DefsMod.MaxLevel));
                elseif type(DefsMod.LevelCap) == "function" then
                    local okM, m = pcall(DefsMod.LevelCap, data, key);
                    if okM and tonumber(m) then return mfloor(tonumber(m)); end;
                elseif tonumber(DefsMod.LevelCap) then
                    return mfloor(tonumber(DefsMod.LevelCap));
                elseif tonumber(DefsMod.MaxLv) then
                    return mfloor(tonumber(DefsMod.MaxLv));
                end;
            end;
            return 80;
        end;

        local getUnitName = function(key, data)
            if type(DefsMod) == "table" then
                local evo = data and getUnitEvo(data, key) or false;
                if type(DefsMod.Form) == "function" then
                    local ok, form = pcall(DefsMod.Form, key, evo);
                    if ok and type(form) == "table" and form.name then return tostring(form.name); end;
                end;
                if type(DefsMod.Chars) == "table" and DefsMod.Chars[key] and DefsMod.Chars[key].name then
                    return tostring(DefsMod.Chars[key].name);
                end;
            end;
            return tostring(key);
        end;

        local getRarityName = function(rarity)
            if type(DefsMod) == "table" and type(DefsMod.Rarities) == "table" and DefsMod.Rarities[rarity] then
                return tostring(DefsMod.Rarities[rarity].name or rarity);
            end;
            return tostring(rarity or "?");
        end;

        local getStageElementInfo = function(stage, diff)
            local foeEls = {};
            local total = 0;
            if type(StoryMod) == "table" and type(StoryMod.StageFoes) == "function" and type(ElementsMod) == "table" and type(ElementsMod.Of) == "function" then
                local okF, foes = pcall(StoryMod.StageFoes, stage, diff);
                if okF and type(foes) == "table" then
                    for i = 1, #foes do
                        local f = foes[i];
                        local fKey = type(f) == "table" and f.key or f;
                        if fKey then
                            local el = ElementsMod.Of(fKey);
                            if el then
                                foeEls[el] = (foeEls[el] or 0) + 1;
                                total = total + 1;
                            end;
                        end;
                    end;
                end;
            end;
            return foeEls, total;
        end;

        local getElementMultAgainst = function(unitEl, foeEls, total)
            if not unitEl or total <= 0 or type(ElementsMod) ~= "table" or type(ElementsMod.Mult) ~= "function" then
                return 1;
            end;
            local sum = 0;
            for fEl, cnt in pairs(foeEls) do
                local okM, m = pcall(ElementsMod.Mult, unitEl, fEl);
                sum = sum + ((okM and tonumber(m)) or 1) * cnt;
            end;
            return sum / total;
        end;

        local showStageWeaknessAction = function()
            local apl = Config.APL;
            local stage = mfloor(tonumber(apl and apl.StoryStage) or 1);
            local diff = mfloor(tonumber(apl and apl.StoryDiff) or 1);
            local foeEls, total = getStageElementInfo(stage, diff);
            if total == 0 then
                notify("Stage " .. stage .. " Weakness", "Could not read foe elements", "triangle-alert", 3);
                return;
            end;
            local foeDesc, weakDesc = {}, {};
            local seenWeak = {};
            local allEls = (type(ElementsMod) == "table" and type(ElementsMod.Order) == "table") and ElementsMod.Order or {"fire", "water", "nature", "light", "dark"};
            for el, cnt in pairs(foeEls) do
                tinsert(foeDesc, str.upper(el) .. " x" .. tostring(cnt));
                for i = 1, #allEls do
                    local atkEl = allEls[i];
                    if not seenWeak[atkEl] and ElementsMod and ElementsMod.Mult and ElementsMod.Mult(atkEl, el) > 1 then
                        seenWeak[atkEl] = true;
                        tinsert(weakDesc, str.upper(atkEl) .. " (2x)");
                    end;
                end;
            end;
            notify(
                "Stage " .. stage .. " (D" .. diff .. ")",
                "Enemies: " .. table.concat(foeDesc, ", ") .. "\nUse: " .. (#weakDesc > 0 and table.concat(weakDesc, ", ") or "Any"),
                "sparkles",
                5
            );
        end;

        local FRONT_PRIORITY = {tank = 1, fighter = 2, support = 3, ranged = 4, healer = 5};

        local getUnitScore = function(key, data, foeEls, totalFoes)
            local rank = 1;
            local lv = 1;
            local power = 0;
            local classId = "fighter";
            local el = nil;
            if type(DefsMod) == "table" then
                local evo = getUnitEvo(data, key);
                if type(DefsMod.StarRank) == "function" then
                    local okR, r = pcall(DefsMod.StarRank, key, evo);
                    if not (okR and tonumber(r)) then
                        okR, r = pcall(DefsMod.StarRank, key, false);
                    end;
                    if okR and tonumber(r) then rank = tonumber(r); end;
                elseif type(DefsMod.Chars) == "table" and DefsMod.Chars[key] then
                    rank = tonumber(DefsMod.Chars[key].rarity) or 1;
                end;
                if type(DefsMod.Chars) == "table" and DefsMod.Chars[key] and DefsMod.Chars[key].class then
                    classId = tostring(DefsMod.Chars[key].class);
                end;
                if type(DefsMod.LevelOf) == "function" then
                    local okL, l = pcall(DefsMod.LevelOf, data, key);
                    if okL and tonumber(l) then lv = tonumber(l); end;
                elseif type(data.lv) == "table" then
                    lv = tonumber(data.lv[key]) or 1;
                end;
            end;
            if type(ElementsMod) == "table" and type(ElementsMod.Of) == "function" then
                local okE, e = pcall(ElementsMod.Of, key);
                if okE then el = e; end;
            end;
            if type(MetaMod) == "table" and type(MetaMod.Power) == "function" and type(MetaMod.FighterStats) == "function" then
                local okP, stats = pcall(MetaMod.FighterStats, data, key);
                if okP and stats then
                    local okPw, pw = pcall(MetaMod.Power, stats);
                    if okPw and tonumber(pw) then power = tonumber(pw); end;
                end;
            end;
            local elemMult = getElementMultAgainst(el, foeEls, totalFoes);
            return rank, power, lv, elemMult, classId, el;
        end;

        local equipBestTeamAction = function(silent)
            if not (PlayerDataMod and type(PlayerDataMod.Get) == "function") then
                if not silent then notify("Best Team", "PlayerData not ready", "triangle-alert", 3); end;
                return false;
            end;
            local data = PlayerDataMod.Get();
            if type(data) ~= "table" or type(data.owned) ~= "table" then
                if not silent then notify("Best Team", "No owned units found", "triangle-alert", 3); end;
                return false;
            end;

            local apl = Config.APL;
            local stage = mfloor(tonumber(apl and apl.StoryStage) or 1);
            local diff = mfloor(tonumber(apl and apl.StoryDiff) or 1);
            local foeEls, totalFoes = getStageElementInfo(stage, diff);

            local candidates = {};
            for key in pairs(data.owned) do
                local rank, power, lv, elemMult, classId, el = getUnitScore(key, data, foeEls, totalFoes);
                tinsert(candidates, {
                    key = key;
                    rank = rank;
                    power = power;
                    lv = lv;
                    elemMult = elemMult;
                    effScore = rank * 10000 + (elemMult >= 1.5 and 5000 or (elemMult <= 0.6 and -4000 or 0)) + power * elemMult;
                    classId = classId;
                    el = el;
                });
            end;
            if #candidates == 0 then
                if not silent then notify("Best Team", "No units owned", "triangle-alert", 3); end;
                return false;
            end;

            local sortMode = tostring(apl and apl.BestTeamSort or "Stars + Counter");
            tsort(candidates, function(a, b)
                if sortMode == "Power Only" then
                    if a.power ~= b.power then return a.power > b.power; end;
                    if a.rank ~= b.rank then return a.rank > b.rank; end;
                elseif sortMode == "Stars + Power" then
                    if a.rank ~= b.rank then return a.rank > b.rank; end;
                    if a.power ~= b.power then return a.power > b.power; end;
                else
                    if a.effScore ~= b.effScore then return a.effScore > b.effScore; end;
                    if a.rank ~= b.rank then return a.rank > b.rank; end;
                    if a.power ~= b.power then return a.power > b.power; end;
                end;
                if a.lv ~= b.lv then return a.lv > b.lv; end;
                return a.key < b.key;
            end);

            local teamSize = (type(DefsMod) == "table" and tonumber(DefsMod.TeamSize)) or 4;
            local picked = {};
            local limit = math.min(teamSize, #candidates);
            for i = 1, limit do
                picked[i] = candidates[i];
            end;

            tsort(picked, function(a, b)
                local pa = FRONT_PRIORITY[a.classId] or 3;
                local pb = FRONT_PRIORITY[b.classId] or 3;
                if pa ~= pb then return pa < pb; end;
                return a.power > b.power;
            end);

            local bestTeam, names = {}, {};
            for i = 1, #picked do
                local c = picked[i];
                bestTeam[i] = c.key;
                local elTag = c.el and ("/" .. str.upper(str.sub(c.el, 1, 1))) or "";
                local multTag = (c.elemMult >= 1.5) and " 2x" or "";
                names[i] = getUnitName(c.key, data) .. " [" .. tostring(c.rank) .. "★" .. elTag .. multTag .. "]";
            end;

            local curTeam = type(data.team) == "table" and data.team or {};
            local changed = (#bestTeam ~= #curTeam);
            if not changed then
                for i = 1, #bestTeam do
                    if curTeam[i] ~= bestTeam[i] then changed = true; break; end;
                end;
            end;

            if changed then
                safeFire("SetTeam", bestTeam);
                notify("Best Team Equipped", table.concat(names, ", "), "users", 4);
            elseif not silent then
                notify("Best Team", "Already using best team: " .. table.concat(names, ", "), "check-circle", 3);
            end;
            return changed;
        end;

        local formatRollResults = function(results)
            if type(results) ~= "table" or #results == 0 then return nil; end;
            local items, newList = {}, {};
            local maxShow = math.min(#results, 5);
            for i = 1, #results do
                local v = results[i];
                if type(v) == "table" and v.key ~= nil then
                    local name = getUnitName(v.key);
                    local rarityNum = (type(DefsMod) == "table" and type(DefsMod.Chars) == "table" and DefsMod.Chars[v.key] and DefsMod.Chars[v.key].rarity) or 1;
                    local rar = getRarityName(rarityNum);
                    local tag = (v.new == true) and " [NEW!]" or "";
                    if i <= maxShow then
                        tinsert(items, name .. " (" .. rar .. ")" .. tag);
                    end;
                    if v.new == true then
                        tinsert(newList, name);
                    end;
                end;
            end;
            local msg = table.concat(items, ", ");
            if #results > maxShow then
                msg = msg .. " +" .. tostring(#results - maxShow) .. " more";
            end;
            if #newList > 0 and #results > maxShow then
                msg = msg .. " | NEW: " .. table.concat(newList, ", ");
            end;
            return msg;
        end;

        local rollSummonAction = function(count, silent)
            local apl = Config.APL;
            local c = tonumber(count) or tonumber(apl and apl.RollCount) or 1;
            if silent and apl and (tonumber(apl.RollKeepGems) or 0) > 0 and PlayerDataMod and type(PlayerDataMod.Get) == "function" then
                local data = PlayerDataMod.Get();
                local gems = type(data) == "table" and tonumber(data.gems) or 0;
                local unitCost = (type(DefsMod) == "table" and tonumber(DefsMod.RollCost)) or 100;
                local rollCost = unitCost * c;
                if (gems - rollCost) < (tonumber(apl.RollKeepGems) or 0) then
                    return false, "Below gem reserve";
                end;
            end;
            local rem = GetRemote("Roll");
            if not rem then
                if not silent then notify("Roll x" .. tostring(c), "Missing Roll remote", "triangle-alert", 3); end;
                return false, "Missing remote";
            end;
            local ok, res = pcall(rem.InvokeServer, rem, c);
            local succeeded = ok and type(res) == "table" and res.ok == true;
            if succeeded and type(res.results) == "table" then
                if not silent or (apl and apl.NotifyRolls) then
                    local msg = formatRollResults(res.results);
                    if msg and msg ~= "" then
                        notify("Roll x" .. tostring(c), msg, "dices", 4);
                    end;
                end;
                if apl and apl.AutoBestTeam then
                    tspawn(function()
                        twait(0.25);
                        equipBestTeamAction(true);
                    end);
                end;
            elseif not silent then
                notify("Roll x" .. tostring(c), formatRes(ok, res, "Roll failed"), "triangle-alert", 3);
            end;
            return ok, res;
        end;

        local ACTIVE_CODES = {"310KCCU", "200KCCU", "150KCCU", "100KCCU", "60KCCU", "50KCCU", "40KCCU"};
        local redeemAllCodesAction = function()
            local rem = GetRemote("Code");
            if not rem then return; end;
            local redeemed = 0;
            for i = 1, #ACTIVE_CODES do
                local ok, res = pcall(rem.InvokeServer, rem, ACTIVE_CODES[i]);
                if ok and type(res) == "table" and res.ok then redeemed = redeemed + 1; end;
                twait(0.15);
            end;
            notify("Redeem All Codes", "Checked " .. tostring(#ACTIVE_CODES) .. " codes (" .. tostring(redeemed) .. " redeemed)", "ticket", 4);
        end;

        local autoAwakenAction = function(silent)
            if not (PlayerDataMod and type(PlayerDataMod.Get) == "function" and type(DefsMod) == "table" and type(DefsMod.CanAwaken) == "function") then
                return false;
            end;
            local rem = GetRemote("Evolve");
            if not rem then return false; end;
            local data = PlayerDataMod.Get();
            if type(data) ~= "table" or type(data.team) ~= "table" then return false; end;
            local count = 0;
            for i = 1, #data.team do
                local k = data.team[i];
                if k then
                    local okC, can = pcall(DefsMod.CanAwaken, data, k);
                    if okC and can then
                        local okE, res = pcall(rem.InvokeServer, rem, k);
                        if okE and type(res) == "table" and res.ok then
                            count = count + 1;
                            notify("Auto Awaken", "Awakened " .. getUnitName(k) .. "!", "sparkles", 4);
                        end;
                    end;
                end;
            end;
            if count == 0 and not silent then
                notify("Awaken", "No team units ready to awaken", "info", 3);
            end;
            return count > 0;
        end;

        local getPetRarityNum = function(pet)
            if type(pet) ~= "table" then return 1; end;
            local pk = pet.k or pet.key or pet.pet;
            if pk and type(PetsMod) == "table" and type(PetsMod.Defs) == "table" and PetsMod.Defs[pk] and tonumber(PetsMod.Defs[pk].rarity) then
                return tonumber(PetsMod.Defs[pk].rarity);
            end;
            return tonumber(pet.rarity) or 1;
        end;

        local getPetName = function(pet)
            local pk = type(pet) == "table" and (pet.k or pet.key or pet.pet) or nil;
            if pk and type(PetsMod) == "table" and type(PetsMod.Defs) == "table" and PetsMod.Defs[pk] and PetsMod.Defs[pk].name then
                return tostring(PetsMod.Defs[pk].name);
            end;
            return tostring(pk or "Pet");
        end;

        local isPetShiny = function(pet)
            if type(PetsMod) == "table" and type(PetsMod.IsShiny) == "function" then
                local okS, sh = pcall(PetsMod.IsShiny, pet);
                if okS then return sh == true; end;
            end;
            return pet and (pet.shiny == true or (tonumber(pet.sh) or 0) > 1) or false;
        end;

        local getPetScore = function(pet)
            local rar = getPetRarityNum(pet);
            local stars = tonumber(pet.st or pet.star or pet.tier) or 0;
            local qual = 0;
            if type(PetsMod) == "table" and type(PetsMod.Quality) == "function" then
                local okQ, q = pcall(PetsMod.Quality, pet);
                if okQ and tonumber(q) then qual = tonumber(q); end;
            end;
            local shBonus = isPetShiny(pet) and 1500 or 0;
            return rar * 10000 + shBonus + stars * 400 + qual * 300;
        end;

        local getHatchCountFor = function(avail)
            local mode = tostring(Config.APL and Config.APL.PetHatchMode or "Auto x10");
            if mode == "x10 Only" then
                return avail >= 10 and 10 or 0;
            elseif mode == "x1 Only" then
                return avail >= 1 and 1 or 0;
            end;
            return avail >= 10 and 10 or (avail >= 1 and 1 or 0);
        end;

        local autoHatchPetsAction = function(silent)
            local rem = GetRemote("Pet");
            if not rem then return false; end;
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            local eggs = type(data) == "table" and tonumber(data.petEggs) or 0;
            local cnt = getHatchCountFor(eggs);
            if cnt <= 0 then
                if not silent then notify("Pets", eggs > 0 and "Waiting for 10 Pet Eggs" or "No Pet Eggs available", "info", 3); end;
                return false;
            end;
            return safeInvoke("Pet", "Hatch Pet x" .. tostring(cnt), "egg", silent, "hatch", cnt);
        end;

        local autoHatchBeastAction = function(silent)
            local rem = GetRemote("Pet");
            if not rem then return false; end;
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            local eggs = type(data) == "table" and tonumber(data.beastEggs) or 0;
            local cnt = getHatchCountFor(eggs);
            if cnt <= 0 then
                if not silent then notify("Beast Egg", eggs > 0 and "Waiting for 10 Beast Eggs" or "No Beast Eggs available", "info", 3); end;
                return false;
            end;
            return safeInvoke("Pet", "Hatch Beast x" .. tostring(cnt), "flame", silent, "beast", cnt);
        end;

        local equipBestPetAction = function(silent)
            local rem = GetRemote("Pet");
            if not rem then
                if not silent then notify("Best Pet", "Missing Pet remote", "triangle-alert", 3); end;
                return false;
            end;
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            local bag = type(data) == "table" and type(data.petBag) == "table" and data.petBag or nil;
            if not bag then
                if not silent then notify("Best Pet", "No pets in bag", "info", 3); end;
                return false;
            end;
            local curId = data.petId and tostring(data.petId) or "";
            local curPet = curId ~= "" and bag[curId] or nil;
            local curScore = curPet and getPetScore(curPet) or -1;
            local bestId, bestPet, bestScore = nil, nil, -1;
            for pid, pet in pairs(bag) do
                if type(pet) == "table" then
                    local sc = getPetScore(pet);
                    if sc > bestScore then
                        bestScore = sc;
                        bestId = tostring(pid);
                        bestPet = pet;
                    end;
                end;
            end;
            if not bestId then
                if not silent then notify("Best Pet", "No pets owned", "info", 3); end;
                return false;
            end;
            if bestId == curId or bestScore <= curScore then
                if not silent then notify("Best Pet", "Already equipped best pet: " .. getPetName(curPet or bestPet), "check-circle", 3); end;
                return false;
            end;
            local ok, res = pcall(rem.InvokeServer, rem, "equip", bestId);
            if ok and type(res) == "table" and res.ok then
                notify("Best Pet Equipped", getPetName(bestPet) .. (isPetShiny(bestPet) and " [SHINY]" or ""), "paw-print", 4);
                return true;
            elseif not silent then
                notify("Best Pet", formatRes(ok, res, "Failed to equip pet"), "triangle-alert", 3);
            end;
            return false;
        end;

        local sellTrashPetsAction = function(silent)
            local rem = GetRemote("Pet");
            if not rem then
                if not silent then notify("Sell Pets", "Missing Pet remote", "triangle-alert", 3); end;
                return false;
            end;
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            local bag = type(data) == "table" and type(data.petBag) == "table" and data.petBag or nil;
            if not bag then
                if not silent then notify("Sell Pets", "Pet bag not ready", "info", 3); end;
                return false;
            end;
            local filterMode = tostring(Config.APL and Config.APL.PetSellFilter or "Rare & Epic (r<=2)");
            local maxSellRar = 2;
            if filterMode == "Rare Only (r=1)" then
                maxSellRar = 1;
            elseif filterMode == "Up to Legendary (r<=3)" then
                maxSellRar = 3;
            end;
            local equippedId = data.petId and tostring(data.petId) or "";
            local ids = {};
            for pid, pet in pairs(bag) do
                local idStr = tostring(pid);
                if type(pet) == "table" and idStr ~= equippedId and not pet.lk and not pet.locked and not isPetShiny(pet) then
                    local rar = getPetRarityNum(pet);
                    if rar <= maxSellRar and rar < 4 then
                        tinsert(ids, idStr);
                    end;
                end;
            end;
            if #ids == 0 then
                if not silent then notify("Sell Pets", "No trash pets matched filter", "info", 3); end;
                return false;
            end;
            local ok, res = pcall(rem.InvokeServer, rem, "sellmany", ids);
            if ok and type(res) == "table" and res.ok then
                notify("Sell Trash Pets", "Sold " .. tostring(#ids) .. " low-tier pet(s)!", "trash-2", 3);
                return true;
            elseif not silent then
                notify("Sell Pets", formatRes(ok, res, "Failed to sell pets"), "triangle-alert", 3);
            end;
            return false;
        end;

        local fusePetsAction = function(silent)
            local rem = GetRemote("Pet");
            if not rem then
                if not silent then notify("Fuse Pets", "Missing Pet remote", "triangle-alert", 3); end;
                return false;
            end;
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            local bag = type(data) == "table" and type(data.petBag) == "table" and data.petBag or nil;
            if not bag then
                if not silent then notify("Fuse Pets", "No pets found in bag", "info", 3); end;
                return false;
            end;
            local equippedId = data.petId and tostring(data.petId) or "";
            local groups = {};
            for idx, pet in pairs(bag) do
                if type(pet) == "table" then
                    local pid = tostring(pet.id or pet.uid or idx);
                    if pid ~= "" and pid ~= equippedId and not pet.lk and not pet.locked then
                        local pKey = tostring(pet.k or pet.key or pet.pet or pet.kind or pet.name or "");
                        local pTier = tostring(pet.st or pet.tier or pet.star or pet.evo or 0);
                        local pShiny = isPetShiny(pet) and "1" or "0";
                        if pKey ~= "" then
                            local sig = pKey .. "|" .. pTier .. "|" .. pShiny;
                            groups[sig] = groups[sig] or {};
                            tinsert(groups[sig], pid);
                        end;
                    end;
                end;
            end;
            local fused = 0;
            for _, ids in pairs(groups) do
                if #ids >= 2 then
                    local ok, res = pcall(rem.InvokeServer, rem, "fuse", ids[1], ids[2]);
                    if not (ok and type(res) == "table" and res.ok) and #ids >= 3 then
                        ok, res = pcall(rem.InvokeServer, rem, "fuse", ids[1], {ids[2], ids[3]});
                    end;
                    if ok and type(res) == "table" and res.ok then
                        fused = fused + 1;
                    end;
                end;
            end;
            if fused > 0 then
                notify("Fuse Pets", "Fused " .. tostring(fused) .. " pet pair(s)!", "paw-print", 3);
                return true;
            elseif not silent then
                notify("Fuse Pets", "No duplicate unlocked pets available to fuse", "info", 3);
            end;
            return false;
        end;

        local rollCrestAction = function(silent)
            local rem = GetRemote("Crest");
            if not rem then
                if not silent then notify("Roll Crest", "Missing Crest remote", "triangle-alert", 3); end;
                return false;
            end;
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            if type(data) ~= "table" or type(data.team) ~= "table" or #data.team == 0 then
                if not silent then notify("Roll Crest", "No units in team", "triangle-alert", 3); end;
                return false;
            end;
            local tokens = tonumber(data.crestTokens) or 0;
            if tokens <= 0 then
                if not silent then notify("Roll Crest", "No Crest Tokens left", "triangle-alert", 3); end;
                return false;
            end;
            local crests = type(data.crests) == "table" and data.crests or {};
            local targetKey = data.team[1];
            for i = 1, #data.team do
                local k = data.team[i];
                if k and not crests[k] then
                    targetKey = k;
                    break;
                end;
            end;
            local ok, res = pcall(rem.InvokeServer, rem, "roll", targetKey);
            if ok and type(res) == "table" and res.ok then
                local got = type(res.res) == "table" and res.res.crest or res.crest;
                notify("Roll Crest (" .. getUnitName(targetKey, data) .. ")", got and ("Got: " .. tostring(got)) or "Rolled Crest OK!", "shield", 4);
                return true;
            elseif not silent then
                notify("Roll Crest", formatRes(ok, res, "Failed to roll crest"), "triangle-alert", 3);
            end;
            return false;
        end;

        local craftGearAction = function(silent)
            local rem = GetRemote("Gear");
            if not rem then
                if not silent then notify("Craft Gear", "Missing Gear remote", "triangle-alert", 3); end;
                return false;
            end;
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            local ore = type(data) == "table" and tonumber(data.ore) or 0;
            local cost = (type(DefsMod) == "table" and tonumber(DefsMod.CraftCost)) or 1;
            if data and ore < cost then
                if not silent then notify("Craft Gear", "Not enough Ore (" .. tostring(ore) .. "/" .. tostring(cost) .. ")", "triangle-alert", 3); end;
                return false;
            end;
            local ok, res = pcall(rem.InvokeServer, rem, "craft", 1);
            if not (ok and type(res) == "table" and res.ok) then
                ok, res = pcall(rem.InvokeServer, rem, "craft");
            end;
            if ok and type(res) == "table" and res.ok then
                notify("Craft Gear", formatRes(ok, res, "Crafted Gear OK!"), "hammer", 3);
                return true;
            elseif not silent then
                notify("Craft Gear", formatRes(ok, res, "Failed to craft gear"), "triangle-alert", 3);
            end;
            return false;
        end;

        local PROTECT_GEAR_TYPES = {eq_rd_gun = true, eq_rd_maw = true, eq_rd_heart = true};

        local getGearGradeId = function(g)
            if type(EquipMod) == "table" and type(EquipMod.Grade) == "function" then
                local okG, gr = pcall(EquipMod.Grade, g);
                if okG and type(gr) == "table" and gr.id then return tostring(gr.id); end;
            end;
            return "D";
        end;

        local getGearQuality = function(g)
            if type(EquipMod) == "table" and type(EquipMod.Quality) == "function" then
                local okQ, q = pcall(EquipMod.Quality, g);
                if okQ and tonumber(q) then return tonumber(q); end;
            end;
            return 0;
        end;

        local getGearScore = function(g)
            local rar = tonumber(g.r) or 1;
            local lv = tonumber(g.l) or 0;
            local qual = getGearQuality(g);
            local pwr = 0;
            if type(EquipMod) == "table" and type(EquipMod.Power) == "function" then
                local okP, p = pcall(EquipMod.Power, g);
                if okP and tonumber(p) then pwr = tonumber(p); end;
            end;
            local statSum = 0;
            if type(g.s) == "table" then
                for k, v in pairs(g.s) do
                    local num = tonumber(v) or 0;
                    if k == "atk" then statSum = statSum + num * 12;
                    elseif k == "hp" then statSum = statSum + num * 1.2;
                    elseif k == "spd" or k == "crit" or k == "critDmg" or k == "en" or k == "dr" or k == "ls" then
                        statSum = statSum + num * 600;
                    else
                        statSum = statSum + num * 5;
                    end;
                end;
            end;
            return rar * 10000 + qual * 1500 + lv * 180 + pwr + statSum;
        end;

        local getEquippedGearMap = function(data)
            local worn = {};
            if type(data) == "table" and type(data.equip) == "table" then
                for uKey, slots in pairs(data.equip) do
                    if type(slots) == "table" then
                        for _, gid in pairs(slots) do
                            if gid then worn[tostring(gid)] = uKey; end;
                        end;
                    end;
                end;
            end;
            return worn;
        end;

        local equipBestGearAction = function(silent)
            local rem = GetRemote("Gear");
            if not rem then
                if not silent then notify("Best Gear", "Missing Gear remote", "triangle-alert", 3); end;
                return false;
            end;
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            if type(data) ~= "table" or type(data.gear) ~= "table" or type(data.team) ~= "table" or #data.team == 0 then
                if not silent then notify("Best Gear", "No gear or team data found", "info", 3); end;
                return false;
            end;
            local list = {};
            for gid, g in pairs(data.gear) do
                if type(g) == "table" then
                    tinsert(list, {
                        id = tostring(gid);
                        g = g;
                        t = tostring(g.t or "");
                        score = getGearScore(g);
                    });
                end;
            end;
            if #list == 0 then
                if not silent then notify("Best Gear", "Gear bag is empty", "info", 3); end;
                return false;
            end;
            tsort(list, function(a, b)
                if a.score ~= b.score then return a.score > b.score; end;
                return a.id < b.id;
            end);

            local slotsPerUnit = (type(MetaMod) == "table" and tonumber(MetaMod.GearSlots)) or 2;
            local equipTbl = type(data.equip) == "table" and data.equip or {};
            local usedIds = {};
            local changes = 0;

            for i = 1, #data.team do
                local uKey = data.team[i];
                if uKey then
                    local curSlots = type(equipTbl[uKey]) == "table" and equipTbl[uKey] or {};
                    local unitTypes = {};
                    for slot = 1, slotsPerUnit do
                        local curId = curSlots[slot] and tostring(curSlots[slot]) or nil;
                        local curG = curId and data.gear[curId] or nil;
                        local curScore = curG and getGearScore(curG) or -1;
                        local best = nil;
                        for j = 1, #list do
                            local cand = list[j];
                            if not usedIds[cand.id] and (cand.t == "" or not unitTypes[cand.t]) then
                                best = cand;
                                break;
                            end;
                        end;
                        if not best then
                            for j = 1, #list do
                                local cand = list[j];
                                if not usedIds[cand.id] then
                                    best = cand;
                                    break;
                                end;
                            end;
                        end;
                        if best then
                            usedIds[best.id] = true;
                            if best.t ~= "" then unitTypes[best.t] = true; end;
                            if best.id ~= curId and best.score > curScore + 5 then
                                local ok, res = pcall(rem.InvokeServer, rem, "equip", uKey, slot, best.id);
                                if ok and type(res) == "table" and res.ok then
                                    changes = changes + 1;
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            if changes > 0 then
                notify("Best Gear", "Equipped " .. tostring(changes) .. " better gear piece(s) on team!", "shield", 4);
                return true;
            elseif not silent then
                notify("Best Gear", "Team already has the best gear equipped", "check-circle", 3);
            end;
            return false;
        end;

        local upgradeTeamGearAction = function(silent)
            local rem = GetRemote("Gear");
            if not rem then
                if not silent then notify("Upgrade Gear", "Missing Gear remote", "triangle-alert", 3); end;
                return false;
            end;
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            if type(data) ~= "table" or type(data.gear) ~= "table" or type(data.team) ~= "table" then
                if not silent then notify("Upgrade Gear", "PlayerData not ready", "triangle-alert", 3); end;
                return false;
            end;
            local maxLv = (type(MetaMod) == "table" and tonumber(MetaMod.GearMaxLevel)) or 5;
            local keepGems = tonumber(Config.APL and Config.APL.RollKeepGems) or 0;
            local gems = tonumber(data.gems) or 0;
            local equipTbl = type(data.equip) == "table" and data.equip or {};
            local slotsPerUnit = (type(MetaMod) == "table" and tonumber(MetaMod.GearSlots)) or 2;
            local upgraded = 0;

            for i = 1, #data.team do
                local uKey = data.team[i];
                local curSlots = uKey and type(equipTbl[uKey]) == "table" and equipTbl[uKey] or nil;
                if curSlots then
                    for slot = 1, slotsPerUnit do
                        local gid = curSlots[slot] and tostring(curSlots[slot]) or nil;
                        local g = gid and data.gear[gid] or nil;
                        if g and (tonumber(g.l) or 0) < maxLv then
                            local cost = 40;
                            if type(MetaMod) == "table" and type(MetaMod.UpgradeCost) == "function" then
                                local okC, cVal = pcall(MetaMod.UpgradeCost, g);
                                if okC and tonumber(cVal) then cost = tonumber(cVal); end;
                            end;
                            if (gems - cost) >= keepGems then
                                local ok, res = pcall(rem.InvokeServer, rem, "upgrade", gid);
                                if ok and type(res) == "table" and res.ok then
                                    gems = gems - cost;
                                    upgraded = upgraded + 1;
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            if upgraded > 0 then
                notify("Upgrade Gear", "Upgraded " .. tostring(upgraded) .. " equipped gear piece(s)!", "circle-arrow-up", 3);
                return true;
            elseif not silent then
                notify("Upgrade Gear", "No equipped gear to upgrade (maxed or gem reserve)", "info", 3);
            end;
            return false;
        end;

        local salvageTrashGearAction = function(silent)
            local rem = GetRemote("Gear");
            if not rem then
                if not silent then notify("Salvage Gear", "Missing Gear remote", "triangle-alert", 3); end;
                return false;
            end;
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            if type(data) ~= "table" or type(data.gear) ~= "table" then
                if not silent then notify("Salvage Gear", "Gear bag not ready", "triangle-alert", 3); end;
                return false;
            end;

            local filterMode = tostring(Config.APL and Config.APL.GearSalvageFilter or "Common + Rare + Low Epic (C/D)");
            local worn = getEquippedGearMap(data);
            local toSalvage = {};

            for gid, g in pairs(data.gear) do
                local idStr = tostring(gid);
                if type(g) == "table" and not worn[idStr] and not g.lk and not g.locked then
                    local rar = tonumber(g.r) or 1;
                    local gType = tostring(g.t or "");
                    if rar < 5 and not PROTECT_GEAR_TYPES[gType] then
                        local gradeId = getGearGradeId(g);
                        local isTrash = false;
                        if filterMode == "Common & Rare Only" then
                            isTrash = (rar <= 2);
                        elseif filterMode == "Up to Epic (Keep S/A)" then
                            isTrash = (rar <= 2) or (rar == 3 and gradeId ~= "X" and gradeId ~= "S" and gradeId ~= "A");
                        elseif filterMode == "Keep S/X & Legendary+" then
                            isTrash = (rar <= 3 and gradeId ~= "X" and gradeId ~= "S");
                        else
                            isTrash = (rar <= 2) or (rar == 3 and (gradeId == "C" or gradeId == "D"));
                        end;
                        if isTrash then
                            tinsert(toSalvage, idStr);
                        end;
                    end;
                end;
            end;

            if #toSalvage == 0 then
                if not silent then notify("Salvage Gear", "No trash gear matched filter (" .. filterMode .. ")", "info", 3); end;
                return false;
            end;

            local ok, res = pcall(rem.InvokeServer, rem, "salvagemany", toSalvage);
            if ok and type(res) == "table" and res.ok then
                local extra = type(res.extra) == "table" and res.extra or {};
                local n = tonumber(extra.n) or #toSalvage;
                local gGain = tonumber(extra.gems) or 0;
                local oGain = tonumber(extra.ore) or 0;
                notify(
                    "Salvage Gear",
                    str.format("Salvaged %d trash piece(s): +%s Gems, +%s Ore!", n, fmtComma(gGain), fmtComma(oGain)),
                    "trash-2",
                    4
                );
                return true;
            elseif not silent then
                notify("Salvage Gear", formatRes(ok, res, "Failed to salvage"), "triangle-alert", 3);
            end;
            return false;
        end;

        local getGearDisplayName = function(g)
            if type(MetaMod) == "table" and type(MetaMod.GearName) == "function" then
                local okN, n = pcall(MetaMod.GearName, g);
                if okN and n then return tostring(n); end;
            end;
            if type(EquipMod) == "table" and type(EquipMod.Defs) == "table" and g and g.t and EquipMod.Defs[g.t] and EquipMod.Defs[g.t].name then
                return tostring(EquipMod.Defs[g.t].name);
            end;
            return tostring(g and g.t or "Gear");
        end;

        local resolvePendingReforge = function(rem, data)
            local pend = type(data) == "table" and data.smithPending or nil;
            if type(pend) ~= "table" then return false; end;
            local gid = pend.id and tostring(pend.id) or nil;
            local oldG = gid and type(data.gear) == "table" and data.gear[gid] or nil;
            local takeNew = false;
            if oldG and type(pend.s) == "table" then
                local oldQ = getGearQuality(oldG);
                local newQ = getGearQuality({t = oldG.t, s = pend.s, r = oldG.r, l = oldG.l});
                takeNew = newQ > oldQ;
            end;
            pcall(rem.InvokeServer, rem, takeNew and "take" or "keep");
            return true;
        end;

        local autoReforgeTeamGearAction = function(silent)
            local rem = GetRemote("Gear");
            if not rem then
                if not silent then notify("Auto Reforge", "Missing Gear remote", "triangle-alert", 3); end;
                return false;
            end;
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            if type(data) ~= "table" or type(data.gear) ~= "table" or type(data.team) ~= "table" then
                if not silent then notify("Auto Reforge", "PlayerData not ready", "triangle-alert", 3); end;
                return false;
            end;

            if data.smithPending then
                resolvePendingReforge(rem, data);
                return false;
            end;

            local apl = Config.APL;
            local targetLabel = tostring(apl and apl.ReforgeTargetGrade or "X (Best Forever)");
            local targetTier = "X";
            if str.sub(targetLabel, 1, 1) == "S" then
                targetTier = "S";
            elseif str.sub(targetLabel, 1, 1) == "A" then
                targetTier = "A";
            end;
            local targetGradeObj = (type(EquipMod) == "table" and type(EquipMod.GradeById) == "function") and EquipMod.GradeById(targetTier) or nil;

            local keepOre = tonumber(apl and apl.ReforgeKeepOre) or 0;
            local myOre = tonumber(data.ore) or 0;
            local equipTbl = type(data.equip) == "table" and data.equip or {};
            local slotsPerUnit = (type(MetaMod) == "table" and tonumber(MetaMod.GearSlots)) or 2;

            local bestCand = nil;
            local bestQual = 999;
            for i = 1, #data.team do
                local uKey = data.team[i];
                local curSlots = uKey and type(equipTbl[uKey]) == "table" and equipTbl[uKey] or nil;
                if curSlots then
                    for slot = 1, slotsPerUnit do
                        local gid = curSlots[slot] and tostring(curSlots[slot]) or nil;
                        local g = gid and data.gear[gid] or nil;
                        if type(g) == "table" then
                            local curGrade = (type(EquipMod) == "table" and type(EquipMod.Grade) == "function") and EquipMod.Grade(g) or nil;
                            local isPerfect = type(curGrade) == "table" and curGrade.x == true;
                            local reachedTarget = isPerfect;
                            if not reachedTarget and targetTier ~= "X" and curGrade and targetGradeObj and type(EquipMod.GradeReached) == "function" then
                                reachedTarget = EquipMod.GradeReached(curGrade, targetGradeObj);
                            end;
                            if not reachedTarget then
                                local costOre = 15;
                                if type(MetaMod) == "table" and type(MetaMod.ReforgeCostOf) == "function" then
                                    local okC, cObj = pcall(MetaMod.ReforgeCostOf, g);
                                    if okC and type(cObj) == "table" and tonumber(cObj.ore) then
                                        costOre = tonumber(cObj.ore);
                                    end;
                                end;
                                if (myOre - costOre) >= keepOre then
                                    local q = getGearQuality(g);
                                    if q < bestQual then
                                        bestQual = q;
                                        bestCand = {id = gid, g = g, uKey = uKey, costOre = costOre};
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            if not bestCand then
                if not silent then
                    notify("Auto Reforge", "All team gear reached target (" .. targetTier .. ") or Ore below reserve", "info", 3);
                end;
                return false;
            end;

            local ok, res = pcall(rem.InvokeServer, rem, "autoreforge", {bestCand.id, targetTier});
            if ok and type(res) == "table" and res.ok then
                local extra = type(res.extra) == "table" and res.extra or {};
                if extra.better or extra.pity then
                    local newPct = extra.s and mfloor(getGearQuality({t = bestCand.g.t, s = extra.s, r = bestCand.g.r, l = bestCand.g.l}) * 100 + 0.5) or 0;
                    local tag = extra.pity and " [PITY S+]" or "";
                    notify(
                        "Reforge Upgraded!" .. tag,
                        str.format("%s → Tier %s (%d%%)", getGearDisplayName(bestCand.g), tostring(extra.grade or "?"), newPct),
                        "sparkles",
                        4
                    );
                elseif not silent then
                    notify("Reforge", getGearDisplayName(bestCand.g) .. " rolled (kept higher roll)", "dices", 2);
                end;
                return true;
            elseif not silent then
                notify("Auto Reforge", formatRes(ok, res, "Reforge failed"), "triangle-alert", 3);
            end;
            return false;
        end;

        local RAMEN_PRIORITY = {"parfait", "shavedice", "dragonbun", "firecurry", "sushi", "meatbone", "taiyaki", "dango", "ramen", "onigiri"};
        local RAMEN_RANK = {};
        for i = 1, #RAMEN_PRIORITY do RAMEN_RANK[RAMEN_PRIORITY[i]] = i; end;

        local autoRamenAction = function(silent)
            local rem = GetRemote("Ramen");
            if not rem then return false; end;
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            local foods = type(data) == "table" and type(data.foods) == "table" and data.foods or {};
            local activeMeal = type(data) == "table" and type(data.meal) == "table" and data.meal or nil;
            local activeKey = activeMeal and activeMeal.k or nil;
            local activeLeft = activeMeal and ((tonumber(activeMeal.untilT) or 0) - os.time()) or 0;
            local activeRank = (activeKey and activeLeft > 300 and RAMEN_RANK[activeKey]) or 999;

            for i = 1, #RAMEN_PRIORITY do
                if i >= activeRank then break; end;
                local mid = RAMEN_PRIORITY[i];
                if (tonumber(foods[mid]) or 0) > 0 then
                    local ok, res = pcall(rem.InvokeServer, rem, "eat", mid);
                    if ok and type(res) == "table" and res.ok then
                        if not silent then notify("Ramen", "Ate " .. tostring(mid), "sparkles", 3); end;
                        return true;
                    end;
                end;
                local okC, resC = pcall(rem.InvokeServer, rem, "cook", mid);
                if okC and type(resC) == "table" and resC.ok then
                    local okE, resE = pcall(rem.InvokeServer, rem, "eat", mid);
                    if okE and type(resE) == "table" and resE.ok then
                        if not silent then notify("Ramen", "Cooked & Ate " .. tostring(mid), "sparkles", 3); end;
                        return true;
                    end;
                end;
            end;
            return false;
        end;

        local getXpToTargetLevel = function(data, targetLv)
            targetLv = targetLv or 50;
            local curLv = mfloor(tonumber(data and data.level) or tonumber(selff:GetAttribute("Level")) or 1);
            if curLv >= targetLv then return 0, curLv; end;
            local curXp = tonumber(data and data.xp) or 0;
            local need = 0;
            for lv = curLv, targetLv - 1 do
                local req = (type(MetaMod) == "table" and type(MetaMod.XpToNext) == "function")
                    and MetaMod.XpToNext(lv)
                    or mfloor(60 * (lv ^ 1.45) + 40);
                need = need + req;
            end;
            return math.max(0, mfloor(need - curXp)), curLv;
        end;

        local lv50StartClock, lv50StartRem, lv50ReachedNotified = 0, nil, false;
        local getLv50StatusText = function(data)
            local remXp, curLv = getXpToTargetLevel(data, 50);
            if curLv >= 50 then
                return "Lv.50 REACHED!";
            end;
            if lv50StartRem == nil then
                lv50StartClock = osclock();
                lv50StartRem = remXp;
            end;
            local elapsed = osclock() - lv50StartClock;
            local gained = math.max(0, (lv50StartRem or remXp) - remXp);
            if elapsed >= 15 and gained > 0 then
                local xpPerMin = (gained / elapsed) * 60;
                local etaMin = mfloor(remXp / xpPerMin);
                local etaStr = etaMin >= 60
                    and str.format("%dh %dm", mfloor(etaMin / 60), etaMin % 60)
                    or str.format("%dm", etaMin);
                return str.format("To Lv.50: %s XP (~%s/m | ETA %s)", fmtComma(remXp), fmtComma(xpPerMin), etaStr);
            end;
            return str.format("To Lv.50: %s XP", fmtComma(remXp));
        end;

        local applyFastLv50Settings = function()
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            local maxSpd = (type(DefsMod) == "table" and type(DefsMod.MaxSpeed) == "function" and data and DefsMod.MaxSpeed(data))
                or (type(DefsMod) == "table" and tonumber(DefsMod.FreeSpeed))
                or 2;
            safeFire("Setting", "hold", false);
            safeFire("Setting", "auto", true);
            safeFire("Setting", "speed", maxSpd);
            safeFire("Setting", "waveReset", 0);
            safeFire("Setting", "cutin", false);
            safeFire("Setting", "shake", false);
            safeFire("Setting", "fx", 0);
            safeFire("Setting", "flash", false);
            lv50StartClock = osclock();
            lv50StartRem = nil;
            lv50ReachedNotified = false;
        end;

        local autoTavernAction = function(silent)
            local rem = GetRemote("Tavern");
            if not rem then return false; end;
            local collected = 0;
            for i = 1, 6 do
                local ok, res = pcall(rem.InvokeServer, rem, "collect", i);
                if ok and type(res) == "table" and res.ok then collected = collected + 1; end;
            end;
            if collected > 0 and not silent then
                notify("Tavern", "Collected " .. tostring(collected) .. " tavern quests!", "gift", 3);
            end;
            return collected > 0;
        end;

        local buildTavernParty = function(data, mission, freeList)
            local needSize = tonumber(mission and mission.size) or 2;
            if #freeList < needSize then return nil; end;
            local party = {};
            local used = {};
            if type(TavernMod) == "table" and type(TavernMod.Fits) == "function" and type(mission.reqs) == "table" then
                for _, req in ipairs(mission.reqs) do
                    local reqCount = tonumber(type(req) == "table" and req.n) or 1;
                    local matched = 0;
                    for i = 1, #freeList do
                        if matched >= reqCount or #party >= needSize then break; end;
                        local k = freeList[i];
                        if not used[k] then
                            local okF, fits = pcall(TavernMod.Fits, data, req, k);
                            if okF and fits then
                                used[k] = true;
                                tinsert(party, k);
                                matched = matched + 1;
                            end;
                        end;
                    end;
                end;
            end;
            for i = 1, #freeList do
                if #party >= needSize then break; end;
                local k = freeList[i];
                if not used[k] then
                    used[k] = true;
                    tinsert(party, k);
                end;
            end;
            if #party < needSize then return nil; end;
            if type(TavernMod) == "table" and type(TavernMod.Met) == "function" then
                local okM, met = pcall(TavernMod.Met, data, mission, party);
                if okM and type(met) == "table" and met.full and met.all then
                    return party;
                end;
                return nil;
            end;
            return party;
        end;

        local autoSendTavernAction = function(silent)
            local rem = GetRemote("Tavern");
            if not rem then
                if not silent then notify("Tavern Send", "Missing Tavern remote", "triangle-alert", 3); end;
                return false;
            end;
            if type(TavernMod) ~= "table" or type(TavernMod.Board) ~= "function" then
                if not silent then notify("Tavern Send", "Tavern module not ready", "triangle-alert", 3); end;
                return false;
            end;
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            if type(data) ~= "table" or type(data.owned) ~= "table" then return false; end;

            autoTavernAction(true);
            data = PlayerDataMod.Get() or data;

            local maxSlots = (type(TavernMod.SlotCount) == "function" and tonumber(TavernMod.SlotCount(data))) or tonumber(TavernMod.Slots) or 2;
            local runs = (type(TavernMod.Runs) == "function" and TavernMod.Runs(data)) or (type(data.tav) == "table" and type(data.tav.run) == "table" and data.tav.run) or {};
            local activeCount = 0;
            for _ in pairs(runs) do activeCount = activeCount + 1; end;
            if activeCount >= maxSlots then
                if not silent then notify("Tavern Send", "All tavern slots are busy (" .. tostring(activeCount) .. "/" .. tostring(maxSlots) .. ")", "info", 3); end;
                return false;
            end;

            local okB, board = pcall(TavernMod.Board, data);
            if not okB or type(board) ~= "table" or #board == 0 then return false; end;

            local tookSet = {};
            if type(data.tav) == "table" and type(data.tav.took) == "table" then
                for k, v in pairs(data.tav.took) do
                    if v then
                        tookSet[tonumber(k) or k] = true;
                        tookSet[tonumber(v) or v] = true;
                    end;
                end;
            end;

            local missions = {};
            for i = 1, #board do
                local m = board[i];
                if type(m) == "table" and not tookSet[m.idx] then
                    local okR, rew = pcall(TavernMod.Rewards, m);
                    local eggs = (okR and type(rew) == "table" and tonumber(rew.eggs)) or 0;
                    local hrs = math.max(1, tonumber(m.hours) or 1);
                    tinsert(missions, {
                        m = m;
                        eggs = eggs;
                        eggsPerHr = eggs / hrs;
                        hours = hrs;
                    });
                end;
            end;
            tsort(missions, function(a, b)
                if a.eggs ~= b.eggs then return a.eggs > b.eggs; end;
                if a.eggsPerHr ~= b.eggsPerHr then return a.eggsPerHr > b.eggsPerHr; end;
                return a.hours < b.hours;
            end);

            local teamSet = {};
            if type(data.team) == "table" then
                for i = 1, #data.team do
                    if data.team[i] then teamSet[data.team[i]] = true; end;
                end;
            end;

            local sent = 0;
            for i = 1, #missions do
                if (activeCount + sent) >= maxSlots then break; end;
                local item = missions[i];
                local freeList = {};
                for k in pairs(data.owned) do
                    if not teamSet[k] then
                        local away = (type(TavernMod.IsAway) == "function") and TavernMod.IsAway(data, k) or false;
                        if not away then
                            tinsert(freeList, k);
                        end;
                    end;
                end;
                tsort(freeList, function(a, b)
                    local la = (type(DefsMod) == "table" and type(DefsMod.LevelOf) == "function" and tonumber(DefsMod.LevelOf(data, a))) or 1;
                    local lb = (type(DefsMod) == "table" and type(DefsMod.LevelOf) == "function" and tonumber(DefsMod.LevelOf(data, b))) or 1;
                    if la ~= lb then return la > lb; end;
                    return a < b;
                end);
                local party = buildTavernParty(data, item.m, freeList);
                if party then
                    local okS, resS = pcall(rem.InvokeServer, rem, "send", item.m.idx, party);
                    if okS and type(resS) == "table" and resS.ok then
                        sent = sent + 1;
                        data = PlayerDataMod.Get() or data;
                        notify("Tavern Sent", tostring(item.m.name or ("Quest #" .. tostring(item.m.idx))) .. " (" .. tostring(item.eggs) .. " Eggs)", "sparkles", 4);
                    end;
                end;
            end;

            if sent == 0 and not silent then
                notify("Tavern Send", "No eligible quests or not enough idle fighters", "info", 3);
            end;
            return sent > 0;
        end;

        local autoBondFocusAction = function(silent)
            local rem = GetRemote("Bond");
            if not rem then
                if not silent then notify("Bond Focus", "Missing Bond remote", "triangle-alert", 3); end;
                return false;
            end;
            if type(BondMod) ~= "table" or type(BondMod.LevelOf) ~= "function" then
                if not silent then notify("Bond Focus", "Bond module not ready", "triangle-alert", 3); end;
                return false;
            end;
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            if type(data) ~= "table" or type(data.owned) ~= "table" then return false; end;

            local curFocus = (type(BondMod.Focus) == "function" and BondMod.Focus(data)) or nil;
            local curLv = curFocus and (tonumber(BondMod.LevelOf(data, curFocus)) or 0) or 99;
            if curFocus and curLv < 9 then
                if not silent then
                    notify("Bond Focus", "Farming " .. getUnitName(curFocus, data) .. " (Bond Lv." .. tostring(curLv) .. "/9)", "heart", 3);
                end;
                return false;
            end;

            local bestKey, bestScore = nil, -1;
            local teamSet = {};
            if type(data.team) == "table" then
                for i = 1, #data.team do
                    if data.team[i] then teamSet[data.team[i]] = true; end;
                end;
            end;
            for k in pairs(data.owned) do
                local lv = tonumber(BondMod.LevelOf(data, k)) or 0;
                if lv < 9 then
                    local xp = (type(BondMod.Xp) == "function" and tonumber(BondMod.Xp(data, k))) or 0;
                    local teamBonus = teamSet[k] and 100000 or 0;
                    local score = teamBonus + lv * 5000 + xp;
                    if score > bestScore then
                        bestScore = score;
                        bestKey = k;
                    end;
                end;
            end;
            if not bestKey then
                if not silent then notify("Bond Focus", "All owned fighters reached Bond Lv.9+!", "check-circle", 3); end;
                return false;
            end;

            local ok, res = pcall(rem.InvokeServer, rem, "focus", bestKey);
            if ok and type(res) == "table" and res.ok then
                local lv = tonumber(BondMod.LevelOf(data, bestKey)) or 0;
                notify("Bond Focus Switched", getUnitName(bestKey, data) .. " (Bond Lv." .. tostring(lv) .. " → Lv.6/9 Eggs)", "heart", 4);
                return true;
            elseif not silent then
                notify("Bond Focus", formatRes(ok, res, "Failed to set Bond focus"), "triangle-alert", 3);
            end;
            return false;
        end;

        local TOKEN_SHOP_ORDER = {"egg", "mtoken", "scroll"};
        local autoBuyTokenShopAction = function(silent)
            local rem = GetRemote("TokenShop");
            if not rem then
                if not silent then notify("Token Shop", "Missing TokenShop remote", "triangle-alert", 3); end;
                return false;
            end;
            local shops = (type(TokenShopMod) == "table" and type(TokenShopMod.Shops) == "table") and TokenShopMod.Shops or {guild = true, arena = true};
            local bought = 0;
            local boughtNames = {};
            for shopId in pairs(shops) do
                for i = 1, #TOKEN_SHOP_ORDER do
                    local itemId = TOKEN_SHOP_ORDER[i];
                    for _ = 1, 5 do
                        local ok, res = pcall(rem.InvokeServer, rem, "buy", shopId, itemId);
                        if ok and type(res) == "table" and res.ok then
                            bought = bought + 1;
                            tinsert(boughtNames, tostring(shopId) .. ":" .. tostring(itemId));
                        else
                            break;
                        end;
                    end;
                end;
            end;
            if bought > 0 then
                notify("Token Shop", "Bought " .. tostring(bought) .. " item(s): " .. table.concat(boughtNames, ", "), "shopping-bag", 4);
                return true;
            elseif not silent then
                notify("Token Shop", "Nothing available to buy (out of tokens or stock)", "info", 3);
            end;
            return false;
        end;

        local autoGuildClaimsAction = function(silent)
            local rem = GetRemote("Guild");
            if not rem then return false; end;
            local acts = {"checkin", "claim", "bossclaim"};
            for i = 1, #acts do
                pcall(rem.InvokeServer, rem, acts[i]);
            end;
            if not silent then notify("Guild", "Claimed guild checkin & rewards!", "gift", 3); end;
            return true;
        end;

        local autoGuildBossAction = function(silent)
            local rem = GetRemote("Guild");
            if not rem then return false; end;
            local ok, res = pcall(rem.InvokeServer, rem, "bossstart");
            if not ok or (type(res) == "table" and not res.ok) then
                ok, res = pcall(rem.InvokeServer, rem, "bossagain");
            end;
            if not silent then notify("Guild Boss", formatRes(ok, res, "Started Guild Boss"), "swords", 3); end;
            return ok;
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
                blackScreenToken = blackScreenToken + 1;
                blackScreenStart = osclock();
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
                    stack.Size = UDim2.new(0, 720, 0, 420);
                    stack.Position = UDim2.new(0.5, -360, 0.5, -210);
                    stack.BackgroundTransparency = 1;
                    stack.BorderSizePixel = 0;
                    stack.Parent = bg;

                    local vlist = Instance.new("UIListLayout");
                    vlist.HorizontalAlignment = Enum.HorizontalAlignment.Center;
                    vlist.VerticalAlignment = Enum.VerticalAlignment.Center;
                    vlist.Padding = UDim.new(0, 6);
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

                        local img = nil;
                        if iconId then
                            img = Instance.new("ImageLabel");
                            img.Size = UDim2.new(0, 20, 0, 20);
                            img.BackgroundTransparency = 1;
                            img.ScaleType = Enum.ScaleType.Fit;
                            img.ResampleMode = Enum.ResamplerMode.Pixelated;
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
                        return lbl, img;
                    end;

                    local levelLbl = mkIconRow(3, "rbxassetid://122770695878498", Color3.fromRGB(245, 245, 250), 16);
                    local gemLbl = mkIconRow(4, "rbxassetid://80666012191360", Color3.fromRGB(130, 225, 255), 16);
                    local crestLbl = mkIconRow(5, "rbxassetid://100430152639953", Color3.fromRGB(220, 195, 255), 15);
                    local bagLbl = mkIconRow(6, "rbxassetid://120641420193414", Color3.fromRGB(205, 220, 235), 15);

                    local teamRows = {};
                    for i = 1, 4 do
                        local tLbl, tImg = mkIconRow(6 + i, "rbxassetid://70816125782674", Color3.fromRGB(255, 235, 175), 15);
                        teamRows[i] = {lbl = tLbl, img = tImg};
                    end;

                    local runtimeLbl = mkIconRow(11, nil, Color3.fromRGB(175, 175, 185), 14);

                    local refreshHud = function()
                        local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or {};
                        if type(data) ~= "table" then data = {}; end;
                        local lv = mfloor(tonumber(data.level) or tonumber(selff:GetAttribute("Level")) or 1);
                        local pwr = tonumber(selff:GetAttribute("Power")) or 0;
                        local gems = tonumber(data.gems) or 0;
                        local wave = mfloor(tonumber(data.wave) or 0);
                        local best = mfloor(tonumber(data.best) or 0);

                        levelLbl.Text = str.format("Level : %d  |  Power : %s  |  Wave : %d (Best : %d)  |  %s", lv, fmtComma(pwr), wave, best, getLv50StatusText(data));
                        gemLbl.Text = str.format("Gems : %s  |  Ore : %s", fmtComma(gems), fmtComma(data.ore));
                        crestLbl.Text = str.format("Crest Tokens : %s  |  Mythic Tokens : %s", fmtComma(data.crestTokens), fmtComma(data.mythicTokens));

                        local scrolls = type(data.scrolls) == "table" and data.scrolls or {};
                        bagLbl.Text = str.format(
                            "Scrolls : S:%d / M:%d / L:%d  |  Pet Eggs : %d  |  Beast Eggs : %d  |  Bags : %d",
                            mfloor(tonumber(scrolls.s) or 0),
                            mfloor(tonumber(scrolls.m) or 0),
                            mfloor(tonumber(scrolls.l) or 0),
                            mfloor(tonumber(data.petEggs) or 0),
                            mfloor(tonumber(data.beastEggs) or 0),
                            mfloor((tonumber(data.lootBags) or 0) + (tonumber(data.wbBags) or 0))
                        );

                        local team = type(data.team) == "table" and data.team or {};
                        local frontCount = (type(DefsMod) == "table" and tonumber(DefsMod.FrontSlots)) or 2;
                        for i = 1, 4 do
                            local k = team[i];
                            local posTag = (i <= frontCount) and "Front" or "Back";
                            local slotRow = teamRows[i];
                            if k then
                                local uName = getUnitName(k, data);
                                local uLv = 1;
                                if type(DefsMod) == "table" and type(DefsMod.LevelOf) == "function" then
                                    local okL, l = pcall(DefsMod.LevelOf, data, k);
                                    if okL and tonumber(l) then uLv = mfloor(tonumber(l)); end;
                                elseif type(data.lv) == "table" then
                                    uLv = mfloor(tonumber(data.lv[k]) or 1);
                                end;
                                local uMaxLv = getUnitMaxLevel(data, k);
                                local uStar = 1;
                                if type(DefsMod) == "table" and type(DefsMod.StarRank) == "function" then
                                    local evo = getUnitEvo(data, k);
                                    local okR, r = pcall(DefsMod.StarRank, k, evo);
                                    if not (okR and tonumber(r)) then
                                        okR, r = pcall(DefsMod.StarRank, k, false);
                                    end;
                                    if okR and tonumber(r) then uStar = mfloor(tonumber(r)); end;
                                end;
                                slotRow.lbl.Text = str.format("%d. [%s] %s (%d★) : Lv.%d/%d", i, posTag, uName, uStar, uLv, uMaxLv);
                            else
                                slotRow.lbl.Text = str.format("%d. [%s] Empty", i, posTag);
                            end;
                        end;

                        runtimeLbl.Text = str.format("Runtime : %ds", mfloor(osclock() - blackScreenStart));
                    end;

                    sg.Parent = (gethui and gethui()) or CoreGui;
                    blackScreenGui = sg;

                    tspawn(function()
                        while blackScreenGui == sg and sg.Parent and myToken == blackScreenToken and not CoruTask.CoreDestroyed do
                            pcall(refreshHud);
                            twait(1.5);
                        end;
                    end);
                end);
            else
                blackScreenToken = blackScreenToken + 1;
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

        local claimAllAction = function(silent)
            local claim = GetRemote("Claim");
            if not claim then return; end;
            local kinds = {"all", "daily", "bonus", "offline", "group"};
            for i = 1, #kinds do
                pcall(claim.InvokeServer, claim, kinds[i]);
            end;
            if not silent then
                notify("Rewards", "Claimed all available rewards!", "gift", 3);
            end;
        end;

        local redeemCodeAction = function(code, silent)
            local c = str.gsub(tostring(code or ""), "^%s*(.-)%s*$", "%1");
            if c == "" then return; end;
            return safeInvoke("Code", "Redeem (" .. c .. ")", "ticket", silent, c);
        end;

        local spendSkillAction = function(silent)
            local rem = GetRemote("Skill");
            if not rem then return false; end;
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            if type(data) ~= "table" or type(data.team) ~= "table" then return false; end;
            local selTree = tostring(Config.APL and Config.APL.SelectedSkillTree or "All");
            local spent = 0;
            for i = 1, #data.team do
                local k = data.team[i];
                if k then
                    local unitClass = (type(DefsMod) == "table" and type(DefsMod.Chars) == "table" and DefsMod.Chars[k] and DefsMod.Chars[k].class) or nil;
                    if selTree == "All" or not unitClass or tostring(unitClass) == selTree then
                        for branch = 1, 2 do
                            local ok, res = pcall(rem.InvokeServer, rem, "spend", k, branch);
                            if ok and type(res) == "table" and res.ok then
                                spent = spent + 1;
                                if not silent then
                                    notify("Skill Tree", "Upgraded " .. getUnitName(k, data) .. " (Branch " .. tostring(branch) .. ")", "git-branch", 3);
                                end;
                                break;
                            end;
                        end;
                    end;
                end;
            end;
            if spent == 0 and not silent then
                notify("Skill Tree", "No skill points available for " .. (selTree == "All" and "team units" or selTree), "info", 3);
            end;
            return spent > 0;
        end;

        local isStoryBusyRes = function(res)
            if type(res) ~= "table" then return false; end;
            local msg = str.lower(tostring(res.msg or ""));
            return str.find(msg, "progress", 1, true) ~= nil
                or str.find(msg, "busy", 1, true) ~= nil
                or str.find(msg, "battle", 1, true) ~= nil
                or str.find(msg, "combat", 1, true) ~= nil
                or str.find(msg, "already", 1, true) ~= nil
                or str.find(msg, "active", 1, true) ~= nil
                or str.find(msg, "wave", 1, true) ~= nil
                or str.find(msg, "finish", 1, true) ~= nil;
        end;

        local lastStoryRetryAt = 0;
        local advanceStoryAction = function(silent, allowStart)
            local story = GetRemote("Story");
            if not story then return false; end;
            local ok, res = pcall(story.InvokeServer, story, "next");
            if ok and type(res) == "table" and res.ok then
                return ok, res;
            end;
            if isStoryBusyRes(res) then
                return false, res;
            end;
            local now = osclock();
            if silent and (now - lastStoryRetryAt) < 6 then
                return false, res;
            end;
            lastStoryRetryAt = now;
            ok, res = pcall(story.InvokeServer, story, "retry");
            if ok and type(res) == "table" and res.ok then
                return ok, res;
            end;
            if allowStart and not isStoryBusyRes(res) then
                return startStoryAction(silent);
            end;
            return ok, res;
        end;

        local playSelectedModeAction = function(silent)
            local mode = tostring(Config.APL and Config.APL.SelectedMode or "Story");
            if mode == "Story" then
                return advanceStoryAction(silent, true);
            elseif mode == "Dungeon Solo" then
                return startDungeonSoloAction(silent);
            elseif mode == "Raid" then
                return startRaidAction(silent);
            elseif mode == "Boss Rush" then
                local rush = GetRemote("Rush");
                if not rush then return false; end;
                local ok, res = pcall(rush.InvokeServer, rush, "continue");
                if not ok or (type(res) == "table" and not res.ok) then
                    return safeInvoke("Rush", "Boss Rush", "skull", silent, "start");
                end;
                return ok, res;
            elseif mode == "Elemental Rush" then
                return safeInvoke("Elem", "Elem Rush", "sparkles", silent, "start");
            elseif mode == "World Boss" then
                return safeInvoke("WorldBoss", "World Boss", "crown", silent, "fight");
            elseif mode == "Arena" then
                return safeInvoke("Arena", "Arena", "trophy", silent, "fight");
            end;
            return false;
        end;

        local levelCapSkip = {};
        local levelUpTeamAction = function(silent)
            if not (PlayerDataMod and type(PlayerDataMod.Get) == "function") then
                if not silent then notify("Level Up", "PlayerData not ready", "triangle-alert", 3); end;
                return false;
            end;
            local rem = GetRemote("Level");
            if not rem then
                if not silent then notify("Level Up", "Missing Level remote", "triangle-alert", 3); end;
                return false;
            end;
            local data = PlayerDataMod.Get();
            if type(data) ~= "table" or type(data.team) ~= "table" or #data.team == 0 then
                if not silent then notify("Level Up", "No units in team", "triangle-alert", 3); end;
                return false;
            end;
            local scrolls = type(data.scrolls) == "table" and data.scrolls or {};
            local scrollOrder = {"l", "m", "s"};
            local scrollId, scrollQty = nil, 0;
            for i = 1, #scrollOrder do
                local sid = scrollOrder[i];
                local q = math.floor(tonumber(scrolls[sid]) or 0);
                if q > 0 then
                    scrollId = sid;
                    scrollQty = q;
                    break;
                end;
            end;
            if not scrollId or scrollQty <= 0 then
                if not silent then notify("Level Up", "No XP scrolls left", "triangle-alert", 3); end;
                return false;
            end;

            local now = osclock();
            local targetKey, targetLv = nil, 9999;
            for i = 1, #data.team do
                local k = data.team[i];
                if k and (not levelCapSkip[k] or now >= levelCapSkip[k]) then
                    local lv = 1;
                    if type(DefsMod) == "table" and type(DefsMod.LevelOf) == "function" then
                        local okL, l = pcall(DefsMod.LevelOf, data, k);
                        if okL and tonumber(l) then lv = tonumber(l); end;
                    elseif type(data.lv) == "table" then
                        lv = tonumber(data.lv[k]) or 1;
                    end;
                    local maxLv = getUnitMaxLevel(data, k);
                    if lv < maxLv and lv < targetLv then
                        targetLv = lv;
                        targetKey = k;
                    end;
                end;
            end;
            if not targetKey then
                if not silent then notify("Level Up", "All team units are max level!", "check-circle", 3); end;
                return false;
            end;

            local useQty = math.min(scrollQty, 5);
            local ok, res = pcall(rem.InvokeServer, rem, "scroll", targetKey, scrollId, useQty);
            if ok and type(res) == "table" and res.ok then
                levelCapSkip[targetKey] = nil;
                if (tonumber(res.levels) or 0) > 0 or not silent then
                    local lvStr = res.lv and (" → Lv." .. tostring(res.lv)) or (" (+" .. tostring(res.used or useQty) .. " scroll)");
                    notify("Level Up", getUnitName(targetKey, data) .. lvStr, "circle-arrow-up", 3);
                end;
                return true;
            else
                levelCapSkip[targetKey] = now + 30;
                if not silent then
                    notify("Level Up", formatRes(ok, res, "Failed"), "triangle-alert", 3);
                end;
            end;
            return false;
        end;

        local castTeamSkillsAction = function()
            local data = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
            local team = type(data) == "table" and type(data.team) == "table" and data.team or nil;
            local equip = type(data) == "table" and type(data.equip) == "table" and data.equip or nil;
            if team and #team > 0 then
                for i = 1, #team do
                    local k = team[i];
                    if k then
                        safeFire("Special", k);
                        safeFire("Special", i);
                        local unitEquip = equip and equip[k];
                        if type(unitEquip) == "table" then
                            for slotIdx in pairs(unitEquip) do
                                safeFire("GearAbility", k, slotIdx);
                                safeFire("GearAbility", i, slotIdx);
                            end;
                        else
                            safeFire("GearAbility", k, 1);
                            safeFire("GearAbility", i, 1);
                        end;
                    end;
                end;
            end;
        end;

        local needsReviveCheck = function()
            if selff:GetAttribute("Dead") == true or selff:GetAttribute("Downed") == true then
                return true;
            end;
            local pg = selff:FindFirstChildOfClass("PlayerGui");
            if not pg then return false; end;
            local found = false;
            pcall(function()
                for _, gui in ipairs(pg:GetChildren()) do
                    if gui:IsA("ScreenGui") and gui.Enabled then
                        local revObj = gui:FindFirstChild("Revive", true) or gui:FindFirstChild("ReviveBtn", true) or gui:FindFirstChild("ReviveButton", true);
                        if revObj and revObj:IsA("GuiObject") and revObj.Visible then
                            found = true;
                            return;
                        end;
                    end;
                end;
            end);
            return found;
        end;

        local isAnyAutomation = function()
            local apl = Config.APL;
            if not apl then return false; end;
            return apl.FastLv50 or apl.AutoReady or apl.AutoSkills or apl.AutoRevive or apl.AutoStory or apl.AutoPlayMode
                or apl.AutoSecretBoss or apl.AutoRoll or apl.AutoBestTeam or apl.AutoLevelUp or apl.AutoAwaken
                or apl.AutoHatchPets or apl.AutoHatchBeast or apl.AutoBestPet or apl.AutoSellPets or apl.AutoFusePets
                or apl.AutoBestGear or apl.AutoUpgradeGear or apl.AutoSalvageGear or apl.AutoReforgeGear
                or apl.AutoSkillTree or apl.AutoClaim or apl.AutoRamen or apl.AutoTavern or apl.AutoSendTavern
                or apl.AutoBondFocus or apl.AutoTokenShop or apl.AutoGuildClaims or apl.AutoGuildBoss;
        end;

        local antiAfkToken = 0;
        local disabledIdledConns = {};
        local applyAntiAfkConnections = function(state)
            if state then
                if getconnections then
                    pcall(function()
                        for _, conn in ipairs(getconnections(selff.Idled)) do
                            if conn and conn.Disable and conn.Enabled ~= false then
                                conn:Disable();
                                tinsert(disabledIdledConns, conn);
                            end;
                        end;
                    end);
                end;
            else
                for i = 1, #disabledIdledConns do
                    local conn = disabledIdledConns[i];
                    if conn and conn.Enable then pcall(conn.Enable, conn); end;
                end;
                tclear(disabledIdledConns);
            end;
        end;

        local bindProtections = function()
            for i = 1, #Conns do Conns[i]:Disconnect(); end;
            tclear(Conns);
            antiAfkToken = antiAfkToken + 1;
            local myToken = antiAfkToken;

            local doAntiAfkPulse = function()
                pcall(function()
                    VirtualUser:CaptureController();
                    VirtualUser:ClickButton2(Vector2.new());
                end);
            end;

            applyAntiAfkConnections(Config.APL and Config.APL.AntiAFK == true);

            tinsert(Conns, selff.Idled:Connect(function()
                if not CoruTask.CoreDestroyed and Config.APL and Config.APL.AntiAFK then
                    doAntiAfkPulse();
                end;
            end));

            tspawn(function()
                while not CoruTask.CoreDestroyed and myToken == antiAfkToken do
                    twait(180);
                    if CoruTask.CoreDestroyed or myToken ~= antiAfkToken then break; end;
                    if Config.APL and Config.APL.AntiAFK then
                        doAntiAfkPulse();
                    end;
                end;
            end);
        end;

        local autoLoopToken = 0;
        local taskBusy = {};
        local runAsyncTask = function(name, fn)
            if taskBusy[name] then return; end;
            taskBusy[name] = true;
            tspawn(function()
                pcall(fn);
                taskBusy[name] = nil;
            end);
        end;

        local startAutomationLoop = function()
            autoLoopToken = autoLoopToken + 1;
            local myToken = autoLoopToken;
            tclear(taskBusy);
            tspawn(function()
                local lastLv50Sync, lastSkills, lastStory, lastMode, lastSecret, lastRoll, lastBestTeam, lastLevelUp, lastAwaken, lastHatch, lastBeast, lastBestPet, lastSellPets, lastFuse, lastBestGear, lastUpGear, lastSalvage, lastReforge, lastSkill, lastClaim, lastRamen, lastTavern, lastSendTav, lastBond, lastTShop, lastGuild, lastGBoss, lastRevive = 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0;
                while not CoruTask.CoreDestroyed and myToken == autoLoopToken do
                    local apl = Config.APL;
                    if apl and isAnyAutomation() then
                        local now = osclock();
                        local fast50 = apl.FastLv50 == true;
                        if fast50 and (now - lastLv50Sync) >= 12 then
                            lastLv50Sync = now;
                            local pData = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
                            local curLv = mfloor(tonumber(pData and pData.level) or tonumber(selff:GetAttribute("Level")) or 1);
                            if curLv >= 50 and not lv50ReachedNotified then
                                lv50ReachedNotified = true;
                                notify("Fast Level 50", "Reached Level " .. tostring(curLv) .. "!", "trophy", 8);
                            end;
                            local maxSpd = (type(DefsMod) == "table" and type(DefsMod.MaxSpeed) == "function" and pData and DefsMod.MaxSpeed(pData))
                                or (type(DefsMod) == "table" and tonumber(DefsMod.FreeSpeed))
                                or 2;
                            if type(pData) == "table" then
                                if pData.auto ~= true then safeFire("Setting", "auto", true); end;
                                if (tonumber(pData.speed) or 1) < maxSpd then safeFire("Setting", "speed", maxSpd); end;
                                if pData.hold == true then safeFire("Setting", "hold", false); end;
                                if type(pData.opts) == "table" and (tonumber(pData.opts.waveReset) or 0) > 0 then
                                    safeFire("Setting", "waveReset", 0);
                                end;
                            end;
                        end;
                        if apl.AutoReady or fast50 then
                            safeFire("Ready");
                        end;
                        if (apl.AutoSkills or fast50) and (now - lastSkills) >= 0.8 then
                            lastSkills = now;
                            castTeamSkillsAction();
                        end;
                        if (apl.AutoRevive or fast50) and (now - lastRevive) >= 2.5 then
                            lastRevive = now;
                            runAsyncTask("Revive", function()
                                if needsReviveCheck() then
                                    local rev = GetRemote("Revive");
                                    if rev then pcall(rev.InvokeServer, rev); end;
                                end;
                            end);
                        end;
                        if (apl.AutoSecretBoss or fast50) and (now - lastSecret) >= 4 then
                            lastSecret = now;
                            runAsyncTask("Secret", function()
                                local sec = GetRemote("Secret");
                                if sec then pcall(sec.InvokeServer, sec, "fight"); end;
                            end);
                        end;
                        if apl.AutoPlayMode and (now - lastMode) >= 3 then
                            lastMode = now;
                            runAsyncTask("Mode", function()
                                playSelectedModeAction(true);
                            end);
                        elseif apl.AutoStory and (now - lastStory) >= 2.5 then
                            lastStory = now;
                            runAsyncTask("Story", function()
                                advanceStoryAction(true, false);
                            end);
                        end;
                        if apl.AutoRoll and (now - lastRoll) >= 0.45 then
                            lastRoll = now;
                            runAsyncTask("Roll", function()
                                rollSummonAction(nil, true);
                            end);
                        end;
                        if apl.AutoBestTeam and (now - lastBestTeam) >= 4 then
                            lastBestTeam = now;
                            runAsyncTask("BestTeam", function()
                                equipBestTeamAction(true);
                            end);
                        end;
                        if (apl.AutoLevelUp or fast50) and (now - lastLevelUp) >= 1.2 then
                            lastLevelUp = now;
                            runAsyncTask("LevelUp", function()
                                levelUpTeamAction(true);
                            end);
                        end;
                        if (apl.AutoAwaken or fast50) and (now - lastAwaken) >= 6 then
                            lastAwaken = now;
                            runAsyncTask("Awaken", function()
                                autoAwakenAction(true);
                            end);
                        end;
                        if apl.AutoHatchPets and (now - lastHatch) >= 1.5 then
                            lastHatch = now;
                            runAsyncTask("Hatch", function()
                                autoHatchPetsAction(true);
                            end);
                        end;
                        if apl.AutoHatchBeast and (now - lastBeast) >= 1.5 then
                            lastBeast = now;
                            runAsyncTask("HatchBeast", function()
                                autoHatchBeastAction(true);
                            end);
                        end;
                        if apl.AutoBestPet and (now - lastBestPet) >= 5 then
                            lastBestPet = now;
                            runAsyncTask("BestPet", function()
                                equipBestPetAction(true);
                            end);
                        end;
                        if apl.AutoSellPets and (now - lastSellPets) >= 6 then
                            lastSellPets = now;
                            runAsyncTask("SellPets", function()
                                sellTrashPetsAction(true);
                            end);
                        end;
                        if apl.AutoFusePets and (now - lastFuse) >= 3 then
                            lastFuse = now;
                            runAsyncTask("Fuse", function()
                                fusePetsAction(true);
                            end);
                        end;
                        if (apl.AutoBestGear or fast50) and (now - lastBestGear) >= 8 then
                            lastBestGear = now;
                            runAsyncTask("BestGear", function()
                                equipBestGearAction(true);
                            end);
                        end;
                        if (apl.AutoUpgradeGear or fast50) and (now - lastUpGear) >= 10 then
                            lastUpGear = now;
                            runAsyncTask("UpGear", function()
                                upgradeTeamGearAction(true);
                            end);
                        end;
                        if apl.AutoSalvageGear and (now - lastSalvage) >= 12 then
                            lastSalvage = now;
                            runAsyncTask("SalvageGear", function()
                                salvageTrashGearAction(true);
                            end);
                        end;
                        if apl.AutoReforgeGear and (now - lastReforge) >= 0.35 then
                            lastReforge = now;
                            runAsyncTask("ReforgeGear", function()
                                autoReforgeTeamGearAction(true);
                            end);
                        end;
                        if (apl.AutoSkillTree or fast50) and (now - lastSkill) >= 2 then
                            lastSkill = now;
                            runAsyncTask("Skill", function()
                                spendSkillAction(true);
                            end);
                        end;
                        if (apl.AutoClaim or fast50) and (now - lastClaim) >= 15 then
                            lastClaim = now;
                            runAsyncTask("Claim", function()
                                claimAllAction(true);
                            end);
                        end;
                        if (apl.AutoRamen or fast50) and (now - lastRamen) >= 20 then
                            lastRamen = now;
                            runAsyncTask("Ramen", function()
                                autoRamenAction(true);
                            end);
                        end;
                        if apl.AutoTavern and (now - lastTavern) >= 20 then
                            lastTavern = now;
                            runAsyncTask("Tavern", function()
                                autoTavernAction(true);
                            end);
                        end;
                        if apl.AutoSendTavern and (now - lastSendTav) >= 25 then
                            lastSendTav = now;
                            runAsyncTask("SendTavern", function()
                                autoSendTavernAction(true);
                            end);
                        end;
                        if apl.AutoBondFocus and (now - lastBond) >= 20 then
                            lastBond = now;
                            runAsyncTask("BondFocus", function()
                                autoBondFocusAction(true);
                            end);
                        end;
                        if apl.AutoTokenShop and (now - lastTShop) >= 45 then
                            lastTShop = now;
                            runAsyncTask("TokenShop", function()
                                autoBuyTokenShopAction(true);
                            end);
                        end;
                        if apl.AutoGuildClaims and (now - lastGuild) >= 30 then
                            lastGuild = now;
                            runAsyncTask("GuildClaims", function()
                                autoGuildClaimsAction(true);
                            end);
                        end;
                        if apl.AutoGuildBoss and (now - lastGBoss) >= 15 then
                            lastGBoss = now;
                            runAsyncTask("GuildBoss", function()
                                autoGuildBossAction(true);
                            end);
                        end;
                    end;
                    twait(0.35);
                end;
            end);
        end;

        Client:AddOnCleanup(function()
            autoLoopToken = autoLoopToken + 1;
            antiAfkToken = antiAfkToken + 1;
            tclear(taskBusy);
            for i = 1, #Conns do Conns[i]:Disconnect(); end;
            tclear(Conns);
            applyAntiAfkConnections(false);
            applyNo3D(false);
            applyLowGfx(false);
            applyBlackScreen(false);
            applyFpsCap(0);
        end);

        local AutoData = {
            Welcome = GG.WelcomeExport and GG.WelcomeExport() or {
                {type = "Paragraph", EN = "TTJY Studio - Anime Pixel Legends", EN2 = "GameId: 10774764208 | Automated modes, combat helpers, summon, upgrades & rewards.", TH1 = "TTJY Studio - Anime Pixel Legends", TH2 = "GameId: 10774764208 | ระบบฟาร์มโหมดต่างๆ ช่วยสู้ สุ่ม อัปเกรด และรับรางวัลอัตโนมัติ", VN1 = "TTJY Studio - Anime Pixel Legends", VN2 = "GameId: 10774764208 | Tự động farm các chế độ, hỗ trợ chiến đấu, triệu hồi, nâng cấp & nhận thưởng."};
            };
            Combat = {
                {Title = "Fast Level 50", EN = "Fast Level 50", TH1 = "ปั๊มเลเวล 50 เร็วที่สุด", VN1 = "Cày cấp 50 siêu tốc", Open = true, dat = {
                    {type = "Toggle", EN = "Fast Level 50 Boost (All-in-One)", EN2 = "Max speed, unpause Infinite, no wave reset, disable cut-ins, auto-level to cap, DPS Ramen, skills & Secret Boss (8x XP)", TH1 = "เปิดโหมดปั๊มเลเวล 50 ไวสุด", TH2 = "ตั้งความเร็วสูงสุด ปิดคัทซีน ปิดรีเซ็ตเวฟ ดันเวฟสูง อัพทีมตัน ออโต้ราเมนสายตี/เร็ว สกิล และตีบอส Secret (XP 8 เท่า)", VN1 = "Tăng tốc lên cấp 50", VN2 = "Tối đa tốc độ, tắt cut-in, không reset wave, nâng cấp đội, ăn Ramen tốc đánh & đánh Secret Boss", Path = "FastLv50", Indicator = "Fast Lv.50", Callback = function(state)
                        if state then
                            applyFastLv50Settings();
                            local pData = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
                            notify("Fast Level 50 Boost", getLv50StatusText(pData), "zap", 5);
                        end;
                    end};
                }};
                {Title = "Battle Controls", EN = "Battle Controls", TH1 = "ควบคุมการต่อสู้", VN1 = "Điều khiển chiến đấu", Open = true, dat = {
                    {type = "Toggle", EN = "Game Auto Battle", EN2 = "Toggle built-in game Auto Battle", TH1 = "เปิด Auto ตีของเกม", TH2 = "ส่งคำสั่ง Setting auto ของเกม", VN1 = "Tự động đánh của game", VN2 = "Bật/tắt chế độ Auto Battle có sẵn của game", Path = "GameAuto", Indicator = "Game Auto", Callback = function(state)
                        safeFire("Setting", "auto", state == true);
                    end};
                    {type = "Dropdown", EN = "Game Speed", EN2 = "Set battle speed multiplier", TH1 = "ความเร็วเกม", TH2 = "ปรับความเร็วในการต่อสู้", VN1 = "Tốc độ game", VN2 = "Chỉnh hệ số tốc độ chiến đấu", Values = getSpeedOptions(), Path = "GameSpeed", Callback = function(val)
                        local spd = tonumber(val) or tonumber(Config.APL and Config.APL.GameSpeed) or 1;
                        safeFire("Setting", "speed", spd);
                    end};
                    {type = "Toggle", EN = "Auto Ready", EN2 = "Automatically fire Ready remote in matches", TH1 = "กด Ready อัตโนมัติ", TH2 = "ยิงรีโมท Ready อัตโนมัติ", VN1 = "Tự động sẵn sàng", VN2 = "Tự động gửi lệnh Ready trong trận đấu", Path = "AutoReady", Indicator = "Auto Ready"};
                    {type = "Toggle", EN = "Auto Special & Gear Skill", EN2 = "Cast team Special & GearAbility skills during combat", TH1 = "กดสกิล Special & Gear อัตโนมัติ", TH2 = "กดใช้สกิล Special และ GearAbility ให้ตัวละครในทีม", VN1 = "Tự động dùng kỹ năng", VN2 = "Tự động dùng kỹ năng Special & GearAbility cho đội hình", Path = "AutoSkills", Indicator = "Auto Skills"};
                    {type = "Toggle", EN = "Auto Revive", EN2 = "Automatically invoke Revive when defeated", TH1 = "ชุบชีวิตอัตโนมัติ", TH2 = "ยิงรีโมท Revive อัตโนมัติเมื่อตาย", VN1 = "Tự động hồi sinh", VN2 = "Tự động gọi lệnh Revive khi gục", Path = "AutoRevive", Indicator = "Auto Revive"};
                    {type = "Toggle", EN = "Auto Secret Boss", EN2 = "Automatically fight Secret Boss when it spawns between waves", TH1 = "ตีบอส Secret อัตโนมัติ", TH2 = "เข้าตีบอส Secret ทันทีเมื่อโผล่ระหว่างเวฟ", VN1 = "Tự động đánh Boss Secret", VN2 = "Tự động đánh Boss Secret khi xuất hiện", Path = "AutoSecretBoss", Indicator = "Secret Boss"};
                }};
                {Title = "Story Mode", EN = "Story Mode", TH1 = "โหมด Story", VN1 = "Chế độ Cốt truyện", Open = true, dat = {
                    {type = "Slider", EN = "Story Stage", EN2 = "Stage number (1 - " .. tostring((StoryMod and StoryMod.Count) or 65) .. ")", TH1 = "ด่าน Story", TH2 = "เลือกหมายเลขด่าน", VN1 = "Ải cốt truyện", VN2 = "Số thứ tự ải (1 - " .. tostring((StoryMod and StoryMod.Count) or 65) .. ")", Value = {Min = 1, Max = (StoryMod and StoryMod.Count) or 65, Step = 1}, Path = "StoryStage"};
                    {type = "Slider", EN = "Story Difficulty", EN2 = "Difficulty tier (1 - 4)", TH1 = "ระดับความยาก", TH2 = "เลือกระดับความยาก (1 - 4)", VN1 = "Độ khó", VN2 = "Cấp độ khó (1 - 4)", Value = {Min = 1, Max = 4, Step = 1}, Path = "StoryDiff"};
                    {type = "Toggle", EN = "Auto Story Retry / Next", EN2 = "Automatically retry or advance Story stages", TH1 = "ฟาร์ม Story อัตโนมัติ", TH2 = "กด Retry/Next อัตโนมัติ", VN1 = "Tự động đánh lại / qua ải", VN2 = "Tự động đánh lại hoặc chuyển ải cốt truyện tiếp theo", Path = "AutoStory", Indicator = "Auto Story", Callback = function(state)
                        safeFire("Setting", "storyAuto", state == true);
                    end};
                    {type = "Button", EN = "Start Selected Story", TH1 = "เข้าด่าน Story ที่เลือก", VN1 = "Bắt đầu ải đã chọn", Icon = "play", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        tspawn(startStoryAction, false);
                    end};
                    {type = "Button", EN = "Next Stage", TH1 = "ไปด่านถัดไป", VN1 = "Ải tiếp theo", Icon = "arrow-right", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(safeInvoke, "Story", "Story Next", "arrow-right", false, "next");
                    end};
                    {type = "Button", EN = "Retry Stage", TH1 = "เล่นด่านเดิมซ้ำ", VN1 = "Đánh lại ải", Icon = "rotate-ccw", Justify = "Center", Color = "Red", Flag = nil, Callback = function()
                        tspawn(safeInvoke, "Story", "Story Retry", "rotate-ccw", false, "retry");
                    end};
                }};
                {Title = "Dungeon, Raid & Bosses", EN = "Dungeon, Raid & Bosses", TH1 = "ดันเจี้ยน, เรด & บอส", VN1 = "Hầm ngục, Raid & Boss", Open = true, dat = {
                    {type = "Dropdown", EN = "Select Game Mode", EN2 = "Choose which mode to auto-play", TH1 = "เลือกโหมดที่จะเล่นอัตโนมัติ", TH2 = "เลือกโหมดสำหรับ Auto Play", VN1 = "Chọn chế độ chơi", VN2 = "Chọn chế độ để tự động chạy", Values = {"Story", "Dungeon Solo", "Raid", "Boss Rush", "Elemental Rush", "World Boss", "Arena"}, Path = "SelectedMode"};
                    {type = "Toggle", EN = "Auto Play Selected Mode", EN2 = "Automatically enter & repeat the selected mode", TH1 = "เล่นโหมดที่เลือกอัตโนมัติ", TH2 = "เข้าและเล่นซ้ำโหมดที่เลือกให้อัตโนมัติ", VN1 = "Tự động chơi chế độ đã chọn", VN2 = "Tự động vào và lặp lại chế độ đã chọn", Path = "AutoPlayMode", Indicator = "Auto Mode"};
                    {type = "Button", EN = "Play Selected Mode Once", TH1 = "เข้าโหมดที่เลือกทันที", VN1 = "Chơi chế độ đã chọn", Icon = "play", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(playSelectedModeAction, false);
                    end};
                    {type = "Button", EN = "Start Solo Dungeon", TH1 = "ลงดันเจี้ยนเดี่ยว", VN1 = "Vào hầm ngục đơn", Icon = "swords", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        tspawn(startDungeonSoloAction, false);
                    end};
                    {type = "Button", EN = "Create & Start Raid", TH1 = "สร้างและเริ่ม Raid", VN1 = "Tạo & bắt đầu Raid", Icon = "flame", Justify = "Center", Color = "Red", Flag = nil, Callback = function()
                        tspawn(startRaidAction, false);
                    end};
                    {type = "Button", EN = "Start Boss Rush", TH1 = "เริ่ม Boss Rush", VN1 = "Bắt đầu Boss Rush", Icon = "skull", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        tspawn(safeInvoke, "Rush", "Boss Rush", "skull", false, "start");
                    end};
                    {type = "Button", EN = "Start Elemental Rush", TH1 = "เริ่ม Elemental Rush", VN1 = "Bắt đầu Elemental Rush", Icon = "sparkles", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        tspawn(safeInvoke, "Elem", "Elem Rush", "sparkles", false, "start");
                    end};
                    {type = "Button", EN = "Fight World Boss", TH1 = "ตี World Boss", VN1 = "Đánh World Boss", Icon = "crown", Justify = "Center", Color = "Red", Flag = nil, Callback = function()
                        tspawn(safeInvoke, "WorldBoss", "World Boss", "crown", false, "fight");
                    end};
                    {type = "Button", EN = "Fight Arena", TH1 = "ลง Arena", VN1 = "Đấu trường Arena", Icon = "trophy", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(safeInvoke, "Arena", "Arena", "trophy", false, "fight");
                    end};
                }};
            };
            Summon = {
                {Title = "Banner Summon", EN = "Banner Summon", TH1 = "สุ่มตู้ตัวละคร", VN1 = "Triệu hồi Banner", Open = true, dat = {
                    {type = "Dropdown", EN = "Roll Count", EN2 = "Summon 1x, 10x or 50x", TH1 = "จำนวนสุ่ม", TH2 = "เลือกว่าจะสุ่ม 1, 10 หรือ 50 ครั้ง", VN1 = "Số lần quay", VN2 = "Chọn triệu hồi 1x, 10x hoặc 50x", Values = {"1", "10", "50"}, Path = "RollCount"};
                    {type = "Slider", EN = "Keep Gems Reserve", EN2 = "Stop Auto Summon when gems drop to this amount", TH1 = "เหลือเพชรสำรองไว้อย่างน้อย", TH2 = "Auto Summon จะหยุดถ้าเพชรเหลือน้อยกว่าหรือเท่ากับค่านี้", VN1 = "Giữ lại kim cương", VN2 = "Dừng quay tự động khi kim cương thấp hơn mức này", Value = {Min = 0, Max = 50000, Step = 500}, Path = "RollKeepGems"};
                    {type = "Toggle", EN = "Notify Roll Results", EN2 = "Show notification with rolled unit names & rarity", TH1 = "แจ้งเตือนของที่สุ่มได้", TH2 = "แสดงชื่อตัวละครและระดับที่สุ่มได้", VN1 = "Thông báo kết quả quay", VN2 = "Hiện tên nhân vật & độ hiếm khi quay", Path = "NotifyRolls"};
                    {type = "Toggle", EN = "Auto Summon", EN2 = "Continuously summon units", TH1 = "สุ่มตัวละครอัตโนมัติ", TH2 = "สุ่มตู้ตัวละครต่อเนื่อง", VN1 = "Tự động triệu hồi", VN2 = "Liên tục triệu hồi nhân vật", Path = "AutoRoll", Indicator = "Auto Roll"};
                    {type = "Button", EN = "Roll Once", TH1 = "กดสุ่ม 1 รอบ (ตามจำนวนที่เลือก)", VN1 = "Quay 1 lần", Icon = "dices", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        tspawn(rollSummonAction, nil, false);
                    end};
                    {type = "Button", EN = "Roll x50 Now", TH1 = "กดสุ่ม x50 ทันที (5,000 เพชร)", VN1 = "Quay x50 ngay", Icon = "sparkles", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(rollSummonAction, 50, false);
                    end};
                }};
                {Title = "Team & Upgrades", EN = "Team & Upgrades", TH1 = "จัดทีม & อัปเกรดตัวละคร", VN1 = "Đội hình & Nâng cấp", Open = true, dat = {
                    {type = "Dropdown", EN = "Best Team Priority", EN2 = "Stars + Counter (2x element), Stars + Power, or Power Only", TH1 = "เกณฑ์จัดทีมอัตโนมัติ", TH2 = "เลือกเรียงจากดาว+ชนะธาตุ (2x), ดาว+Power หรือ Power ล้วน", VN1 = "Ưu tiên xếp đội", VN2 = "Sao + Khắc hệ (2x), Sao + Power hoặc chỉ Power", Values = {"Stars + Counter", "Stars + Power", "Power Only"}, Path = "BestTeamSort"};
                    {type = "Toggle", EN = "Auto Equip Best Team", EN2 = "Automatically equip highest star/counter units & arrange Front/Back", TH1 = "จัดทีมตัวที่ดีที่สุดอัตโนมัติ", TH2 = "คัดตัวดาวสูง+ชนะธาตุด่าน และจัดแถวหน้า/หลังให้อัตโนมัติ", VN1 = "Tự động xếp đội hình mạnh nhất", VN2 = "Tự động chọn sao cao + khắc hệ & xếp hàng trước/sau", Path = "AutoBestTeam", Indicator = "Best Team"};
                    {type = "Button", EN = "Equip Best Team Now", TH1 = "จัดทีมตัวที่ดีที่สุดทันที", VN1 = "Xếp đội mạnh nhất ngay", Icon = "users", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(equipBestTeamAction, false);
                    end};
                    {type = "Button", EN = "Check Stage Element Weakness", TH1 = "เช็กธาตุที่ด่านแพ้ทาง", VN1 = "Kiểm tra hệ khắc chế ải", Icon = "sparkles", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        tspawn(showStageWeaknessAction);
                    end};
                    {type = "Toggle", EN = "Auto Level Up Team", EN2 = "Automatically use XP scrolls to level up units in your team", TH1 = "อัพเลเวลทีมอัตโนมัติ", TH2 = "ใช้ม้วน XP อัพเลเวลตัวละครในทีมให้อัตโนมัติ (ตัวเวลน้อยสุดก่อน)", VN1 = "Tự động tăng cấp đội", VN2 = "Tự động dùng cuộn XP tăng cấp nhân vật trong đội", Path = "AutoLevelUp", Indicator = "Auto Level"};
                    {type = "Button", EN = "Level Up Team Now", TH1 = "อัพเลเวลทีมทันที", VN1 = "Tăng cấp đội ngay", Icon = "circle-arrow-up", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(levelUpTeamAction, false);
                    end};
                    {type = "Toggle", EN = "Auto Awaken Team", EN2 = "Automatically awaken team units when ready", TH1 = "ปลุกพลังทีมอัตโนมัติ (Awaken)", TH2 = "ปลุกพลังตัวละครในทีมทันทีเมื่อเงื่อนไขครบ", VN1 = "Tự động Thức tỉnh", VN2 = "Tự động thức tỉnh nhân vật trong đội khi đủ điều kiện", Path = "AutoAwaken", Indicator = "Auto Awaken"};
                    {type = "Button", EN = "Roll Crest (Team)", TH1 = "สุ่ม Crest ให้ตัวในทีม", VN1 = "Quay Huy hiệu đội", Icon = "shield", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        tspawn(rollCrestAction, false);
                    end};
                }};
                {Title = "Skill Tree", EN = "Skill Tree", TH1 = "สายสกิล (Skill Tree)", VN1 = "Bảng kỹ năng (Skill Tree)", Open = true, dat = {
                    {type = "Dropdown", EN = "Select Skill Tree", EN2 = "Choose which class skill tree to upgrade", TH1 = "เลือกสายสกิล", TH2 = "เลือกสายที่จะอัปแต้ม", VN1 = "Chọn nhánh kỹ năng", VN2 = "Chọn nhánh kỹ năng class để nâng cấp", Values = getSkillTrees(), Path = "SelectedSkillTree"};
                    {type = "Toggle", EN = "Auto Spend Skill Points", EN2 = "Automatically spend skill points in selected tree", TH1 = "อัปสกิลอัตโนมัติ", TH2 = "อัปแต้ม Skill Tree ที่เลือกอัตโนมัติ", VN1 = "Tự động cộng điểm kỹ năng", VN2 = "Tự động dùng điểm kỹ năng cho nhánh đã chọn", Path = "AutoSkillTree", Indicator = "Auto Skill"};
                    {type = "Button", EN = "Spend Skill Point Once", TH1 = "อัปสกิล 1 แต้ม", VN1 = "Cộng 1 điểm kỹ năng", Icon = "git-branch", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(spendSkillAction, false);
                    end};
                }};
            };
            Gear = {
                {Title = "Equip & Upgrade", EN = "Equip & Upgrade", TH1 = "สวมใส่ & อัพเกรดเกียร์", VN1 = "Trang bị & Nâng cấp", Open = true, dat = {
                    {type = "Toggle", EN = "Auto Equip Best Gear", EN2 = "Automatically equip highest rarity & grade gear on your team", TH1 = "สวมใส่เกียร์ดีสุดอัตโนมัติ", TH2 = "คัดเกียร์ระดับและเกรดสูงสุดใส่ให้ตัวละครในทีมอัตโนมัติ", VN1 = "Tự động mặc trang bị mạnh nhất", VN2 = "Tự động trang bị đồ hiếm & cấp cao nhất cho đội", Path = "AutoBestGear", Indicator = "Best Gear"};
                    {type = "Button", EN = "Equip Best Gear Now", TH1 = "ใส่เกียร์ดีสุดทันที", VN1 = "Mặc đồ mạnh nhất ngay", Icon = "shield", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(equipBestGearAction, false);
                    end};
                    {type = "Toggle", EN = "Auto Upgrade Team Gear", EN2 = "Automatically upgrade equipped team gear to Lv.5/5", TH1 = "อัพเกรดเกียร์ทีมอัตโนมัติ", TH2 = "อัพเกรดเกียร์ที่ทีมใส่อยู่ให้เต็ม Lv.5/5 อัตโนมัติ", VN1 = "Tự động nâng cấp trang bị đội", VN2 = "Tự động nâng trang bị đang mặc lên cấp 5/5", Path = "AutoUpgradeGear", Indicator = "Up Gear"};
                    {type = "Button", EN = "Upgrade Team Gear Now", TH1 = "อัพเกรดเกียร์ทีมทันที", VN1 = "Nâng cấp đồ đội ngay", Icon = "circle-arrow-up", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        tspawn(upgradeTeamGearAction, false);
                    end};
                    {type = "Button", EN = "Craft Gear", TH1 = "คราฟต์อุปกรณ์", VN1 = "Chế tạo trang bị", Icon = "hammer", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(craftGearAction, false);
                    end};
                }};
                {Title = "Auto Reforge (Blacksmith)", EN = "Auto Reforge (Blacksmith)", TH1 = "รีฟอร์จเกียร์ (ช่างตีเหล็ก)", VN1 = "Tự động Reforge (Thợ rèn)", Open = true, dat = {
                    {type = "Dropdown", EN = "Reforge Target Grade", EN2 = "X keeps rolling forever & only keeps better rolls; S stops at 90%+; A stops at 70%+", TH1 = "เป้าหมายเกรดรีฟอร์จ", TH2 = "X = รีหาค่าดีขึ้นไปเรื่อยๆ ไม่มีหยุด (เก็บเฉพาะอันที่ดีกว่าเดิม) | S = หยุดที่ S+ | A = หยุดที่ A+", VN1 = "Mục tiêu bậc Reforge", VN2 = "X = tự động roll mãi & chỉ giữ kết quả tốt hơn | S = dừng ở S+ | A = dừng ở A+", Values = {"X (Best Forever)", "S (90%+)", "A (70%+)"}, Path = "ReforgeTargetGrade"};
                    {type = "Slider", EN = "Keep Ore Reserve", EN2 = "Stop Auto Reforge when Ore drops below this amount", TH1 = "เหลือแร่สำรองไว้อย่างน้อย", TH2 = "Auto Reforge จะหยุดถ้าแร่เหลือน้อยกว่าค่านี้", VN1 = "Giữ lại Quặng", VN2 = "Dừng Auto Reforge khi Quặng thấp hơn mức này", Value = {Min = 0, Max = 5000, Step = 50}, Path = "ReforgeKeepOre"};
                    {type = "Toggle", EN = "Auto Reforge Team Gear", EN2 = "Continuously reforge lowest-grade equipped team gear (only keeps better rolls!)", TH1 = "รีฟอร์จเกียร์ทีมหาค่าดีสุดอัตโนมัติ", TH2 = "รีฟอร์จเกียร์ที่ทีมใส่อยู่ (ชิ้น%ต่ำสุดก่อน) เก็บเฉพาะค่าที่ดีขึ้นเรื่อยๆ", VN1 = "Tự động Reforge đồ đội", VN2 = "Liên tục reforge trang bị thấp nhất của đội (chỉ giữ roll tốt hơn)", Path = "AutoReforgeGear", Indicator = "Auto Reforge"};
                    {type = "Button", EN = "Reforge Team Gear Once", TH1 = "กดรีฟอร์จ 1 รอบ", VN1 = "Reforge 1 lần", Icon = "dices", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(autoReforgeTeamGearAction, false);
                    end};
                }};
                {Title = "Auto Salvage (Trash Gear)", EN = "Auto Salvage (Trash Gear)", TH1 = "ย่อยเกียร์กาก (Gems + Ore)", VN1 = "Phân giải trang bị rác", Open = true, dat = {
                    {type = "Dropdown", EN = "Salvage Trash Filter", EN2 = "Choose which unequipped unlocked gear to salvage for Gems + Ore", TH1 = "เกณฑ์ย่อยเกียร์กาก", TH2 = "เลือกเกียร์ที่ไม่ได้ใส่และไม่ได้ล็อกที่จะย่อยเป็นเพชร + แร่", VN1 = "Bộ lọc phân giải", VN2 = "Chọn trang bị chưa mặc & chưa khóa để phân giải lấy Kim cương + Quặng", Values = {"Common + Rare + Low Epic (C/D)", "Common & Rare Only", "Up to Epic (Keep S/A)", "Keep S/X & Legendary+"}, Path = "GearSalvageFilter"};
                    {type = "Toggle", EN = "Auto Salvage Trash Gear", EN2 = "Automatically salvage trash gear into Gems + Ore so bag never fills", TH1 = "ย่อยเกียร์กากอัตโนมัติ", TH2 = "ย่อยเกียร์กากเป็นเพชร + แร่อัตโนมัติ กันกระเป๋าเต็ม 100/100", VN1 = "Tự động phân giải rác", VN2 = "Tự động phân giải trang bị yếu lấy Kim cương + Quặng", Path = "AutoSalvageGear", Indicator = "Auto Salvage"};
                    {type = "Button", EN = "Salvage Trash Now", TH1 = "ย่อยเกียร์กากทันที", VN1 = "Phân giải rác ngay", Icon = "trash-2", Justify = "Center", Color = "Red", Flag = nil, Callback = function()
                        tspawn(salvageTrashGearAction, false);
                    end};
                }};
            };
            Pets = {
                {Title = "Hatching (Pet & Beast Eggs)", EN = "Hatching (Pet & Beast Eggs)", TH1 = "ฟักไข่สัตว์เลี้ยง & ไข่สัตว์อสูร", VN1 = "Ấp trứng Thú & Quái thú", Open = true, dat = {
                    {type = "Dropdown", EN = "Pet Hatch Mode", EN2 = "Hatch x10 when 10+ eggs available, x10 only, or x1 only", TH1 = "โหมดฟักไข่สัตว์เลี้ยง", TH2 = "Auto x10 (ฟักทีละ 10 เมื่อมีครบ ไม่งั้นฟัก 1) | x10 เท่านั้น | x1 เท่านั้น", VN1 = "Chế độ ấp trứng", VN2 = "Chọn ấp tự động x10, chỉ x10 hoặc chỉ x1", Values = {"Auto x10", "x10 Only", "x1 Only"}, Path = "PetHatchMode"};
                    {type = "Toggle", EN = "Auto Hatch Pet Eggs", EN2 = "Automatically hatch available Pet Eggs (x10 / x1)", TH1 = "ฟักไข่สัตว์เลี้ยงอัตโนมัติ (Pet Egg)", TH2 = "ฟักไข่ Pet Egg อัตโนมัติตามโหมดที่เลือก", VN1 = "Tự động ấp Pet Egg", VN2 = "Tự động ấp Pet Egg khi có sẵn", Path = "AutoHatchPets", Indicator = "Auto Hatch"};
                    {type = "Toggle", EN = "Auto Hatch Beast Eggs", EN2 = "Automatically hatch available Beast Eggs (x10 / x1)", TH1 = "ฟักไข่ Beast Egg อัตโนมัติ", TH2 = "ฟักไข่ Beast Egg อัตโนมัติเมื่อมีไข่", VN1 = "Tự động ấp Beast Egg", VN2 = "Tự động ấp Beast Egg khi có sẵn", Path = "AutoHatchBeast", Indicator = "Beast Egg"};
                    {type = "Button", EN = "Hatch Beast Egg Now", TH1 = "ฟัก Beast Egg ทันที", VN1 = "Ấp Beast Egg ngay", Icon = "flame", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        tspawn(autoHatchBeastAction, false);
                    end};
                }};
                {Title = "Pet Management", EN = "Pet Management", TH1 = "จัดการสัตว์เลี้ยง (ใส่ / ขาย / ฟิวส์)", VN1 = "Quản lý thú cưng", Open = true, dat = {
                    {type = "Toggle", EN = "Auto Equip Best Pet", EN2 = "Automatically equip highest rarity/shiny/star pet", TH1 = "สวมใส่สัตว์เลี้ยงโหดสุดอัตโนมัติ", TH2 = "คัดสัตว์เลี้ยงระดับ/Shiny/ดาวสูงสุดใส่ให้อัตโนมัติ", VN1 = "Tự động đeo thú mạnh nhất", VN2 = "Tự động chọn thú cưng mạnh nhất", Path = "AutoBestPet", Indicator = "Best Pet"};
                    {type = "Button", EN = "Equip Best Pet Now", TH1 = "ใส่สัตว์เลี้ยงดีสุดทันที", VN1 = "Đeo thú mạnh nhất ngay", Icon = "paw-print", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(equipBestPetAction, false);
                    end};
                    {type = "Dropdown", EN = "Pet Sell Filter", EN2 = "Choose which unlocked non-shiny pets to auto-sell", TH1 = "เกณฑ์ขายสัตว์เลี้ยงกาก", TH2 = "เลือกความหายากที่จะขาย (ไม่ขายตัวที่ใส่, ล็อก, Shiny หรือ Mythic+)", VN1 = "Bộ lọc bán thú", VN2 = "Chọn độ hiếm thú muốn tự động bán", Values = {"Rare & Epic (r<=2)", "Rare Only (r=1)", "Up to Legendary (r<=3)"}, Path = "PetSellFilter"};
                    {type = "Toggle", EN = "Auto Sell Trash Pets", EN2 = "Automatically sell low-rarity pets so pet bag never fills 100/100", TH1 = "ขายสัตว์เลี้ยงระดับต่ำอัตโนมัติ", TH2 = "ขายสัตว์ระดับต่ำกันกระเป๋าเต็ม 100/100 (ไม่ขาย Shiny/ล็อก/Mythic+)", VN1 = "Tự động bán thú yếu", VN2 = "Tự động bán thú hiếm thấp để tránh đầy túi 100/100", Path = "AutoSellPets", Indicator = "Sell Pets"};
                    {type = "Button", EN = "Sell Trash Pets Now", TH1 = "ขายสัตว์เลี้ยงกากทันที", VN1 = "Bán thú yếu ngay", Icon = "trash-2", Justify = "Center", Color = "Red", Flag = nil, Callback = function()
                        tspawn(sellTrashPetsAction, false);
                    end};
                    {type = "Toggle", EN = "Auto Fuse Pets", EN2 = "Automatically fuse duplicate unlocked pets", TH1 = "รวมสัตว์เลี้ยงอัตโนมัติ", TH2 = "รวมสัตว์เลี้ยงซ้ำที่ไม่ได้ล็อกอัตโนมัติ", VN1 = "Tự động ghép thú cưng", VN2 = "Tự động hợp nhất thú cưng trùng lặp chưa khóa", Path = "AutoFusePets", Indicator = "Auto Fuse"};
                    {type = "Button", EN = "Fuse Pets Now", TH1 = "รวมสัตว์เลี้ยงทันที", VN1 = "Ghép thú cưng ngay", Icon = "paw-print", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(fusePetsAction, false);
                    end};
                }};
            };
            Rewards = {
                {Title = "Tavern & Bond (Farm Pet Eggs)", EN = "Tavern & Bond (Farm Pet Eggs)", TH1 = "โรงเตี๊ยม & Bond (ฟาร์มไข่สัตว์เลี้ยง)", VN1 = "Quán rượu & Bond (Farm trứng)", Open = true, dat = {
                    {type = "Toggle", EN = "Auto Tavern Collect", EN2 = "Automatically collect completed tavern quests", TH1 = "เก็บภารกิจโรงเตี๊ยมอัตโนมัติ", TH2 = "รับรางวัลภารกิจ Tavern ที่เสร็จแล้วอัตโนมัติ", VN1 = "Tự động nhận Quán rượu", VN2 = "Tự động nhận nhiệm vụ Tavern hoàn thành", Path = "AutoTavern", Indicator = "Auto Tavern"};
                    {type = "Toggle", EN = "Auto Send Tavern Quests (Eggs First)", EN2 = "Automatically dispatch idle fighters to Tavern quests prioritizing 3-10 Pet Eggs", TH1 = "ส่งเควสโรงเตี๊ยมอัตโนมัติ (เน้น Pet Eggs)", TH2 = "ส่งตัวละครว่างไปทำเควส Tavern โดยเลือกเควสที่แจก 3-10 Pet Eggs ก่อน", VN1 = "Tự động gửi Quán rượu (Ưu tiên Trứng)", VN2 = "Tự động gửi tướng rảnh làm nhiệm vụ Tavern ưu tiên Pet Egg", Path = "AutoSendTavern", Indicator = "Send Tavern"};
                    {type = "Button", EN = "Send Tavern Quests Now", TH1 = "ส่งเควสโรงเตี๊ยมทันที", VN1 = "Gửi nhiệm vụ Tavern ngay", Icon = "send", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(autoSendTavernAction, false);
                    end};
                    {type = "Toggle", EN = "Auto Bond Focus (Lv.6 / Lv.9 Eggs)", EN2 = "Auto-rotate Bond focus to fighters under Lv.9 to farm +3 & +5 Pet Eggs", TH1 = "สลับโฟกัส Bond ฟาร์มไข่ Lv.6/Lv.9 อัตโนมัติ", TH2 = "สลับตัวโฟกัส Bond เมื่อครบ Lv.9 เพื่อเก็บโบนัส +3 และ +5 Pet Eggs ทุกตัว", VN1 = "Tự động đổi Bond (Trứng Lv.6/9)", VN2 = "Tự động xoay vòng Bond dưới cấp 9 để farm trứng miễn phí", Path = "AutoBondFocus", Indicator = "Bond Focus"};
                    {type = "Button", EN = "Rotate Bond Focus Now", TH1 = "สลับโฟกัส Bond ทันที", VN1 = "Đổi Bond ngay", Icon = "heart", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        tspawn(autoBondFocusAction, false);
                    end};
                }};
                {Title = "Token Shop & Ramen", EN = "Token Shop & Ramen", TH1 = "ร้าน Token Shop & ราเมน", VN1 = "Token Shop & Ramen", Open = true, dat = {
                    {type = "Toggle", EN = "Auto Buy Token Shop (Eggs/Mythic/Scrolls)", EN2 = "Automatically buy Pet Eggs, Mythic Tokens & Large Scrolls from Guild/Arena shops", TH1 = "ซื้อร้าน Token Shop อัตโนมัติ", TH2 = "ซื้อ Pet Egg, Mythic Token และม้วน XP ใหญ่จากร้าน Guild/Arena อัตโนมัติ", VN1 = "Tự động mua Token Shop", VN2 = "Tự động mua Pet Egg, Mythic Token & Cuộn XP ở cửa hàng Guild/Arena", Path = "AutoTokenShop", Indicator = "Token Shop"};
                    {type = "Button", EN = "Buy Token Shop Now", TH1 = "ซื้อของร้าน Token Shop ทันที", VN1 = "Mua Token Shop ngay", Icon = "shopping-bag", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(autoBuyTokenShopAction, false);
                    end};
                    {type = "Toggle", EN = "Auto Ramen (Cook & Eat)", EN2 = "Automatically cook & eat top DPS/Speed ramen buffs", TH1 = "ทำและกินราเมนอัตโนมัติ", TH2 = "ทำและกินอาหารสายตีไว/ดาเมจสูงสุดอัตโนมัติ (ไม่ทับบัฟที่ดีกว่า)", VN1 = "Tự động ăn Ramen", VN2 = "Tự động nấu và ăn ramen buff mạnh nhất", Path = "AutoRamen", Indicator = "Auto Ramen"};
                }};
                {Title = "Guild", EN = "Guild", TH1 = "ระบบกิลด์", VN1 = "Bang hội", Open = true, dat = {
                    {type = "Toggle", EN = "Auto Guild Claims", EN2 = "Automatically checkin & claim guild rewards", TH1 = "เช็กอินและรับรางวัลกิลด์อัตโนมัติ", TH2 = "กด Checkin, Claim และ BossClaim ของกิลด์อัตโนมัติ", VN1 = "Tự động nhận thưởng Bang", VN2 = "Tự động điểm danh và nhận thưởng Bang hội", Path = "AutoGuildClaims", Indicator = "Guild Claims"};
                    {type = "Toggle", EN = "Auto Guild Boss", EN2 = "Automatically start Guild Boss fights", TH1 = "ตีบอสกิลด์อัตโนมัติ", TH2 = "เริ่มตี Guild Boss ให้อัตโนมัติ", VN1 = "Tự động đánh Boss Bang", VN2 = "Tự động tham gia Boss Bang hội", Path = "AutoGuildBoss", Indicator = "Guild Boss"};
                }};
                {Title = "Rewards & Codes", EN = "Rewards & Codes", TH1 = "รับรางวัล & โค้ด", VN1 = "Phần thưởng & Mã code", Open = true, dat = {
                    {type = "Toggle", EN = "Auto Claim Rewards", EN2 = "Periodically claim daily, bonus, offline & mission rewards", TH1 = "รับรางวัลอัตโนมัติ", TH2 = "เช็กและรับรางวัลต่างๆ อัตโนมัติ", VN1 = "Tự động nhận thưởng", VN2 = "Định kỳ nhận thưởng ngày, bonus, offline & nhiệm vụ", Path = "AutoClaim", Indicator = "Auto Claim"};
                    {type = "Button", EN = "Claim All Now", TH1 = "รับรางวัลทั้งหมดทันที", VN1 = "Nhận tất cả ngay", Icon = "gift", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(claimAllAction, false);
                    end};
                    {type = "Button", EN = "Check Player Stats", TH1 = "เช็กสถานะตัวละคร", VN1 = "Xem chỉ số nhân vật", Icon = "info", Justify = "Center", Color = "Blue", Flag = nil, Callback = function()
                        local pData = PlayerDataMod and type(PlayerDataMod.Get) == "function" and PlayerDataMod.Get() or nil;
                        local lv = tostring((pData and pData.level) or selff:GetAttribute("Level") or 1);
                        local pw = fmtComma(selff:GetAttribute("Power") or 0);
                        notify("Player Stats", "Level: " .. lv .. " | Power: " .. pw .. "\n" .. getLv50StatusText(pData), "user", 5);
                    end};
                    {type = "Button", EN = "Redeem All Active Codes", TH1 = "ใส่โค้ดทั้งหมดทันที (310KCCU..40KCCU)", VN1 = "Nhập tất cả mã code", Icon = "ticket", Justify = "Center", Color = "Green", Flag = nil, Callback = function()
                        tspawn(redeemAllCodesAction);
                    end};
                    {type = "Input", EN = "Redeem Code", EN2 = "Enter code to redeem", TH1 = "ใส่โค้ดแลกของ", TH2 = "กรอกโค้ดแล้วกด Enter", VN1 = "Nhập mã code", VN2 = "Nhập mã code để đổi thưởng", Placeholder = "Enter code...", Path = "CodeInput", Callback = function(text)
                        if text and text ~= "" then
                            tspawn(redeemCodeAction, text, false);
                        end;
                    end};
                }};
            };
            Perf = {
                {Title = "Protection", EN = "Protection", TH1 = "ระบบป้องกัน (AFK)", VN1 = "Bảo vệ (AFK)", Open = true, dat = {
                    {type = "Toggle", EN = "Anti-AFK", EN2 = "Prevent idle kick after 20 minutes", TH1 = "กันหลุด AFK", TH2 = "ป้องกันโดนเตะเมื่อยืนนิ่งนานเกิน 20 นาที", VN1 = "Chống AFK", VN2 = "Ngăn bị kick do treo máy quá 20 phút", Path = "AntiAFK", Indicator = "Anti-AFK", Callback = function(state)
                        applyAntiAfkConnections(state == true);
                    end};
                }};
                {Title = "Performance / Low-Spec", EN = "Performance / Low-Spec", TH1 = "ประหยัดเครื่อง (Low-Spec)", VN1 = "Tối ưu hiệu năng", Open = true, dat = {
                    {type = "Toggle", EN = "Disable 3D Rendering (NO_3D)", EN2 = "Turn off 3D world rendering to drastically reduce GPU usage", TH1 = "ปิดเรนเดอร์ 3D (NO_3D)", TH2 = "ปิดการวาดฉาก 3D ลดภาระการ์ดจอมากที่สุด", VN1 = "Tắt hiển thị 3D", VN2 = "Tắt render 3D để giảm tải GPU", Path = "PerfNo3D", Indicator = "No 3D", Callback = function(state)
                        applyNo3D(state);
                    end};
                    {type = "Toggle", EN = "Low Graphics (LOW_GFX)", EN2 = "Disable shadows & set lowest quality level", TH1 = "กราฟิกต่ำสุด (LOW_GFX)", TH2 = "ปิดเงาและลดคุณภาพกราฟิกต่ำสุด", VN1 = "Đồ họa thấp nhất", VN2 = "Tắt bóng và đặt đồ họa thấp nhất", Path = "PerfLowGfx", Indicator = "Low GFX", Callback = function(state)
                        applyLowGfx(state);
                    end};
                    {type = "Toggle", EN = "Black Screen Mode (HIDE_GUI)", EN2 = "Cover screen with black overlay to save GPU/CPU while AFK", TH1 = "โหมดจอดำประหยัดเครื่อง", TH2 = "ปิดทับหน้าจอด้วยสีดำเพื่อลดโหลดเครื่องเวลาเปิดบอททิ้งไว้", VN1 = "Màn hình đen", VN2 = "Phủ màn hình đen tiết kiệm CPU/GPU", Path = "PerfBlackScreen", Indicator = "Black Screen", Callback = function(state)
                        applyBlackScreen(state);
                    end};
                    {type = "Slider", EN = "FPS Cap (0 = Uncapped)", EN2 = "Lock FPS to reduce CPU usage (e.g. 3-15 for AFK)", TH1 = "ล็อก FPS (0 = ไม่จำกัด)", TH2 = "จำกัด FPS เพื่อลดกินเครื่อง (เช่น 3-15 ตอนฟาร์มทิ้งไว้)", VN1 = "Giới hạn FPS (0 = Tắt)", VN2 = "Khóa FPS để tiết kiệm CPU", Value = {Min = 0, Max = 120, Step = 1}, Path = "PerfFpsCap", Callback = function(val)
                        applyFpsCap(val);
                    end};
                }};
            };
            Core = {
                {Title = "General", EN = "General", TH1 = "ตั้งค่าทั่วไป", VN1 = "Cài đặt chung", Open = true, dat = {
                    {type = "Dropdown", EN = "Language", EN2 = "Switch UI display language", TH1 = "ภาษา", TH2 = "เปลี่ยนภาษาที่แสดงบน UI", VN1 = "Ngôn ngữ", VN2 = "Chuyển đổi ngôn ngữ hiển thị giao diện", Values = {"English (US)", "Thai", "Vietnamese"}, Path = "Language", Callback = function(lang)
                        if Window and Window.SetLanguage then
                            Window:SetLanguage(lang);
                        elseif Windy and Windy.SetLanguage then
                            Windy:SetLanguage(lang);
                        end;
                    end};
                    {type = "Keybind", EN = "UI Toggle Key", EN2 = "Key to hide/show the menu.", TH1 = "ปุ่มเปิด/ปิดเมนู", TH2 = "ปุ่มสำหรับซ่อนหรือแสดงเมนู", VN1 = "Phím bật/tắt menu", VN2 = "Phím để ẩn hoặc hiện menu.", Path = "UIKeybind", Callback = function(key)
                        if Window and Window.SetToggleKey then
                            Window:SetToggleKey(Enum.KeyCode[key] or Enum.KeyCode.RightControl);
                        end;
                    end};
                    {type = "Toggle", EN = "Streamer Mode", EN2 = "Hiding your name from CoreGuis", TH1 = "สตรีมเมอร์โหมด", TH2 = "ซ่อนชื่อจาก CoreGuis", VN1 = "Chế độ Streamer", VN2 = "Ẩn tên của bạn khỏi CoreGuis", Path = "StreamerMode", Indicator = "Streamer Mode", Callback = function(state)
                        if SetStreamerMode then SetStreamerMode(state); end;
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

            Config.APL = Config.APL or {};
            if Config.APL.FastLv50 == nil then Config.APL.FastLv50 = false; end;
            if Config.APL.GameAuto == nil then Config.APL.GameAuto = false; end;
            if Config.APL.GameSpeed == nil then Config.APL.GameSpeed = getSpeedOptions()[1]; end;
            if Config.APL.AutoReady == nil then Config.APL.AutoReady = false; end;
            if Config.APL.AutoSkills == nil then Config.APL.AutoSkills = false; end;
            if Config.APL.AutoRevive == nil then Config.APL.AutoRevive = false; end;
            if Config.APL.AutoSecretBoss == nil then Config.APL.AutoSecretBoss = false; end;
            if Config.APL.StoryStage == nil then Config.APL.StoryStage = 1; end;
            if Config.APL.StoryDiff == nil then Config.APL.StoryDiff = 1; end;
            if Config.APL.AutoStory == nil then Config.APL.AutoStory = false; end;
            if Config.APL.SelectedMode == nil then Config.APL.SelectedMode = "Story"; end;
            if Config.APL.AutoPlayMode == nil then Config.APL.AutoPlayMode = false; end;
            if Config.APL.RollCount == nil then Config.APL.RollCount = "1"; end;
            if Config.APL.RollKeepGems == nil then Config.APL.RollKeepGems = 3000; end;
            if Config.APL.NotifyRolls == nil then Config.APL.NotifyRolls = true; end;
            if Config.APL.AutoRoll == nil then Config.APL.AutoRoll = false; end;
            if Config.APL.BestTeamSort == nil or Config.APL.BestTeamSort == "Rarity + Power" then Config.APL.BestTeamSort = "Stars + Counter"; end;
            if Config.APL.AutoBestTeam == nil then Config.APL.AutoBestTeam = false; end;
            if Config.APL.AutoLevelUp == nil then Config.APL.AutoLevelUp = false; end;
            if Config.APL.AutoAwaken == nil then Config.APL.AutoAwaken = false; end;
            if Config.APL.PetHatchMode == nil then Config.APL.PetHatchMode = "Auto x10"; end;
            if Config.APL.AutoHatchPets == nil then Config.APL.AutoHatchPets = false; end;
            if Config.APL.AutoHatchBeast == nil then Config.APL.AutoHatchBeast = false; end;
            if Config.APL.AutoBestPet == nil then Config.APL.AutoBestPet = false; end;
            if Config.APL.PetSellFilter == nil then Config.APL.PetSellFilter = "Rare & Epic (r<=2)"; end;
            if Config.APL.AutoSellPets == nil then Config.APL.AutoSellPets = false; end;
            if Config.APL.AutoFusePets == nil then Config.APL.AutoFusePets = false; end;
            if Config.APL.GearSalvageFilter == nil then Config.APL.GearSalvageFilter = "Common + Rare + Low Epic (C/D)"; end;
            if Config.APL.AutoSalvageGear == nil then Config.APL.AutoSalvageGear = false; end;
            if Config.APL.AutoBestGear == nil then Config.APL.AutoBestGear = false; end;
            if Config.APL.AutoUpgradeGear == nil then Config.APL.AutoUpgradeGear = false; end;
            if Config.APL.ReforgeTargetGrade == nil then Config.APL.ReforgeTargetGrade = "X (Best Forever)"; end;
            if Config.APL.ReforgeKeepOre == nil then Config.APL.ReforgeKeepOre = 0; end;
            if Config.APL.AutoReforgeGear == nil then Config.APL.AutoReforgeGear = false; end;
            if Config.APL.SelectedSkillTree == nil then Config.APL.SelectedSkillTree = getSkillTrees()[1]; end;
            if Config.APL.AutoSkillTree == nil then Config.APL.AutoSkillTree = false; end;
            if Config.APL.AutoClaim == nil then Config.APL.AutoClaim = false; end;
            if Config.APL.AutoRamen == nil then Config.APL.AutoRamen = false; end;
            if Config.APL.AutoTavern == nil then Config.APL.AutoTavern = false; end;
            if Config.APL.AutoSendTavern == nil then Config.APL.AutoSendTavern = false; end;
            if Config.APL.AutoBondFocus == nil then Config.APL.AutoBondFocus = false; end;
            if Config.APL.AutoTokenShop == nil then Config.APL.AutoTokenShop = false; end;
            if Config.APL.AutoGuildClaims == nil then Config.APL.AutoGuildClaims = false; end;
            if Config.APL.AutoGuildBoss == nil then Config.APL.AutoGuildBoss = false; end;
            if Config.APL.CodeInput == nil then Config.APL.CodeInput = ""; end;
            if Config.APL.AntiAFK == nil then Config.APL.AntiAFK = true; end;
            if Config.APL.PerfNo3D == nil then Config.APL.PerfNo3D = false; end;
            if Config.APL.PerfLowGfx == nil then Config.APL.PerfLowGfx = false; end;
            if Config.APL.PerfBlackScreen == nil then Config.APL.PerfBlackScreen = false; end;
            if Config.APL.PerfFpsCap == nil then Config.APL.PerfFpsCap = 0; end;

            Client:InitConfig();
        end;

        local LSecureUI = function()
            Windy = WindyLib(); GG.Windy = Windy;
            Windy:SetAttachRoot(Config);

            Window = Windy:CreateWindow({
                Title = "Anime Pixel Legends";
                Author = "-# TTJYStudioERA@10774764208#1.3 #-";
                Folder = "TTJYStudio";
                Size = UDim2.new(0, 620, 0, 480);
                MinSize = Vector2.new(560, 350);
                MaxSize = Vector2.new(880, 620);
                SideBarWidth = 200;
                Topbar = {Height = 52, ButtonsType = "Mac"};
                User = {Enabled = false, Anonymous = Config.UI.WatermarkRecordMode, Callback = emptyfunction};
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
                VMain = Window:Section({Title = "Main", Icon = "sparkles", Opened = true});
                LastDiv = Window:Divider();
                VSettings = Window:Section({Title = "Settings", Icon = "layers", Opened = false});
            };

            local VMain = {
                Combat = Tabs.VMain:Tab({Title = "Combat & Modes", Icon = "swords"});
                Summon = Tabs.VMain:Tab({Title = "Summon & Team", Icon = "users"});
                Gear = Tabs.VMain:Tab({Title = "Gear & Reforge", Icon = "shield"});
                Pets = Tabs.VMain:Tab({Title = "Pets & Eggs", Icon = "paw-print"});
                Rewards = Tabs.VMain:Tab({Title = "Tavern, Shop & Guild", Icon = "gift"});
                Perf = Tabs.VMain:Tab({Title = "Performance & AFK", Icon = "zap"});
            };

            local VSettings = {
                CoreBHVR = Tabs.VSettings:Tab({Title = "Core Settings", Icon = "settings", IconColor = Color3.fromHex("#ff003c")});
                UIBHVR = Tabs.VSettings:Tab({Title = "UI Settings", Icon = "settings", IconColor = Color3.fromHex("#00ff00")});
            };

            Windy:CreateComponent(Tabs.Welcome, AutoData.Welcome);
            for i = 1, #AutoData.Combat do Windy:CreateGroupComponent(VMain.Combat, {AutoData.Combat[i]}, "APL"); end;
            for i = 1, #AutoData.Summon do Windy:CreateGroupComponent(VMain.Summon, {AutoData.Summon[i]}, "APL"); end;
            for i = 1, #AutoData.Gear do Windy:CreateGroupComponent(VMain.Gear, {AutoData.Gear[i]}, "APL"); end;
            for i = 1, #AutoData.Pets do Windy:CreateGroupComponent(VMain.Pets, {AutoData.Pets[i]}, "APL"); end;
            for i = 1, #AutoData.Rewards do Windy:CreateGroupComponent(VMain.Rewards, {AutoData.Rewards[i]}, "APL"); end;
            for i = 1, #AutoData.Perf do Windy:CreateGroupComponent(VMain.Perf, {AutoData.Perf[i]}, "APL"); end;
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
            if SetStreamerMode then SetStreamerMode(Config.Core.StreamerMode); end;
            Client:Start(Windy);
            bindProtections();
            startAutomationLoop();
            if Config.APL.FastLv50 then applyFastLv50Settings(); end;
            if Config.APL.GameAuto then safeFire("Setting", "auto", true); end;
            if Config.APL.GameSpeed then safeFire("Setting", "speed", tonumber(Config.APL.GameSpeed) or 1); end;
            if Config.APL.AutoStory then safeFire("Setting", "storyAuto", true); end;
            if Config.APL.PerfNo3D then applyNo3D(true); end;
            if Config.APL.PerfLowGfx then applyLowGfx(true); end;
            if Config.APL.PerfBlackScreen then applyBlackScreen(true); end;
            if (tonumber(Config.APL.PerfFpsCap) or 0) > 0 then applyFpsCap(Config.APL.PerfFpsCap); end;
            if GG.LoadingSignal then
                GG.LoadingSignal:Fire(100);
            end;
        end;

        GG.LSecureLoad = LSecureLoad;
        return LSecureLoad;
    end;
};
