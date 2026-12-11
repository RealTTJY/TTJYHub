return {
    Version = "TTJYStudioERA@CoSQuest#1.1";
    Function = function(opts)
        opts = opts or {};

        local Players = game:GetService("Players");
        local Workspace = game:GetService("Workspace");
        local ReplicatedStorage = game:GetService("ReplicatedStorage");
        local CollectionService = game:GetService("CollectionService");
        local HttpService = game:GetService("HttpService");
        local GG = (getgenv and getgenv()) or _G or shared;

        local Config = opts.Config;
        local CoruTask = opts.CoruTask;
        local Client = opts.Client;

        local _twait = task.wait;
        local tspawn = task.spawn;
        local setid = setthreadidentity or (syn and syn.set_thread_identity);
        local twait = function(s)
            local r = _twait(s);
            if setid then pcall(setid, 8); end;
            return r;
        end;
        local tinsert = table.insert;
        local tsort = table.sort;
        local mabs = math.abs;
        local mclamp = math.clamp;
        local mfloor = math.floor;
        local osclock = os.clock;
        local CF = CFrame.new;
        local CFLookAt = CFrame.lookAt;
        local V3 = Vector3.new;
        local RAY = Ray.new;

        local GetPivot = Workspace.GetPivot;
        local PivotTo = Workspace.PivotTo;
        local GetAttribute = game.GetAttribute;
        local SetAttribute = game.SetAttribute;
        local FindFirstChild = game.FindFirstChild;
        local GetChildren = game.GetChildren;

        local LP = (Client and Client.Player) or Players.LocalPlayer;
        local PSG = LP:WaitForChild("PlayerGui", 15);

        local Runtime = {};
        local S = nil;
        local LastSniffTick = 0;
        local LastTailDropTick = 0;
        local LastAttackTick = 0;
        local BuyEulopiiRetryAt = 0;
        local RegionSafeCF = {};
        local UnreachableNPC = {};
        local SkipShoomUntil = {};
        local NoMudUntil = {};
        local NoEatUntil = {};
        local PendingNPCs = {};
        local NPCSignalsHooked = false;
        local LastStatus = "Idle";
        local TutorialStuckSince = nil;
        local ResettingSlot = false;

        local function getPingWait(base)
            local pingFn = Runtime.Util and Runtime.Util.WaitPing;
            if pingFn then return pingFn(base); end;
            local p = 0.1;
            pcall(function() p = mclamp(LP:GetNetworkPing(), 0, 1.5); end);
            return base + p;
        end;

        local function getClampedPing(base)
            return mclamp(getPingWait(base), 0.1, 3.0);
        end;

        local function safeTp(cf, delaySec)
            local char = (Client and Client.Char and Client.Char.Parent and Client.Char) or LP.Character;
            if char and char.Parent and cf then
                PivotTo(char, cf);
            end;
            if delaySec and delaySec > 0 then twait(delaySec); end;
        end;

        local function getSafePos(inst)
            if typeof(inst) ~= "Instance" then return nil; end;
            if inst:IsA("BasePart") then return inst.Position; end;
            if inst:IsA("PVInstance") then return GetPivot(inst).Position; end;
            return nil;
        end;

        local function getRootPos()
            local root = (Client and Client.Root and Client.Root.Parent and Client.Root);
            if root then return getSafePos(root); end;
            local char = (Client and Client.Char and Client.Char.Parent and Client.Char) or LP.Character;
            if char and char.Parent then
                return getSafePos(char);
            end;
            return nil;
        end;

        local function ensureSonar()
            if S and S.Ready then return S; end;
            local sonarMod = FindFirstChild(ReplicatedStorage, "Sonar");
            if not sonarMod then return nil; end;
            local ok, sonar = pcall(require, sonarMod);
            if not ok or not sonar or (type(sonar) ~= "function" and type(sonar) ~= "table") then return nil; end;

            local function getMod(name)
                local sOk, mod = pcall(sonar, name);
                return sOk and mod or nil;
            end;

            local su = getMod("StorageUtils");
            local rawRegs = nil;
            local rawTrial = nil;
            if su and su.Get then
                local rOk, regMod = pcall(sonar, su.Get("Regions"));
                if rOk then rawRegs = regMod; end;
                local tOk, trialMod = pcall(sonar, su.Get("TrialCreatures"));
                if tOk then rawTrial = trialMod; end;
            end;

            local remotes = FindFirstChild(ReplicatedStorage, "Remotes");
            local function getRE(name)
                return remotes and FindFirstChild(remotes, name) or nil;
            end;

            S = {
                Ready = true;
                Sonar = sonar;
                PlayerWrapper = getMod("PlayerWrapper");
                Constants = getMod("Constants");
                RegionUtils = getMod("RegionUtils");
                MinimapTracker = getMod("MinimapTracker");
                CreatureInfoService = getMod("CreatureInfoService");
                DisplayUtils = getMod("DisplayUtils");
                MissionsService = getMod("MissionsService");
                CharacterOwnerUtils = getMod("CharacterOwnerUtils");
                Button3D = getMod("Button3D");
                DeathClient = getMod("DeathClient");
                SaveSelectionClient = getMod("SaveSelectionClient");
                TutorialClient = getMod("TutorialClient");
                CreatureShopGui = getMod("CreatureShopGui");
                ShoomPile = getMod("ShoomPile");
                RegionsData = rawRegs;
                TrialCreatures = rawTrial;
                RE = {
                    RestartSlot = getRE("RestartSlotRemote");
                    Mud = getRE("Mud");
                    NPCDamage = getRE("NPCDamageRemote");
                    CharactersDamage = getRE("CharactersDamageRemote");
                    Drink = getRE("DrinkRemote");
                    Food = getRE("Food");
                    GenericSelfDamage = getRE("GenericSelfDamage");
                    OutOfBoundsSelfDamage = getRE("OutOfBoundsSelfDamage");
                    Drown = getRE("DrownRemote");
                    ActivateAbility = getRE("ActivateAbility");
                    PurchaseCreature = getRE("PurchaseCreatureRemote");
                    Despawn = getRE("DespawnRemote");
                };
            };
            if not (S.PlayerWrapper and S.RegionUtils and S.MissionsService) then
                S.Ready = false;
                return nil;
            end;
            return S;
        end;

        local function getClientWrapper()
            local mods = ensureSonar();
            if not (mods and mods.PlayerWrapper) then return nil; end;
            local ok, pw = pcall(mods.PlayerWrapper.GetClient);
            if ok and pw then return pw; end;
            ok, pw = pcall(function() return mods.PlayerWrapper:GetClient(); end);
            return ok and pw or nil;
        end;

        local function getPlayerData()
            local pw = getClientWrapper();
            if pw and pw.PlayerData then return pw.PlayerData; end;
            local pdGui = PSG and FindFirstChild(PSG, "PlayerDataGui");
            return pdGui and FindFirstChild(pdGui, "Data") or nil;
        end;

        local function getSlotFolder(slotName)
            local pd = getPlayerData();
            if not pd then return nil; end;
            local direct = FindFirstChild(pd, slotName);
            if direct then return direct; end;
            local stored = FindFirstChild(pd, "Slots");
            return stored and FindFirstChild(stored, slotName) or nil;
        end;

        local function getSlotDeathPoints(slot)
            if not slot then return 0; end;
            local mods = ensureSonar();
            if mods and mods.CreatureInfoService and mods.CreatureInfoService.GetTotalDeathPoints then
                local ok, val = pcall(mods.CreatureInfoService.GetTotalDeathPoints, slot);
                if ok and type(val) == "number" then return val; end;
            end;
            return 0;
        end;

        local function getDisplaySpecies(rawName)
            if type(rawName) ~= "string" or rawName == "" then return "Empty"; end;
            local mods = ensureSonar();
            if mods and mods.CreatureInfoService and mods.DisplayUtils then
                local ok, sp = pcall(mods.CreatureInfoService.GetSpeciesFromName, rawName);
                if ok and sp then
                    local ok2, dn = pcall(mods.DisplayUtils.GetDisplayName, sp.Name, sp);
                    if ok2 and type(dn) == "string" and dn ~= "" then return dn; end;
                end;
            end;
            return rawName;
        end;

        local function formatSlotLine(slotName)
            local s = getSlotFolder(slotName);
            if not s then return slotName .. ": Loading..."; end;
            local dinoVal = FindFirstChild(s, "Dino");
            local dino = dinoVal and dinoVal.Value or "";
            if dino == "" then return slotName .. ": Empty"; end;
            local age = FindFirstChild(s, "Age") and mfloor(s.Age.Value) or 0;
            local hp = FindFirstChild(s, "Health") and mfloor(s.Health.Value) or 0;
            local deadVal = FindFirstChild(s, "Dead") and s.Dead.Value;
            local isDead = deadVal or hp <= 0;
            local dp = getSlotDeathPoints(s);
            local statusStr = isDead and "Dead" or ("HP " .. tostring(hp));
            return string.format("%s: %s | Age %d | %s | DP %d", slotName, getDisplaySpecies(dino), age, statusStr, dp);
        end;

        local function refreshSlotUI(statusMsg)
            if setid then pcall(setid, 8); end;
            if statusMsg then LastStatus = statusMsg; end;
            local GG = (getgenv and getgenv()) or _G;
            local windy = GG and GG.Windy;
            local cache = windy and windy.ScriptCache;
            if not cache then return; end;

            local lines = {};
            for i = 1, 3 do
                tinsert(lines, formatSlotLine("Slot" .. i));
            end;
            local selected = Config and Config.AutoQuest and Config.AutoQuest.TargetSlot or "Slot1";
            local summary = string.format("Status: %s\nSelected: %s\n%s", tostring(LastStatus), tostring(selected), table.concat(lines, "\n"));

            local para = cache.Quest_StatusInfo;
            local drp = cache.Quest_SlotDropdown;
            local selLine = formatSlotLine(selected);
            tspawn(function()
                if setid then pcall(setid, 8); end;
                if para then
                    pcall(function()
                        if para.ParagraphFrame and para.ParagraphFrame.SetDesc then
                            para.ParagraphFrame:SetDesc(summary);
                        elseif para.SetDesc then
                            para:SetDesc(summary);
                        end;
                    end);
                end;
                if drp then
                    pcall(function()
                        if drp.DropdownFrame and drp.DropdownFrame.SetDesc then
                            drp.DropdownFrame:SetDesc(selLine);
                        elseif drp.SetDesc then
                            drp:SetDesc(selLine);
                        end;
                    end);
                end;
            end);
        end;

        local function clickButton3D(btn)
            if not (btn and btn.Parent) then return false; end;
            local mods = ensureSonar();
            if mods and mods.Button3D and mods.Button3D.IsButton then
                local ok, obj = pcall(function() return mods.Button3D:IsButton(btn); end);
                if ok and obj and obj.OnClick then
                    for _, fn in pairs(obj.OnClick) do
                        tspawn(fn);
                    end;
                    return true;
                end;
            end;
            local upper = FindFirstChild(btn, "UpperLabel") or btn;
            if getconnections then
                local fired = false;
                for _, sigName in ipairs({"MouseButton1Click", "Activated"}) do
                    local sig = upper[sigName];
                    if sig then
                        for _, conn in ipairs(getconnections(sig)) do
                            fired = true;
                            tspawn(function() conn:Fire(); end);
                        end;
                    end;
                end;
                if fired then return true; end;
            end;
            return false;
        end;

        local function dismissBlockingPrompts()
            if not PSG then return; end;
            local mods = ensureSonar();
            for _, guiName in ipairs({"SaveSelectionGui", "PromptGui", "PopupGui"}) do
                local gui = FindFirstChild(PSG, guiName);
                if gui and gui.Enabled then
                    for _, d in ipairs(gui:GetDescendants()) do
                        if d:IsA("TextLabel") and d.Visible then
                            local txt = string.lower(d.Text or "");
                            if txt == "got it!" or txt == "okay" or txt == "ok" or txt == "close" then
                                local btn = d:FindFirstAncestorOfClass("ImageButton") or d:FindFirstAncestorOfClass("TextButton");
                                if btn then
                                    if btn.Name == "UpperLabel" and btn.Parent and (btn.Parent:IsA("GuiButton")) then
                                        btn = btn.Parent;
                                    end;
                                    if btn.Visible and (not mods or not mods.Button3D or mods.Button3D:IsButton(btn) or btn:IsA("GuiButton")) then
                                        clickButton3D(btn);
                                        twait(0.3);
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        local function handleTutorial()
            local cfg = Config and Config.AutoQuest;
            if not (cfg and cfg.AutoSkipTutorial and PSG) then return false; end;
            local mods = ensureSonar();
            if not mods then return false; end;

            local handled = false;
            local tutGui = FindFirstChild(PSG, "TutorialGui");
            if tutGui and tutGui.Enabled then
                local selFrame = FindFirstChild(tutGui, "SelectionFrame");
                if selFrame and selFrame.Visible then
                    local slotsFrame = FindFirstChild(selFrame, "SlotsFrame");
                    if slotsFrame then
                        local pick = FindFirstChild(slotsFrame, "Vin'rou") or FindFirstChild(slotsFrame, "Sochuri");
                        if not pick then
                            for _, ch in ipairs(GetChildren(slotsFrame)) do
                                local sb = ch:FindFirstChild("SelectButton", true);
                                if sb and sb.Visible then pick = ch; break; end;
                            end;
                        end;
                        local selBtn = pick and pick:FindFirstChild("SelectButton", true);
                        if selBtn and selBtn.Visible then
                            clickButton3D(selBtn);
                            handled = true;
                            twait(0.8);
                        end;
                    end;
                end;

                local talkFrame = FindFirstChild(tutGui, "TalkFrame");
                if talkFrame and talkFrame.Visible then
                    local skipBtn = FindFirstChild(talkFrame, "SkipButton");
                    local nextBtn = FindFirstChild(talkFrame, "NextButton");
                    if skipBtn and skipBtn.Visible then
                        clickButton3D(skipBtn);
                        handled = true;
                        twait(0.6);
                    elseif nextBtn and nextBtn.Visible then
                        clickButton3D(nextBtn);
                        handled = true;
                        twait(0.6);
                    end;
                end;
            end;

            local editorGui = FindFirstChild(PSG, "EditorGui");
            local editFrame = editorGui and FindFirstChild(editorGui, "EditFrame");
            if editFrame and editFrame.Visible then
                local playBtn = editFrame:FindFirstChild("PlayButton", true);
                if playBtn and playBtn.Visible then
                    clickButton3D(playBtn);
                    handled = true;
                    twait(1.2);
                end;
            end;

            if mods.Constants and mods.Constants.InTutorial then
                if not TutorialStuckSince then
                    TutorialStuckSince = osclock();
                elseif osclock() - TutorialStuckSince > 15 and mods.TutorialClient then
                    pcall(mods.TutorialClient.EndPrimaryTutorial);
                    pcall(mods.TutorialClient.SkipTutorial);
                    TutorialStuckSince = nil;
                    handled = true;
                    twait(0.8);
                end;
            else
                TutorialStuckSince = nil;
            end;

            return handled;
        end;

        local function findSpeciesSlot(speciesName)
            for i = 1, 3 do
                local name = "Slot" .. i;
                local s = getSlotFolder(name);
                local dino = s and FindFirstChild(s, "Dino") and s.Dino.Value;
                if dino == speciesName then
                    return name, s;
                end;
            end;
            return nil, nil;
        end;

        local function hasEmptySlot()
            for i = 1, 3 do
                local s = getSlotFolder("Slot" .. i);
                local dino = s and FindFirstChild(s, "Dino") and s.Dino.Value or "";
                if dino == "" then return true, "Slot" .. i; end;
            end;
            return false, nil;
        end;

        local function tryBuyEulopiiViaShop(mods)
            local csg = mods and mods.CreatureShopGui;
            if not (csg and csg.Open) then return false; end;
            pcall(csg.Open);
            twait(1.1);
            local shopGui = PSG and FindFirstChild(PSG, "CreatureShopGui");
            if not (shopGui and shopGui.Enabled) then return false; end;
            local cont = FindFirstChild(shopGui, "ContainerFrame");
            local shop = cont and FindFirstChild(cont, "ShopFrame");
            local tabs = shop and FindFirstChild(shop, "TabFrames");
            local trial = tabs and FindFirstChild(tabs, "Trial");
            local tabBar = shop and FindFirstChild(shop, "TabButtons");
            local topFrame = tabBar and FindFirstChild(tabBar, "TopFrame");
            local tabBtn = topFrame and FindFirstChild(topFrame, "Trial");
            if tabBtn and trial and not trial.Visible then
                clickButton3D(tabBtn);
                twait(1.0);
            end;
            local scroll = trial and FindFirstChild(trial, "ContainerFrame") and FindFirstChild(trial.ContainerFrame, "ScrollingFrame");
            local card = nil;
            if scroll and trial.Visible then
                for _ = 1, 30 do
                    for _, c in ipairs(GetChildren(scroll)) do
                        if c:IsA("GuiButton") then
                            local nl = FindFirstChild(c, "NameLabel")
                                or (FindFirstChild(c, "BackgroundLabel") and FindFirstChild(c.BackgroundLabel, "NameLabel"));
                            if c.Name == "Eulopii" or (nl and nl.Text == "Eulopii") then
                                card = c;
                                break;
                            end;
                        end;
                    end;
                    if card then break; end;
                    twait(0.2);
                end;
            end;
            if card then
                clickButton3D(card);
                twait(0.9);
                local sel = FindFirstChild(trial, "SelectFrame") and FindFirstChild(trial.SelectFrame, "Selected");
                local selName = sel and FindFirstChild(sel, "NameLabel");
                local buyBtn = sel and FindFirstChild(sel, "BuyButton");
                local hitBtn = buyBtn and (FindFirstChild(buyBtn, "UpperLabel") or buyBtn);
                if selName and selName.Text == "Eulopii" and hitBtn then
                    clickButton3D(hitBtn);
                    twait(1.5);
                end;
            end;
            if csg.Close then pcall(csg.Close); end;
            return findSpeciesSlot("Eulopii") ~= nil;
        end;

        local function ensureTargetSpecies()
            local cfg = Config and Config.AutoQuest;
            if not (cfg and cfg.AutoBuyEulopii) then return false; end;

            local eulName = findSpeciesSlot("Eulopii");
            if eulName then
                if cfg.TargetSlot ~= eulName then
                    cfg.TargetSlot = eulName;
                    refreshSlotUI("Using Eulopii (" .. eulName .. ")");
                end;
                return true;
            end;

            if osclock() < BuyEulopiiRetryAt then return false; end;
            if not hasEmptySlot() then return false; end;

            local pd = getPlayerData();
            local coins = pd and FindFirstChild(pd, "Coins") and pd.Coins.Value or 0;
            local mods = ensureSonar();
            local minCost = (mods and mods.TrialCreatures and tonumber(mods.TrialCreatures["Eulopii"])) or 5;
            if coins < minCost then return false; end;

            BuyEulopiiRetryAt = osclock() + 10;
            refreshSlotUI("Buying Eulopii (" .. minCost .. " Shooms)...");
            local bought = false;
            if mods and mods.RE and mods.RE.PurchaseCreature then
                local ok = pcall(function()
                    mods.RE.PurchaseCreature:InvokeServer("TrialCreatures", "Eulopii", false);
                end);
                if ok then
                    twait(0.6);
                    bought = findSpeciesSlot("Eulopii") ~= nil;
                end;
            end;
            if not bought then
                bought = tryBuyEulopiiViaShop(mods);
            end;
            eulName = findSpeciesSlot("Eulopii");
            if eulName then
                cfg.TargetSlot = eulName;
                refreshSlotUI("Bought Eulopii -> " .. eulName);
                return true;
            end;
            return false;
        end;

        local function pickValidSlotName()
            local cfg = Config and Config.AutoQuest;
            local desired = (cfg and cfg.TargetSlot) or "Slot1";
            local slot = getSlotFolder(desired);
            if slot and FindFirstChild(slot, "Dino") and slot.Dino.Value ~= "" then
                return desired, slot;
            end;
            for i = 1, 3 do
                local name = "Slot" .. i;
                local s = getSlotFolder(name);
                if s and FindFirstChild(s, "Dino") and s.Dino.Value ~= "" then
                    return name, s;
                end;
            end;
            return desired, slot;
        end;

        local function handleDeathAndSpawn()
            local cfg = Config and Config.AutoQuest;
            local mods = ensureSonar();
            if not mods then return false; end;

            local deathGui = PSG and FindFirstChild(PSG, "DeathGui");
            local inDeath = (mods.Constants and mods.Constants.InDeathScreen) or (deathGui and deathGui.Enabled);
            if inDeath then
                refreshSlotUI("Claiming Death Rewards...");
                handleTutorial();
                if mods.DeathClient and mods.DeathClient.Close then
                    pcall(mods.DeathClient.Close);
                    twait(1.5);
                else
                    local retBtn = deathGui and deathGui:FindFirstChild("Return", true);
                    if retBtn and retBtn.Visible then
                        clickButton3D(retBtn);
                        twait(1.5);
                    end;
                end;
                return false;
            end;

            local char = (Client and Client.Char and Client.Char.Parent and Client.Char) or LP.Character;
            if char and char.Parent then
                if Runtime.Util and Runtime.Util.TryBindCharacter and Runtime.State and not Runtime.State.CharacterData then
                    Runtime.Util.TryBindCharacter(char);
                end;
                return true;
            end;

            if not (cfg and cfg.AutoSpawn) then
                refreshSlotUI("Waiting for Spawn");
                return false;
            end;

            dismissBlockingPrompts();
            ensureTargetSpecies();
            local pw = getClientWrapper();
            local cis = mods.CreatureInfoService;
            local slotName, slot = pickValidSlotName();
            if not (pw and cis and slot) then
                refreshSlotUI("Waiting for Slot Data");
                return false;
            end;

            local dino = FindFirstChild(slot, "Dino") and slot.Dino.Value or "";
            if dino == "" then
                refreshSlotUI("Selected Slot Empty");
                return false;
            end;

            local okSpawn, canSpawn = pcall(cis.CanSpawnAsCreature, pw, slot);
            if okSpawn and canSpawn ~= true then
                local deadVal = FindFirstChild(slot, "Dead") and slot.Dead.Value;
                local hpVal = FindFirstChild(slot, "Health") and slot.Health.Value or 0;
                if canSpawn == "CreatureDead" or deadVal or hpVal <= 0 then
                    refreshSlotUI("Restarting " .. slotName .. "...");
                    if mods.RE.RestartSlot then
                        pcall(function() mods.RE.RestartSlot:InvokeServer(slotName, false); end);
                        twait(1.0);
                    end;
                end;
            end;

            okSpawn, canSpawn = pcall(cis.CanSpawnAsCreature, pw, slot);
            if okSpawn and canSpawn == true and mods.SaveSelectionClient and mods.SaveSelectionClient.Spawn then
                refreshSlotUI("Spawning " .. slotName .. "...");
                pcall(mods.SaveSelectionClient.Spawn, slotName);
                local deadline = osclock() + 10;
                while osclock() < deadline do
                    if (Client and Client.Char and Client.Char.Parent) or (LP.Character and LP.Character.Parent) then
                        break;
                    end;
                    twait(0.25);
                end;
                twait(0.8);
                return (LP.Character and LP.Character.Parent) ~= nil;
            end;

            return false;
        end;

        local function hasSpawnImmunity()
            local char = (Client and Client.Char and Client.Char.Parent and Client.Char) or LP.Character;
            local ails = char and FindFirstChild(char, "Ailments");
            return ails and GetAttribute(ails, "SpawnImmunity") ~= nil;
        end;

        local function killCurrentCharacter(statusMsg, stopPredicate)
            local cfg = Config and Config.AutoQuest;
            local mods = ensureSonar();
            if not (cfg and mods) then return false; end;

            ResettingSlot = true;
            if statusMsg then refreshSlotUI(statusMsg); end;
            local char = (Client and Client.Char and Client.Char.Parent and Client.Char) or LP.Character;
            local ails = char and FindFirstChild(char, "Ailments");
            if ails and GetAttribute(ails, "AdminImmunity") ~= nil then
                SetAttribute(ails, "AdminImmunity", nil);
            end;

            for _ = 1, 15 do
                if not cfg.Enabled or (stopPredicate and not stopPredicate()) or (CoruTask and CoruTask.CoreDestroyed) then break; end;
                if (mods.Constants and mods.Constants.InDeathScreen) or not (LP.Character and LP.Character.Parent) then
                    ResettingSlot = false;
                    return true;
                end;
                if mods.RE.GenericSelfDamage then
                    pcall(function() mods.RE.GenericSelfDamage:FireServer(0, 50); end);
                end;
                if mods.RE.OutOfBoundsSelfDamage then
                    pcall(function() mods.RE.OutOfBoundsSelfDamage:FireServer(500); end);
                end;
                if mods.RE.Drown then
                    pcall(function() mods.RE.Drown:FireServer(); end);
                end;
                twait(0.45);
            end;
            ResettingSlot = false;
            return true;
        end;

        local function triggerAutoDeathIfReady()
            local cfg = Config and Config.AutoQuest;
            if not (cfg and cfg.AutoDeathRestart) then return false; end;
            local mods = ensureSonar();
            local slotName, slot = pickValidSlotName();
            if not (mods and slot) then return false; end;

            local age = FindFirstChild(slot, "Age") and slot.Age.Value or 0;
            local dp = getSlotDeathPoints(slot);
            local needAge = cfg.TargetAge or 100;
            local needDP = cfg.MinDeathPoints or 0;
            if age < needAge or dp < needDP then return false; end;

            if hasSpawnImmunity() then return false; end;

            return killCurrentCharacter(
                string.format("Resetting %s (Age %d, DP %d)...", slotName, mfloor(age), dp),
                function() return cfg.AutoDeathRestart; end
            );
        end;

        local function ensureCorrectSpawnedSlot()
            local cfg = Config and Config.AutoQuest;
            if not (cfg and cfg.Enabled and cfg.AutoSpawn) then return false; end;
            local mods = ensureSonar();
            if not mods then return false; end;

            local desiredSlotName, desiredSlot = pickValidSlotName();
            local desiredDino = desiredSlot and FindFirstChild(desiredSlot, "Dino") and desiredSlot.Dino.Value or "";
            if desiredDino == "" then return false; end;

            local pw = getClientWrapper();
            local cc = pw and pw.GetCurrentCharacter and pw:GetCurrentCharacter();
            local curSlotObj = pw and pw.GetCurrentSlot and pw:GetCurrentSlot();
            local curSlotName = (curSlotObj and curSlotObj.Name)
                or (cc and tostring(cc.SlotIndex or cc.Slot or ""))
                or "";
            if not string.match(curSlotName, "^Slot%d+$") then return false; end;
            if curSlotName == desiredSlotName then return false; end;

            refreshSlotUI("Switching " .. curSlotName .. " -> " .. desiredSlotName .. "...");
            if mods.SaveSelectionClient and mods.SaveSelectionClient.Return then
                pcall(mods.SaveSelectionClient.Return, true);
            elseif mods.RE.Despawn then
                pcall(function() mods.RE.Despawn:InvokeServer(); end);
            end;

            local deadline = osclock() + 4.0;
            while osclock() < deadline do
                if not cfg.Enabled or (CoruTask and CoruTask.CoreDestroyed) then return true; end;
                if not (LP.Character and LP.Character.Parent) or (mods.Constants and mods.Constants.SaveSelection) then
                    return true;
                end;
                twait(0.2);
            end;

            if mods.RE.Despawn then
                pcall(function() mods.RE.Despawn:InvokeServer(); end);
                twait(0.8);
            end;

            if not (LP.Character and LP.Character.Parent) or (mods.Constants and mods.Constants.SaveSelection) then
                return true;
            end;

            if not hasSpawnImmunity() then
                killCurrentCharacter("Exiting " .. curSlotName .. " -> " .. desiredSlotName .. "...");
            else
                twait(1.0);
            end;
            return true;
        end;

        local function getCurrentRegion(pos)
            local mods = ensureSonar();
            local p = pos or getRootPos();
            if not (mods and mods.RegionUtils and mods.RegionUtils.getRegionFromPosition and p) then return nil; end;
            local ok, reg = pcall(mods.RegionUtils.getRegionFromPosition, p);
            return ok and reg or nil;
        end;

        local function syncRegion(regName, targetCF)
            if targetCF then safeTp(targetCF); end;
            local mods = ensureSonar();
            local mt = mods and mods.MinimapTracker;
            local mtGet = mt and mt.GetCurrentRegion;
            if mtGet then
                local curMT = mtGet();
                if curMT ~= regName then
                    local deadline = osclock() + 5.5;
                    while osclock() < deadline do
                        if CoruTask and CoruTask.CoreDestroyed then return false; end;
                        local cfg = Config and Config.AutoQuest;
                        if not (cfg and cfg.Enabled) then return false; end;
                        if mtGet() == regName then break; end;
                        twait(0.1);
                    end;
                    if mtGet() ~= regName then
                        return false;
                    end;
                    twait(getClampedPing(1.0));
                else
                    twait(0.15);
                end;
            else
                twait(getClampedPing(2.0));
            end;
            return true;
        end;

        local function makeEnvRayParams(ignoreWater, extraIgnore)
            local params = RaycastParams.new();
            params.FilterType = Enum.RaycastFilterType.Exclude;
            local ignoreList = {};
            local chars = FindFirstChild(Workspace, "Characters");
            if chars then tinsert(ignoreList, chars); end;
            local ints = FindFirstChild(Workspace, "Interactions");
            local regs = ints and FindFirstChild(ints, "Regions");
            if regs then tinsert(ignoreList, regs); end;
            if extraIgnore then tinsert(ignoreList, extraIgnore); end;
            params.FilterDescendantsInstances = ignoreList;
            if ignoreWater then params.IgnoreWater = true; end;
            return params;
        end;

        local function getGroundY(x, z, refY, rootSizeY, extraIgnore)
            local hit = Workspace:Raycast(V3(x, (refY or 200) + 100, z), V3(0, -240, 0), makeEnvRayParams(true, extraIgnore));
            if not hit or hit.Material == Enum.Material.CrackedLava then return nil; end;
            return hit.Position.Y + (rootSizeY or 4) * 0.5 + 0.35;
        end;

        local function getRegionCenter(regName)
            local mods = ensureSonar();
            local info = mods and mods.RegionsData and mods.RegionsData[regName];
            if info and info.RegionCenterPosition then return info.RegionCenterPosition; end;
            local ints = FindFirstChild(Workspace, "Interactions");
            local regFolder = ints and FindFirstChild(ints, "Regions");
            local model = regFolder and FindFirstChild(regFolder, regName);
            if model and model:IsA("Model") then
                local ok, cf = pcall(model.GetBoundingBox, model);
                if ok and cf then return cf.Position; end;
            end;
            return nil;
        end;

        local function findRegionSafePoint(regName)
            if RegionSafeCF[regName] then return RegionSafeCF[regName]; end;
            local center = getRegionCenter(regName);
            if not center then return nil; end;

            local params = makeEnvRayParams(false);

            refreshSlotUI("Scanning " .. regName .. "...");
            local offsets = {
                V3(0, 0, 0), V3(120, 0, 0), V3(-120, 0, 0), V3(0, 0, 120), V3(0, 0, -120),
                V3(220, 0, 220), V3(-220, 0, -220),
            };
            for _, off in ipairs(offsets) do
                local probe = V3(center.X + off.X, 220, center.Z + off.Z);
                pcall(function() LP:RequestStreamAroundAsync(probe); end);
                twait(0.12);
                local res = Workspace:Raycast(V3(probe.X, 750, probe.Z), V3(0, -1600, 0), params);
                if res and res.Material ~= Enum.Material.CrackedLava then
                    local hitReg = getCurrentRegion(res.Position);
                    if hitReg == regName then
                        local safeCF = CF(res.Position + V3(0, 8, 0));
                        RegionSafeCF[regName] = safeCF;
                        return safeCF;
                    end;
                end;
            end;

            local fallback = CF(center.X, 200, center.Z);
            RegionSafeCF[regName] = fallback;
            return fallback;
        end;

        local function getActiveRegionNames()
            local mods = ensureSonar();
            local pd = getPlayerData();
            local rm = pd and FindFirstChild(pd, "Missions") and FindFirstChild(pd.Missions, "RegionMissions");
            if not rm then return {}; end;

            local ints = FindFirstChild(Workspace, "Interactions");
            local wsRegions = ints and FindFirstChild(ints, "Regions");
            local valid = {};
            if wsRegions then
                for _, child in ipairs(GetChildren(wsRegions)) do
                    valid[child.Name] = true;
                end;
            end;

            local names = {};
            for _, folder in ipairs(GetChildren(rm)) do
                if (not wsRegions or valid[folder.Name]) and (not mods or not mods.RegionsData or (mods.RegionsData[folder.Name] and not mods.RegionsData[folder.Name].NoRegionMissions)) then
                    tinsert(names, folder.Name);
                end;
            end;
            tsort(names);
            return names;
        end;

        local function readRegionTasks(regName)
            local pd = getPlayerData();
            local rm = pd and FindFirstChild(pd, "Missions") and FindFirstChild(pd.Missions, "RegionMissions");
            local reg = rm and FindFirstChild(rm, regName);
            if not reg then return nil, 0; end;

            local tasks = {};
            local remaining = 0;
            for _, node in ipairs(GetChildren(reg)) do
                if node:IsA("BoolValue") and not FindFirstChild(node, "Refresh") then
                    local amt = FindFirstChild(node, "Amount") and node.Amount.Value or 0;
                    local tgt = FindFirstChild(node, "TargetAmount") and node.TargetAmount.Value or 1;
                    local done = node.Value == true;
                    tasks[node.Name] = {Done = done, Amount = amt, Target = tgt, Obj = node};
                    if not done then
                        remaining = remaining + 1;
                    end;
                end;
            end;
            return tasks, remaining;
        end;

        local function getHungerThirstRoom()
            local char = (Client and Client.Char and Client.Char.Parent and Client.Char) or LP.Character;
            local st = Runtime.State;
            local pw = getClientWrapper();
            local cc = pw and pw.GetCurrentCharacter and pw:GetCurrentCharacter();
            local liveStateCD = st and st.CharacterData and (not st.CharacterData.Model or st.CharacterData.Model == char) and st.CharacterData or nil;
            local cd = (cc and cc.CharacterData) or liveStateCD;
            local slot = (pw and pw.GetCurrentSlot and pw:GetCurrentSlot())
                or (liveStateCD and st and typeof(st.CurrentSlot) == "Instance" and st.CurrentSlot)
                or nil;
            if typeof(slot) ~= "Instance" and cc and typeof(cc.Slot) == "Instance" then
                slot = cc.Slot;
            end;
            if not (cd and cd.GetWithModifiers and typeof(slot) == "Instance") then
                return false, false, nil, nil, nil, nil, nil;
            end;
            local maxWater = cd:GetWithModifiers("ThirstAppetite") or 0;
            local curWater = FindFirstChild(slot, "Water") and slot.Water.Value or maxWater;
            local needDrink = maxWater > 0 and curWater <= (maxWater - 2);

            local gData = char and FindFirstChild(char, "Data");
            local ft = (gData and GetAttribute(gData, "ft")) or (liveStateCD and st and st.DataFt) or (cd.Get and cd:Get("FoodType"));
            local maxFood = cd:GetWithModifiers("Appetite") or 0;
            local curFood = FindFirstChild(slot, "Food") and slot.Food.Value or maxFood;
            local needEat = maxFood > 0 and ft ~= "Photovore" and curFood <= (maxFood - 2);
            return needDrink, needEat, maxWater, maxFood, ft, curWater, curFood;
        end;

        local function trySniff(regName)
            local mods = ensureSonar();
            if not (mods and mods.MissionsService and mods.MissionsService.IncrementClientMission) then return false; end;
            local tasks = readRegionTasks(regName);
            if not (tasks and tasks.Sniff and not tasks.Sniff.Done) then return false; end;
            local cd = (mods.Constants and (mods.Constants.SniffCooldown or mods.Constants.SniffAbilityCooldown)) or 15;
            if osclock() - LastSniffTick < cd + 0.5 then return false; end;
            LastSniffTick = osclock();
            pcall(mods.MissionsService.IncrementClientMission, "Sniff");
            return true;
        end;

        local function hasAnyIncompleteEat(summaryByReg)
            if type(summaryByReg) == "table" then
                for _, t in pairs(summaryByReg) do
                    if t and t.EatFoodDrinkWater and not t.EatFoodDrinkWater.Done then return true; end;
                end;
                return false;
            end;
            for _, regName in ipairs(getActiveRegionNames()) do
                local t = readRegionTasks(regName);
                if t and t.EatFoodDrinkWater and not t.EatFoodDrinkWater.Done then return true; end;
            end;
            return false;
        end;

        local function tryTailDrop(summaryByReg)
            local cfg = Config and Config.AutoQuest;
            if not (cfg and cfg.Enabled and cfg.SpamTailDrop ~= false) then return false; end;
            if hasSpawnImmunity() then return false; end;
            local mods = ensureSonar();
            local actRE = mods and mods.RE and mods.RE.ActivateAbility;
            if not actRE then return false; end;
            if osclock() - LastTailDropTick < 10.2 then return false; end;

            local pw = getClientWrapper();
            local cc = pw and pw.GetCurrentCharacter and pw:GetCurrentCharacter();
            local cd = cc and cc.CharacterData;
            local species = (cc and cc.Species) or (cd and cd.Get and cd:Get("Species"));
            local hasTailDrop = false;
            if species and mods.CreatureInfoService and mods.CreatureInfoService.GetSpeciesFromName then
                local ok, sp = pcall(mods.CreatureInfoService.GetSpeciesFromName, species);
                if ok and sp and (sp.TailDrop == true or (type(sp.Abilities) == "table" and sp.Abilities.TailDrop == true)) then
                    hasTailDrop = true;
                end;
            end;
            if not hasTailDrop then return false; end;
            if not hasAnyIncompleteEat(summaryByReg) then return false; end;

            local char = (Client and Client.Char and Client.Char.Parent and Client.Char) or LP.Character;
            local ails = char and FindFirstChild(char, "Ailments");
            local tailDropped = ails and GetAttribute(ails, "TailDropped") ~= nil;
            if tailDropped then
                local _, _, _, maxF, _, _, curF = getHungerThirstRoom();
                if not (maxF and maxF > 0 and curF and curF >= math.ceil(maxF * 0.3)) then
                    return false;
                end;
            end;

            LastTailDropTick = osclock();
            pcall(function() actRE:FireServer("TailDrop"); end);
            return true, tailDropped;
        end;

        local function findLakeForRegion(regName, safeCF)
            local nodes = Runtime.Nodes;
            local pos = getRootPos();
            local function scanOnce()
                local bestInReg, bestPrio, bestInDist = nil, -1, 1e9;
                local seen = {};
                local function considersLake(m, wPos)
                    if not (m and m.Parent and wPos) or seen[m] then return; end;
                    seen[m] = true;
                    if m.Parent.Name == "MagicalLakes" or GetAttribute(m, "FakeWater")
                        or GetAttribute(m, "FakeLava") or GetAttribute(m, "CanDrink") == false then
                        return;
                    end;
                    local w = GetAttribute(m, "Water");
                    if w ~= nil and w <= 0 then return; end;
                    if getCurrentRegion(wPos) == regName then
                        local maxW = GetAttribute(m, "MaxWater");
                        local q = (w ~= nil and maxW and maxW > 0) and (w / maxW) or 1;
                        local isToxic = GetAttribute(m, "IsPoisoned") == true
                            or GetAttribute(m, "Sickly") == true
                            or GetAttribute(m, "CorruptedWater") == true
                            or GetAttribute(m, "Corrupted") == true;
                        local prio = isToxic and 3 or ((q < 0.2 or (w ~= nil and w < 20)) and 2 or (q < 0.9 and 1 or 0));
                        local d = pos and (wPos - pos).Magnitude or 0;
                        if prio > bestPrio or (prio == bestPrio and d < bestInDist) then
                            bestPrio = prio;
                            bestInDist = d;
                            bestInReg = {Model = m, Pos = wPos};
                        end;
                    end;
                end;

                if nodes and nodes.WaterOctree then
                    for _, node in ipairs(nodes.WaterOctree:GetAllNodes()) do
                        local obj = node and node._object;
                        if obj and obj.WaterPosition and obj.Model then
                            considersLake(obj.Model, obj.WaterPosition);
                        end;
                    end;
                end;
                local ints = FindFirstChild(Workspace, "Interactions");
                local lakesFolder = ints and FindFirstChild(ints, "Lakes");
                if lakesFolder then
                    for _, l in ipairs(GetChildren(lakesFolder)) do
                        local lPos = getSafePos(l);
                        if lPos then considersLake(l, lPos); end;
                    end;
                end;
                return bestInReg;
            end;

            local found = scanOnce();
            if found then return found; end;
            if safeCF then
                local base = safeCF.Position;
                for _, off in ipairs({V3(220,0,0), V3(-220,0,0), V3(0,0,220), V3(0,0,-220)}) do
                    pcall(function() LP:RequestStreamAroundAsync(base + off); end);
                    twait(0.2);
                    found = scanOnce();
                    if found then return found; end;
                end;
            end;
            return nil;
        end;

        local function findFoodsForRegion(regName, ft, safeCF)
            local nodes = Runtime.Nodes;
            local mods = ensureSonar();
            local function isDietOk(foodObj, diet)
                if diet then return diet == ft or ft == "Omnivore"; end;
                local n = string.lower(foodObj.Name or "");
                if ft == "Herbivore" then
                    return not string.find(n, "carcass") and not string.find(n, "ribs");
                elseif ft == "Carnivore" then
                    return string.find(n, "carcass") ~= nil or string.find(n, "ribs") ~= nil;
                end;
                return true;
            end;
            local function scanOnce()
                local list = {};
                local seen = {};
                if nodes and nodes.Foods then
                    for obj, data in pairs(nodes.Foods) do
                        if typeof(obj) == "Instance" and obj.Parent and data.Model and data.Model.Parent then
                            if not string.find(obj.Name, "Corrupted") and isDietOk(obj, data.Diet) and (GetAttribute(data.Model, "Value") or 0) > 0 then
                                local fPos = getSafePos(data.Model);
                                if fPos and getCurrentRegion(fPos) == regName then
                                    seen[data.Model] = true;
                                    tinsert(list, {Model = data.Model, Pos = fPos, Name = obj.Name});
                                end;
                            end;
                        end;
                    end;
                end;
                local ints = FindFirstChild(Workspace, "Interactions");
                local foodFolder = ints and FindFirstChild(ints, "Food");
                if foodFolder then
                    for _, f in ipairs(GetChildren(foodFolder)) do
                        if not seen[f] and f.Parent and not string.find(f.Name, "Corrupted") and (GetAttribute(f, "Value") or 0) > 0 then
                            local fPos = getSafePos(f);
                            if fPos and getCurrentRegion(fPos) == regName then
                                local diet = GetAttribute(f, "Diet");
                                if not diet and mods and mods.Sonar then
                                    local fOk, fMod = pcall(mods.Sonar, "Food");
                                    if fOk and fMod and fMod.GetFoodFromModel then
                                        local gOk, fData = pcall(fMod.GetFoodFromModel, f);
                                        if gOk and fData then diet = fData.Diet; end;
                                    end;
                                end;
                                if isDietOk(f, diet) then
                                    tinsert(list, {Model = f, Pos = fPos, Name = f.Name});
                                end;
                            end;
                        end;
                    end;
                end;
                return list;
            end;

            local res = scanOnce();
            if res and #res > 0 then
                tsort(res, function(a, b)
                    local va = GetAttribute(a.Model, "Value") or 0;
                    local vb = GetAttribute(b.Model, "Value") or 0;
                    local aInf = va > 1e8;
                    local bInf = vb > 1e8;
                    if aInf ~= bInf then return not aInf; end;
                    return va > vb;
                end);
                return res;
            end;
            if safeCF then
                local base = safeCF.Position;
                for _, off in ipairs({V3(220,0,0), V3(-220,0,0), V3(0,0,220), V3(0,0,-220)}) do
                    pcall(function() LP:RequestStreamAroundAsync(base + off); end);
                    twait(0.2);
                    res = scanOnce();
                    if res and #res > 0 then
                tsort(res, function(a, b)
                    local va = GetAttribute(a.Model, "Value") or 0;
                    local vb = GetAttribute(b.Model, "Value") or 0;
                    local aInf = va > 1e8;
                    local bInf = vb > 1e8;
                    if aInf ~= bInf then return not aInf; end;
                    return va > vb;
                end);
                return res;
            end;
                end;
            end;
            return res;
        end;

        local function doEatDrink(regName, allowCompleted)
            local cfg = Config and Config.AutoQuest;
            local mods = ensureSonar();
            local tasks = readRegionTasks(regName);
            local eatPending = tasks and tasks.EatFoodDrinkWater and not tasks.EatFoodDrinkWater.Done;
            if not eatPending and not allowCompleted then return false; end;

            local needDrink, needEat, _, _, ft, curW, curF = getHungerThirstRoom();
            if not needDrink and not needEat then return false; end;

            local safeCF = findRegionSafePoint(regName);
            if not safeCF then return false; end;

            local enteredNew = (mods and mods.MinimapTracker and mods.MinimapTracker.GetCurrentRegion and mods.MinimapTracker.GetCurrentRegion() ~= regName)
                or (getCurrentRegion() ~= regName);
            if enteredNew then
                refreshSlotUI("Moving to Eat/Drink @ " .. regName);
                if not syncRegion(regName, safeCF) then return false; end;
            end;

            local function settleInRegion(targetPos)
                local curMT = mods and mods.MinimapTracker and mods.MinimapTracker.GetCurrentRegion and mods.MinimapTracker.GetCurrentRegion();
                if curMT ~= regName then
                    return syncRegion(regName, targetPos);
                end;
                safeTp(targetPos, 0.25);
                return true;
            end;

            local function eatTaskOpen(t)
                return allowCompleted or (t and t.EatFoodDrinkWater and not t.EatFoodDrinkWater.Done);
            end;

            local progressed = false;
            local drinkRemote = mods and mods.RE.Drink;
            if needDrink and drinkRemote then
                local lake = findLakeForRegion(regName, safeCF);
                if lake then
                    refreshSlotUI("Drinking (" .. regName .. ")");
                    if settleInRegion(CF(lake.Pos + V3(0, 4, 0))) then
                        local et = readRegionTasks(regName);
                        local b4 = et and et.EatFoodDrinkWater and et.EatFoodDrinkWater.Amount or 0;
                        local lastW = select(6, getHungerThirstRoom()) or curW or 0;
                        local miss = 0;
                        for _ = 1, 12 do
                            if not (cfg and cfg.Enabled) or (CoruTask and CoruTask.CoreDestroyed) then break; end;
                            local nd, _, _, _, _, nw = getHungerThirstRoom();
                            local curT = readRegionTasks(regName);
                            if not nd or not eatTaskOpen(curT) then break; end;
                            safeTp(CF(lake.Pos + V3(0, 4, 0)), 0.15);
                            pcall(function() drinkRemote:FireServer(lake.Model); end);
                            twait(getPingWait(0.8));
                            curT = readRegionTasks(regName);
                            local curAmt = curT and curT.EatFoodDrinkWater and curT.EatFoodDrinkWater.Amount or 0;
                            local afterW = select(6, getHungerThirstRoom()) or lastW;
                            if curAmt > b4 or afterW > lastW then
                                progressed = true;
                                b4 = curAmt;
                                lastW = afterW;
                                miss = 0;
                            else
                                miss = miss + 1;
                                if miss >= 2 then break; end;
                                twait(0.7);
                            end;
                        end;
                    end;
                end;
            end;

            needDrink, needEat, _, _, ft, curW, curF = getHungerThirstRoom();
            tasks = readRegionTasks(regName);
            local foodRemote = mods and mods.RE.Food;
            if needEat and foodRemote and eatTaskOpen(tasks) then
                local foodList = findFoodsForRegion(regName, ft, safeCF);
                for _, item in ipairs(foodList) do
                    if not (cfg and cfg.Enabled) or (CoruTask and CoruTask.CoreDestroyed) then break; end;
                    local ne, _, _, _, _, _, nf = select(2, getHungerThirstRoom()), nil, nil, nil, nil, nil, select(7, getHungerThirstRoom());
                    local curT = readRegionTasks(regName);
                    if not ne or not eatTaskOpen(curT) then break; end;
                    if item.Model and item.Model.Parent and (GetAttribute(item.Model, "Value") or 0) > 0 then
                        refreshSlotUI("Eating (" .. regName .. ")");
                        if settleInRegion(CF(item.Pos + V3(0, 4, 0))) then
                            local et = readRegionTasks(regName);
                            local b4 = et and et.EatFoodDrinkWater and et.EatFoodDrinkWater.Amount or 0;
                            local lastF = nf or curF or 0;
                            local miss = 0;
                            for _ = 1, 10 do
                                curT = readRegionTasks(regName);
                                local stillNeed = select(2, getHungerThirstRoom());
                                if not (stillNeed and eatTaskOpen(curT)) then break; end;
                                if (GetAttribute(item.Model, "Value") or 0) <= 0 then break; end;
                                safeTp(CF(item.Pos + V3(0, 4, 0)), 0.15);
                                pcall(function() foodRemote:FireServer(item.Model); end);
                                twait(getPingWait(0.8));
                                curT = readRegionTasks(regName);
                                local curAmt = curT and curT.EatFoodDrinkWater and curT.EatFoodDrinkWater.Amount or 0;
                                local afterF = select(7, getHungerThirstRoom()) or lastF;
                                if curAmt > b4 or afterF > lastF then
                                    progressed = true;
                                    b4 = curAmt;
                                    lastF = afterF;
                                    miss = 0;
                                else
                                    miss = miss + 1;
                                    if miss >= 2 then break; end;
                                    twait(0.7);
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            if not progressed and not allowCompleted then
                NoEatUntil[regName] = osclock() + 12;
            end;
            return progressed;
        end;

        local function doMud(regName)
            local cfg = Config and Config.AutoQuest;
            local mods = ensureSonar();
            local tasks = readRegionTasks(regName);
            if not (tasks and tasks.ConcealScent and not tasks.ConcealScent.Done) then return false; end;
            if not (mods and mods.RE.Mud) then return false; end;

            local mudPart = nil;
            local function findMudInRegion()
                for _, m in ipairs(CollectionService:GetTagged("Mud")) do
                    if m:IsA("BasePart") and m.Parent and getCurrentRegion(m.Position) == regName then
                        return m;
                    end;
                end;
                return nil;
            end;

            mudPart = findMudInRegion();
            if not mudPart then
                local safeCF = findRegionSafePoint(regName);
                if safeCF then
                    local base = safeCF.Position;
                    for _, off in ipairs({V3(0,0,0), V3(250,0,0), V3(-250,0,0), V3(0,0,250), V3(0,0,-250)}) do
                        pcall(function() LP:RequestStreamAroundAsync(base + off); end);
                        twait(0.2);
                        mudPart = findMudInRegion();
                        if mudPart then break; end;
                    end;
                end;
            end;
            if not mudPart then
                NoMudUntil[regName] = osclock() + 60;
                return false;
            end;

            refreshSlotUI("Concealing Scent (" .. regName .. ")");
            syncRegion(regName, CF(mudPart.Position + V3(0, 6, 0)));
            for _ = 1, 5 do
                if not (cfg and cfg.Enabled) or (CoruTask and CoruTask.CoreDestroyed) then break; end;
                local t = readRegionTasks(regName);
                if not (t and t.ConcealScent and not t.ConcealScent.Done) then break; end;
                safeTp(CF(mudPart.Position + V3(0, 6, 0)), 0.1);
                pcall(function() mods.RE.Mud:FireServer(mudPart); end);
                twait(getPingWait(0.35));
            end;
            return true;
        end;

        local function hookNPCSignals()
            if NPCSignalsHooked then return; end;
            local mods = ensureSonar();
            if not mods then return; end;
            NPCSignalsHooked = true;

            local ints = FindFirstChild(Workspace, "Interactions");
            local npcsFolder = ints and FindFirstChild(ints, "NPCs");
            local roots = npcsFolder and FindFirstChild(npcsFolder, "Roots");
            if roots then
                local function trackRoot(child)
                    if child and child:IsA("BasePart") then
                        PendingNPCs[child] = "Root";
                    end;
                end;
                for _, r in ipairs(GetChildren(roots)) do
                    trackRoot(r);
                end;
                roots.ChildAdded:Connect(trackRoot);
                roots.ChildRemoved:Connect(function(child)
                    PendingNPCs[child] = nil;
                end);
            end;

            if mods.CharacterOwnerUtils then
                local cou = mods.CharacterOwnerUtils;
                if cou.NPCAddedSignal then
                    cou.NPCAddedSignal:Connect(function(wrapper)
                        if wrapper and wrapper.Model then
                            PendingNPCs[wrapper.Model] = "Model";
                        end;
                    end);
                end;
                if cou.NPCRemovingSignal then
                    cou.NPCRemovingSignal:Connect(function(wrapper)
                        if wrapper and wrapper.Model then
                            PendingNPCs[wrapper.Model] = nil;
                        end;
                    end);
                end;
            end;
        end;

        local function findBestNPCTarget(preferRegion, incompleteRegionsMap)
            hookNPCSignals();
            local mods = ensureSonar();
            if not mods then return nil; end;

            local function needsNPCHit(rName)
                if not (rName and incompleteRegionsMap and incompleteRegionsMap[rName]) then return false; end;
                local t = readRegionTasks(rName);
                return t and t.AttackOrHealCreatureOrNPC and not t.AttackOrHealCreatureOrNPC.Done or false;
            end;

            local now = osclock();
            local fallback = nil;
            local function checkCandidate(obj, kind)
                if not (obj and obj.Parent) then
                    PendingNPCs[obj] = nil;
                    return nil;
                end;
                if GetAttribute(obj, "Dead") or (kind == "Root" and GetAttribute(obj, "Burrowed")) then
                    return nil;
                end;
                local exp = UnreachableNPC[obj];
                if exp and now <= exp then return nil; end;
                local pos = getSafePos(obj);
                if not pos then return nil; end;
                local rName = getCurrentRegion(pos);
                if not needsNPCHit(rName) then return nil; end;
                local remote = (kind == "Root") and mods.RE.NPCDamage or mods.RE.CharactersDamage;
                local label = (kind == "Root" and GetAttribute(obj, "Type")) or obj.Name or "NPC";
                return {Obj = obj, Remote = remote, Pos = pos, Region = rName, Label = label};
            end;

            for obj, kind in pairs(PendingNPCs) do
                local entry = checkCandidate(obj, kind);
                if entry then
                    if entry.Region == preferRegion then return entry; end;
                    if not fallback then fallback = entry; end;
                end;
            end;
            if fallback then return fallback; end;

            local ints = FindFirstChild(Workspace, "Interactions");
            local npcsFolder = ints and FindFirstChild(ints, "NPCs");
            local roots = npcsFolder and FindFirstChild(npcsFolder, "Roots");
            if roots then
                for _, root in ipairs(GetChildren(roots)) do
                    if root:IsA("BasePart") then
                        PendingNPCs[root] = "Root";
                        local entry = checkCandidate(root, "Root");
                        if entry then
                            if entry.Region == preferRegion then return entry; end;
                            if not fallback then fallback = entry; end;
                        end;
                    end;
                end;
            end;

            if not fallback and mods.CharacterOwnerUtils and mods.CharacterOwnerUtils.GetNPCs then
                local ok, npcList = pcall(mods.CharacterOwnerUtils.GetNPCs);
                if ok and type(npcList) == "table" then
                    for _, wrapper in pairs(npcList) do
                        local mdl = wrapper and wrapper.Model;
                        if mdl and mdl.Parent then
                            PendingNPCs[mdl] = "Model";
                            local entry = checkCandidate(mdl, "Model");
                            if entry then
                                if entry.Region == preferRegion then return entry; end;
                                if not fallback then fallback = entry; end;
                            end;
                        end;
                    end;
                end;
            end;

            return fallback;
        end;

        local function getReadyShooms()
            local auto = Config and Config.Automation;
            if not (auto and auto.Shooms) then return {}; end;
            local mods = ensureSonar();
            local shoomMap = (Runtime.Nodes and Runtime.Nodes.Shooms) or (mods and mods.ShoomPile and mods.ShoomPile.ALL_SHOOM_PILES);
            if type(shoomMap) ~= "table" then return {}; end;

            local now = osclock();
            local rootPos = getRootPos();
            local list = {};
            for obj, data in pairs(shoomMap) do
                if typeof(obj) == "Instance" and obj.Parent and data and data.IsHidden and not data:IsHidden() then
                    if not SkipShoomUntil[obj] or now > SkipShoomUntil[obj] then
                        local act = data.ProximityMenu and data.ProximityMenu.Actions and data.ProximityMenu.Actions[1];
                        local sPos = act and act.Run and getSafePos(obj);
                        if sPos then
                            local d = rootPos and (sPos - rootPos).Magnitude or 0;
                            tinsert(list, {Obj = obj, Data = data, Action = act, Pos = sPos, Dist = d});
                        end;
                    end;
                end;
            end;
            tsort(list, function(a, b) return a.Dist < b.Dist; end);
            return list;
        end;

        local function hasReadyShoom()
            return #getReadyShooms() > 0;
        end;

        local function doCollectShooms()
            local cfg = Config and Config.AutoQuest;
            local auto = Config and Config.Automation;
            if not (cfg and cfg.Enabled and auto and auto.Shooms) then return false; end;

            local list = getReadyShooms();
            if #list == 0 then return false; end;

            local didWork = false;
            refreshSlotUI("Collecting Shooms...");
            for _, item in ipairs(list) do
                if not (cfg.Enabled and auto.Shooms) or (CoruTask and CoruTask.CoreDestroyed) or not (LP.Character and LP.Character.Parent) then
                    break;
                end;
                if item.Obj.Parent and item.Data.IsHidden and not item.Data:IsHidden() then
                    safeTp(CF(item.Pos + V3(0, 3, 0)), getPingWait(0.3));
                    if item.Obj.Parent and item.Data.IsHidden and not item.Data:IsHidden() then
                        pcall(item.Action.Run);
                        if setid then pcall(setid, 8); end;
                        twait(0.15);
                        didWork = true;
                        if item.Obj.Parent and item.Data.IsHidden and not item.Data:IsHidden() then
                            SkipShoomUntil[item.Obj] = osclock() + 30;
                        end;
                    end;
                end;
            end;
            return didWork;
        end;

        local function doAttackNPC(npcTarget)
            local cfg = Config and Config.AutoQuest;
            if not (cfg and cfg.KillNPC and npcTarget and npcTarget.Obj and npcTarget.Obj.Parent and npcTarget.Remote) then return false; end;
            if hasSpawnImmunity() then return false; end;

            local regName = npcTarget.Region;
            local didWork = false;
            refreshSlotUI("Attacking NPC (" .. npcTarget.Label .. " @ " .. regName .. ")");
            for _ = 1, 8 do
                if not (cfg.Enabled and cfg.KillNPC) or (CoruTask and CoruTask.CoreDestroyed) then break; end;
                if not (npcTarget.Obj and npcTarget.Obj.Parent) or GetAttribute(npcTarget.Obj, "Dead") or GetAttribute(npcTarget.Obj, "Burrowed") then break; end;
                local t = readRegionTasks(regName);
                if not (t and t.AttackOrHealCreatureOrNPC and not t.AttackOrHealCreatureOrNPC.Done) then break; end;

                local targetPos = getSafePos(npcTarget.Obj);
                if not targetPos or getCurrentRegion(targetPos) ~= regName then break; end;

                local lookCF = CFLookAt(targetPos + V3(0, 6, 4), targetPos);
                local curMT = mods and mods.MinimapTracker and mods.MinimapTracker.GetCurrentRegion and mods.MinimapTracker.GetCurrentRegion();
                if curMT ~= regName then
                    syncRegion(regName, lookCF);
                else
                    safeTp(lookCF, 0.25);
                end;

                if osclock() - LastAttackTick >= 0.75 then
                    local before = t.AttackOrHealCreatureOrNPC.Amount;
                    LastAttackTick = osclock();
                    pcall(function() npcTarget.Remote:FireServer({npcTarget.Obj}, nil); end);
                    twait(getPingWait(0.85));
                    local afterT = readRegionTasks(regName);
                    if afterT and afterT.AttackOrHealCreatureOrNPC and afterT.AttackOrHealCreatureOrNPC.Amount > before then
                        didWork = true;
                    else
                        UnreachableNPC[npcTarget.Obj] = osclock() + 30;
                        break;
                    end;
                else
                    twait(0.15);
                end;
            end;
            return didWork;
        end;

        local function doDistanceTravel(regName, incompleteMap)
            local cfg = Config and Config.AutoQuest;
            local tasks = readRegionTasks(regName);
            local dt = tasks and tasks.DistanceTravelled;
            if not (dt and not dt.Done and dt.Obj) then return false; end;

            local mods = ensureSonar();
            local mtGet = mods and mods.MinimapTracker and mods.MinimapTracker.GetCurrentRegion;
            if getCurrentRegion() ~= regName then
                local safeCF = findRegionSafePoint(regName);
                if not safeCF then return false; end;
                syncRegion(regName, safeCF);
            elseif mtGet and mtGet() ~= regName then
                syncRegion(regName, nil);
            end;

            local pw = getClientWrapper();
            local cc = pw and pw.GetCurrentCharacter and pw:GetCurrentCharacter();
            local char = (Client and Client.Char and Client.Char.Parent and Client.Char) or LP.Character;
            local r = (cc and cc.Root) or (Client and Client.Root and Client.Root.Parent and Client.Root)
                or (char and (char.PrimaryPart or FindFirstChild(char, "HumanoidRootPart")));
            if not (r and r.Parent) then return false; end;

            refreshSlotUI("Traveling (" .. regName .. ")");
            local dtNode = dt.Obj;
            local amtVal = FindFirstChild(dtNode, "Amount");
            local center = getRegionCenter(regName);
            local anchor = r.Position;
            local dir, stride = 1, 50;
            local noMove = 0;
            local lastAmount = amtVal and amtVal.Value or dt.Amount or 0;
            local lastProgressTick = osclock();
            local flatLimit = math.max(2.2, getClampedPing(1.4));
            local started = osclock();
            local extraIgnore = (cc and cc.Model) or char;

            local function buildStepTarget(fromPos, deltaVec, swim)
                local target = fromPos + deltaVec;
                if swim then return target + V3(0, 8, 0); end;
                local gy = getGroundY(target.X, target.Z, fromPos.Y, r.Size.Y, extraIgnore);
                if gy then
                    target = V3(target.X, fromPos.Y + mclamp(gy - fromPos.Y, -12, 12), target.Z);
                end;
                return target;
            end;

            for stepIdx = 1, 400 do
                if not (cfg and cfg.Enabled) or (CoruTask and CoruTask.CoreDestroyed) or not (r and r.Parent) then break; end;
                if dtNode.Value == true then break; end;
                if osclock() - started > 35 then break; end;

                if stepIdx % 4 == 1 then
                    if hasReadyShoom() then return true; end;
                    if cfg.KillNPC then
                        local npcInterrupt = findBestNPCTarget(regName, incompleteMap);
                        if npcInterrupt and doAttackNPC(npcInterrupt) then return true; end;
                    end;
                    trySniff(regName);
                    local tdUsed, tdWasDropped = tryTailDrop();
                    if tdUsed and tdWasDropped then twait(getPingWait(0.3)); end;
                    local needDrink, needEat, maxW, maxF, _, curW, curF = getHungerThirstRoom();
                    if needDrink or needEat then
                        local now = osclock();
                        local lowVitals = (needDrink and maxW and maxW > 0 and (curW / maxW) <= 0.7)
                            or (needEat and maxF and maxF > 0 and (curF / maxF) <= 0.7);
                        for _, rName in ipairs(getActiveRegionNames()) do
                            local rt = readRegionTasks(rName);
                            if rt and rt.EatFoodDrinkWater and not rt.EatFoodDrinkWater.Done then
                                if lowVitals then NoEatUntil[rName] = nil; end;
                                if not NoEatUntil[rName] or now > NoEatUntil[rName] then
                                    return true;
                                end;
                            end;
                        end;
                    end;
                end;

                local before = r.Position;
                local swim = cc and cc.Swimming == true;
                local step = swim and 28 or stride;
                local target = buildStepTarget(before, V3(step * dir, 0, 0), swim);
                local wrote = false;

                for _ = 1, 3 do
                    r.CFrame = CF(target);
                    twait(0.035);
                    local gotReg = getCurrentRegion(r.Position);
                    if gotReg == nil or gotReg == regName then
                        wrote = true;
                        break;
                    end;
                    r.CFrame = CF(before);
                    twait(0.08);
                    if dir == 1 then
                        dir = -1;
                        target = buildStepTarget(before, V3(step * dir, 0, 0), swim);
                    elseif center then
                        local aim = V3(center.X - before.X, 0, center.Z - before.Z);
                        if aim.Magnitude < 1 then aim = V3(-1, 0, 0); end;
                        target = buildStepTarget(before, aim.Unit * step, swim);
                    else
                        break;
                    end;
                end;

                if not wrote then
                    stride = mfloor(stride / 2);
                    if stride < 8 then break; end;
                    dir = -dir;
                    lastProgressTick = osclock();
                else
                    if not swim then
                        local settle = 0;
                        while cc and cc.IsGrounded ~= true and settle < 4 do
                            twait(0.03);
                            settle = settle + 1;
                        end;
                    end;
                    local moved = (r.Position - before).Magnitude;
                    local amount = amtVal and amtVal.Value or lastAmount;
                    if moved >= math.min(8, step * 0.6) or amount > lastAmount then
                        noMove = 0;
                    else
                        noMove = noMove + 1;
                        if noMove >= 2 then
                            if cc and cc.SetState then pcall(cc.SetState, cc, "Idle"); end;
                            pcall(function() if r.AssemblyLinearVelocity then r.AssemblyLinearVelocity = Vector3.zero; end; end);
                            r.CFrame = CF(target);
                            twait(0.08);
                            noMove = 0;
                        end;
                    end;
                    if amount > lastAmount then
                        lastAmount = amount;
                        lastProgressTick = osclock();
                        if stride < 50 then stride = math.min(50, stride * 2); end;
                    elseif osclock() - lastProgressTick >= flatLimit and stride > 8 then
                        stride = math.max(8, mfloor(stride / 2));
                        lastProgressTick = osclock();
                    end;
                    if dtNode.Value == true then return true; end;
                    if mabs(r.Position.X - anchor.X) > 56 then dir = -dir; end;
                end;
            end;
            return true;
        end;

        function ctx_Step()
            local cfg = Config and Config.AutoQuest;
            if not cfg then return; end;

            if handleTutorial() then return; end;
            if not cfg.Enabled then return; end;
            if not handleDeathAndSpawn() then return; end;
            ensureTargetSpecies();
            if ensureCorrectSpawnedSlot() then return; end;
            if triggerAutoDeathIfReady() then return; end;
            if doCollectShooms() then return; end;

            local regions = getActiveRegionNames();
            if #regions == 0 then
                refreshSlotUI("Waiting for Regions...");
                twait(1.5);
                return;
            end;

            local incompleteMap = {};
            local summaryByReg = {};
            local remByReg = {};
            local totalIncomplete = 0;
            for _, regName in ipairs(regions) do
                local tasks, rem = readRegionTasks(regName);
                if tasks and rem > 0 then
                    incompleteMap[regName] = true;
                    summaryByReg[regName] = tasks;
                    remByReg[regName] = rem;
                    totalIncomplete = totalIncomplete + 1;
                end;
            end;

            if totalIncomplete == 0 then
                refreshSlotUI("All Regions Complete (5m Cooldown)");
                local curReg = getCurrentRegion();
                if curReg then
                    local safeCF = findRegionSafePoint(curReg);
                    if safeCF then safeTp(CF(safeCF.Position + V3(0, 10, 0))); end;
                end;
                twait(2);
                return;
            end;

            local curReg = getCurrentRegion();

            if cfg.KillNPC then
                local npcTarget = findBestNPCTarget(curReg, incompleteMap);
                if npcTarget and doAttackNPC(npcTarget) then
                    return;
                end;
            end;

            local now = osclock();
            local tdUsed, tdWasDropped = tryTailDrop(summaryByReg);
            if tdUsed and tdWasDropped then twait(getPingWait(0.35)); end;
            local needDrink, needEat, maxW, maxF, _, curW, curF = getHungerThirstRoom();
            if needDrink or needEat then
                local lowVitals = (needDrink and maxW and maxW > 0 and (curW / maxW) <= 0.7)
                    or (needEat and maxF and maxF > 0 and (curF / maxF) <= 0.7);
                local eatCandidates = {};
                for _, regName in ipairs(regions) do
                    local t = summaryByReg[regName];
                    if t and t.EatFoodDrinkWater and not t.EatFoodDrinkWater.Done then
                        if lowVitals then NoEatUntil[regName] = nil; end;
                        if not NoEatUntil[regName] or now > NoEatUntil[regName] then
                            local rem = remByReg[regName] or 6;
                            local left = math.max(0, (t.EatFoodDrinkWater.Target or 50) - (t.EatFoodDrinkWater.Amount or 0));
                            local eScore = (10 - rem) * 100000 + (10000 - left) * 100 + (regName == curReg and 1 or 0);
                            tinsert(eatCandidates, {Name = regName, Score = eScore});
                        end;
                    end;
                end;
                tsort(eatCandidates, function(a, b) return a.Score > b.Score; end);
                for _, cand in ipairs(eatCandidates) do
                    if not cfg.Enabled or (CoruTask and CoruTask.CoreDestroyed) then break; end;
                    if doEatDrink(cand.Name) then
                        return;
                    end;
                end;
                local emergency = (needDrink and maxW and maxW > 0 and (curW / maxW) <= 0.45)
                    or (needEat and maxF and maxF > 0 and (curF / maxF) <= 0.45);
                if emergency and curReg and doEatDrink(curReg, true) then
                    return;
                end;
            end;

            local mods = ensureSonar();
            local sniffCd = (mods and mods.Constants and (mods.Constants.SniffCooldown or mods.Constants.SniffAbilityCooldown)) or 15;
            local sniffReady = (osclock() - LastSniffTick) >= (sniffCd + 0.5);

            local pickReg = nil;
            local bestScore = 0;
            for _, regName in ipairs(regions) do
                local t = summaryByReg[regName];
                if t then
                    local score = 0;
                    if t.ConcealScent and not t.ConcealScent.Done and (not NoMudUntil[regName] or now > NoMudUntil[regName]) then score = score + 50; end;
                    if t.DistanceTravelled and not t.DistanceTravelled.Done then score = score + 40; end;
                    if sniffReady and t.Sniff and not t.Sniff.Done then score = score + 30; end;
                    if (needDrink or needEat) and t.EatFoodDrinkWater and not t.EatFoodDrinkWater.Done and (not NoEatUntil[regName] or now > NoEatUntil[regName]) then score = score + 60; end;
                    if score > 0 then
                        local rem = remByReg[regName] or 6;
                        score = score + (10 - rem) * 1000 + (regName == curReg and 1 or 0);
                    end;
                    if score > bestScore then
                        bestScore = score;
                        pickReg = regName;
                    end;
                end;
            end;

            if pickReg then
                local safeCF = findRegionSafePoint(pickReg);
                local curMT = mods and mods.MinimapTracker and mods.MinimapTracker.GetCurrentRegion and mods.MinimapTracker.GetCurrentRegion();
                if safeCF and (getCurrentRegion() ~= pickReg or curMT ~= pickReg) then
                    refreshSlotUI("Moving to " .. pickReg);
                    syncRegion(pickReg, safeCF);
                end;

                if trySniff(pickReg) then return; end;
                local curTasks = readRegionTasks(pickReg);
                if curTasks and curTasks.ConcealScent and not curTasks.ConcealScent.Done and (not NoMudUntil[pickReg] or now > NoMudUntil[pickReg]) then
                    if doMud(pickReg) then return; end;
                end;
                if curTasks and curTasks.DistanceTravelled and not curTasks.DistanceTravelled.Done then
                    doDistanceTravel(pickReg, incompleteMap);
                    return;
                end;
                if (needDrink or needEat) and curTasks and curTasks.EatFoodDrinkWater and not curTasks.EatFoodDrinkWater.Done then
                    if doEatDrink(pickReg) then return; end;
                end;
                if cfg.KillNPC then
                    local localNPC = findBestNPCTarget(pickReg, incompleteMap);
                    if localNPC and doAttackNPC(localNPC) then
                        return;
                    end;
                end;
                twait(0.25);
                return;
            end;

            local waitReg, waitScore = nil, -1;
            for _, regName in ipairs(regions) do
                local t = summaryByReg[regName];
                if t then
                    local rem = remByReg[regName] or 6;
                    local s = 0;
                    if cfg.IncludeTimePlayed and t.TimePlayed and not t.TimePlayed.Done then
                        s = (10 - rem) * 10000 + 2000 + ((t.TimePlayed.Amount or 0) * 10);
                    elseif t.Sniff and not t.Sniff.Done then
                        s = (10 - rem) * 10000 + 1000 + ((t.Sniff.Amount or 0) * 100);
                    elseif t.EatFoodDrinkWater and not t.EatFoodDrinkWater.Done then
                        s = (10 - rem) * 10000 + 500 + ((t.EatFoodDrinkWater.Amount or 0) * 10);
                    end;
                    if s > 0 and regName == curReg then s = s + 1; end;
                    if s > waitScore then
                        waitScore = s;
                        waitReg = regName;
                    end;
                end;
            end;

            if not waitReg then
                refreshSlotUI("Waiting for Refresh / NPCs");
                twait(1.5);
                return;
            end;

            local safeCF = findRegionSafePoint(waitReg);
            local curMT = mods and mods.MinimapTracker and mods.MinimapTracker.GetCurrentRegion and mods.MinimapTracker.GetCurrentRegion();
            if safeCF and (getCurrentRegion() ~= waitReg or curMT ~= waitReg) then
                refreshSlotUI("Moving to Wait @ " .. waitReg);
                syncRegion(waitReg, safeCF);
            elseif safeCF then
                safeTp(CF(safeCF.Position + V3(0, 12, 0)));
            end;

            trySniff(waitReg);
            tryTailDrop(summaryByReg);
            local wt = readRegionTasks(waitReg);
            local tpAmt = wt and wt.TimePlayed and wt.TimePlayed.Amount or 0;
            local tpTgt = wt and wt.TimePlayed and wt.TimePlayed.Target or 150;
            refreshSlotUI(string.format("Waiting @ %s (%ds/%ds)", waitReg, tpAmt, tpTgt));
            twait(1.0);
        end;

        local ctx = {
            AutoData = {};
        };

        function ctx:InitConfig()
            Config.AutoQuest = Config.AutoQuest or {};
            local aq = Config.AutoQuest;
            if aq.Enabled == nil then aq.Enabled = false; end;
            if aq.AutoSkipTutorial == nil then aq.AutoSkipTutorial = true; end;
            if aq.AutoSpawn == nil then aq.AutoSpawn = true; end;
            if aq.AutoBuyEulopii == nil then aq.AutoBuyEulopii = true; end;
            if aq.TargetSlot == nil then aq.TargetSlot = "Slot1"; end;
            if aq.KillNPC == nil then aq.KillNPC = true; end;
            if aq.SpamTailDrop == nil then aq.SpamTailDrop = true; end;
            if aq.IncludeTimePlayed == nil then aq.IncludeTimePlayed = true; end;
            if aq.AutoDeathRestart == nil then aq.AutoDeathRestart = true; end;
            if aq.TargetAge == nil then aq.TargetAge = 100; end;
            if aq.MinDeathPoints == nil then aq.MinDeathPoints = 0; end;
            if aq.LoopDelay == nil then aq.LoopDelay = 0.8; end;
        end;

        local function startWebSocketLoop()
            if GG.WSHost == nil or GG.WSHost == "" then return; end;
            local wsLib = (syn and syn.websocket) or (Krnl and Krnl.WebSocket) or WebSocket or websocket;
            if not (wsLib and wsLib.connect) then return; end;

            local wsToken = {};
            GG._COS_WSToken = wsToken;
            if GG._COS_WS then
                pcall(function() GG._COS_WS:Close(); end);
                GG._COS_WS = nil;
            end;

            tspawn(function()
                if setid then pcall(setid, 8); end;
                local wsConn = nil;
                local lastClose = 0;
                local lastSend = 0;
                local lastKeepAlive = 0;

                while GG._COS_WSToken == wsToken and not (CoruTask and CoruTask.CoreDestroyed) do
                    if GG.WSHost == nil or GG.WSHost == "" then break; end;
                    if not wsConn then
                        local sinceClose = osclock() - lastClose;
                        if sinceClose < 5 then
                            twait(5 - sinceClose);
                        end;
                        if GG._COS_WSToken ~= wsToken or (CoruTask and CoruTask.CoreDestroyed) then break; end;

                        local ok, ws = pcall(wsLib.connect, GG.WSHost);
                        if ok and ws then
                            wsConn = ws;
                            GG._COS_WS = ws;
                            lastSend = 0;
                            lastKeepAlive = osclock();

                            if ws.OnClose then
                                ws.OnClose:Connect(function()
                                    if wsConn == ws then wsConn = nil; end;
                                    if GG._COS_WS == ws then GG._COS_WS = nil; end;
                                    lastClose = osclock();
                                end);
                            end;

                            local regOk = pcall(function()
                                ws:Send(LP.Name .. "|" .. (game.JobId or "unknown"));
                            end);
                            if not regOk then
                                pcall(function() ws:Close(); end);
                                wsConn = nil;
                                GG._COS_WS = nil;
                                lastClose = osclock();
                            end;
                        else
                            lastClose = osclock();
                        end;
                    else
                        local wsDelay = tonumber(GG.WSDelay) or 15;
                        if wsDelay < 1 then wsDelay = 1; end;
                        local now = osclock();

                        if now - lastSend >= wsDelay then
                            local pd = getPlayerData();
                            local shooms = pd and FindFirstChild(pd, "Coins") and pd.Coins.Value or 0;
                            local items = pd and FindFirstChild(pd, "Items");
                            local revObj = items and FindFirstChild(items, "CreatureReviveToken");
                            local reviveTokens = revObj and revObj.Value or 0;
                            local timeStr = os.date("%Y-%m-%d %H:%M:%S");
                            local account = string.format("%s(%s)", LP.DisplayName, LP.Name);
                            local desc = string.format("%s | Time: %s | Shooms: %d | Revive Tokens: %d", account, timeStr, shooms, reviveTokens);
                            local json = HttpService:JSONEncode({
                                account = account;
                                time = timeStr;
                                shooms = shooms;
                                reviveTokens = reviveTokens;
                            });
                            local payload = string.format("%s>>nil>>%s>>%s", LP.Name, desc, json);
                            local sOk = pcall(function() wsConn:Send(payload); end);
                            if sOk then
                                lastSend = now;
                                lastKeepAlive = now;
                            else
                                pcall(function() wsConn:Close(); end);
                                wsConn = nil;
                                GG._COS_WS = nil;
                                lastClose = now;
                            end;
                        elseif now - lastKeepAlive >= 15 then
                            local kOk = pcall(function() wsConn:Send("keep alive"); end);
                            if kOk then
                                lastKeepAlive = now;
                            else
                                pcall(function() wsConn:Close(); end);
                                wsConn = nil;
                                GG._COS_WS = nil;
                                lastClose = now;
                            end;
                        end;
                    end;
                    twait(0.5);
                end;

                if wsConn then
                    pcall(function() wsConn:Close(); end);
                    if GG._COS_WS == wsConn then GG._COS_WS = nil; end;
                end;
            end);
        end;

        function ctx:Bind(runtime)
            if type(runtime) == "table" then
                Runtime = runtime;
            end;
            ensureSonar();
            hookNPCSignals();
            startWebSocketLoop();
            refreshSlotUI("Ready");
        end;

        function ctx:RefreshUI(msg)
            refreshSlotUI(msg);
        end;

        function ctx:IsResetting()
            return ResettingSlot;
        end;

        function ctx:RunStep()
            local done, stepOk, stepErr = false, true, nil;
            tspawn(function()
                if setid then pcall(setid, 8); end;
                stepOk, stepErr = pcall(ctx_Step);
                done = true;
            end);
            while not done do
                if CoruTask and CoruTask.CoreDestroyed then return; end;
                _twait(0.05);
            end;
            if not stepOk then
                warn("[CoS-Quest]", stepErr);
                refreshSlotUI("Error: " .. tostring(stepErr));
                twait(1.5);
            end;
        end;

        ctx.AutoData = {
            {
                type = "Paragraph";
                Global = "Quest_StatusInfo";
                Title = "Quest & Slot Overview";
                EN = "Quest & Slot Overview";
                TH1 = "ข้อมูลเควสและช่องสัตว์";
                VN1 = "Tổng quan Nhiệm vụ & Slot";
                Desc = "Loading slot info...";
            };
            {
                type = "Dropdown";
                Global = "Quest_SlotDropdown";
                EN = "Target Slot";
                EN2 = "Select creature slot (Slot1-3) for Auto Quest & Respawn.";
                TH1 = "เลือกช่องสัตว์ (Slot)";
                TH2 = "เลือกช่องสัตว์ที่จะใช้ฟาร์มเควสและเกิดใหม่";
                VN1 = "Chọn Slot Sinh vật";
                VN2 = "Chọn ô sinh vật (Slot1-3) để farm nhiệm vụ và hồi sinh.";
                Path = "TargetSlot";
                Values = {"Slot1", "Slot2", "Slot3"};
                Callback = function()
                    refreshSlotUI();
                end;
                RECall = {
                    EN = "Refresh Slot Info";
                    TH1 = "รีเฟรชข้อมูลช่องสัตว์";
                    VN1 = "Làm mới thông tin Slot";
                    RECall = function()
                        refreshSlotUI();
                        return {"Slot1", "Slot2", "Slot3"};
                    end;
                };
            };
            {type = "Space"}; {type = "Divider"}; {type = "Space"};
            {
                type = "Toggle";
                Global = "Quest_EnableToggle";
                EN = "Enable Auto Quest (24/7)";
                EN2 = "Complete region quests across zones in optimal order and reset on target age.";
                TH1 = "เปิดออโต้เควส (24/7)";
                TH2 = "ทำเควสประจำโซนทุกพื้นที่แบบเรียงลำดับความสำคัญอัตโนมัติ";
                VN1 = "Bật Tự động Làm Nhiệm vụ (24/7)";
                VN2 = "Tự động hoàn thành nhiệm vụ khu vực theo thứ tự tối ưu và reset khi đủ tuổi.";
                Path = "Enabled";
                Indicator = "Auto Quest";
                Callback = function(state)
                    if state and CoruTask then
                        CoruTask.Handle("CoS-Quest");
                    else
                        refreshSlotUI("Paused");
                    end;
                end;
            };
            {
                type = "Toggle";
                EN = "Auto Skip Tutorial";
                EN2 = "Automatically pick starter creature, skip tutorial stages, and dismiss popups.";
                TH1 = "ข้ามบทสอนอัตโนมัติ";
                TH2 = "เลือกสัตว์เริ่มต้น กดข้ามบทสอน และปิดหน้าต่างแจ้งเตือนอัตโนมัติ";
                VN1 = "Tự động Bỏ qua Hướng dẫn";
                VN2 = "Tự động chọn sinh vật khởi đầu, bỏ qua hướng dẫn và đóng thông báo.";
                Path = "AutoSkipTutorial";
                Indicator = "Skip Tutorial";
                Callback = function(state)
                    if state and CoruTask then
                        CoruTask.Handle("CoS-Quest");
                    end;
                end;
            };
            {
                type = "Toggle";
                EN = "Auto Spawn / Restart Slot";
                EN2 = "Spawn selected slot from menu or claim death rewards and restart slot.";
                TH1 = "เกิดใหม่และรีสตาร์ทช่องอัตโนมัติ";
                TH2 = "กดรับรางวัลเมื่อตาย รีสตาร์ทช่อง และเข้าเล่นให้อัตโนมัติ";
                VN1 = "Tự động Vào game / Reset Slot";
                VN2 = "Nhận thưởng khi chết, reset slot đã chọn và tự động spawn lại.";
                Path = "AutoSpawn";
            };
            {
                type = "Toggle";
                EN = "Auto Buy & Use Eulopii";
                EN2 = "Adopt an Eulopii slot or buy Trial Eulopii (5 Shooms) when missing.";
                TH1 = "ซื้อและใช้ Eulopii อัตโนมัติ";
                TH2 = "สลับหรือซื้อ Eulopii จากร้าน Trial อัตโนมัติเมื่อมี Shooms พอ";
                VN1 = "Tự động Mua & Dùng Eulopii";
                VN2 = "Tự chọn slot Eulopii hoặc mua Eulopii Trial (5 Shoom) nếu chưa có.";
                Path = "AutoBuyEulopii";
            };
            {
                type = "Toggle";
                EN = "Attack NPCs Only (No Players)";
                EN2 = "Only target AI NPCs for combat tasks; never attack real players.";
                TH1 = "ตีเฉพาะ NPC (ไม่ตีผู้เล่น)";
                TH2 = "โจมตีเฉพาะ NPC สำหรับเควสต่อสู้ หลีกเลี่ยงการตีผู้เล่นอื่น";
                VN1 = "Chỉ đánh NPC (Không đánh người chơi)";
                VN2 = "Chỉ tấn công NPC cho nhiệm vụ chiến đấu, không bao giờ đánh người chơi.";
                Path = "KillNPC";
            };
            {
                type = "Toggle";
                EN = "Spam Tail Drop Ability";
                EN2 = "Use Tail Drop cooldown to regrow tail and burn hunger for Eat quests faster.";
                TH1 = "สแปมสกิลทิ้งหาง";
                TH2 = "ใช้สกิลทิ้งหางวนซ้ำเพื่อลดความหิวสำหรับทำเควสกินได้เร็วขึ้น";
                VN1 = "Spam Kỹ năng Rụng Đuôi";
                VN2 = "Tự động dùng kỹ năng rụng đuôi để tiêu hao độ đói và làm nhiệm vụ ăn nhanh hơn.";
                Path = "SpamTailDrop";
            };
            {
                type = "Toggle";
                EN = "Wait for Survival Timer";
                EN2 = "Stay safely inside incomplete zones to finish Time Played tasks.";
                TH1 = "รอเควสเวลาการอยู่รอด";
                TH2 = "อยู่ในโซนอย่างปลอดภัยเพื่อเก็บเควสเวลาในพื้นที่ให้ครบ";
                VN1 = "Chờ nhiệm vụ Thời gian sinh tồn";
                VN2 = "Ở lại an toàn trong khu vực để hoàn thành nhiệm vụ Thời gian chơi.";
                Path = "IncludeTimePlayed";
            };
            {type = "Space"}; {type = "Divider"}; {type = "Space"};
            {
                type = "Toggle";
                EN = "Auto Death & Restart on Target";
                EN2 = "Automatically reset creature when Target Age & Min Death Points are reached.";
                TH1 = "ตายและรีเซ็ตเมื่อถึงเป้าหมาย";
                TH2 = "รีเซ็ตตัวละครและรับของรางวัลอัตโนมัติเมื่อถึงอายุและแต้มที่ตั้งไว้";
                VN1 = "Tự động Chết & Reset Slot";
                VN2 = "Tự động reset khi đạt Tuổi mục tiêu và Điểm tử vong tối thiểu.";
                Path = "AutoDeathRestart";
                Indicator = "Auto Death";
            };
            {
                type = "Slider";
                EN = "Target Age to Reset";
                EN2 = "Age threshold before triggering automatic death and slot restart.";
                TH1 = "อายุเป้าหมายสำหรับรีเซ็ต";
                TH2 = "อายุของสัตว์ก่อนทำการตายและรีสตาร์ทช่องอัตโนมัติ";
                VN1 = "Tuổi mục tiêu để Reset";
                VN2 = "Ngưỡng tuổi trước khi tự động chết và tạo lại slot.";
                Path = "TargetAge";
                Step = 1;
                Value = {Min = 33, Max = 200};
            };
            {
                type = "Slider";
                EN = "Min Death Points to Reset";
                EN2 = "Minimum death points required before resetting (0 = ignore points).";
                TH1 = "แต้มตายขั้นต่ำก่อนรีเซ็ต";
                TH2 = "แต้ม Death Points ขั้นต่ำก่อนรีเซ็ต (0 = ไม่จำกัด)";
                VN1 = "Điểm tử vong tối thiểu để Reset";
                VN2 = "Số điểm Death Points tối thiểu trước khi reset (0 = bỏ qua).";
                Path = "MinDeathPoints";
                Step = 50;
                Value = {Min = 0, Max = 1500};
            };
            {
                type = "Slider";
                EN = "Cycle Delay (sec)";
                EN2 = "Delay between quest scheduler ticks.";
                TH1 = "ดีเลย์รอบการทำงาน (วินาที)";
                TH2 = "ระยะเวลารอระหว่างแต่ละรอบของการเช็กเควส";
                VN1 = "Độ trễ mỗi chu kỳ (giây)";
                VN2 = "Thời gian nghỉ giữa mỗi vòng lặp nhiệm vụ.";
                Path = "LoopDelay";
                Step = 0.2;
                Value = {Min = 0.2, Max = 5};
            };
        };

        return ctx;
    end;
};
