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
local tdelay = task.delay;
local tsort = table.sort;
local tinsert = table.insert;
local tclear = table.clear;
local tfind = table.find;
local mfloor = math.floor;
local mabs = math.abs;
local mclamp = math.clamp;
local mhuge = math.huge;
local osclock = os.clock;
local Instancen = Instance.new;
local V3 = Vector3.new;
local CF = CFrame.new;
local fromRGB = Color3.fromRGB;

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Workspace = game:GetService("Workspace");
local TextChatService = game:GetService("TextChatService");
local VirtualInputManager = game:GetService("VirtualInputManager");

local NOS_KEY_MAP = {
    W = Enum.KeyCode.W;
    A = Enum.KeyCode.A;
    S = Enum.KeyCode.S;
    D = Enum.KeyCode.D;
    ["↑"] = Enum.KeyCode.W;
    ["←"] = Enum.KeyCode.A;
    ["↓"] = Enum.KeyCode.S;
    ["→"] = Enum.KeyCode.D;
};

local IsA = game.IsA;
local GetPlayers = Players.GetPlayers;
local GetChildren = game.GetChildren;
local GetDescendants = game.GetDescendants;
local WaitForChild = game.WaitForChild;
local FindFirstChild = game.FindFirstChild;
local FindFirstChildOfClass = game.FindFirstChildOfClass;
local FindFirstChildWhichIsA = game.FindFirstChildWhichIsA;
local IsDescendantOf = game.IsDescendantOf;
local GetAttribute = game.GetAttribute;

local BLOCK_DIST = 11;
local ITEM_GRAB_DIST = 20;
local MAX_GEARS = 5;
local GHOST_Y_OFFSET = -10;
local GEN_SOLVE_MAX_STEPS = 40000;
local SPIKE_SMALL_SIZE = V3(11, 3.5, 3.5);
local SPIKE_NORMAL_SIZE = V3(11, 5, 5);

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

