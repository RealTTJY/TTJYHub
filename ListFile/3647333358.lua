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
local tclear = table.clear;
local mfloor = math.floor;
local mclamp = math.clamp;
local mhuge = math.huge;
local mmax = math.max;
local osclock = os.clock;
local Instancen = Instance.new;
local V3 = Vector3.new;
local CF = CFrame.new;
local fromRGB = Color3.fromRGB;

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Stats = game:GetService("Stats");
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
    Version = "TTJYStudioERA@3647333358#1.0";
    Function = function(...)
        local CoruLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Coru.lua", "Coru.lua", "TTJYStudioERA@Coru#1.1");
        local ClientLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Client.lua", "Client.lua", "TTJYStudioERA@Client#1.1");
        local ESPLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/ESP.lua", "ESP.lua", "TTJYStudioERA@ESP#1.0");
        local WindyLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "UILibrary/Windy.lua", "Windy.lua", "Windy1.7.0");

        local CoruTask = CoruLib();
        local Client = ClientLib({Config = Config, CoruTask = CoruTask});
        local ESP = ESPLib({Config = Config, Method = Config.Loader and Config.Loader.ESPMode});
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

        local selff = Client.Player or Players.LocalPlayer;
        local DataPing = Stats.Network.ServerStatsItem["Data Ping"];
        local hookfn = hookfunction or replaceclosure or hookfunc;
        local setid = setthreadidentity or setidentity or (syn and syn.set_thread_identity);
        local getid = getthreadidentity or getidentity or (syn and syn.get_thread_identity);
        local lastPing = 0.1;

        local VoidPart = Instancen("Part");
        VoidPart.Anchored = true;
        VoidPart.CanCollide = false;
        VoidPart.Transparency = 1;
        VoidPart.Size = V3(1, 1, 1);

        local VEC_TICKET = V3(3, 3, 3);
        local VEC_CHAR = V3(2, 5, 2);
        local SAFE_POS = V3(0, 2000, 0);
        local SAFE_CF = CF(SAFE_POS);
        local PLATFORM_CF = CF(0, 1996.5, 0);
        local PLATFORM_SIZE = V3(40, 2, 40);
        local RED = fromRGB(255, 60, 60);
        local BLUE = fromRGB(60, 140, 255);
        local YELLOW = fromRGB(255, 220, 60);
        local WHITE = fromRGB(255, 255, 255);
        local DEFAULT_ROUND_LEN = 180;

        local NodeColors = {
            Tickets = BLUE;
            Players = WHITE;
            Bots = RED;
        };

        local safeRequire = function(mod)
            if not (mod and mod:IsA("ModuleScript")) then return nil; end;
            local ok, res = pcall(require, mod);
            return ok and res or nil;
        end;

        local findPath = function(root, ...)
            local cur = root;
            local parts = {...};
            for i = 1, #parts do
                if not cur then return nil; end;
                cur = cur:FindFirstChild(parts[i]);
            end;
            return cur;
        end;

        local Util = {};
        Util.GetPing = function()
            local okNet, netPing = pcall(selff.GetNetworkPing, selff);
            if okNet and type(netPing) == "number" and netPing >= 0 and netPing < 100 then
                lastPing = netPing;
                return netPing;
            end;
            if DataPing then
                local okVal, val = pcall(DataPing.GetValue, DataPing);
                if okVal and type(val) == "number" and val >= 0 then
                    lastPing = mclamp(val / 1000, 0, 100);
                    return lastPing;
                end;
            end;
            return lastPing;
        end;
        Util.Dist = function(pos)
            local root = Client.Root;
            if not (root and root.Parent) then return mhuge; end;
            return (pos - root.Position).Magnitude;
        end;
        Util.Tp = function(cf, waitSec)
            local char = Client.Char;
            local root = Client.Root;
            if not (char and char.Parent and root and root.Parent and cf) then return false; end;
            root.AssemblyLinearVelocity = Vector3.zero;
            root.CFrame = cf;
            if waitSec and waitSec > 0 then
                twait(waitSec);
            end;
            return true;
        end;

        local DataLib = {
            CharacterService = nil;
            CollectablesService = nil;
            InteractionService = nil;
            ServerState = nil;
            DataRegistry = nil;
            Movement = nil;
            MoveStats = nil;
            BaseStats = nil;
            Gamemodes = nil;
            RE_Interact = nil;
            RE_SetPlayerMode = nil;
            GamemodeSettings = {};
        };
        DataLib.Init = function(self)
            local services = ReplicatedStorage:FindFirstChild("Services") or ReplicatedStorage:WaitForChild("Services", 15);
            local objects = ReplicatedStorage:FindFirstChild("Objects") or ReplicatedStorage:WaitForChild("Objects", 15);
            local remotes = ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage:WaitForChild("Remotes", 15);

            self.CharacterService = self.CharacterService or safeRequire(findPath(services, "Asset", "CharacterService"));
            self.CollectablesService = self.CollectablesService or safeRequire(findPath(services, "Asset", "CollectablesService"));
            self.InteractionService = self.InteractionService or safeRequire(findPath(services, "Asset", "InteractionService"));
            self.ServerState = self.ServerState or safeRequire(findPath(services, "Data", "ServerStateRegistryService"));

            self.DataRegistry = self.DataRegistry or safeRequire(findPath(objects, "Game", "Character", "DataRegistry"));
            self.Movement = self.Movement or safeRequire(findPath(objects, "Game", "Character", "Client", "Movement"));
            self.MoveStats = self.MoveStats or safeRequire(findPath(objects, "Game", "Character", "Client", "Movement", "MoveStats"));
            self.BaseStats = self.BaseStats or safeRequire(findPath(objects, "Game", "Character", "Client", "Movement", "MoveStats", "BaseStats"));
            self.Gamemodes = self.Gamemodes or findPath(ReplicatedStorage, "Info", "Gamemodes");

            self.RE_Interact = self.RE_Interact or findPath(remotes, "Character", "Interact");
            self.RE_SetPlayerMode = self.RE_SetPlayerMode or findPath(remotes, "Session", "SetPlayerMode");

            if not (self.CollectablesService and self.Movement and self.CharacterService and self.InteractionService and self.MoveStats) and getgc then
                local gcs = getgc(true);
                for i = 1, #gcs do
                    local v = gcs[i];
                    if type(v) == "table" then
                        if not self.CollectablesService and type(rawget(v, 1)) == "table" and rawget(v[1], "CollectableIDs") then
                            self.CollectablesService = {Contexts = v};
                        elseif not self.Movement and type(rawget(v, "JumpReact")) == "function" then
                            self.Movement = v;
                        elseif not self.CharacterService and type(rawget(v, "GetCharacters")) == "function" then
                            self.CharacterService = v;
                        elseif not self.InteractionService and type(rawget(v, "StartActivate")) == "function" and type(rawget(v, "KeyUsed")) == "function" then
                            self.InteractionService = v;
                        elseif not self.MoveStats and type(rawget(v, "SpeedChange")) == "function" then
                            self.MoveStats = v;
                        end;
                    end;
                end;
            end;

            GG._EV_Active = true;
            self:InitHooks();
            CoruTask.EvadeReady = true;
        end;
        DataLib.InitHooks = function(self)
            local hooks = GG._EV_Hooks;
            if type(hooks) ~= "table" then
                hooks = {};
                if GG._EV_Hooked then
                    hooks.DataRegistry_Get = true;
                    hooks.Movement_JumpReact = true;
                    hooks.Interaction_KeyUsed = true;
                    hooks.MoveStats_SpeedChange = true;
                end;
                GG._EV_Hooks = hooks;
            end;

            local hookMethod = function(hookId, tbl, key, wrapperFactory)
                if hooks[hookId] or not (tbl and type(tbl[key]) == "function") then return; end;
                local orig;
                local wrapped = wrapperFactory(function()
                    return orig;
                end);
                if hookfn then
                    orig = hookfn(tbl[key], wrapped);
                else
                    orig = tbl[key];
                    tbl[key] = wrapped;
                end;
                hooks[hookId] = true;
            end;

            hookMethod("DataRegistry_Get", self.DataRegistry, "Get", function(getOrig)
                return function(p1, key)
                    if GG._EV_Active and key == "ReviveLength" then
                        local cfg = GG.Configs or Config;
                        local rev = cfg.Game and cfg.Game.ReviveTime;
                        if rev then return rev; end;
                    end;
                    return getOrig()(p1, key);
                end;
            end);

            hookMethod("Movement_JumpReact", self.Movement, "JumpReact", function(getOrig)
                return function(p1, jump)
                    local cfg = GG.Configs or Config;
                    if not (GG._EV_Active and cfg.Client and cfg.Client.AllowHolding) then
                        return getOrig()(p1, jump);
                    end;
                    if p1.CanJump ~= false and (not p1.IsAlive or p1:IsAlive()) then
                        if p1.IsJumpBlocked and p1:IsJumpBlocked() then
                            if p1.OnJumpBlocked then p1.OnJumpBlocked(); end;
                            return nil;
                        end;
                        p1.JumpHeldDown = true;
                        if p1.UpdateCanJump then p1:UpdateCanJump(); end;
                        if p1.AttemptJump then p1:AttemptJump(); end;
                        if jump ~= true then
                            p1.CanJump = false;
                            local tok = {};
                            p1._jumpToken = tok;
                            RunService.Heartbeat:Wait();
                            if p1._jumpToken == tok then
                                p1.CanJump = true;
                            end;
                        end;
                    end;
                    return nil;
                end;
            end);

            hookMethod("Interaction_KeyUsed", self.InteractionService, "KeyUsed", function(getOrig)
                return function(p1, p2)
                    local cfg = GG.Configs or Config;
                    if GG._EV_Active and cfg.Game and cfg.Game.ReviveAura and p2 and (p2.Key == "Interact" or p2.Keybind == "Interact") then
                        local active = p1 and p1.Active;
                        if not active or active.Type == "Revive" then
                            return nil;
                        end;
                    end;
                    return getOrig()(p1, p2);
                end;
            end);

            hookMethod("MoveStats_SpeedChange", self.MoveStats, "SpeedChange", function(getOrig)
                return function(msSelf, state, value)
                    local cfg = GG.Configs or Config;
                    local isLocal = msSelf and (msSelf.Character == selff.Character or (msSelf.Parent and msSelf.Parent.Parent and msSelf.Parent.Parent.Local == true));
                    if isLocal and GG._EV_Active and cfg.Client and cfg.Client.EnableSpeedMultiplier and (state == "State" or state == "Emote") then
                        if value == nil or (type(value) == "number" and value < 1) then
                            value = 1;
                        end;
                    end;
                    return getOrig()(msSelf, state, value);
                end;
            end);

            hookMethod("MoveStats_UpdateAttributes", self.MoveStats, "UpdateAttributes", function(getOrig)
                return function(msSelf)
                    local cfg = GG.Configs or Config;
                    local isLocal = msSelf and (msSelf.Character == selff.Character or (msSelf.Parent and msSelf.Parent.Parent and msSelf.Parent.Parent.Local == true));
                    if isLocal and msSelf.SpeedChanges then
                        local clCfg = cfg.Client;
                        msSelf.SpeedChanges.TTJY_Speed = (GG._EV_Active and clCfg and clCfg.EnableSpeedMultiplier) and (tonumber(clCfg.SpeedMultiplier) or 1) or nil;
                    end;
                    return getOrig()(msSelf);
                end;
            end);

            GG._EV_Hooked = true;
        end;
        DataLib.ApplySpeedMultiplier = function(self)
            local cs = self.CharacterService;
            local lc = cs and cs.GetLocalCharacter and cs:GetLocalCharacter();
            local ms = lc and lc.Movement and lc.Movement.MoveStats;
            if ms and ms.UpdateAttributes then
                pcall(ms.UpdateAttributes, ms);
            end;
        end;
        DataLib.ApplyNoRender = function(self, state)
            local prevId = getid and getid() or nil;
            if setid then pcall(setid, 8); end;
            pcall(RunService.Set3dRenderingEnabled, RunService, not state);
            if setid and prevId then pcall(setid, prevId); end;
            local cam = Workspace.CurrentCamera;
            if cam then
                if state then
                    cam.CameraSubject = VoidPart;
                elseif Client.Hum and Client.Hum.Parent then
                    cam.CameraSubject = Client.Hum;
                end;
            end;
        end;
        DataLib.GetRoundInfo = function(self)
            local ss = self.ServerState;
            local status = ss and ss:Get("RoundStatus");
            local timeVal = ss and ss:Get("Time");
            local mode = ss and ss:Get("Gamemode");
            local roundLen, reversed = DEFAULT_ROUND_LEN, false;

            if type(mode) == "string" and mode ~= "" then
                local cached = self.GamemodeSettings[mode];
                if not cached and self.Gamemodes then
                    local mod = self.Gamemodes:FindFirstChild(mode);
                    local data = safeRequire(mod);
                    local rs = type(data) == "table" and data.RoundSettings;
                    cached = {
                        Length = (type(rs) == "table" and tonumber(rs.Length)) or DEFAULT_ROUND_LEN;
                        Reversed = type(rs) == "table" and rs.TimerReversed == true;
                    };
                    self.GamemodeSettings[mode] = cached;
                end;
                if cached then
                    roundLen = cached.Length;
                    reversed = cached.Reversed;
                end;
            end;

            return status, timeVal, roundLen, reversed;
        end;
        DataLib.IsCharDowned = function(self, ch)
            if type(ch) ~= "table" or not ch.Done then return false; end;
            if ch.State and ch.State.State == "Downed" then return true; end;
            if ch.DataRegistry and ch.DataRegistry:Get("Downed") == true then return true; end;
            return false;
        end;

        local TicketLib = {
            espTracked = {};
        };
        TicketLib.Init = function(self)
            tclear(self.espTracked);
        end;
        TicketLib.GetContexts = function(self)
            local cs = DataLib.CollectablesService;
            return cs and cs.Contexts or nil;
        end;
        TicketLib.GetPosition = function(self, col)
            local data = col.CollectableData;
            local pos = data and data.Position;
            if typeof(pos) == "CFrame" then return pos; end;
            if typeof(pos) == "Vector3" then return CF(pos); end;
            local model = col.GetCollectableModel and col:GetCollectableModel();
            if model and model.Parent then
                return model:GetPivot();
            end;
            return nil;
        end;
        TicketLib.AutoCollect = function(self)
            local contexts = self:GetContexts();
            if not contexts then return false; end;
            local didCollect = false;

            for i = 1, #contexts do
                local ctx = contexts[i];
                local ids = type(ctx) == "table" and ctx.CollectableIDs;
                if ids then
                    for id, col in next, ids do
                        if CoruTask.CoreDestroyed or not (Config.Ticket and Config.Ticket.AutoCollect) then
                            return didCollect;
                        end;
                        local collectedProp = col.CollectedProperty;
                        local isCollected = col.Collected == true or (collectedProp and collectedProp.Value == true);
                        if col.Ready ~= false and not isCollected then
                            local targetCF = self:GetPosition(col);
                            if targetCF and Util.Tp(targetCF) then
                                didCollect = true;
                                local ping = mclamp(Util.GetPing(), 0, 0.5);
                                local settleAt = osclock() + 0.12 + ping;
                                local deadline = osclock() + 0.75 + ping;
                                local triedDirect = false;
                                while osclock() < deadline and not CoruTask.CoreDestroyed and Config.Ticket.AutoCollect do
                                    if col.Collected or (collectedProp and collectedProp.Value == true) or not ids[id] then
                                        break;
                                    end;
                                    Util.Tp(targetCF);
                                    if not triedDirect and osclock() >= settleAt then
                                        triedDirect = true;
                                        col.CollectTimeout = nil;
                                        if type(col.TryCollect) == "function" then
                                            pcall(col.TryCollect, col);
                                        end;
                                    end;
                                    twait(0.05);
                                end;
                            end;
                        end;
                    end;
                end;
            end;
            return didCollect;
        end;
        TicketLib.UpdateESP = function(self)
            local contexts = self:GetContexts();
            if not contexts then return; end;
            local seen = {};

            for i = 1, #contexts do
                local ctx = contexts[i];
                local ids = type(ctx) == "table" and ctx.CollectableIDs;
                if ids then
                    for _, col in next, ids do
                        local collectedProp = col.CollectedProperty;
                        local isCollected = col.Collected == true or (collectedProp and collectedProp.Value == true);
                        if not isCollected and col.GetCollectableModel then
                            local model = col:GetCollectableModel();
                            if model and model.Parent then
                                seen[model] = true;
                                self.espTracked[model] = true;
                                ESP.ESP("Tickets", model, {
                                    Color = NodeColors.Tickets;
                                    Size = VEC_TICKET;
                                    Text = "Ticket";
                                });
                            end;
                        end;
                    end;
                end;
            end;

            for model in next, self.espTracked do
                if not seen[model] then
                    ESP.Remove("Tickets", model);
                    self.espTracked[model] = nil;
                end;
            end;
            ESP.Visible("Tickets", true);
        end;

        local GameLib = {
            safePlatform = nil;
            lastReturnCF = nil;
            reviveActive = {};
            espPlayers = {};
            espBots = {};
            timerClone = nil;
            lastTimerText = nil;
            savedAboutText = nil;
        };
        GameLib.Init = function(self)
            tclear(self.reviveActive);
            tclear(self.espPlayers);
            tclear(self.espBots);
            self.lastReturnCF = nil;
            self.timerClone = nil;
        end;
        GameLib.EnsureSafePlatform = function(self)
            if self.safePlatform and self.safePlatform.Parent then return self.safePlatform; end;
            local part = Instancen("Part");
            part.Name = "TTJY_SafePlatform";
            part.Anchored = true;
            part.CanCollide = true;
            part.Transparency = 1;
            part.Size = PLATFORM_SIZE;
            part.CFrame = PLATFORM_CF;
            part.Parent = Workspace;
            self.safePlatform = part;
            return part;
        end;
        GameLib.ClearSafePlatform = function(self)
            if self.safePlatform then
                pcall(self.safePlatform.Destroy, self.safePlatform);
                self.safePlatform = nil;
            end;
        end;
        GameLib.HandleSafeSpot = function(self, enabled)
            local root = Client.Root;
            if enabled then
                self:EnsureSafePlatform();
                if root and root.Parent then
                    if root.Position.Y < 1800 then
                        self.lastReturnCF = root.CFrame;
                    end;
                    if (root.Position - SAFE_POS).Magnitude > 20 then
                        Util.Tp(SAFE_CF);
                    end;
                end;
            else
                self:ClearSafePlatform();
                if self.lastReturnCF and root and root.Parent and root.Position.Y >= 1800 then
                    Util.Tp(self.lastReturnCF);
                end;
                self.lastReturnCF = nil;
            end;
        end;
        GameLib.SelfRevive = function(self, chars)
            local re = DataLib.RE_SetPlayerMode;
            if not (re and re.Parent and chars) then return false; end;
            for i = 1, #chars do
                local v = chars[i];
                if v.Local and DataLib:IsCharDowned(v) then
                    re:FireServer(true);
                    twait(1 + mclamp(Util.GetPing(), 0, 0.5));
                    return true;
                end;
            end;
            return false;
        end;
        GameLib.TpDowned = function(self, chars)
            if not chars then return false; end;
            for i = 1, #chars do
                local v = chars[i];
                if type(v) == "table" and not v.Local and not v.AI and DataLib:IsCharDowned(v) and v.PrimaryPart and v.PrimaryPart.Parent then
                    while DataLib:IsCharDowned(v) and v.PrimaryPart and v.PrimaryPart.Parent and Config.Game.TeleportToDownedPlayer and not CoruTask.CoreDestroyed do
                        Util.Tp(CF(v.PrimaryPart.Position), 0.3);
                    end;
                    return true;
                end;
            end;
            return false;
        end;
        GameLib.ReviveAura = function(self, chars)
            local re = DataLib.RE_Interact;
            if not (re and re.Parent and chars) then return; end;
            for i = 1, #chars do
                local v = chars[i];
                if type(v) == "table" and not v.Local and not v.AI and v.Tag and DataLib:IsCharDowned(v) and v.PrimaryPart and v.PrimaryPart.Parent then
                    local tag = v.Tag;
                    if not self.reviveActive[tag] and Util.Dist(v.PrimaryPart.Position) < 30 then
                        self.reviveActive[tag] = true;
                        tspawn(function()
                            pcall(function()
                                re:FireServer("Revive", tag, true);
                                local len = (v.DataRegistry and v.DataRegistry:Get("ReviveLength")) or (Config.Game and Config.Game.ReviveTime) or 1.5;
                                twait(len);
                                if not CoruTask.CoreDestroyed and Config.Game and Config.Game.ReviveAura and DataLib:IsCharDowned(v) and v.PrimaryPart and v.PrimaryPart.Parent and Util.Dist(v.PrimaryPart.Position) < 30 then
                                    re:FireServer("Revive", tag);
                                end;
                            end);
                            self.reviveActive[tag] = nil;
                        end);
                    end;
                end;
            end;
        end;
        GameLib.UpdateESP = function(self, chars)
            if not chars then return; end;
            local showPlayers = Config.Game and Config.Game.ESPPlayers == true;
            local showBots = Config.Game and Config.Game.ESPBots == true;
            local seenPlayers, seenBots = {}, {};

            for i = 1, #chars do
                local v = chars[i];
                if type(v) == "table" and v.Done and not v.Local then
                    local model = v.Model;
                    if model and model.Parent then
                        local isBot = v.AI == true;
                        if isBot and showBots then
                            seenBots[model] = true;
                            self.espBots[model] = true;
                            local text = v.Name or "Nextbot";
                            if v.PrimaryPart and v.PrimaryPart.Parent then
                                text = text .. "\n(" .. tostring(mfloor(Util.Dist(v.PrimaryPart.Position))) .. " studs)";
                            end;
                            ESP.ESP("Bots", model, {
                                Color = NodeColors.Bots;
                                Size = VEC_CHAR;
                                Text = text;
                            });
                        elseif not isBot and showPlayers then
                            seenPlayers[model] = true;
                            self.espPlayers[model] = true;
                            local downed = DataLib:IsCharDowned(v);
                            local text = v.Name or "Player";
                            if v.PrimaryPart and v.PrimaryPart.Parent then
                                text = text .. "\n(" .. tostring(mfloor(Util.Dist(v.PrimaryPart.Position))) .. " studs)";
                            end;
                            local entry = ESP.ESP("Players", model, {
                                Color = downed and YELLOW or NodeColors.Players;
                                Size = VEC_CHAR;
                                Text = text;
                            });
                            if entry and entry.UpdateColor then
                                entry.UpdateColor(downed and YELLOW or ((Config.ESP and Config.ESP.Players and Config.ESP.Players.TextColor) or NodeColors.Players));
                            end;
                        end;
                    end;
                end;
            end;

            if showPlayers then
                for model in next, self.espPlayers do
                    if not seenPlayers[model] then
                        ESP.Remove("Players", model);
                        self.espPlayers[model] = nil;
                    end;
                end;
                ESP.Visible("Players", true);
            end;
            if showBots then
                for model in next, self.espBots do
                    if not seenBots[model] then
                        ESP.Remove("Bots", model);
                        self.espBots[model] = nil;
                    end;
                end;
                ESP.Visible("Bots", true);
            end;
        end;
        GameLib.GetTimerUI = function(self)
            local psg = selff:FindFirstChild("PlayerGui");
            if not psg then return nil, nil, nil; end;
            local gh = psg:FindFirstChild("GameHud");
            local rnd = gh and gh:FindFirstChild("Round");
            local rtWrap = rnd and rnd:FindFirstChild("RoundTimer");
            local rt = rtWrap and rtWrap:FindFirstChild("RoundTimer");
            if rt and rt.Parent then
                return rt, rt:FindFirstChild("Timer"), rt:FindFirstChild("About");
            end;
            local legacy = findPath(psg, "Game", "HUD", "Overlay", "RoundOverlay", "RoundTimer", "IngameRoundTimer");
            if legacy and legacy.Parent then
                return legacy, legacy:FindFirstChild("Timer"), legacy:FindFirstChild("About");
            end;
            return nil, nil, nil;
        end;
        GameLib.ParseTimerText = function(self, timerLabel)
            if not (timerLabel and timerLabel.Text) then return nil; end;
            local min, sec = str.match(timerLabel.Text, "^(%d+):([0-5]?%d)$");
            if not min then return nil; end;
            return (tonumber(min) or 0) * 60 + (tonumber(sec) or 0);
        end;
        GameLib.SetTimer = function(self, show, countUp)
            local container, timerLabel, aboutLabel = self:GetTimerUI();
            if not container then return; end;

            local status, timeVal, roundLen, reversed = DataLib:GetRoundInfo();
            if not show then
                if self.timerClone and self.timerClone.Parent then
                    self.timerClone.Visible = false;
                end;
                if timerLabel then timerLabel.Visible = true; end;
                if aboutLabel and self.savedAboutText then
                    aboutLabel.Text = self.savedAboutText;
                    self.savedAboutText = nil;
                end;
                if status ~= nil and status ~= 1 then
                    container.Visible = false;
                end;
                return;
            end;

            container.Visible = true;
            if not timerLabel then return; end;

            local rawSec = type(timeVal) == "number" and mmax(mfloor(timeVal), 0) or self:ParseTimerText(timerLabel) or 0;
            if countUp then
                if not (self.timerClone and self.timerClone.Parent and self.timerClone.Parent == timerLabel.Parent) then
                    if self.timerClone then pcall(self.timerClone.Destroy, self.timerClone); end;
                    local c = timerLabel:Clone();
                    c.Name = "TTJY_SurviveTimer";
                    c.TextColor3 = RED;
                    c.Parent = timerLabel.Parent;
                    self.timerClone = c;
                end;
                local dispSec = (reversed or status == 1) and rawSec or mmax(roundLen - rawSec, 0);
                self.timerClone.Text = str.format("%d:%02d", mfloor(dispSec / 60), dispSec % 60);
                self.timerClone.Visible = true;
                timerLabel.Visible = false;
                if aboutLabel then
                    if not self.savedAboutText then self.savedAboutText = aboutLabel.Text; end;
                    aboutLabel.Text = (status == 1) and self.savedAboutText or "SURVIVED";
                end;
            else
                if self.timerClone and self.timerClone.Parent then
                    self.timerClone.Visible = false;
                end;
                timerLabel.Text = str.format("%d:%02d", mfloor(rawSec / 60), rawSec % 60);
                timerLabel.Visible = true;
                if aboutLabel then
                    if not self.savedAboutText then self.savedAboutText = aboutLabel.Text; end;
                    aboutLabel.Text = (status == 1) and self.savedAboutText or "ROUND TIME";
                end;
            end;
        end;

        local isAnyAutomation = function()
            return (Config.Ticket and Config.Ticket.AutoCollect == true)
                or (Config.Game and (Config.Game.TeleportToDownedPlayer == true or Config.Game.TeleportToSafeSpot == true));
        end;

        local isAnyESPOrSelfRevive = function()
            return (Config.Ticket and Config.Ticket.ESP == true)
                or (Config.Client and Config.Client.SelfRevive == true)
                or (Config.Game and (Config.Game.ESPPlayers == true or Config.Game.ESPBots == true));
        end;

        CoruTask.New("Timer-Manipulation", function()
            while true do
                local gameCfg = Config.Game;
                if CoruTask.CoreDestroyed or not (gameCfg and gameCfg.ShowRoundTimer) then
                    pcall(GameLib.SetTimer, GameLib, false, false);
                    CoruTask.Close("Timer-Manipulation");
                end;
                local ok, err = pcall(GameLib.SetTimer, GameLib, true, Config.Game and Config.Game.CountUpTimer == true);
                if not ok then warn("[Timer-Manipulation]", err); end;
                twait(0.05);
            end;
        end);

        CoruTask.New("Revive-Aura", function()
            while true do
                local gameCfg = Config.Game;
                if CoruTask.CoreDestroyed or not (gameCfg and gameCfg.ReviveAura) then
                    CoruTask.Close("Revive-Aura");
                end;
                local cs = DataLib.CharacterService;
                if cs and cs.GetCharacters then
                    local ok, err = pcall(GameLib.ReviveAura, GameLib, cs:GetCharacters());
                    if not ok then warn("[Revive-Aura]", err); end;
                end;
                twait(0.1);
            end;
        end);

        CoruTask.New("Shared-Automation", function()
            while true do
                if CoruTask.CoreDestroyed or not isAnyAutomation() then
                    pcall(GameLib.HandleSafeSpot, GameLib, false);
                    CoruTask.Close("Shared-Automation");
                end;

                local ok, err = pcall(function()
                    local cs = DataLib.CharacterService;
                    local chars = cs and cs.GetCharacters and cs:GetCharacters();
                    if Config.Game.TeleportToDownedPlayer and chars then
                        GameLib:TpDowned(chars);
                    end;
                    if Config.Game.TeleportToSafeSpot then
                        GameLib:HandleSafeSpot(true);
                    else
                        GameLib:HandleSafeSpot(false);
                    end;
                    if Config.Ticket.AutoCollect then
                        TicketLib:AutoCollect();
                    end;
                end);
                if not ok then warn("[Shared-Automation]", err); end;
                twait(0.1);
            end;
        end);

        CoruTask.New("Shared-ESP", function()
            while true do
                if CoruTask.CoreDestroyed or not isAnyESPOrSelfRevive() then
                    if not (Config.Ticket and Config.Ticket.ESP) then ESP.Visible("Tickets", false); end;
                    if not (Config.Game and Config.Game.ESPPlayers) then ESP.Visible("Players", false); end;
                    if not (Config.Game and Config.Game.ESPBots) then ESP.Visible("Bots", false); end;
                    CoruTask.Close("Shared-ESP");
                end;

                local ok, err = pcall(function()
                    local cs = DataLib.CharacterService;
                    local chars = cs and cs.GetCharacters and cs:GetCharacters();
                    if Config.Client.SelfRevive and chars then
                        GameLib:SelfRevive(chars);
                    end;
                    if Config.Ticket.ESP then
                        TicketLib:UpdateESP();
                    end;
                    if (Config.Game.ESPPlayers or Config.Game.ESPBots) and chars then
                        GameLib:UpdateESP(chars);
                    end;
                end);
                if not ok then warn("[Shared-ESP]", err); end;
                twait(0.1);
            end;
        end);

        Client:AddOnCharacter(function()
            DataLib:ApplySpeedMultiplier();
            if Config.Client and Config.Client.NoRender then
                DataLib:ApplyNoRender(true);
            end;
        end);

        Client:AddOnCleanup(function()
            GG._EV_Active = false;
            DataLib:ApplyNoRender(false);
            pcall(GameLib.HandleSafeSpot, GameLib, false);
            pcall(GameLib.SetTimer, GameLib, false, false);
            local cs = DataLib.CharacterService;
            local lc = cs and cs.GetLocalCharacter and cs:GetLocalCharacter();
            local ms = lc and lc.Movement and lc.Movement.MoveStats;
            if ms and ms.SpeedChange then
                pcall(ms.SpeedChange, ms, "TTJY_Speed", nil);
            end;
            ESP.Cleanup();
        end);

        local baseClient = Client.AutoData;
        local ClientTabData = {
            {type = "Toggle", EN = "Self Revive", EN2 = "Automatically self-revive when downed.", TH1 = "ชุบตัวเองอัตโนมัติ", TH2 = "ชุบตัวเองอัตโนมัติเมื่อโดนทำให้ล้ม", VN1 = "Tự động hồi sinh", VN2 = "Tự động hồi sinh bản thân khi bị hạ gục.", Bindable = "+", Path = "SelfRevive", Indicator = "Self Revive", Callback = function(state)
                if state then CoruTask.Handle("Shared-ESP"); end;
            end};
            {type = "Toggle", EN = "Allow Holding", EN2 = "Allow holding Spacebar or jump button to keep jumping.", TH1 = "กดกระโดดค้างได้", TH2 = "อนุญาตให้กดปุ่มกระโดดค้างเพื่อกระโดดต่อเนื่อง", VN1 = "Giữ phím nhảy", VN2 = "Cho phép giữ phím Space hoặc nút nhảy để nhảy liên tục.", Path = "AllowHolding", Indicator = "Allow Holding"};
            {type = "Toggle", EN = "No Render", EN2 = "Disable 3D rendering to boost FPS while AFK.", TH1 = "ปิดการ Render", TH2 = "ปิดการเรนเดอร์ 3D เพื่อเพิ่ม FPS ระหว่างฟาร์ม", VN1 = "Tắt kết xuất 3D", VN2 = "Tắt hiển thị 3D để tăng FPS khi treo máy.", Bindable = "+", Path = "NoRender", Indicator = "No Render", Callback = function(state)
                DataLib:ApplyNoRender(state);
            end};
            {type = "Space"};
            {type = "Toggle", EN = baseClient[1].EN, EN2 = baseClient[1].EN2, TH1 = baseClient[1].TH1, TH2 = baseClient[1].TH2, VN1 = "Bản đồ sáng", VN2 = "Làm bản đồ sáng hơn để dễ quan sát.", Bindable = "+", Path = baseClient[1].Path, Indicator = "Full Bright", Callback = baseClient[1].Callback};
            {type = "Toggle", EN = baseClient[2].EN, EN2 = baseClient[2].EN2, TH1 = baseClient[2].TH1, TH2 = baseClient[2].TH2, VN1 = "Tương tác tức thì", VN2 = "Giảm thời gian giữ phím cho ProximityPrompt.", Bindable = "+", Path = baseClient[2].Path, Indicator = "Instant Prompt"};
            {type = "Toggle", EN = baseClient[3].EN, EN2 = baseClient[3].EN2, TH1 = baseClient[3].TH1, TH2 = baseClient[3].TH2, VN1 = "Đi trên không", VN2 = "Tạo bệ vô hình dưới chân để đi trên không.", Bindable = "+", Path = baseClient[3].Path, Indicator = "Float", Callback = baseClient[3].Callback};
            {type = "Toggle", EN = baseClient[4].EN, EN2 = baseClient[4].EN2, TH1 = baseClient[4].TH1, TH2 = baseClient[4].TH2, VN1 = "Đi xuyên tường", VN2 = "Cho phép nhân vật đi xuyên qua tường.", Bindable = "+", Path = baseClient[4].Path, Indicator = "Noclip", Callback = baseClient[4].Callback};
            {type = "Space"};
            {type = "Slider", EN = "Speed Multiplier", EN2 = "Modify Evade movement speed multiplier.", TH1 = "ตัวคูณความเร็ว", TH2 = "ปรับตัวคูณความเร็วในการเคลื่อนที่ของ Evade", VN1 = "Hệ số tốc độ", VN2 = "Điều chỉnh hệ số tốc độ di chuyển trong Evade.", Value = {Min = 1, Max = 5}, Step = 0.1, Path = "SpeedMultiplier", Callback = function()
                DataLib:ApplySpeedMultiplier();
            end};
            {type = "Toggle", EN = "Enable Speed Multiplier", EN2 = "Enable movement speed multiplier modification.", TH1 = "เปิดใช้งานตัวคูณความเร็ว", TH2 = "เปิด/ปิดการปรับความเร็วการเคลื่อนที่", VN1 = "Bật hệ số tốc độ", VN2 = "Bật hoặc tắt chỉnh sửa hệ số tốc độ di chuyển.", Bindable = "+", Path = "EnableSpeedMultiplier", Indicator = "Speed Multiplier", Callback = function()
                DataLib:ApplySpeedMultiplier();
            end};
            {type = "Space"};
            {type = "Slider", EN = baseClient[7].EN, EN2 = baseClient[7].EN2, TH1 = baseClient[7].TH1, TH2 = baseClient[7].TH2, VN1 = "Tốc độ dịch chuyển bước", VN2 = "Thay đổi tốc độ khi bật Teleport Walk.", Value = baseClient[7].Value, Path = baseClient[7].Path};
            {type = "Toggle", EN = baseClient[8].EN, EN2 = baseClient[8].EN2, TH1 = baseClient[8].TH1, TH2 = baseClient[8].TH2, VN1 = "Bật đi bộ dịch chuyển", VN2 = "Di chuyển nhanh bằng cách dịch chuyển liên tục.", Bindable = "+", Path = baseClient[8].Path, Indicator = "Teleport Walk"};
            {type = "Slider", EN = baseClient[9].EN, EN2 = baseClient[9].EN2, TH1 = baseClient[9].TH1, TH2 = baseClient[9].TH2, VN1 = "Lực nhảy", VN2 = "Điều chỉnh lực nhảy của nhân vật.", Value = baseClient[9].Value, Path = baseClient[9].Path, Callback = baseClient[9].Callback};
            {type = "Toggle", EN = baseClient[10].EN, EN2 = baseClient[10].EN2, TH1 = baseClient[10].TH1, TH2 = baseClient[10].TH2, VN1 = "Bật lực nhảy", VN2 = "Bật/tắt tùy chỉnh lực nhảy.", Bindable = "+", Path = baseClient[10].Path, Indicator = "Jump Power", Callback = baseClient[10].Callback};
            {type = "Slider", EN = baseClient[11].EN, EN2 = baseClient[11].EN2, TH1 = baseClient[11].TH1, TH2 = baseClient[11].TH2, VN1 = "Tốc độ bay", VN2 = "Điều chỉnh tốc độ khi bay.", Value = baseClient[11].Value, Path = baseClient[11].Path};
            {type = "Toggle", EN = baseClient[12].EN, EN2 = baseClient[12].EN2, TH1 = baseClient[12].TH1, TH2 = baseClient[12].TH2, VN1 = "Bật chế độ bay", VN2 = "Cho phép nhân vật bay tự do.", Bindable = "+", Path = baseClient[12].Path, Indicator = "Fly", Callback = baseClient[12].Callback};
        };

        local AutoData = {
            Welcome = GG.WelcomeExport();
            Clients = ClientTabData;
            Ticket = {
                {type = "Toggle", EN = "Auto Collect Tickets", EN2 = "Automatically teleport to and collect spawned tickets.", TH1 = "เก็บตั๋วอัตโนมัติ", TH2 = "วาปไปเก็บตั๋วที่เกิดบนแมพอัตโนมัติ", VN1 = "Tự động nhặt vé", VN2 = "Tự động dịch chuyển và nhặt vé xuất hiện trên bản đồ.", Bindable = "+", Path = "AutoCollect", Indicator = "Auto Collect Tickets", Callback = function(state)
                    if state then CoruTask.Handle("Shared-Automation"); end;
                end};
                {type = "Space"};
                {type = "Toggle", EN = "Tickets ESP", EN2 = "Highlight spawned tickets across the map.", TH1 = "ESP ตั๋ว", TH2 = "แสดงตำแหน่งตั๋วทั้งหมดในแมพ", VN1 = "ESP Vé", VN2 = "Đánh dấu tất cả vé đang có trên bản đồ.", Bindable = "+", Path = "ESP", Indicator = "Tickets ESP", Callback = function(state)
                    if state then
                        CoruTask.Handle("Shared-ESP");
                    else
                        ESP.Visible("Tickets", false);
                    end;
                end};
            };
            Game = {
                {type = "Toggle", EN = "Show Round Time", EN2 = "Keep the round timer visible at the top of the screen during rounds.", TH1 = "แสดงเวลารอบ", TH2 = "แสดงเวลาที่เหลือของรอบบนหน้าจอตลอดเวลา", VN1 = "Hiện thời gian vòng", VN2 = "Giữ đồng hồ đếm thời gian hiển thị trên màn hình trong suốt vòng chơi.", Bindable = "+", Path = "ShowRoundTimer", Indicator = "Show Round Time", Callback = function(state)
                    if state then
                        CoruTask.Handle("Timer-Manipulation");
                    else
                        GameLib:SetTimer(false, false);
                    end;
                end};
                {type = "Toggle", EN = "Switch To Survive Time", EN2 = "Display elapsed survival time instead of countdown.", TH1 = "แสดงเวลาที่รอดชีวิต", TH2 = "เปลี่ยนการแสดงเวลาเป็นแบบนับขึ้นตามเวลาที่รอดชีวิต", VN1 = "Chuyển sang thời gian sinh tồn", VN2 = "Hiển thị thời gian đã sống sót thay vì đếm ngược.", Bindable = "+", Path = "CountUpTimer", Indicator = "Survive Time"};
                {type = "Space"};
                {type = "Toggle", EN = "Teleport To Safe Spot", EN2 = "Teleport safely out of the map onto a sky platform.", TH1 = "วาปไปจุดปลอดภัย", TH2 = "วาปออกไปยืนบนแพลตฟอร์มเหนือแมพอย่างปลอดภัย", VN1 = "Dịch chuyển tới chỗ an toàn", VN2 = "Dịch chuyển lên bệ an toàn phía trên bản đồ.", Bindable = "+", Path = "TeleportToSafeSpot", Indicator = "Safe Spot", Callback = function(state)
                    if state then
                        CoruTask.Handle("Shared-Automation");
                    else
                        GameLib:HandleSafeSpot(false);
                    end;
                end};
                {type = "Toggle", EN = "Teleport To Downed Player", EN2 = "Teleport to downed players automatically.", TH1 = "วาปไปหาผู้เล่นที่ล้ม", TH2 = "วาปไปยังตำแหน่งของผู้เล่นที่กำลังล้ม", VN1 = "Dịch chuyển tới người gục", VN2 = "Tự động dịch chuyển tới người chơi đang bị hạ gục.", Bindable = "+", Path = "TeleportToDownedPlayer", Indicator = "TP Downed", Callback = function(state)
                    if state then CoruTask.Handle("Shared-Automation"); end;
                end};
                {type = "Space"};
                {type = "Slider", EN = "Revive Time", EN2 = "Modify revive duration (1.2s - 1.5s).", TH1 = "ระยะเวลาในการชุบ", TH2 = "ปรับเวลาในการชุบผู้เล่นที่ล้ม", VN1 = "Thời gian hồi sinh", VN2 = "Điều chỉnh thời gian hồi sinh đồng đội (1.2s - 1.5s).", Value = {Min = 1.2, Max = 1.5}, Step = 0.01, Path = "ReviveTime"};
                {type = "Toggle", EN = "Revive Aura", EN2 = "Automatically revive nearby downed players without holding interact.", TH1 = "ออร่าชุบชีวิต", TH2 = "ชุบผู้เล่นที่ล้มรอบๆ ตัวอัตโนมัติ", VN1 = "Hào quang hồi sinh", VN2 = "Tự động hồi sinh đồng đội bị gục ở gần.", Bindable = "+", Path = "ReviveAura", Indicator = "Revive Aura", Callback = function(state)
                    if state then CoruTask.Handle("Revive-Aura"); end;
                end};
                {type = "Space"};
                {type = "Toggle", EN = "ESP Players", EN2 = "Highlight players and downed teammates with distance.", TH1 = "ESP ผู้เล่น", TH2 = "แสดงกรอบผู้เล่น สถานะล้ม และระยะห่าง", VN1 = "ESP Người chơi", VN2 = "Đánh dấu người chơi, trạng thái gục và khoảng cách.", Bindable = "+", Path = "ESPPlayers", Indicator = "ESP Players", Callback = function(state)
                    if state then
                        CoruTask.Handle("Shared-ESP");
                    else
                        ESP.Visible("Players", false);
                    end;
                end};
                {type = "Toggle", EN = "ESP Bots", EN2 = "Highlight Nextbots and show their distance.", TH1 = "ESP บอท", TH2 = "แสดงตำแหน่งของ Nextbots พร้อมระยะห่าง", VN1 = "ESP Bot", VN2 = "Đánh dấu các Nextbot kèm khoảng cách.", Bindable = "+", Path = "ESPBots", Indicator = "ESP Bots", Callback = function(state)
                    if state then
                        CoruTask.Handle("Shared-ESP");
                    else
                        ESP.Visible("Bots", false);
                    end;
                end};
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
            ESP = {
                {Title = "Global ESP", EN = "Global ESP", TH1 = "ตั้งค่า ESP ทั่วไป", VN1 = "Cài đặt ESP chung", Open = true, dat = {
                    {type = "Dropdown", EN = "ESP Mode", EN2 = "Change global ESP rendering mode.", TH1 = "โหมด ESP", TH2 = "เปลี่ยนรูปแบบการแสดงผล ESP", VN1 = "Chế độ ESP", VN2 = "Thay đổi chế độ hiển thị ESP chung.", Values = {"Box", "Highlight", "2D"}, Path = "Mode", Callback = function(mode)
                        if Config.Loader then Config.Loader.ESPMode = mode; end;
                        ESP.Method(mode);
                    end};
                }};
            };
            ESPCustom = {
                {Title = "Tickets", EN = "Tickets", TH1 = "ตั๋ว",        VN1 = "Vé",         Class = "Tickets", Pointer = "ESP", TextPath = "Tickets/ShowText", SizePath = "Tickets/TextSize", ScalePath = "Tickets/TextScale", ColorPath = "Tickets/TextColor", DefaultColor = NodeColors.Tickets, Open = true};
                {Title = "Players", EN = "Players", TH1 = "ผู้เล่น",     VN1 = "Người chơi", Class = "Players", Pointer = "ESP", TextPath = "Players/ShowText", SizePath = "Players/TextSize", ScalePath = "Players/TextScale", ColorPath = "Players/TextColor", DefaultColor = NodeColors.Players, Open = false};
                {Title = "Bots",    EN = "Bots",    TH1 = "บอท",         VN1 = "Bot",        Class = "Bots",    Pointer = "ESP", TextPath = "Bots/ShowText",    SizePath = "Bots/TextSize",    ScalePath = "Bots/TextScale",    ColorPath = "Bots/TextColor",    DefaultColor = NodeColors.Bots,    Open = false};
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

            Client:InitConfig();
            if Config.Client.SelfRevive == nil then Config.Client.SelfRevive = false; end;
            if Config.Client.AllowHolding == nil then Config.Client.AllowHolding = false; end;
            if Config.Client.NoRender == nil then Config.Client.NoRender = false; end;
            if Config.Client.SpeedMultiplier == nil then Config.Client.SpeedMultiplier = 1; end;
            Config.Client.SpeedMultiplier = mclamp(Config.Client.SpeedMultiplier, 1, 5);
            if Config.Client.EnableSpeedMultiplier == nil then Config.Client.EnableSpeedMultiplier = false; end;

            Config.Ticket = Config.Ticket or {};
            if Config.Ticket.AutoCollect == nil then Config.Ticket.AutoCollect = false; end;
            if Config.Ticket.ESP == nil then Config.Ticket.ESP = false; end;

            Config.Game = Config.Game or {};
            if Config.Game.ShowRoundTimer == nil then Config.Game.ShowRoundTimer = false; end;
            if Config.Game.CountUpTimer == nil then Config.Game.CountUpTimer = false; end;
            if Config.Game.TeleportToSafeSpot == nil then Config.Game.TeleportToSafeSpot = false; end;
            if Config.Game.TeleportToDownedPlayer == nil then Config.Game.TeleportToDownedPlayer = false; end;
            if Config.Game.ReviveTime == nil then Config.Game.ReviveTime = 1.5; end;
            Config.Game.ReviveTime = mclamp(Config.Game.ReviveTime, 1.2, 1.5);
            if Config.Game.ReviveAura == nil then Config.Game.ReviveAura = false; end;
            if Config.Game.ESPPlayers == nil then Config.Game.ESPPlayers = false; end;
            if Config.Game.ESPBots == nil then Config.Game.ESPBots = false; end;

            Config.ESP = Config.ESP or {};
            if Config.ESP.Mode == nil then Config.ESP.Mode = (Config.Loader and Config.Loader.ESPMode) or "Box"; end;
            ESP:InitConfig(AutoData.ESPCustom);
            ESP.Method(Config.ESP.Mode);
        end;

        local LSecureUI = function()
            Windy = WindyLib(); GG.Windy = Windy;
            Windy:SetAttachRoot(Config);

            Window = Windy:CreateWindow({
                Title = "Evade";
                Author = "-# TTJYStudioERA@3647333358#1.0 #-";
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
                VMain = Window:Section({Title = "Evade", Icon = "layers", Opened = true});
                LastDiv = Window:Divider();
                VSettings = Window:Section({Title = "Settings", Icon = "layers", Opened = false});
            };

            local VClients = {
                Client = Tabs.VClients:Tab({Title = "Client", Icon = "user"});
            };

            local VMain = {
                Ticket = Tabs.VMain:Tab({Title = "Ticket", Icon = "ticket"});
                Game = Tabs.VMain:Tab({Title = "Game", Icon = "gamepad-2"});
            };

            local VSettings = {
                CoreBHVR = Tabs.VSettings:Tab({Title = "Core Settings", Icon = "settings", IconColor = Color3.fromHex("#ff003c")});
                ESPBHVR = Tabs.VSettings:Tab({Title = "ESP Settings", Icon = "settings", IconColor = Color3.fromHex("#001aff")});
                UIBHVR = Tabs.VSettings:Tab({Title = "UI Settings", Icon = "settings", IconColor = Color3.fromHex("#00ff00")});
                WebhookBHVR = Tabs.VSettings:Tab({Title = "Webhook Settings", Icon = "settings", IconColor = Color3.fromHex("#8400ff")});
            };

            Windy:CreateComponent(Tabs.Welcome, AutoData.Welcome);
            Windy:CreateComponent(VClients.Client, AutoData.Clients, "Client");
            Windy:CreateComponent(VMain.Ticket, AutoData.Ticket, "Ticket");
            Windy:CreateComponent(VMain.Game, AutoData.Game, "Game");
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
            DataLib:Init();
            TicketLib:Init();
            GameLib:Init();
            Client:Start(Windy);
            DataLib:ApplySpeedMultiplier();
            if Config.Client.NoRender then
                DataLib:ApplyNoRender(true);
            end;
            if Config.Game.ShowRoundTimer then
                CoruTask.Handle("Timer-Manipulation");
            end;
            if Config.Game.ReviveAura then
                CoruTask.Handle("Revive-Aura");
            end;
            if isAnyAutomation() then
                CoruTask.Handle("Shared-Automation");
            end;
            if isAnyESPOrSelfRevive() then
                CoruTask.Handle("Shared-ESP");
            end;

            if GG.LoadingSignal then
                GG.LoadingSignal:Fire(100);
            end;
        end;

        GG.LSecureLoad = LSecureLoad;
        return LSecureLoad;
    end;
};
