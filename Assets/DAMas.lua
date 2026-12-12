return {
    Version = "TTJYStudioERA@DAMas#1.1";
    Function = function(ctx)
        ctx = ctx or {};
        local ReplicatedStorage = game:GetService("ReplicatedStorage");
        local CollectionService = game:GetService("CollectionService");
        local Players = game:GetService("Players");
        local Stats = game:GetService("Stats");
        local Workspace = game:GetService("Workspace");

        local twait = task.wait;
        local tinsert = table.insert;
        local V3 = Vector3.new;
        local CF = CFrame.new;

        local Config = ctx.Config or (GG and GG.Configs) or {};
        local Client = ctx.Client;
        local CoruTask = ctx.CoruTask;
        local DragonLib = ctx.DragonLib;
        local Sonar = ctx.Sonar or require(ReplicatedStorage:WaitForChild("Sonar"));

        Config.Christmas = Config.Christmas or {};
        if Config.Christmas.AutoDeliveryPresent == nil then
            Config.Christmas.AutoDeliveryPresent = false;
        end;
        if Config.Christmas.AutoBakery == nil then
            Config.Christmas.AutoBakery = false;
        end;
        if Config.Christmas.AutoNutcracker == nil then
            Config.Christmas.AutoNutcracker = false;
        end;
        if Config.Christmas.FlySpeed == nil then
            Config.Christmas.FlySpeed = 300;
        end;

        local LocalPlayer = Players.LocalPlayer;
        local Terrain = Workspace.Terrain;
        local HOVER_OFFSET = V3(0, 3.5, 0);
        local tweenCfg = {AutoCollect = false};
        local schedulerRunning = false;
        local bakeryHooked = false;
        local rewardHooked = false;
        local lastBakeryStart = 0;

        local function getSonarModule(name)
            local ok, mod = pcall(Sonar, name);
            return ok and mod or nil;
        end;

        local function getChristmasFolder()
            local interactions = Workspace:FindFirstChild("Interactions");
            if not interactions then return nil; end;
            return interactions:FindFirstChild("ChristmasEvent");
        end;

        local function getRoot()
            if Client and Client.GetRoot then
                local r = Client.GetRoot();
                if r then return r; end;
            end;
            local char = LocalPlayer and LocalPlayer.Character;
            return char and (char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart);
        end;

        local function moveTo(targetPos, bp)
            if not targetPos then return; end;
            local targetCF = CF(targetPos + HOVER_OFFSET);
            if DragonLib then
                local dragon = DragonLib:GetDragon();
                if dragon then
                    if bp then
                        return dragon:PivotTo(targetCF);
                    end;
                    DragonLib:EnsureFlying(dragon);
                    DragonLib:TweenTo(dragon, targetCF, Config.Christmas.FlySpeed or 300, tweenCfg);
                    return;
                end;
            end;
            if Client and Client.Teleport then
                Client.Teleport(targetCF);
                return;
            end;
            local root = getRoot();
            if root then
                root.CFrame = targetCF;
            end;
        end;

        local function getPos(inst)
            if not inst then return nil; end;
            if inst:IsA("Attachment") then return inst.WorldPosition; end;
            if inst:IsA("BasePart") then return inst.Position; end;
            if inst:IsA("Model") then return inst:GetPivot().Position; end;
            return nil;
        end;

        local function getNearest(list, originPos)
            local best, bestDist = nil, math.huge;
            for i = 1, #list do
                local item = list[i];
                local pos = getPos(item);
                if pos then
                    local d = (pos - originPos).Magnitude;
                    if d < bestDist then
                        best = item;
                        bestDist = d;
                    end;
                end;
            end;
            return best, bestDist;
        end;

        local function isMinigameFolderReady(minigameName)
            local Constants = getSonarModule("Constants");
            if Constants and Constants.Minigame == minigameName then return true; end;

            local CMS = getSonarModule("ChristmasMinigameService");
            local TimeUtils = getSonarModule("TimeUtils");
            if not (CMS and TimeUtils) then return true; end;

            local ok, folder = pcall(CMS.GetMinigameDataFolder, minigameName);
            if not (ok and folder) then return true; end;

            local active = folder:FindFirstChild("Active");
            if active and active.Value then return true; end;

            local nextStart = folder:FindFirstChild("NextStart");
            if nextStart and nextStart.Value > 0 and nextStart.Value <= (TimeUtils.Get() + 15) then
                return true;
            end;

            local queue = folder:FindFirstChild("Queue");
            if queue and queue.Value > 0 then return true; end;

            return false;
        end;

        local function getPing()
            local ok, val = pcall(function()
                return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() / 1000;
            end);
            if not ok or type(val) ~= "number" or val ~= val then return 0.05; end;
            return math.clamp(val, 0.02, 0.4);
        end;

        local function ensureBakeryHook()
            if bakeryHooked then return; end;
            local BakeryClassClient = getSonarModule("BakeryClassClient");
            local BakeryService = getSonarModule("BakeryService");
            if not (BakeryClassClient and type(BakeryClassClient._nextOrder) == "function") then return; end;
            bakeryHooked = true;

            local oldNextOrder = BakeryClassClient._nextOrder;
            BakeryClassClient._nextOrder = function(self, ...)
                oldNextOrder(self, ...);
                if Config.Christmas.AutoBakery and self and not self.Destroyed and self.Order then
                    local targetOrder = self.Order;
                    task.spawn(function()
                        local ping = getPing();
                        twait(0.35 + ping);
                        if not Config.Christmas.AutoBakery or self.Destroyed or self.Order ~= targetOrder then return; end;

                        local icings, toppings = {}, {};
                        for ing, val in pairs(targetOrder) do
                            if val then
                                if BakeryService and BakeryService.IsIcing and BakeryService.IsIcing(ing) then
                                    tinsert(icings, ing);
                                else
                                    tinsert(toppings, ing);
                                end;
                            end;
                        end;

                        local stepWait = math.clamp(0.12 + (ping * 0.4), 0.12, 0.22);
                        for i = 1, #icings do
                            if not Config.Christmas.AutoBakery or self.Destroyed or self.Order ~= targetOrder then return; end;
                            pcall(self.AddIngredient, self, icings[i]);
                            twait(stepWait);
                        end;
                        for i = 1, #toppings do
                            if not Config.Christmas.AutoBakery or self.Destroyed or self.Order ~= targetOrder then return; end;
                            pcall(self.AddIngredient, self, toppings[i]);
                            twait(stepWait);
                        end;

                        if Config.Christmas.AutoBakery and not self.Destroyed and self.Order == targetOrder then
                            twait(0.08 + (ping * 0.25));
                            if Config.Christmas.AutoBakery and not self.Destroyed and self.Order == targetOrder then
                                pcall(self._finishOrder, self, false);
                            end;
                        end;
                    end);
                end;
            end;
        end;

        local function isDeliveryPresentReady()
            return isMinigameFolderReady("DeliveryPresent");
        end;

        local function stepDeliveryPresent()
            local Constants = getSonarModule("Constants");
            local RemoteUtils = getSonarModule("RemoteUtils");
            local DeliveryPresentService = getSonarModule("DeliveryPresentService");
            if not Constants then return 0.5; end;

            local ce = getChristmasFolder();
            local dp = ce and ce:FindFirstChild("DeliveryPresent");
            if not dp then return 0.5; end;

            if Constants.Minigame ~= "DeliveryPresent" then
                local startZone = dp:FindFirstChild("StartZone");
                local startPart = (startZone and startZone:FindFirstChild("CountdownPart")) or dp:FindFirstChild("SpawnPart") or (startZone and startZone:FindFirstChild("Part"));
                local pos = getPos(startPart);
                if pos then
                    local root = getRoot();
                    if root and (root.Position - (pos + HOVER_OFFSET)).Magnitude > 14 then
                        moveTo(pos);
                    end;
                end;
                return 0.4;
            end;

            local carrying = Constants.DeliveryPresent;
            if carrying and carrying.Color and carrying.RopeConstraint and carrying.RopeConstraint.Attachment1 then
                local chimneyAtt = Terrain:FindFirstChild(carrying.Color .. "ChimneyAttachment");
                local chimneyPos = getPos(chimneyAtt);
                if not chimneyPos then
                    local chimneys = dp:FindFirstChild("Chimneys");
                    local chimneyModel = chimneys and chimneys:FindFirstChild(carrying.Color);
                    chimneyPos = getPos(chimneyModel);
                end;
                if chimneyPos then
                    moveTo(chimneyPos);
                    return 0.15;
                end;
                return 0.25;
            end;

            local root = getRoot();
            local origin = root and root.Position or V3(0, 0, 0);

            local droppedTag = (DeliveryPresentService and DeliveryPresentService.DroppedPresentTag) or "DroppedPresent";
            local pickupTag = (DeliveryPresentService and DeliveryPresentService.PickupTag) or "DeliveryPickup";

            local candidates = {};
            local dropped = CollectionService:GetTagged(droppedTag);
            for i = 1, #dropped do
                local m = dropped[i];
                local rope = m:FindFirstChild("RopeConstraint");
                if not rope or not rope.Attachment1 then
                    tinsert(candidates, m);
                end;
            end;

            if #candidates == 0 then
                local pickups = CollectionService:GetTagged(pickupTag);
                for i = 1, #pickups do
                    tinsert(candidates, pickups[i]);
                end;
            end;

            local target = getNearest(candidates, origin);
            if target then
                local pos = getPos(target);
                if pos then
                    moveTo(pos, true);
                    if RemoteUtils then
                        local ok, remote = pcall(RemoteUtils.GetRemoteEvent, "PickUpDeliveryPresentRemote");
                        if ok and remote then
                            pcall(function() remote:FireServer(target); end);
                        end;
                    end;
                    return 0.2;
                end;
            end;

            local spawner = Terrain:FindFirstChild("PresentSpawnerAttachment");
            local spawnerPos = getPos(spawner);
            if spawnerPos then
                moveTo(spawnerPos);
            end;
            return 0.25;
        end;

        local function isBakeryReady()
            local Constants = getSonarModule("Constants");
            if Constants and Constants.Minigame == "Bakery" then return true; end;

            local PlayerWrapper = getSonarModule("PlayerWrapper");
            local TimeUtils = getSonarModule("TimeUtils");
            if not (PlayerWrapper and TimeUtils) then return false; end;

            local ok, pw = pcall(PlayerWrapper.GetClient);
            local bakeryVal = ok and pw and pw.EventData and pw.EventData:FindFirstChild("Bakery");
            if not bakeryVal then return false; end;

            return bakeryVal.Value <= TimeUtils.Get();
        end;

        local function stepBakery()
            ensureBakeryHook();
            local Constants = getSonarModule("Constants");
            if not Constants then return 0.5; end;

            if Constants.Minigame == "Bakery" then
                return 0.35;
            end;

            local ce = getChristmasFolder();
            local bakery = ce and ce:FindFirstChild("Bakery");
            local startZone = bakery and bakery:FindFirstChild("StartZone");
            local startPart = startZone and startZone:FindFirstChild("Part");
            local pos = getPos(startPart);
            if pos then
                local root = getRoot();
                if root and (root.Position - pos).Magnitude > 14 then
                    moveTo(pos - V3(0, 8, 0));
                end;
            end;

            if (os.clock() - lastBakeryStart) < 6 then
                return 0.5;
            end;

            local RemoteUtils = getSonarModule("RemoteUtils");
            local BakeryClient = getSonarModule("BakeryClient");
            if RemoteUtils and BakeryClient then
                local ok, startRF = pcall(RemoteUtils.GetRemoteFunction, "StartBakeryMinigameRemote");
                if ok and startRF then
                    lastBakeryStart = os.clock();
                    local invoked, started = pcall(function() return startRF:InvokeServer(); end);
                    if invoked and started and BakeryClient.Start then
                        pcall(BakeryClient.Start);
                        return 1.0;
                    end;
                end;
            end;

            return 0.5;
        end;

        local function isNutcrackerReady()
            return isMinigameFolderReady("Nutcracker");
        end;

        local function stepNutcracker()
            local Constants = getSonarModule("Constants");
            local NutcrackerService = getSonarModule("NutcrackerService");
            if not Constants then return 0.5; end;

            local ce = getChristmasFolder();
            local nc = ce and ce:FindFirstChild("Nutcracker");
            if not nc then return 0.5; end;

            if Constants.Minigame ~= "Nutcracker" then
                local startZone = nc:FindFirstChild("StartZone");
                local startPart = (startZone and startZone:FindFirstChild("CountdownPart")) or nc:FindFirstChild("TeleportPart") or (startZone and startZone:FindFirstChild("Part"));
                local pos = getPos(startPart);
                if pos then
                    local root = getRoot();
                    if root and (root.Position - (pos + HOVER_OFFSET)).Magnitude > 14 then
                        moveTo(pos);
                    end;
                end;
                return 0.4;
            end;

            local root = getRoot();
            local origin = root and root.Position or V3(0, 0, 0);
            local tag = (NutcrackerService and NutcrackerService.NutcrackerTag) or "Nutcracker";
            local tagged = CollectionService:GetTagged(tag);

            local targets = {};
            for i = 1, #tagged do
                local m = tagged[i];
                local upVal = m:FindFirstChild("Up");
                local isUp = (upVal and upVal.Value) or (m:GetAttribute("ShowPrompt") == true);
                if isUp and m:GetAttribute("Penguin") ~= true then
                    local part = m:FindFirstChild("BasePart") or m.PrimaryPart;
                    if part then
                        tinsert(targets, part);
                    end;
                end;
            end;

            local targetPart = getNearest(targets, origin);
            if targetPart then
                local pos = getPos(targetPart);
                if pos and DragonLib then
                    local dragon = DragonLib:GetDragon();
                    if dragon and dragon.PrimaryPart then
                        DragonLib:EnsureFlying(dragon);
                        if (dragon.PrimaryPart.Position - pos).Magnitude > 42 then
                            DragonLib:SetBreath(dragon, false);
                            DragonLib:TweenTo(dragon, CF(pos + HOVER_OFFSET, pos), Config.Christmas.FlySpeed or 300, tweenCfg);
                            return 0.1;
                        end;
                        dragon:PivotTo(CF(dragon.PrimaryPart.Position, pos));
                        local firing, soundRE = DragonLib:SetBreath(dragon, true);
                        if firing and soundRE then
                            soundRE:FireServer("Breath", "Nutcrackers", targetPart);
                        end;
                        return 0.1;
                    end;
                end;
                if pos then
                    moveTo(pos);
                end;
                return 0.15;
            end;

            if DragonLib then
                local dragon = DragonLib:GetDragon(true);
                if dragon then
                    DragonLib:SetBreath(dragon, false);
                end;
            end;

            return 0.2;
        end;

        local MinigameOrder = {
            "DeliveryPresent",
            "Bakery",
            "Nutcracker",
        };

        local Minigames = {
            DeliveryPresent = {
                Title = "Auto Delivery Present",
                Desc = "Automatically joins the Delivery Present minigame and delivers presents to matching chimneys.",
                ConfigKey = "AutoDeliveryPresent",
                IsReady = isDeliveryPresentReady,
                Step = stepDeliveryPresent,
            },
            Bakery = {
                Title = "Auto Bakery",
                Desc = "Automatically joins the Bakery minigame and completes cookie orders.",
                ConfigKey = "AutoBakery",
                IsReady = isBakeryReady,
                Step = stepBakery,
            },
            Nutcracker = {
                Title = "Auto Nutcracker",
                Desc = "Automatically joins the Nutcracker minigame and hits valid nutcrackers while avoiding penguins.",
                ConfigKey = "AutoNutcracker",
                IsReady = isNutcrackerReady,
                Step = stepNutcracker,
            },
        };

        local function anyEnabled()
            for i = 1, #MinigameOrder do
                local entry = Minigames[MinigameOrder[i]];
                if entry and Config.Christmas[entry.ConfigKey] then
                    return true;
                end;
            end;
            return false;
        end;

        local function fireGuiClick(btn)
            if not btn then return; end;
            if firesignal then
                pcall(firesignal, btn.MouseButton1Click);
                return;
            end;
            if getconnections then
                for _, conn in next, getconnections(btn.MouseButton1Click) do
                    pcall(conn.Fire, conn);
                end;
            end;
        end;

        local function setupAutoClaimReward()
            if rewardHooked then return; end;
            local pg = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui");
            local mg = pg and pg:FindFirstChild("MinigamesGui");
            local rewardFrame = mg and mg:FindFirstChild("RewardFrame");
            local rewardsFrame = rewardFrame and rewardFrame:FindFirstChild("RewardsFrame");
            if not rewardsFrame then return; end;
            rewardHooked = true;

            local function handleRewardChild(v)
                if not anyEnabled() or (CoruTask and CoruTask.CoreDestroyed) then return; end;
                task.delay(0.8 + getPing(), function()
                    if not anyEnabled() or (CoruTask and CoruTask.CoreDestroyed) then return; end;
                    if v and v.Parent and v:IsA("ImageButton") and v.Visible then
                        local claimBtn = v:FindFirstChild("ClaimButton");
                        if claimBtn and claimBtn.Visible then
                            fireGuiClick(claimBtn:FindFirstChild("UpperLabel") or claimBtn);
                        end;
                    end;
                    task.delay(0.8 + getPing(), function()
                        if not rewardFrame.Visible then return; end;
                        local closeBtn = rewardFrame:FindFirstChild("CloseButton");
                        if closeBtn and closeBtn.Visible then
                            fireGuiClick(closeBtn:FindFirstChild("UpperLabel") or closeBtn);
                        end;
                    end);
                end);
            end;

            rewardsFrame.ChildAdded:Connect(handleRewardChild);
            for _, child in ipairs(rewardsFrame:GetChildren()) do
                handleRewardChild(child);
            end;
        end;

        local function ensureScheduler()
            if schedulerRunning then return; end;
            schedulerRunning = true;
            tweenCfg.AutoCollect = true;
            setupAutoClaimReward();

            task.spawn(function()
                while anyEnabled() and not (CoruTask and CoruTask.CoreDestroyed) do
                    local Constants = getSonarModule("Constants");
                    local activeName = Constants and Constants.Minigame;
                    local ran = false;

                    if activeName and Minigames[activeName] and Config.Christmas[Minigames[activeName].ConfigKey] then
                        local ok, delayTime = pcall(Minigames[activeName].Step);
                        twait(ok and tonumber(delayTime) or 0.35);
                        ran = true;
                    else
                        for i = 1, #MinigameOrder do
                            local key = MinigameOrder[i];
                            local entry = Minigames[key];
                            if entry and Config.Christmas[entry.ConfigKey] then
                                local okReady, ready = pcall(entry.IsReady);
                                if okReady and ready then
                                    local okStep, delayTime = pcall(entry.Step);
                                    twait(okStep and tonumber(delayTime) or 0.35);
                                    ran = true;
                                    break;
                                end;
                            end;
                        end;
                    end;

                    if not ran then
                        twait(0.5);
                    end;
                end;
                tweenCfg.AutoCollect = false;
                schedulerRunning = false;
            end);
        end;

        local function BuildUI(tab)
            if not tab then return; end;
            setupAutoClaimReward();
            for i = 1, #MinigameOrder do
                local key = MinigameOrder[i];
                local entry = Minigames[key];
                if entry then
                    tab:Toggle({
                        Title = entry.Title,
                        Desc = entry.Desc,
                        Value = Config.Christmas[entry.ConfigKey],
                        Callback = function(v)
                            Config.Christmas[entry.ConfigKey] = v;
                            tweenCfg.AutoCollect = anyEnabled();
                            if v then
                                ensureScheduler();
                            end;
                        end,
                    });
                end;
            end;

            if anyEnabled() then
                ensureScheduler();
            end;
        end;

        return {
            MinigameOrder = MinigameOrder,
            Minigames = Minigames,
            BuildUI = BuildUI,
        };
    end;
};