local solveFlowBoard = function(size, pairsList)
    local total = size * size;
    if size <= 0 or type(pairsList) ~= "table" or #pairsList == 0 then return nil; end;

    local adj = {};
    for idx = 1, total do
        local r = (idx - 1) // size + 1;
        local c = (idx - 1) % size + 1;
        local nb = {};
        if r > 1 then tinsert(nb, idx - size); end;
        if r < size then tinsert(nb, idx + size); end;
        if c > 1 then tinsert(nb, idx - 1); end;
        if c < size then tinsert(nb, idx + 1); end;
        adj[idx] = nb;
    end;

    local order = {};
    for i = 1, #pairsList do
        local p = pairsList[i];
        local r1, c1 = (p[1] - 1) // size + 1, (p[1] - 1) % size + 1;
        local r2, c2 = (p[2] - 1) // size + 1, (p[2] - 1) % size + 1;
        tinsert(order, {id = i, s = p[1], e = p[2], d = mabs(r1 - r2) + mabs(c1 - c2)});
    end;
    tsort(order, function(a, b) return a.d < b.d; end);

    local grid = {};
    local endpoints = {};
    for i = 1, #pairsList do
        local p = pairsList[i];
        endpoints[p[1]] = i;
        endpoints[p[2]] = i;
        grid[p[1]] = i;
        grid[p[2]] = i;
    end;

    local paths = {};
    local steps = 0;
    local visited = {};
    local queue = {};

    local canReach = function(src, dst, pairId)
        tclear(visited);
        tclear(queue);
        visited[src] = true;
        queue[1] = src;
        local head = 1;
        while head <= #queue do
            local cur = queue[head];
            head = head + 1;
            local nb = adj[cur];
            for i = 1, #nb do
                local nxt = nb[i];
                if nxt == dst then return true; end;
                if not visited[nxt] and (grid[nxt] == nil or endpoints[nxt] == pairId) then
                    visited[nxt] = true;
                    tinsert(queue, nxt);
                end;
            end;
        end;
        return false;
    end;

    local checkRemaining = function(fromIdx, curPos)
        for m = fromIdx, #order do
            local item = order[m];
            local s = (m == fromIdx) and curPos or item.s;
            if not canReach(s, item.e, item.id) then
                return false;
            end;
        end;
        return true;
    end;

    local dfs;
    dfs = function(k, cur, path)
        steps = steps + 1;
        if steps > GEN_SOLVE_MAX_STEPS then return false; end;

        local item = order[k];
        local target = item.e;
        local nb = adj[cur];

        for i = 1, #nb do
            if nb[i] == target then
                tinsert(path, target);
                paths[item.id] = path;
                if k == #order then return true; end;
                local nxtItem = order[k + 1];
                if checkRemaining(k + 1, nxtItem.s) then
                    if dfs(k + 1, nxtItem.s, {nxtItem.s}) then return true; end;
                end;
                paths[item.id] = nil;
                path[#path] = nil;
                break;
            end;
        end;

        local tr = (target - 1) // size + 1;
        local tc = (target - 1) % size + 1;
        local cands = {};
        for i = 1, #nb do
            local nxt = nb[i];
            if grid[nxt] == nil then
                local nr = (nxt - 1) // size + 1;
                local nc = (nxt - 1) % size + 1;
                tinsert(cands, {cell = nxt, d = mabs(nr - tr) + mabs(nc - tc)});
            end;
        end;
        tsort(cands, function(a, b) return a.d < b.d; end);

        for i = 1, #cands do
            local nxt = cands[i].cell;
            grid[nxt] = item.id;
            tinsert(path, nxt);
            if checkRemaining(k, nxt) then
                if dfs(k, nxt, path) then return true; end;
            end;
            path[#path] = nil;
            grid[nxt] = nil;
            if steps > GEN_SOLVE_MAX_STEPS then return false; end;
        end;

        return false;
    end;

    local first = order[1];
    if dfs(1, first.s, {first.s}) then
        return paths;
    end;
    return nil;
end;

local solveConnectBoard = function(blobs)
    if type(blobs) ~= "table" or #blobs == 0 then return nil; end;
    local seen = {};
    local sol = {};
    for i = 1, #blobs do
        local col = blobs[i];
        if not seen[col] then
            seen[col] = i;
        else
            tinsert(sol, {seen[col], i});
        end;
    end;
    if #sol ~= (#blobs // 2) then return nil; end;
    return sol;
end;

local getMinigameStart = function(mod)
    if type(mod) ~= "table" then return nil; end;
    if type(mod.Start) == "function" then return mod.Start; end;
    for k, v in pairs(mod) do
        if tostring(k) == "MinigameKey(ClassValues)" and type(v) == "table" and type(v.Start) == "function" then
            return v.Start;
        end;
    end;
    return nil;
end;

return {
    Version = "TTJYStudioERA@6331902150#1.0";
    Function = function(...)
        local CoruLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Coru.lua", "Coru.lua", "TTJYStudioERA@Coru#1.1");
        local ClientLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/Client.lua", "Client.lua", "TTJYStudioERA@Client#1.1");
        local ESPLib = LoadWithVersion(HTTPSBASE .. GITBASE2 .. "APIs/ESP.lua", "ESP.lua", "TTJYStudioERA@ESP#1.1");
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
        local hookfn = hookfunction or replaceclosure or hookfunc;

        local VoidPart = Instancen("Part");
        VoidPart.Anchored = true;
        VoidPart.CanCollide = false;
        VoidPart.Transparency = 1;
        VoidPart.Size = V3(1, 1, 1);

        local VEC2 = V3(2, 2, 2);
        local VECP = V3(2, 3, 2);
        local VECGEN = V3(7, 4, 4);
        local RED = fromRGB(255, 0, 0);
        local GREEN = fromRGB(0, 255, 0);
        local PURPLE = fromRGB(255, 0, 255);
        local WHITE = fromRGB(255, 255, 255);
        local ORANGE = fromRGB(255, 165, 0);
        local CYAN = fromRGB(0, 220, 255);

        local NodeColors = {
            Generators = GREEN;
            Medkit = PURPLE;
            BloxyCola = ORANGE;
            Items = CYAN;
            Killers = RED;
            Survivors = GREEN;
        };

        local NetworkRef = nil;
        local SprintingRef = nil;
        local ReplicateRef = nil;
        local GeneratorBinderRef = nil;
        local MapFolder = nil;
        local CurrentMap = nil;
        local MapBounds = nil;
        local KillerOnly = nil;
        local KillerDoors = nil;
        local KillerWallNew = nil;
        local JTrail = nil;
        local JFoot = nil;
        local KillersFolder = nil;
        local SurvivorsFolder = nil;
        local HiddenWallParents = {};
        local hooksInstalled = false;
        local activeAzureQTE = nil;
        local activeAzureLast = 0;
        local runtimeConns = {};
        local hookedKillers = {};
        local TrackedESP = {
            Generators = {};
            Medkit = {};
            BloxyCola = {};
            Items = {};
            Gears = {};
            Killers = {};
            Survivors = {};
        };

        local syncESPClass = function(cls, validMap, visible, allowText)
            local tracked = TrackedESP[cls];
            if not tracked then return; end;
            for obj in next, tracked do
                if not validMap[obj] then
                    tracked[obj] = nil;
                    ESP.Remove(cls, obj);
                end;
            end;
            for obj, cfg in next, validMap do
                tracked[obj] = true;
                local espObj = ESP.ESP(cls, obj, cfg);
                if espObj and cfg.Text then
                    if espObj.Label then espObj.Label.Text = cfg.Text; end;
                    if espObj.DrawingLabel then espObj.DrawingLabel.Text = cfg.Text; end;
                end;
            end;
            ESP.Visible(cls, visible == true, allowText);
        end;

        local clearMapESP = function()
            syncESPClass("Generators", {}, false);
            syncESPClass("Medkit", {}, false);
            syncESPClass("BloxyCola", {}, false);
            syncESPClass("Items", {}, false);
            syncESPClass("Gears", {}, false);
        end;

        local isFixingGenerator = function()
            local pg = FindFirstChild(selff, "PlayerGui");
            if pg and FindFirstChild(pg, "PuzzleUI") then return true; end;
            local char = Client.Char;
            local smp = char and FindFirstChild(char, "SpeedMultipliers");
            if smp and FindFirstChild(smp, "FixingGenerator") then return true; end;
            if GeneratorBinderRef and GeneratorBinderRef.FromInstance then
                local gens = CurrentMap and CurrentMap.Parent and GetChildren(CurrentMap) or {};
                for i = 1, #gens do
                    local g = gens[i];
                    if g.Name == "Generator" then
                        local bi = GeneratorBinderRef:FromInstance(g);
                        if bi and bi.__sitting then return true; end;
                    end;
                end;
            end;
            return false;
        end;

        local getCam = function()
            return Workspace.CurrentCamera;
        end;

        local directTp = function(cf)
            local char = Client.Char;
            local root = Client.Root;
            if char and char.Parent then
                char:PivotTo(cf);
            elseif root and root.Parent then
                root.CFrame = cf;
            end;
        end;

        local distTo = function(pos)
            local root = Client.Root;
            if not (root and root.Parent) then return mhuge; end;
            return (root.Position - pos).Magnitude;
        end;

        local applyStamina = function()
            if not SprintingRef then return; end;
            local inf = Config.Client and Config.Client.InfiniteStamina;
            SprintingRef.StaminaLossDisabled = inf == true;
            if inf then
                SprintingRef.StaminaLoss = 0;
            end;
            if Config.Client and Config.Client.EnableSprintSpeed then
                local spd = Config.Client.SprintSpeed or 26;
                SprintingRef.SprintSpeed = spd;
                if SprintingRef.AddSprintSpeedMultiplier then
                    SprintingRef.CurrentSprintSpeed = spd;
                end;
            end;
        end;

        local applyNoRender = function(state)
            RunService:Set3dRenderingEnabled(not state);
            local cam = getCam();
            if cam then
                cam.CameraSubject = state and VoidPart or Client.Hum;
            end;
        end;

        local setParentToggle = function(obj, hide, originalParent)
            if not obj then return; end;
            local target = hide and nil or originalParent;
            if obj.Parent ~= target then
                pcall(function() obj.Parent = target; end);
            end;
        end;

        local getGenerators = function()
            local list = {};
            if not (CurrentMap and CurrentMap.Parent) then return list; end;
            local chs = GetChildren(CurrentMap);
            for i = 1, #chs do
                local v = chs[i];
                if v.Parent and v.Name == "Generator" and IsA(v, "Model") and FindFirstChild(v, "Main") then
                    tinsert(list, v);
                end;
            end;
            return list;
        end;

        local PUZZLE_LABELS = {
            FlowServerMinigame = "Flow";
            ConnectServerMinigame = "Connect";
            LockServerMinigame = "Lock";
            GearServerMinigame = "Gear";
        };

        local getGeneratorInfo = function(gen)
            local counter, maxCounter, completed = 0, 5, false;
            if GeneratorBinderRef and GeneratorBinderRef.FromInstance then
                local okBI, inst = pcall(GeneratorBinderRef.FromInstance, GeneratorBinderRef, gen);
                local props = okBI and inst and inst.Network and inst.Network.Properties;
                if props then
                    counter = props:Get("Counter") or 0;
                    maxCounter = props:Get("MaxCounter") or 5;
                    completed = props:Get("Completed") == true;
                end;
            else
                local prog = FindFirstChild(gen, "Progress");
                if prog then
                    counter = mfloor(prog.Value);
                    maxCounter = 100;
                    completed = prog.Value >= 100;
                end;
            end;
            local pct = (maxCounter > 0) and mclamp(mfloor((counter / maxCounter) * 100), 0, 100) or 0;
            if completed then pct = 100; end;
            local puzAttr = GetAttribute(gen, "Puzzle");
            local puzName = PUZZLE_LABELS[puzAttr] or puzAttr;
            return {
                counter = counter;
                maxCounter = maxCounter;
                completed = completed;
                pct = pct;
                puzzle = puzName;
            };
        end;

        local getItems = function()
            local list, seen = {}, {};
            local scan = function(container)
                if not (container and container.Parent) then return; end;
                local chs = GetChildren(container);
                for i = 1, #chs do
                    local v = chs[i];
                    if v.Parent and not seen[v] and FindFirstChild(v, "ItemRoot") then
                        seen[v] = true;
                        tinsert(list, v);
                    end;
                end;
            end;
            scan(MapFolder);
            scan(CurrentMap);
            return list;
        end;

        local getGears = function()
            local list = {};
            local rootFolder = (MapFolder and MapFolder.Parent) and MapFolder or ((CurrentMap and CurrentMap.Parent) and CurrentMap or nil);
            if not rootFolder then return list; end;
            local desc = GetDescendants(rootFolder);
            for i = 1, #desc do
                local v = desc[i];
                if v.Parent and v.Name == "Gear" and IsA(v, "Model") and FindFirstChild(v, "Root") then
                    tinsert(list, v);
                end;
            end;
            return list;
        end;

        local adjustSpikes = function(small)
            if not (MapFolder and MapFolder.Parent) then return; end;
            local desc = GetDescendants(MapFolder);
            local targetSize = small and SPIKE_SMALL_SIZE or SPIKE_NORMAL_SIZE;
            for i = 1, #desc do
                local v = desc[i];
                if v.Parent and v.Name == "SpikeCollision" and IsA(v, "BasePart") then
                    if v.Size ~= targetSize then
                        v.Size = targetSize;
                        v.Shape = Enum.PartType.Cylinder;
                    end;
                end;
            end;
        end;

        local WALL_NAMES = {
            KillerOnly = true;
            KillerDoors = true;
            ["Killer Doors"] = true;
            KillerWallNew = true;
            NewKillerDoors = true;
        };

        local applyKillerWalls = function(hide)
            if not hide then
                for obj, origParent in next, HiddenWallParents do
                    if obj and origParent and origParent.Parent and IsDescendantOf(origParent, Workspace) then
                        if obj.Parent ~= origParent then
                            pcall(function() obj.Parent = origParent; end);
                        end;
                    end;
                    HiddenWallParents[obj] = nil;
                end;
                return;
            end;

            for obj, origParent in next, HiddenWallParents do
                if not (obj and origParent and origParent.Parent and IsDescendantOf(origParent, Workspace)) then
                    HiddenWallParents[obj] = nil;
                end;
            end;

            local mapModel = (CurrentMap and CurrentMap.Parent) and CurrentMap or (MapFolder and MapFolder.Parent and FindFirstChild(MapFolder, "Map"));
            if not (mapModel and mapModel.Parent) then return; end;
            CurrentMap = mapModel;

            local targets = {};
            local mChs = GetChildren(mapModel);
            for i = 1, #mChs do
                local v = mChs[i];
                if WALL_NAMES[v.Name] then
                    tinsert(targets, v);
                elseif v.Name == "MapBoundaries" then
                    MapBounds = v;
                    local bDesc = GetDescendants(v);
                    for j = 1, #bDesc do
                        local d = bDesc[j];
                        if d.Name == "KillerOnly" or d.Name == "KillerDoors" or d.Name == "Killer Doors" then
                            local dp = d.Parent;
                            if dp and not (dp.Name == "KillerOnly" or dp.Name == "KillerDoors" or dp.Name == "Killer Doors") then
                                tinsert(targets, d);
                            end;
                        end;
                    end;
                end;
            end;

            for i = 1, #targets do
                local obj = targets[i];
                if obj and obj.Parent ~= nil then
                    if not HiddenWallParents[obj] then
                        HiddenWallParents[obj] = obj.Parent;
                    end;
                    pcall(function() obj.Parent = nil; end);
                end;
            end;
        end;

        local scanMapBoundaries = function(mapModel)
            CurrentMap = mapModel;
            MapBounds = FindFirstChild(mapModel, "MapBoundaries");
            KillerOnly = MapBounds and FindFirstChild(MapBounds, "KillerOnly");
            KillerDoors = MapBounds and (FindFirstChild(MapBounds, "KillerDoors") or FindFirstChild(MapBounds, "Killer Doors"));
            KillerWallNew = FindFirstChild(mapModel, "KillerWallNew") or FindFirstChild(mapModel, "NewKillerDoors");
            local hookBounds = function(bounds)
                if not bounds then return; end;
                KillerOnly = FindFirstChild(bounds, "KillerOnly") or KillerOnly;
                KillerDoors = FindFirstChild(bounds, "KillerDoors") or FindFirstChild(bounds, "Killer Doors") or KillerDoors;
                bounds.ChildAdded:Connect(function(v)
                    if v.Name == "KillerOnly" then
                        KillerOnly = v;
                    elseif v.Name == "KillerDoors" or v.Name == "Killer Doors" then
                        KillerDoors = v;
                    end;
                    if Config.Survivor and Config.Survivor.RemoveKillerWalls then
                        applyKillerWalls(true);
                    end;
                end);
            end;
            hookBounds(MapBounds);
            mapModel.ChildAdded:Connect(function(v)
                if v.Name == "KillerWallNew" or v.Name == "NewKillerDoors" then
                    KillerWallNew = v;
                elseif v.Name == "MapBoundaries" then
                    MapBounds = v;
                    hookBounds(v);
                end;
                if Config.Survivor and Config.Survivor.RemoveKillerWalls then
                    applyKillerWalls(true);
                end;
            end);
            if Config.Survivor and Config.Survivor.RemoveKillerWalls then
                applyKillerWalls(true);
            end;
            if MapFolder then
                local chs = GetChildren(MapFolder);
                for i = 1, #chs do
                    local v = chs[i];
                    if v.Parent then
                        if str.find(v.Name, "JohnDoeTrail") then
                            JTrail = v;
                        elseif str.find(v.Name, "Shadows") then
                            JFoot = v;
                        end;
                    end;
                end;
            end;
        end;

        local hookKiller = function(v)
            if not v or v == Client.Char or hookedKillers[v] then return; end;
            hookedKillers[v] = true;
            tspawn(function()
                local hum = WaitForChild(v, "Humanoid", 15);
                local hrp = WaitForChild(v, "HumanoidRootPart", 15);
                local animator = hum and WaitForChild(hum, "Animator", 15);
                if not (animator and hrp) then return; end;
                animator.AnimationPlayed:Connect(function(track)
                    if CoruTask.CoreDestroyed or not (Config.Characters and Config.Characters.Guest1337 and Config.Characters.Guest1337.AutoBlock) then return; end;
                    if track.Priority == Enum.AnimationPriority.Action and distTo(hrp.Position) < BLOCK_DIST then
                        if NetworkRef and NetworkRef.FireServerConnection then
                            NetworkRef:FireServerConnection("UseActorAbility", "REMOTE_EVENT", "Block");
                        end;
                    end;
                end);
            end);
        end;

        local setupCharacterHooks = function(char)
            local smp = WaitForChild(char, "SpeedMultipliers", 15);
            local hum = WaitForChild(char, "Humanoid", 15);
            local hrp = WaitForChild(char, "HumanoidRootPart", 15);
            if not (hum and hrp) then return; end;

            char:GetAttributeChangedSignal("TimesHit"):Connect(function()
                if CoruTask.CoreDestroyed or not (Config.Characters and Config.Characters.Guest1337 and Config.Characters.Guest1337.AutoPunch) then return; end;
                if not (smp and FindFirstChild(smp, "GuestBlocking")) then return; end;
                if not GetAttribute(hum, "Overheal") then return; end;

                tdelay(0.3, function()
                    if NetworkRef and NetworkRef.FireServerConnection then
                        NetworkRef:FireServerConnection("UseActorAbility", "REMOTE_EVENT", "Punch");
                    end;
                end);

                local targetPart = nil;
                if KillersFolder then
                    local chs = GetChildren(KillersFolder);
                    for i = 1, #chs do
                        local k = chs[i];
                        if k.Parent and not Players:GetPlayerFromCharacter(k) then
                            targetPart = FindFirstChild(k, "QueryHitbox") or FindFirstChild(k, "HumanoidRootPart");
                            if targetPart then break; end;
                        end;
                    end;
                end;
                if not targetPart then return; end;

                local conn;
                conn = RunService.RenderStepped:Connect(function()
                    if not targetPart.Parent or not char.Parent or CoruTask.CoreDestroyed or not (Config.Characters and Config.Characters.Guest1337 and Config.Characters.Guest1337.AutoPunch) then
                        if conn then conn:Disconnect(); conn = nil; end;
                        return;
                    end;
                    local pos = targetPart.Position;
                    local myPos = hrp.Position;
                    local lookCF = CF(myPos, V3(pos.X, myPos.Y, pos.Z));
                    char:PivotTo(lookCF);
                    hrp.AssemblyLinearVelocity = lookCF.LookVector * 32;
                    if smp and not FindFirstChild(smp, "PunchAbility") then
                        if conn then conn:Disconnect(); conn = nil; end;
                    end;
                end);
            end);

            hrp.ChildAdded:Connect(function(v)
                local ckCfg = Config.Characters and Config.Characters.Coolkidd;
                if CoruTask.CoreDestroyed or not (ckCfg and ckCfg.DashMod) then return; end;
                if v.Name ~= "LinearVelocity" or not IsA(v, "LinearVelocity") then return; end;
                local dashPower = ckCfg.DashPower or 1.5;
                local originalDir = v.LineDirection;
                v.LineDirection = V3(0, 0, 0);
                v:GetPropertyChangedSignal("LineVelocity"):Connect(function()
                    local liveCk = Config.Characters and Config.Characters.Coolkidd;
                    if not (liveCk and liveCk.DashMod) then return; end;
                    if v.LineVelocity > 99 then return; end;
                    v.LineVelocity = v.LineVelocity * dashPower;
                end);
                v.LineVelocity = v.LineVelocity * dashPower;

                local conn;
                conn = RunService.RenderStepped:Connect(function()
                    local liveCk = Config.Characters and Config.Characters.Coolkidd;
                    if not v.Parent or CoruTask.CoreDestroyed or not (liveCk and liveCk.DashMod) then
                        if conn then conn:Disconnect(); conn = nil; end;
                        return;
                    end;
                    if hum.Parent then
                        local dir = hum.MoveDirection;
                        v.LineDirection = (dir.Magnitude > 0) and dir.Unit or originalDir;
                    end;
                end);
            end);
        end;

        local installHooks = function()
            if hooksInstalled then return; end;
            hooksInstalled = true;
            local HookBus = GG._ForsakenHooks;
            if type(HookBus) ~= "table" then
                HookBus = {};
                GG._ForsakenHooks = HookBus;
            end;
            tspawn(function()
                local modules = WaitForChild(ReplicatedStorage, "Modules", 15);
                local netFolder = modules and FindFirstChild(modules, "Network");
                local netMod = netFolder and FindFirstChild(netFolder, "Network");
                if netMod then
                    local ok, mod = pcall(require, netMod);
                    if ok and mod then NetworkRef = mod; end;
                end;

                local systems = WaitForChild(ReplicatedStorage, "Systems", 15);
                local charSys = systems and FindFirstChild(systems, "Character");
                local charGame = charSys and FindFirstChild(charSys, "Game");
                local sprMod = charGame and FindFirstChild(charGame, "Sprinting");
                if sprMod then
                    local ok, mod = pcall(require, sprMod);
                    if ok and mod then SprintingRef = mod; end;
                end;

                if filtergc then
                    local ok, rep = pcall(filtergc, "table", {Keys = {"Serialize", "Start"}}, true);
                    if ok and type(rep) == "table" and type(rep.Serialize) == "function" then
                        ReplicateRef = rep;
                        if hookfn then
                            if HookBus.SerializeTarget ~= rep.Serialize then
                                HookBus.SerializeTarget = rep.Serialize;
                                local oldSer;
                                oldSer = hookfn(rep.Serialize, function(...)
                                    local cb = HookBus.OnGhostSerialize;
                                    if cb then
                                        return cb(oldSer, ...);
                                    end;
                                    return oldSer(...);
                                end);
                            end;
                            HookBus.OnGhostSerialize = function(orig, ...)
                                local root = Client.Root;
                                if CoruTask.CoreDestroyed or not (root and root.Parent) or not (Config.Client and Config.Client.Ghost) then
                                    return orig(...);
                                end;
                                local args = {...};
                                if typeof(args[1]) == "CFrame" and typeof(args[2]) == "Vector3" and args[3] == nil then
                                    local pos = root.CFrame;
                                    args[1] = CF(pos.X, pos.Y + GHOST_Y_OFFSET, pos.Z);
                                    return orig(unpack(args));
                                end;
                                return orig(...);
                            end;
                        end;
                    end;
                end;

                local playerSys = systems and FindFirstChild(systems, "Player");
                local pGame = playerSys and FindFirstChild(playerSys, "Game");
                local genFolder = pGame and FindFirstChild(pGame, "Generators");
                local genBinderMod = genFolder and FindFirstChild(genFolder, "GeneratorClientBinder");
                if genBinderMod then
                    local okGB, gb = pcall(require, genBinderMod);
                    if okGB and gb then GeneratorBinderRef = gb; end;
                end;

                local mgFolder = pGame and FindFirstChild(pGame, "Minigames");
                local flowMod = mgFolder and FindFirstChild(mgFolder, "FlowClientMinigame");
                if flowMod and hookfn then
                    local ok, flow = pcall(require, flowMod);
                    local startFn = ok and getMinigameStart(flow) or nil;
                    if startFn then
                        if HookBus.FlowTarget ~= startFn then
                            HookBus.FlowTarget = startFn;
                            local oldStart;
                            oldStart = hookfn(startFn, function(selfArg, ...)
                                local res = oldStart(selfArg, ...);
                                local cb = HookBus.OnFlow;
                                if cb then tspawn(cb, selfArg); end;
                                return res;
                            end);
                        end;
                        HookBus.OnFlow = function(selfArg)
                            if CoruTask.CoreDestroyed or not (Config.Survivor and Config.Survivor.AutoGenerator) then return; end;
                            if not (selfArg and selfArg.Network and selfArg.Network.Properties) then return; end;
                            local props = selfArg.Network.Properties;
                            if props:Get("FixerUserId") ~= selff.UserId then return; end;
                            local sol = solveFlowBoard(props:Get("GridSize"), props:Get("Pairs"));
                            if not sol then return; end;
                            local delaySec = mclamp((Config.Survivor and Config.Survivor.GeneratorSpeed) or 1.3, 0.4, 10);
                            twait(delaySec);
                            if not CoruTask.CoreDestroyed and Config.Survivor and Config.Survivor.AutoGenerator and selfArg.__renderer then
                                pcall(function()
                                    selfArg.Network:FireServer("Submit", sol);
                                end);
                            end;
                        end;
                    end;
                end;

                local connectMod = mgFolder and FindFirstChild(mgFolder, "ConnectClientMinigame");
                if connectMod and hookfn then
                    local okC, conn = pcall(require, connectMod);
                    local connStart = okC and getMinigameStart(conn) or nil;
                    if connStart then
                        if HookBus.ConnectTarget ~= connStart then
                            HookBus.ConnectTarget = connStart;
                            local oldConnStart;
                            oldConnStart = hookfn(connStart, function(selfArg, ...)
                                local res = oldConnStart(selfArg, ...);
                                local cb = HookBus.OnConnect;
                                if cb then tspawn(cb, selfArg); end;
                                return res;
                            end);
                        end;
                        HookBus.OnConnect = function(selfArg)
                            if CoruTask.CoreDestroyed or not (Config.Survivor and Config.Survivor.AutoGenerator) then return; end;
                            if not (selfArg and selfArg.Network and selfArg.Network.Properties) then return; end;
                            local props = selfArg.Network.Properties;
                            if props:Get("FixerUserId") ~= selff.UserId then return; end;
                            local sol = solveConnectBoard(props:Get("Blobs"));
                            if not sol then return; end;
                            local delaySec = mclamp((Config.Survivor and Config.Survivor.GeneratorSpeed) or 1.3, 0.4, 10);
                            twait(delaySec);
                            if not CoruTask.CoreDestroyed and Config.Survivor and Config.Survivor.AutoGenerator and selfArg.__renderer then
                                pcall(function()
                                    selfArg.Network:FireServer("Submit", sol);
                                end);
                            end;
                        end;
                    end;
                end;

                local gearMod = mgFolder and FindFirstChild(mgFolder, "GearClientMinigame");
                if gearMod and hookfn then
                    local okG, gear = pcall(require, gearMod);
                    local gearStart = okG and getMinigameStart(gear) or nil;
                    if gearStart then
                        if HookBus.GearTarget ~= gearStart then
                            HookBus.GearTarget = gearStart;
                            local oldGearStart;
                            oldGearStart = hookfn(gearStart, function(selfArg, ...)
                                local res = oldGearStart(selfArg, ...);
                                local cb = HookBus.OnGear;
                                if cb then tspawn(cb, selfArg); end;
                                return res;
                            end);
                        end;
                        HookBus.OnGear = function(selfArg)
                            if CoruTask.CoreDestroyed or not (Config.Survivor and Config.Survivor.AutoGenerator) then return; end;
                            if not (selfArg and selfArg.Network and selfArg.Network.Properties) then return; end;
                            if selfArg.Network.Properties:Get("FixerUserId") ~= selff.UserId then return; end;
                            if (GetAttribute(selff, "Gears") or 0) < 1 then return; end;
                            local waitStart = osclock();
                            while not CoruTask.CoreDestroyed and Config.Survivor and Config.Survivor.AutoGenerator and selfArg.__renderer do
                                local r = selfArg.__renderer;
                                if r.__flying and not r.__flight then break; end;
                                if (osclock() - waitStart) >= 2.5 then break; end;
                                twait(0.05);
                            end;
                            if CoruTask.CoreDestroyed or not (Config.Survivor and Config.Survivor.AutoGenerator) or not selfArg.__renderer then return; end;
                            twait(0.2);
                            while not CoruTask.CoreDestroyed and Config.Survivor and Config.Survivor.AutoGenerator and selfArg.__renderer and not selfArg.__spunAt do
                                local inp = selfArg.__input;
                                local turnCb = inp and inp.Callbacks and inp.Callbacks.OnTurn;
                                if not turnCb or inp.Ended then break; end;
                                pcall(turnCb, 40);
                                twait(0.05);
                            end;
                        end;
                    end;
                end;

                local lockMod = mgFolder and FindFirstChild(mgFolder, "LockClientMinigame");
                if lockMod and hookfn then
                    local okL, lock = pcall(require, lockMod);
                    local lockStart = okL and getMinigameStart(lock) or nil;
                    if lockStart then
                        if HookBus.LockTarget ~= lockStart then
                            HookBus.LockTarget = lockStart;
                            local oldLockStart;
                            oldLockStart = hookfn(lockStart, function(selfArg, ...)
                                local res = oldLockStart(selfArg, ...);
                                local cb = HookBus.OnLock;
                                if cb then tspawn(cb, selfArg); end;
                                return res;
                            end);
                        end;
                        HookBus.OnLock = function(selfArg)
                            if CoruTask.CoreDestroyed or not (selfArg and selfArg.__renderer and selfArg.__input) then return; end;
                            local lastPress = 0;
                            while not CoruTask.CoreDestroyed and selfArg.__renderer and selfArg.__input and not selfArg.__input.Ended do
                                local board = selfArg.__renderer.Board;
                                if not board or board:IsBroken() then break; end;
                                if Config.Survivor and Config.Survivor.AutoGenerator then
                                    local now = Workspace:GetServerTimeNow();
                                    if (now - lastPress) >= 0.15 and board:IsOnTarget(board:AngleAt(now)) then
                                        lastPress = now;
                                        local pressCb = selfArg.__input.Callbacks and selfArg.__input.Callbacks.OnPress;
                                        if pressCb then pcall(pressCb); end;
                                    end;
                                end;
                                twait();
                            end;
                        end;
                    end;
                end;

                local assetsFolder = FindFirstChild(ReplicatedStorage, "Assets");
                local killersAssets = assetsFolder and FindFirstChild(assetsFolder, "Killers");
                local azureAsset = killersAssets and FindFirstChild(killersAssets, "Azure");
                local azureCfg = azureAsset and FindFirstChild(azureAsset, "Config");
                local azureMods = azureCfg and FindFirstChild(azureCfg, "cl_WorkaroundModules");
                local qteMod = azureMods and FindFirstChild(azureMods, "cl_ConstructQTE");
                if qteMod and hookfn then
                    local okQ, qte = pcall(require, qteMod);
                    if okQ and qte and type(qte.new) == "function" then
                        if HookBus.AzureQteTarget ~= qte.new then
                            HookBus.AzureQteTarget = qte.new;
                            local oldQteNew;
                            oldQteNew = hookfn(qte.new, function(...)
                                local inst = oldQteNew(...);
                                local cb = HookBus.OnAzureQTE;
                                if cb and inst then cb(inst); end;
                                return inst;
                            end);
                        end;
                        HookBus.OnAzureQTE = function(inst)
                            if not CoruTask.CoreDestroyed then
                                activeAzureQTE = inst;
                            end;
                        end;
                    end;
                end;

                local mapRoot = WaitForChild(Workspace, "Map", 15);
                MapFolder = mapRoot and WaitForChild(mapRoot, "Ingame", 15);
                if MapFolder then
                    local existingMap = FindFirstChild(MapFolder, "Map");
                    if existingMap then scanMapBoundaries(existingMap); end;
                    MapFolder.ChildRemoved:Connect(function(v)
                        if v == CurrentMap then
                            CurrentMap = nil;
                            MapBounds = nil;
                            KillerOnly = nil;
                            KillerDoors = nil;
                            KillerWallNew = nil;
                            JTrail = nil;
                            JFoot = nil;
                            tclear(HiddenWallParents);
                            clearMapESP();
                        end;
                    end);
                    MapFolder.ChildAdded:Connect(function(v)
                        if v.Name == "Map" then
                            scanMapBoundaries(v);
                        elseif str.find(v.Name, "JohnDoeTrail") then
                            JTrail = v;
                        elseif str.find(v.Name, "Shadows") then
                            JFoot = v;
                        elseif str.find(v.Name, "007n7") and Config.Characters and Config.Characters["007n7"] and Config.Characters["007n7"].RemoveFake then
                            local uname = GetAttribute(v, "Username");
                            if not uname then
                                v:GetAttributeChangedSignal("Username"):Wait();
                                uname = GetAttribute(v, "Username");
                            end;
                            if uname ~= selff.Name then
                                v.Parent = nil;
                            end;
                        end;
                    end);
                end;

                local playersFolder = WaitForChild(Workspace, "Players", 15);
                KillersFolder = playersFolder and WaitForChild(playersFolder, "Killers", 15);
                SurvivorsFolder = playersFolder and WaitForChild(playersFolder, "Survivors", 15);
                if KillersFolder then
                    KillersFolder.ChildAdded:Connect(hookKiller);
                    local chs = GetChildren(KillersFolder);
                    for i = 1, #chs do
                        hookKiller(chs[i]);
                    end;
                end;
            end);
        end;

        local clearRuntimeConns = function()
            for i = 1, #runtimeConns do
                local c = runtimeConns[i];
                if c and c.Connected then c:Disconnect(); end;
            end;
            tclear(runtimeConns);
        end;

        local resolveMapState = function()
            if not (MapFolder and MapFolder.Parent) then
                local mr = FindFirstChild(Workspace, "Map");
                local ing = mr and FindFirstChild(mr, "Ingame");
                if ing then MapFolder = ing; end;
            end;
            if not (CurrentMap and CurrentMap.Parent) and MapFolder and MapFolder.Parent then
                local nextMap = FindFirstChild(MapFolder, "Map");
                if nextMap then scanMapBoundaries(nextMap); end;
            end;
            if not (KillersFolder and KillersFolder.Parent) or not (SurvivorsFolder and SurvivorsFolder.Parent) then
                local pf = FindFirstChild(Workspace, "Players");
                if pf then
                    KillersFolder = FindFirstChild(pf, "Killers") or KillersFolder;
                    SurvivorsFolder = FindFirstChild(pf, "Survivors") or SurvivorsFolder;
                end;
            end;
        end;

        CoruTask.New("Forsaken-Main", function()
            while true do
                local sCfg = Config.Survivor or {};
                local cCfg = Config.Characters or {};
                local jdCfg = cCfg.JohnDoe or {};
                local noliCfg = cCfg.Noli or {};
                local kCfg = Config.Killer or {};
                local active = sCfg.ESPGenerator or sCfg.AutoGrabItems or sCfg.ESPItems
                    or sCfg.AutoCollectGears or sCfg.ESPGears
                    or sCfg.RemoveKillerWalls or sCfg.ESPKillers
                    or sCfg.AutoEscape or sCfg.AutoDisarm
                    or jdCfg.RemoveTrails or jdCfg.RemoveFootprints
                    or jdCfg.SmallSpikes or noliCfg.RemoveFake
                    or kCfg.ESPSurvivors;

                if CoruTask.CoreDestroyed or not active then
                    applyKillerWalls(false);
                    if JTrail then setParentToggle(JTrail, false, MapFolder); end;
                    if JFoot then setParentToggle(JFoot, false, MapFolder); end;
                    clearMapESP();
                    syncESPClass("Killers", {}, false);
                    syncESPClass("Survivors", {}, false);
                    CoruTask.Close("Forsaken-Main");
                end;

                pcall(function()
                    resolveMapState();

                    if (CurrentMap and CurrentMap.Parent) or (MapFolder and MapFolder.Parent) then
                        if sCfg.ESPGenerator then
                            local validGens = {};
                            local gens = getGenerators();
                            for i = 1, #gens do
                                local g = gens[i];
                                local info = getGeneratorInfo(g);
                                if not info.completed then
                                    local tag = info.puzzle and (" [" .. info.puzzle .. "]") or "";
                                    validGens[g] = {Color = GREEN, Size = VECGEN, Text = "Generator" .. tag .. " (" .. tostring(info.pct) .. "%)"};
                                end;
                            end;
                            syncESPClass("Generators", validGens, true);
                        else
                            syncESPClass("Generators", {}, false);
                        end;

                        if sCfg.AutoGrabItems or sCfg.ESPItems then
                            local validMedkit, validCola, validOther = {}, {}, {};
                            local items = getItems();
                            for i = 1, #items do
                                local item = items[i];
                                local root = FindFirstChild(item, "ItemRoot");
                                if root and IsA(root, "BasePart") then
                                    local prox = FindFirstChildOfClass(root, "ProximityPrompt");
                                    if sCfg.AutoGrabItems and prox and prox.Enabled and distTo(root.Position) <= ITEM_GRAB_DIST and fireproximityprompt then
                                        fireproximityprompt(prox);
                                    end;
                                    if sCfg.ESPItems and (not prox or prox.Enabled) then
                                        local cls = (item.Name == "Medkit" or item.Name == "BloxyCola") and item.Name or "Items";
                                        local col = NodeColors[cls] or CYAN;
                                        local d = mfloor(distTo(root.Position));
                                        local cfg = {Color = col, Size = VEC2, Text = item.Name .. "\n(" .. tostring(d) .. " studs)"};
                                        if cls == "Medkit" then
                                            validMedkit[item] = cfg;
                                        elseif cls == "BloxyCola" then
                                            validCola[item] = cfg;
                                        else
                                            validOther[item] = cfg;
                                        end;
                                    end;
                                end;
                            end;
                            syncESPClass("Medkit", validMedkit, sCfg.ESPItems == true);
                            syncESPClass("BloxyCola", validCola, sCfg.ESPItems == true);
                            syncESPClass("Items", validOther, sCfg.ESPItems == true);
                        else
                            syncESPClass("Medkit", {}, false);
                            syncESPClass("BloxyCola", {}, false);
                            syncESPClass("Items", {}, false);
                        end;

                        if sCfg.AutoCollectGears or sCfg.ESPGears then
                            local validGears = {};
                            local gears = getGears();
                            local savedCF = nil;
                            local canCollect = sCfg.AutoCollectGears and not isFixingGenerator() and (GetAttribute(selff, "Gears") or 0) < MAX_GEARS;
                            for i = 1, #gears do
                                local g = gears[i];
                                local root = FindFirstChild(g, "Root");
                                if root and IsA(root, "BasePart") then
                                    local prox = FindFirstChildWhichIsA(g, "ProximityPrompt", true);
                                    if sCfg.ESPGears and (not prox or prox.Enabled) then
                                        local d = mfloor(distTo(root.Position));
                                        validGears[g] = {Color = ORANGE, Size = VEC2, Text = "Gear\n(" .. tostring(d) .. " studs)"};
                                    end;
                                    if canCollect and prox and prox.Enabled and fireproximityprompt and (GetAttribute(selff, "Gears") or 0) < MAX_GEARS then
                                        if not savedCF and Client.Char and Client.Char.Parent then
                                            savedCF = Client.Char:GetPivot();
                                        end;
                                        directTp(root.CFrame);
                                        twait(0.15);
                                        if prox.Parent and prox.Enabled and not isFixingGenerator() and (GetAttribute(selff, "Gears") or 0) < MAX_GEARS then
                                            fireproximityprompt(prox);
                                        end;
                                    end;
                                end;
                            end;
                            if savedCF then directTp(savedCF); end;
                            syncESPClass("Gears", validGears, sCfg.ESPGears == true);
                        else
                            syncESPClass("Gears", {}, false);
                        end;

                        applyKillerWalls(sCfg.RemoveKillerWalls == true);

                        if MapFolder and MapFolder.Parent then
                            local mChs = GetChildren(MapFolder);
                            for i = 1, #mChs do
                                local mv = mChs[i];
                                if str.find(mv.Name, "JohnDoeTrail") then
                                    JTrail = mv;
                                elseif str.find(mv.Name, "Shadows") then
                                    JFoot = mv;
                                end;
                            end;
                        end;
                        if JTrail then setParentToggle(JTrail, jdCfg.RemoveTrails == true, MapFolder); end;
                        if JFoot then setParentToggle(JFoot, jdCfg.RemoveFootprints == true, MapFolder); end;
                        if jdCfg.SmallSpikes ~= nil then adjustSpikes(jdCfg.SmallSpikes == true); end;

                        if sCfg.AutoEscape then
                            local pg = FindFirstChild(selff, "PlayerGui");
                            local tempUI = pg and FindFirstChild(pg, "TemporaryUI");
                            if tempUI then
                                local desc = GetDescendants(tempUI);
                                for i = 1, #desc do
                                    local lbl = desc[i];
                                    if IsA(lbl, "TextLabel") and lbl.Visible and lbl.TextTransparency < 0.3 then
                                        local parentObj = lbl.Parent;
                                        local kc = NOS_KEY_MAP[lbl.Text];
                                        if kc and parentObj and IsA(parentObj, "GuiObject") and parentObj.Visible then
                                            VirtualInputManager:SendKeyEvent(true, kc, false, game);
                                            VirtualInputManager:SendKeyEvent(false, kc, false, game);
                                            break;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    else
                        clearMapESP();
                    end;

                    if KillersFolder then
                        if sCfg.ESPKillers or noliCfg.RemoveFake then
                            local validKillers = {};
                            local chs = GetChildren(KillersFolder);
                            for i = 1, #chs do
                                local v = chs[i];
                                if v.Parent and v ~= Client.Char then
                                    local hum = FindFirstChildOfClass(v, "Humanoid");
                                    if sCfg.ESPKillers and hum and hum.Health > 0 then
                                        local uname = tostring(GetAttribute(v, "Username") or "?");
                                        validKillers[v] = {Color = RED, Size = VECP, Text = v.Name .. "\n@" .. uname .. " [" .. tostring(mfloor(hum.Health)) .. "]"};
                                    end;
                                    if noliCfg.RemoveFake and v.Name == "Noli" and not Players:GetPlayerFromCharacter(v) then
                                        local uname = GetAttribute(v, "Username");
                                        if uname and NetworkRef and NetworkRef.FireServerConnection then
                                            pcall(function()
                                                NetworkRef:FireServerConnection(uname .. "CloneEvent", "REMOTE_EVENT", buffer.fromstring('"KILLED"'));
                                            end);
                                        end;
                                    end;
                                end;
                            end;
                            syncESPClass("Killers", validKillers, sCfg.ESPKillers == true);
                        else
                            syncESPClass("Killers", {}, false);
                        end;
                    end;

                    if SurvivorsFolder then
                        if kCfg.ESPSurvivors then
                            local validSurvivors = {};
                            local chs = GetChildren(SurvivorsFolder);
                            for i = 1, #chs do
                                local v = chs[i];
                                if v.Parent and v ~= Client.Char then
                                    local hum = FindFirstChildOfClass(v, "Humanoid");
                                    if hum and hum.Health > 0 then
                                        local uname = tostring(GetAttribute(v, "Username") or "?");
                                        validSurvivors[v] = {Color = GREEN, Size = VECP, Text = v.Name .. "\n@" .. uname .. " [" .. tostring(mfloor(hum.Health)) .. "]"};
                                    end;
                                end;
                            end;
                            syncESPClass("Survivors", validSurvivors, true);
                        else
                            syncESPClass("Survivors", {}, false);
                        end;
                    end;
                end);

                twait(0.12);
            end;
        end);

        CoruTask.New("Killer-Teleport", function()
            while true do
                local kCfg = Config.Killer or {};
                if CoruTask.CoreDestroyed or not kCfg.Teleport then
                    CoruTask.Close("Killer-Teleport");
                end;
                local selected = kCfg.SelectSurvivors or {};
                local plrs = GetPlayers(Players);
                for i = 1, #plrs do
                    if not (Config.Killer and Config.Killer.Teleport) then break; end;
                    local p = plrs[i];
                    local ch = p.Character;
                    if ch and (tfind(selected, "All") or tfind(selected, p.Name)) then
                        local target = FindFirstChild(ch, "QueryHitbox") or FindFirstChild(ch, "HumanoidRootPart");
                        if target and target.Parent then
                            directTp(target.CFrame);
                            break;
                        end;
                    end;
                end;
                twait(0.15);
            end;
        end);

        Client:AddOnCharacter(function(_, char)
            setupCharacterHooks(char);
            if Config.Client and Config.Client.NoRender then
                applyNoRender(true);
            end;
        end);

        Client:AddOnCleanup(function()
            clearRuntimeConns();
            if GG._ForsakenHooks then
                GG._ForsakenHooks.OnGhostSerialize = nil;
                GG._ForsakenHooks.OnFlow = nil;
                GG._ForsakenHooks.OnConnect = nil;
                GG._ForsakenHooks.OnGear = nil;
                GG._ForsakenHooks.OnLock = nil;
                GG._ForsakenHooks.OnAzureQTE = nil;
            end;
            activeAzureQTE = nil;
            if SprintingRef then SprintingRef.StaminaLossDisabled = false; end;
            applyKillerWalls(false);
            if JTrail then setParentToggle(JTrail, false, MapFolder); end;
            if JFoot then setParentToggle(JFoot, false, MapFolder); end;
            applyNoRender(false);
            ESP.Cleanup();
        end);

        local baseClient = Client.AutoData;
        local ClientTabData = {
            {Title = "Stealth & Stamina", EN = "Stealth & Stamina", TH1 = "ล่องหน & สเตมินา", VN1 = "Ẩn thân & Thể lực", Open = true, dat = {
                {type = "Toggle", EN = "Ghost Mode", EN2 = "Offset replicated position underground; enemies can still hit your real body.", TH1 = "ถอดจิต", TH2 = "ซ่อนตำแหน่งใต้ดิน คนอื่นยังตีร่างจริงได้หากพบ", Bindable = "+", Path = "Ghost", Indicator = "Ghost Mode", Callback = function(state)
                    if not state and Config.Client.GhostBack and Client.Char then
                        local qh = FindFirstChild(Client.Char, "QueryHitbox") or Client.Root;
                        if qh then directTp(qh.CFrame); end;
                    end;
                end};
                {type = "Toggle", EN = "Teleport Back", EN2 = "Teleport back to your real body when disabling Ghost Mode.", TH1 = "วาปกลับ", TH2 = "วาปกลับร่างจริงหลังจากปิดถอดจิต", Bindable = "+", Path = "GhostBack"};
                {type = "Space"};
                {type = "Toggle", EN = "Infinite Stamina", EN2 = "Disable stamina drain while sprinting.", TH1 = "สเตมินาไม่จำกัด", TH2 = "ปิดการลดสเตมินาขณะวิ่ง", Bindable = "+", Path = "InfiniteStamina", Indicator = "Inf Stamina", Callback = function()
                    applyStamina();
                end};
                {type = "Slider", EN = "Sprint Speed", EN2 = "Adjust sprinting speed.", TH1 = "ความเร็วตอนวิ่ง", TH2 = "ปรับความเร็วในการวิ่ง", Value = {Min = 20, Max = 60}, Step = 1, Path = "SprintSpeed", Callback = function()
                    applyStamina();
                end};
                {type = "Toggle", EN = "Enable Sprint Speed", EN2 = "Apply custom sprint speed.", TH1 = "เปิดใช้งานความเร็ววิ่ง", TH2 = "เปิดใช้งานการปรับความเร็ววิ่ง", Bindable = "+", Path = "EnableSprintSpeed", Indicator = "Sprint Speed", Callback = function()
                    applyStamina();
                end};
            }};
            {Title = "Movement & Visuals", EN = "Movement & Visuals", TH1 = "การเคลื่อนที่ & ภาพ", VN1 = "Di chuyển & Hình ảnh", Open = true, dat = {
                {type = "Toggle", EN = "No Render", EN2 = "Disable 3D rendering to boost FPS while AFK.", TH1 = "ปิดการ Render", TH2 = "เปลี่ยนกล้องและปิดการ render 3D", Bindable = "+", Path = "NoRender", Indicator = "No Render", Callback = function(state)
                    applyNoRender(state);
                end};
                {type = "Toggle", EN = baseClient[1].EN, EN2 = baseClient[1].EN2, TH1 = baseClient[1].TH1, TH2 = baseClient[1].TH2, VN1 = "Bản đồ sáng", VN2 = "Làm bản đồ sáng hơn để dễ quan sát.", Bindable = "+", Path = baseClient[1].Path, Indicator = "Full Bright", Callback = baseClient[1].Callback};
                {type = "Toggle", EN = baseClient[3].EN, EN2 = baseClient[3].EN2, TH1 = baseClient[3].TH1, TH2 = baseClient[3].TH2, VN1 = "Đi trên không", VN2 = "Tạo bệ vô hình dưới chân để đi trên không.", Bindable = "+", Path = baseClient[3].Path, Indicator = "Float", Callback = baseClient[3].Callback};
                {type = "Toggle", EN = baseClient[4].EN, EN2 = baseClient[4].EN2, TH1 = baseClient[4].TH1, TH2 = baseClient[4].TH2, VN1 = "Đi xuyên tường", VN2 = "Cho phép nhân vật đi xuyên qua tường.", Bindable = "+", Path = baseClient[4].Path, Indicator = "Noclip", Callback = baseClient[4].Callback};
                {type = "Space"};
                {type = "Slider", EN = "Teleport Walk Speed", EN2 = "Adjust direct Pivot/CFrame walk speed.", TH1 = "ความเร็วเดินแบบวาป", TH2 = "ปรับความเร็วในการเดินแบบวาปตรง", Value = {Min = 1, Max = 50}, Step = 1, Path = "TPWalkSpeed"};
                {type = "Toggle", EN = "Enable Teleport Walk", EN2 = "Move faster using direct Pivot/CFrame steps.", TH1 = "เปิดเดินแบบวาป", TH2 = "เดินเร็วขึ้นด้วย Pivot/CFrame โดยตรง", Bindable = "+", Path = "TPWalk", Indicator = "TP Walk"};
                {type = "Slider", EN = baseClient[9].EN, EN2 = baseClient[9].EN2, TH1 = baseClient[9].TH1, TH2 = baseClient[9].TH2, VN1 = "Lực nhảy", VN2 = "Điều chỉnh lực nhảy của nhân vật.", Value = baseClient[9].Value, Path = baseClient[9].Path, Callback = baseClient[9].Callback};
                {type = "Toggle", EN = baseClient[10].EN, EN2 = baseClient[10].EN2, TH1 = baseClient[10].TH1, TH2 = baseClient[10].TH2, VN1 = "Bật lực nhảy", VN2 = "Bật/tắt tùy chỉnh lực nhảy.", Bindable = "+", Path = baseClient[10].Path, Indicator = "Jump Power", Callback = baseClient[10].Callback};
                {type = "Space"};
                {type = "Button", EN = "Enable Roblox Chat", EN2 = "Show the default Roblox chat window during a match.", TH1 = "แสดงแชท Roblox", TH2 = "แสดงหน้าต่างแชท Roblox ในรอบ", VN1 = "Hiện khung chat Roblox", VN2 = "Hiển thị khung chat Roblox trong trận.", Callback = function()
                    pcall(function() TextChatService.ChatWindowConfiguration.Enabled = true; end);
                end};
            }};
        };

        local AutoData = {
            Welcome = GG.WelcomeExport();
            Clients = ClientTabData;
            Survivor = {
                {Title = "Generators", EN = "Generators", TH1 = "เครื่องปั่นไฟ", VN1 = "Máy phát điện", Open = true, dat = {
                    {type = "Toggle", EN = "Auto Generator", EN2 = "Automatically solve generator minigames (Flow, Connect, Lock, Gear).", TH1 = "ออโต้ปั่นไฟ", TH2 = "แก้ปริศนาเครื่องปั่นไฟอัตโนมัติ (Flow, Connect, Lock, Gear)", VN1 = "Tự động sửa máy", VN2 = "Tự động giải mọi minigame máy phát điện.", Bindable = "+", Path = "AutoGenerator", Indicator = "Auto Gen"};
                    {type = "Slider", EN = "Solve Delay", EN2 = "Delay (seconds) before submitting Flow/Connect puzzles.", TH1 = "หน่วงเวลาส่งคำตอบ", TH2 = "เวลารอ (วินาที) ก่อนส่งผล Flow/Connect", VN1 = "Độ trễ giải", VN2 = "Thời gian chờ (giây) trước khi gửi lời giải.", Value = {Min = 0.4, Max = 3.0}, Step = 0.1, Path = "GeneratorSpeed"};
                    {type = "Toggle", EN = "ESP Generators", EN2 = "Highlight generators, puzzle type, and completion progress.", TH1 = "ESP เครื่องปั่นไฟ", TH2 = "แสดงตำแหน่ง ประเภท และเปอร์เซ็นต์เครื่องปั่นไฟ", VN1 = "ESP Máy phát", VN2 = "Hiển thị máy phát, loại câu đố và tiến độ.", Bindable = "+", Path = "ESPGenerator", Indicator = "Gen ESP", Callback = function(state)
                        if state then CoruTask.Handle("Forsaken-Main"); else ESP.Visible("Generators", false); end;
                    end};
                    {type = "Button", EN = "Teleport to Generator", EN2 = "Instantly teleport to an incomplete generator.", TH1 = "วาปไปเครื่องปั่นไฟ", TH2 = "วาปไปเครื่องปั่นไฟที่ยังไม่เสร็จทันที", VN1 = "Dịch chuyển tới máy phát", VN2 = "Dịch chuyển tức thì tới máy phát chưa xong.", Callback = function()
                        local gens = getGenerators();
                        for i = 1, #gens do
                            local g = gens[i];
                            local info = getGeneratorInfo(g);
                            if not info.completed then
                                local posFolder = FindFirstChild(g, "Positions");
                                local base = (posFolder and FindFirstChildWhichIsA(posFolder, "BasePart")) or FindFirstChild(g, "Main");
                                if base then
                                    directTp(base.CFrame);
                                    break;
                                end;
                            end;
                        end;
                    end};
                }};
                {Title = "Items & Survival", EN = "Items & Survival", TH1 = "ไอเทม & เอาชีวิตรอด", VN1 = "Vật phẩm & Sinh tồn", Open = true, dat = {
                    {type = "Toggle", EN = "Auto Grab Items", EN2 = "Automatically pick up nearby items on the map.", TH1 = "ออโต้หยิบของ", TH2 = "เก็บไอเทมใกล้ตัวอัตโนมัติ", VN1 = "Tự động nhặt đồ", VN2 = "Tự động nhặt vật phẩm gần bạn.", Bindable = "+", Path = "AutoGrabItems", Indicator = "Auto Grab", Callback = function(state)
                        if state then CoruTask.Handle("Forsaken-Main"); end;
                    end};
                    {type = "Toggle", EN = "Auto Collect Gears", EN2 = "Teleport to and collect gears across the map.", TH1 = "ออโต้เก็บเฟือง", TH2 = "วาปไปเก็บเฟืองรอบแมพอัตโนมัติ", VN1 = "Tự động nhặt bánh răng", VN2 = "Dịch chuyển và nhặt bánh răng trên bản đồ.", Bindable = "+", Path = "AutoCollectGears", Indicator = "Auto Gears", Callback = function(state)
                        if state then CoruTask.Handle("Forsaken-Main"); end;
                    end};
                    {type = "Toggle", EN = "ESP Gears", EN2 = "Highlight gears on the map.", TH1 = "ESP เฟือง", TH2 = "แสดงตำแหน่งเฟืองบนแมพ", VN1 = "ESP Bánh răng", VN2 = "Hiển thị bánh răng trên bản đồ.", Bindable = "+", Path = "ESPGears", Indicator = "Gears ESP", Callback = function(state)
                        if state then CoruTask.Handle("Forsaken-Main"); else ESP.Visible("Gears", false); end;
                    end};
                    {type = "Toggle", EN = "ESP Items", EN2 = "Highlight Medkits, BloxyCola, and pickups on the map.", TH1 = "ESP ไอเทม", TH2 = "แสดงไอเทมบนแมพ", VN1 = "ESP Vật phẩm", VN2 = "Hiển thị vật phẩm trên bản đồ.", Bindable = "+", Path = "ESPItems", Indicator = "Items ESP", Callback = function(state)
                        if state then CoruTask.Handle("Forsaken-Main"); else ESP.Visible("Medkit", false); ESP.Visible("BloxyCola", false); ESP.Visible("Items", false); end;
                    end};
                    {type = "Toggle", EN = "ESP Killers", EN2 = "Highlight active killers across the map.", TH1 = "ESP ฆาตกร", TH2 = "แสดงตำแหน่งฆาตกร", VN1 = "ESP Sát nhân", VN2 = "Hiển thị sát nhân trên bản đồ.", Bindable = "+", Path = "ESPKillers", Indicator = "Killer ESP", Callback = function(state)
                        if state then CoruTask.Handle("Forsaken-Main"); else ESP.Visible("Killers", false); end;
                    end};
                    {type = "Toggle", EN = "Remove Killer Walls", EN2 = "Hide KillerOnly, Killer Doors, BlueBoundary barriers, and NewKillerDoors.", TH1 = "ลบกำแพงฆาตกร", TH2 = "ซ่อนกำแพงเฉพาะฆาตกร", VN1 = "Xóa tường sát nhân", VN2 = "Ẩn các rào chắn riêng của sát nhân.", Path = "RemoveKillerWalls", Indicator = "No Killer Walls", Callback = function(state)
                        resolveMapState();
                        applyKillerWalls(state == true);
                        if state then CoruTask.Handle("Forsaken-Main"); end;
                    end};
                    {type = "Toggle", EN = "Auto Escape (Nosferatu)", EN2 = "Automatically escape Nosferatu's hook prompts.", TH1 = "ออโต้หนี (Nosferatu)", TH2 = "ปลด Hook ของ Nosferatu อัตโนมัติ", VN1 = "Tự thoát (Nosferatu)", VN2 = "Tự thoát khỏi móc của Nosferatu.", Bindable = "+", Path = "AutoEscape", Callback = function(state)
                        if state then CoruTask.Handle("Forsaken-Main"); end;
                    end};
                    {type = "Toggle", EN = "Auto Disarm (Azure)", EN2 = "Automatically disarm nearby Azure traps.", TH1 = "ออโต้ปลดกับดัก (Azure)", TH2 = "ปลดกับดัก Azure ใกล้ตัวอัตโนมัติ", VN1 = "Tự gỡ bẫy (Azure)", VN2 = "Tự gỡ bẫy Azure ở gần.", Bindable = "+", Path = "AutoDisarm", Callback = function(state)
                        if state then CoruTask.Handle("Forsaken-Main"); end;
                    end};
                }};
            };
            Killer = {
                {type = "Dropdown", EN = "Select Survivors", EN2 = "Select survivors to target for teleport.", TH1 = "เลือกผู้รอดชีวิต", TH2 = "เลือกผู้เล่นที่จะวาปไปหา", Multi = true, AllowNone = true, Values = {"All"}, Path = "SelectSurvivors", RECall = {EN = "Refresh", TH1 = "รีเฟรช", VN1 = "Làm mới", Icon = "refresh-cw", Flag = nil, RECall = function()
                    local list = {"All"};
                    local plrs = GetPlayers(Players);
                    for i = 1, #plrs do
                        if plrs[i] ~= selff then tinsert(list, plrs[i].Name); end;
                    end;
                    return list;
                end}};
                {type = "Toggle", EN = "Teleport to Survivors", EN2 = "Continuously teleport directly to selected survivors.", TH1 = "วาปไปหาผู้เล่น", TH2 = "วาปไปหาผู้รอดชีวิตที่เลือก", Bindable = "+", Path = "Teleport", Indicator = "Killer TP", Callback = function(state)
                    if state then CoruTask.Handle("Killer-Teleport"); end;
                end};
                {type = "Toggle", EN = "ESP Survivors", EN2 = "Highlight survivors across the map.", TH1 = "ESP ผู้รอดชีวิต", TH2 = "แสดงตำแหน่งผู้รอดชีวิต", VN1 = "ESP Người sống sót", VN2 = "Hiển thị người sống sót trên bản đồ.", Bindable = "+", Path = "ESPSurvivors", Indicator = "Survivor ESP", Callback = function(state)
                    if state then CoruTask.Handle("Forsaken-Main"); else ESP.Visible("Survivors", false); end;
                end};
            };
            Characters = {
                Tabs = {
                    {
                        Tab = {Title = "Guest 1337", EN = "Guest 1337", TH1 = "Guest 1337", VN1 = "Guest 1337", Icon = "shield", at = "Guest1337", Path = "Characters/Guest1337"};
                        Data = {
                            {type = "Group", dats = {
                                {Title = "Guest 1337", EN = "Guest 1337", TH1 = "Guest 1337", VN1 = "Guest 1337", Open = true, dat = {
                                    {type = "Toggle", EN = "Auto Block", EN2 = "Automatically block when a nearby killer plays an attack animation.", TH1 = "ออโต้บล็อก", TH2 = "บล็อกอัตโนมัติเมื่อฆาตกรโจมตีใกล้ตัว", Bindable = "+", Path = "AutoBlock", Indicator = "Auto Block"};
                                    {type = "Toggle", EN = "Auto Punch", EN2 = "Automatically punch and lunge toward the killer after a block.", TH1 = "ออโต้ต่อย", TH2 = "ต่อยสวนอัตโนมัติหลังบล็อกสำเร็จ", Bindable = "+", Path = "AutoPunch", Indicator = "Auto Punch"};
                                }};
                            }};
                        };
                    };
                    {
                        Tab = {Title = "007n7", EN = "007n7", TH1 = "007n7", VN1 = "007n7", Icon = "user-x", at = "N007n7", Path = "Characters/007n7"};
                        Data = {
                            {type = "Group", dats = {
                                {Title = "007n7", EN = "007n7", TH1 = "007n7", VN1 = "007n7", Open = true, dat = {
                                    {type = "Toggle", EN = "Remove 007n7 Clone", EN2 = "Hide other players' 007n7 clones.", TH1 = "ลบ 007n7 ตัวปลอม", TH2 = "ซ่อนร่างปลอมของ 007n7", Bindable = "+", Path = "RemoveFake"};
                                }};
                            }};
                        };
                    };
                    {
                        Tab = {Title = "John Doe", EN = "John Doe", TH1 = "John Doe", VN1 = "John Doe", Icon = "footprints", at = "JohnDoe", Path = "Characters/JohnDoe"};
                        Data = {
                            {type = "Group", dats = {
                                {Title = "John Doe", EN = "John Doe", TH1 = "John Doe", VN1 = "John Doe", Open = true, dat = {
                                    {type = "Toggle", EN = "Remove Trails", EN2 = "Hide John Doe's corruption trails.", TH1 = "ลบ Trails", TH2 = "ซ่อนเส้นทางของ John Doe", Bindable = "+", Path = "RemoveTrails", Callback = function(state)
                                        if state then CoruTask.Handle("Forsaken-Main"); elseif JTrail then setParentToggle(JTrail, false, MapFolder); end;
                                    end};
                                    {type = "Toggle", EN = "Remove Footprints", EN2 = "Hide John Doe's Digital Footprints.", TH1 = "ลบรอยเท้า", TH2 = "ซ่อนกับดักรอยเท้าของ John Doe", Bindable = "+", Path = "RemoveFootprints", Callback = function(state)
                                        if state then CoruTask.Handle("Forsaken-Main"); elseif JFoot then setParentToggle(JFoot, false, MapFolder); end;
                                    end};
                                    {type = "Toggle", EN = "Smaller Spikes", EN2 = "Shrink John Doe's spike collision hitboxes.", TH1 = "ลดขนาดหนาม", TH2 = "ย่อขนาดการชนของหนาม John Doe", Bindable = "+", Path = "SmallSpikes", Callback = function(state)
                                        if state then CoruTask.Handle("Forsaken-Main"); else adjustSpikes(false); end;
                                    end};
                                }};
                            }};
                        };
                    };
                    {
                        Tab = {Title = "Noli", EN = "Noli", TH1 = "Noli", VN1 = "Noli", Icon = "ghost", at = "Noli", Path = "Characters/Noli"};
                        Data = {
                            {type = "Group", dats = {
                                {Title = "Noli", EN = "Noli", TH1 = "Noli", VN1 = "Noli", Open = true, dat = {
                                    {type = "Toggle", EN = "Remove Fake Noli", EN2 = "Despawn fake Noli clones.", TH1 = "ลบ Noli ตัวปลอม", TH2 = "กำจัดร่างปลอมของ Noli", Bindable = "+", Path = "RemoveFake", Callback = function(state)
                                        if state then CoruTask.Handle("Forsaken-Main"); end;
                                    end};
                                }};
                            }};
                        };
                    };
                    {
                        Tab = {Title = "c00lkidd", EN = "c00lkidd", TH1 = "c00lkidd", VN1 = "c00lkidd", Icon = "zap", at = "Coolkidd", Path = "Characters/Coolkidd"};
                        Data = {
                            {type = "Group", dats = {
                                {Title = "c00lkidd", EN = "c00lkidd", TH1 = "c00lkidd", VN1 = "c00lkidd", Open = true, dat = {
                                    {type = "Slider", EN = "Dash Power", EN2 = "Multiply c00lkidd dash velocity.", TH1 = "พลังพุ่ง c00lkidd", TH2 = "เพิ่มความแรงการพุ่งของ c00lkidd", Value = {Min = 1, Max = 3}, Step = 0.1, Path = "DashPower"};
                                    {type = "Toggle", EN = "Dash Control Mod", EN2 = "Steer c00lkidd's dash using movement direction.", TH1 = "ควบคุมทิศพุ่ง c00lkidd", TH2 = "บังคับทิศทางการพุ่งของ c00lkidd ด้วยปุ่มเดิน", Bindable = "+", Path = "DashMod", Indicator = "Dash Mod"};
                                }};
                            }};
                        };
                    };
                };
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
                {Title = "Generators", EN = "Generators", TH1 = "เครื่องปั่นไฟ", VN1 = "Máy phát",   Class = "Generators", Pointer = "ESP", TextPath = "Generators/ShowText", SizePath = "Generators/TextSize", ScalePath = "Generators/TextScale", ColorPath = "Generators/TextColor", DefaultColor = NodeColors.Generators, Open = true};
                {Title = "Medkit",     EN = "Medkit",     TH1 = "กล่องพยาบาล",  VN1 = "Hộp cứu thương", Class = "Medkit",     Pointer = "ESP", TextPath = "Medkit/ShowText",     SizePath = "Medkit/TextSize",     ScalePath = "Medkit/TextScale",     ColorPath = "Medkit/TextColor",     DefaultColor = NodeColors.Medkit,     Open = false};
                {Title = "BloxyCola",  EN = "BloxyCola",  TH1 = "โคล่า",        VN1 = "BloxyCola",  Class = "BloxyCola",  Pointer = "ESP", TextPath = "BloxyCola/ShowText",  SizePath = "BloxyCola/TextSize",  ScalePath = "BloxyCola/TextScale",  ColorPath = "BloxyCola/TextColor",  DefaultColor = NodeColors.BloxyCola,  Open = false};
                {Title = "Other Items", EN = "Other Items", TH1 = "ไอเทมอื่น",   VN1 = "Vật phẩm khác", Class = "Items",      Pointer = "ESP", TextPath = "Items/ShowText",      SizePath = "Items/TextSize",      ScalePath = "Items/TextScale",      ColorPath = "Items/TextColor",      DefaultColor = NodeColors.Items,      Open = false};
                {Title = "Killers",    EN = "Killers",    TH1 = "ฆาตกร",       VN1 = "Sát nhân",   Class = "Killers",    Pointer = "ESP", TextPath = "Killers/ShowText",    SizePath = "Killers/TextSize",    ScalePath = "Killers/TextScale",    ColorPath = "Killers/TextColor",    DefaultColor = NodeColors.Killers,    Open = false};
                {Title = "Survivors",  EN = "Survivors",  TH1 = "ผู้รอดชีวิต",  VN1 = "Người sống sót", Class = "Survivors", Pointer = "ESP", TextPath = "Survivors/ShowText", SizePath = "Survivors/TextSize", ScalePath = "Survivors/TextScale", ColorPath = "Survivors/TextColor", DefaultColor = NodeColors.Survivors, Open = false};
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
            if Config.Client.Ghost == nil then Config.Client.Ghost = false; end;
            if Config.Client.GhostBack == nil then Config.Client.GhostBack = false; end;
            if Config.Client.InfiniteStamina == nil then Config.Client.InfiniteStamina = false; end;
            if Config.Client.SprintSpeed == nil then Config.Client.SprintSpeed = 26; end;
            if Config.Client.EnableSprintSpeed == nil then Config.Client.EnableSprintSpeed = false; end;
            if Config.Client.NoRender == nil then Config.Client.NoRender = false; end;
            if Config.Client.TPWalkSpeed == nil then Config.Client.TPWalkSpeed = 1; end;
            if Config.Client.TPWalk == nil then Config.Client.TPWalk = false; end;

            Config.Survivor = Config.Survivor or {};
            if Config.Survivor.AutoGenerator == nil then Config.Survivor.AutoGenerator = false; end;
            if Config.Survivor.GeneratorSpeed == nil then Config.Survivor.GeneratorSpeed = 1.3; end;
            if Config.Survivor.ESPGenerator == nil then Config.Survivor.ESPGenerator = false; end;
            if Config.Survivor.AutoGrabItems == nil then Config.Survivor.AutoGrabItems = false; end;
            if Config.Survivor.AutoCollectGears == nil then Config.Survivor.AutoCollectGears = false; end;
            if Config.Survivor.ESPGears == nil then Config.Survivor.ESPGears = false; end;
            if Config.Survivor.ESPItems == nil then Config.Survivor.ESPItems = false; end;
            if Config.Survivor.ESPKillers == nil then Config.Survivor.ESPKillers = false; end;
            if Config.Survivor.RemoveKillerWalls == nil then Config.Survivor.RemoveKillerWalls = false; end;
            if Config.Survivor.AutoEscape == nil then Config.Survivor.AutoEscape = false; end;
            if Config.Survivor.AutoDisarm == nil then Config.Survivor.AutoDisarm = false; end;

            Config.Killer = Config.Killer or {};
            if Config.Killer.SelectSurvivors == nil then Config.Killer.SelectSurvivors = {"All"}; end;
            if Config.Killer.Teleport == nil then Config.Killer.Teleport = false; end;
            if Config.Killer.ESPSurvivors == nil then Config.Killer.ESPSurvivors = false; end;

            Config.Characters = Config.Characters or {};
            Config.Characters.Guest1337 = Config.Characters.Guest1337 or {};
            if Config.Characters.Guest1337.AutoBlock == nil then Config.Characters.Guest1337.AutoBlock = false; end;
            if Config.Characters.Guest1337.AutoPunch == nil then Config.Characters.Guest1337.AutoPunch = false; end;
            Config.Characters["007n7"] = Config.Characters["007n7"] or {};
            if Config.Characters["007n7"].RemoveFake == nil then Config.Characters["007n7"].RemoveFake = false; end;
            Config.Characters.JohnDoe = Config.Characters.JohnDoe or {};
            if Config.Characters.JohnDoe.RemoveTrails == nil then Config.Characters.JohnDoe.RemoveTrails = false; end;
            if Config.Characters.JohnDoe.RemoveFootprints == nil then Config.Characters.JohnDoe.RemoveFootprints = false; end;
            if Config.Characters.JohnDoe.SmallSpikes == nil then Config.Characters.JohnDoe.SmallSpikes = false; end;
            Config.Characters.Noli = Config.Characters.Noli or {};
            if Config.Characters.Noli.RemoveFake == nil then Config.Characters.Noli.RemoveFake = false; end;
            Config.Characters.Coolkidd = Config.Characters.Coolkidd or {};
            if Config.Characters.Coolkidd.DashPower == nil then Config.Characters.Coolkidd.DashPower = 1.5; end;
            if Config.Characters.Coolkidd.DashMod == nil then Config.Characters.Coolkidd.DashMod = false; end;

            Config.ESP = Config.ESP or {};
            if Config.ESP.Mode == nil then Config.ESP.Mode = (Config.Loader and Config.Loader.ESPMode) or "Box"; end;
            ESP:InitConfig(AutoData.ESPCustom);
            ESP.Method(Config.ESP.Mode);
        end;

        local LSecureUI = function()
            Windy = WindyLib(); GG.Windy = Windy;
            Windy:SetAttachRoot(Config);

            Window = Windy:CreateWindow({
                Title = "Forsaken";
                Author = "-# TTJYStudioERA@6331902150#1.0 #-";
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
                VMain = Window:Section({Title = "Forsaken", Icon = "layers", Opened = true});
                VCharacters = Window:Section({Title = "Characters", Icon = "sparkles", Opened = false});
                LastDiv = Window:Divider();
                VSettings = Window:Section({Title = "Settings", Icon = "layers", Opened = false});
            };

            local VClients = {
                Client = Tabs.VClients:Tab({Title = "Client", Icon = "user"});
            };

            local VMain = {
                Survivor = Tabs.VMain:Tab({Title = "Survivor", Icon = "user-round-check"});
                Killer = Tabs.VMain:Tab({Title = "Killer", Icon = "skull"});
            };

            local VCharacters = {};

            local VSettings = {
                CoreBHVR = Tabs.VSettings:Tab({Title = "Core Settings", Icon = "settings", IconColor = Color3.fromHex("#ff003c")});
                ESPBHVR = Tabs.VSettings:Tab({Title = "ESP Settings", Icon = "settings", IconColor = Color3.fromHex("#001aff")});
                UIBHVR = Tabs.VSettings:Tab({Title = "UI Settings", Icon = "settings", IconColor = Color3.fromHex("#00ff00")});
            };

            Windy:CreateComponent(Tabs.Welcome, AutoData.Welcome);
            for i = 1, #AutoData.Clients do
                Windy:CreateGroupComponent(VClients.Client, {AutoData.Clients[i]}, "Client");
            end;
            for i = 1, #AutoData.Survivor do
                Windy:CreateGroupComponent(VMain.Survivor, {AutoData.Survivor[i]}, "Survivor");
            end;
            Windy:CreateComponent(VMain.Killer, AutoData.Killer, "Killer");
            Windy:CreateDynamic(Tabs.VCharacters, VCharacters, AutoData.Characters);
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

            Window:OnDestroy(function()
                CoruTask.CoreDestroyed = true;
                Client:Cleanup();
            end);
            Window:SelectTab(1);
        end;

        local setLoadingStatus = function(val)
            if GG.LoadingSignal then GG.LoadingSignal:Fire(val); end;
        end;

        return function()
            setLoadingStatus("Loading Forsaken configuration...");
            LSecureConfig();
            setLoadingStatus("Building Forsaken interface...");
            LSecureUI();
            if not Window then
                setLoadingStatus(100);
                return;
            end;

            VoidPart.Position = V3(0, 9e9, 0);
            VoidPart.Parent = Workspace;

            setLoadingStatus("Starting Client & Hooks...");
            installHooks();
            setLoadingStatus("Initializing Forsaken threads...");
            Client:Start(Windy);

            tinsert(runtimeConns, RunService.Heartbeat:Connect(function(delta)
                if CoruTask.CoreDestroyed then
                    clearRuntimeConns();
                    return;
                end;
                applyStamina();
                if activeAzureQTE then
                    local qteUI = activeAzureQTE.UI and activeAzureQTE.UI.UI;
                    if not (qteUI and qteUI.Parent) then
                        activeAzureQTE = nil;
                    elseif Config.Survivor and Config.Survivor.AutoDisarm and not activeAzureQTE.Clicked and activeAzureQTE.QTEBounds and activeAzureQTE.CompletedZones then
                        local val = activeAzureQTE.Value;
                        if type(val) == "number" and (osclock() - activeAzureLast) >= 0.08 then
                            for idx, bound in ipairs(activeAzureQTE.QTEBounds) do
                                if not activeAzureQTE.CompletedZones[idx] and bound.Min <= val and val <= bound.Max then
                                    activeAzureLast = osclock();
                                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game);
                                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game);
                                    break;
                                end;
                            end;
                        end;
                    end;
                end;
                if Config.Client and Config.Client.TPWalk and Client.Char and Client.Hum and Client.Hum.MoveDirection.Magnitude > 0 then
                    local spd = Config.Client.TPWalkSpeed or 1;
                    Client.Char:PivotTo(Client.Char:GetPivot() + Client.Hum.MoveDirection * spd * delta * 10);
                end;
            end));

            if Config.Survivor.ESPGenerator or Config.Survivor.AutoGrabItems or Config.Survivor.ESPItems
                or Config.Survivor.AutoCollectGears or Config.Survivor.ESPGears
                or Config.Survivor.RemoveKillerWalls or Config.Survivor.ESPKillers
                or Config.Survivor.AutoEscape or Config.Survivor.AutoDisarm
                or Config.Characters.JohnDoe.RemoveTrails or Config.Characters.JohnDoe.RemoveFootprints
                or Config.Characters.JohnDoe.SmallSpikes or Config.Characters.Noli.RemoveFake
                or Config.Killer.ESPSurvivors then
                CoruTask.Handle("Forsaken-Main");
            end;
            if Config.Killer.Teleport then
                CoruTask.Handle("Killer-Teleport");
            end;
            setLoadingStatus(100);
        end;
    end;
};

