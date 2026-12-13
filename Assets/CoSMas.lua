return {
    Version = "TTJYStudioERA@CoSMas#1.0";
    Function = function(opts)
        opts = opts or {};

        local Players = game:GetService("Players");
        local Workspace = game:GetService("Workspace");
        local ReplicatedStorage = game:GetService("ReplicatedStorage");
        local CollectionService = game:GetService("CollectionService");

        local Config = opts.Config;
        local CoruTask = opts.CoruTask;
        local Client = opts.Client;

        local twait = task.wait;
        local tinsert = table.insert;
        local osclock = os.clock;
        local mhuge = math.huge;
        local mmax = math.max;
        local V3 = Vector3.new;
        local CF = CFrame.new;

        local GetPivot = Workspace.GetPivot;
        local PivotTo = Workspace.PivotTo;
        local GetAttribute = game.GetAttribute;
        local FindFirstChild = game.FindFirstChild;
        local GetChildren = game.GetChildren;

        local LP = (Client and Client.Player) or Players.LocalPlayer;
        local PSG = LP:WaitForChild("PlayerGui", 15);
        local Remotes = ReplicatedStorage:WaitForChild("Remotes", 15);

        local Deps = nil;
        local ShotId = 0;
        local LastRangeAttempt = 0;
        local LastTreeAttempt = 0;
        local CollectedCandy = {};
        local Cached = {
            Sonar = nil;
            Constants = nil;
            WinterEventState = nil;
            WinterSnowballRangeRun = nil;
            CollectCandyCane = nil;
            SackChannel = nil;
            RangeStart = nil;
            ThrowSnowball = nil;
            SnowballHit = nil;
            OfferOrnament = nil;
            ClaimTreeRewards = nil;
            SnowMinawiiVote = nil;
            EatIceCream = nil;
        };

        local getSonar = function()
            if not Cached.Sonar then
                local m = FindFirstChild(ReplicatedStorage, "Sonar");
                if m then
                    local ok, s = pcall(require, m);
                    if ok then Cached.Sonar = s; end;
                end;
            end;
            return Cached.Sonar;
        end;

        local getMod = function(key, name)
            if Cached[key] ~= nil then return Cached[key] or nil; end;
            local s = getSonar();
            if s then
                local ok, mod = pcall(s, name);
                Cached[key] = ok and mod or false;
            else
                Cached[key] = false;
            end;
            return Cached[key] or nil;
        end;

        local getRemote = function(key, name)
            if Cached[key] and Cached[key].Parent then return Cached[key]; end;
            local r = Remotes and FindFirstChild(Remotes, name);
            Cached[key] = r;
            return r;
        end;

        local getRoot = function()
            local char = Client and Client.Char;
            if char and char.Parent then
                return (Client.Root and Client.Root.Parent and Client.Root) or FindFirstChild(char, "HumanoidRootPart") or char.PrimaryPart;
            end;
            return nil;
        end;

        local getDist = function(pos)
            local r = getRoot();
            if not r then return mhuge; end;
            return (r.Position - pos).Magnitude;
        end;

        local tpTo = function(pos, waitTime)
            if not pos then return false; end;
            local cf = CF(pos + V3(0, 3, 0));
            if Deps and Deps.Util and Deps.Util.Tp then
                Deps.Util.Tp(cf, waitTime);
                return true;
            end;
            local char = Client and Client.Char;
            if char and char.Parent then
                PivotTo(char, cf);
                if waitTime then twait(waitTime); end;
                return true;
            end;
            return false;
        end;

        local getInteractions = function()
            return FindFirstChild(Workspace, "Interactions");
        end;

        local getWinterData = function()
            local pdg = PSG and FindFirstChild(PSG, "PlayerDataGui");
            local data = pdg and FindFirstChild(pdg, "Data");
            return data and FindFirstChild(data, "Winter_2026");
        end;

        local isAnyEnabled = function()
            local c = Config and Config.Christmas;
            if not c then return false; end;
            return c.AutoCandyCanes or c.AutoZakrathTrail or c.AutoSnowballRange or c.AutoFestiveTree or c.AutoSnowMinawii;
        end;

        local doCandyCanes = function()
            local inter = getInteractions();
            local folder = inter and FindFirstChild(inter, "Winter2026CandyCanePickups");
            if not folder then return false; end;
            local remote = getRemote("CollectCandyCane", "Winter2026CollectCandyCane");
            if not remote then return false; end;

            local now = osclock();
            local best, bestPos, bestDist = nil, nil, mhuge;
            for _, item in ipairs(GetChildren(folder)) do
                if (CollectedCandy[item.Name] or 0) <= now then
                    local pos = GetAttribute(item, "Position");
                    if typeof(pos) == "Vector3" then
                        local d = getDist(pos);
                        if d < bestDist then
                            best, bestPos, bestDist = item, pos, d;
                        end;
                    end;
                end;
            end;

            if not best then return false; end;
            if tpTo(bestPos, 0.08) then
                CollectedCandy[best.Name] = osclock() + 3;
                remote:FireServer(best.Name);
                twait(0.12);
                return true;
            end;
            return false;
        end;

        local doZakrathTrail = function()
            local inter = getInteractions();
            local folder = inter and FindFirstChild(inter, "Winter2026ZakrathTrails");
            if not folder then return false; end;
            local remote = getRemote("SackChannel", "Winter2026SackChannel");
            if not remote then return false; end;

            local opening = nil;
            for _, trail in ipairs(GetChildren(folder)) do
                if GetAttribute(trail, "State") == "Opening" and GetAttribute(trail, "ChannelerId") == LP.UserId then
                    opening = trail;
                    break;
                end;
            end;

            if opening then
                local sackPos = GetAttribute(opening, "SackCenter") or GetAttribute(opening, "SackPosition");
                if typeof(sackPos) == "Vector3" and getDist(sackPos) > 20 then
                    tpTo(sackPos, 0.05);
                end;
                twait(0.25);
                return true;
            end;

            local best, bestPos, bestDist = nil, nil, mhuge;
            for _, trail in ipairs(GetChildren(folder)) do
                if GetAttribute(trail, "State") == "Full" then
                    local pos = GetAttribute(trail, "SackCenter") or GetAttribute(trail, "SackPosition");
                    if typeof(pos) == "Vector3" then
                        local d = getDist(pos);
                        if d < bestDist then
                            best, bestPos, bestDist = trail, pos, d;
                        end;
                    end;
                end;
            end;

            if not best then return false; end;
            if tpTo(bestPos, 0.1) then
                remote:FireServer(best.Name, true);
                local deadline = osclock() + 5;
                while osclock() < deadline and Config.Christmas.AutoZakrathTrail do
                    local st = GetAttribute(best, "State");
                    if st ~= "Full" and st ~= "Opening" then break; end;
                    if st == "Opening" and GetAttribute(best, "ChannelerId") ~= LP.UserId then break; end;
                    twait(0.2);
                end;
                return true;
            end;
            return false;
        end;

        local doSnowballRange = function()
            local rangeRun = getMod("WinterSnowballRangeRun", "WinterSnowballRangeRun");
            local throwRemote = getRemote("ThrowSnowball", "Winter2026ThrowSnowball");
            local hitRemote = getRemote("SnowballHit", "Winter2026SnowballHit");
            local startRemote = getRemote("RangeStart", "Winter2026SnowballRangeStart");
            if not (rangeRun and throwRemote and hitRemote and startRemote) then return false; end;

            if rangeRun.IsRunning and rangeRun.IsRunning() then
                local targets = CollectionService:GetTagged("Winter2026SnowballRangeTarget");
                local char = Client and Client.Char;
                local head = char and (FindFirstChild(char, "Head") or getRoot());
                if head and #targets > 0 then
                    local origin = head.Position;
                    for _, target in ipairs(targets) do
                        if not Config.Christmas.AutoSnowballRange then break; end;
                        if not (rangeRun.IsRunning and rangeRun.IsRunning()) then break; end;
                        local targetPos = target:IsA("Model") and GetPivot(target).Position or (target:IsA("BasePart") and target.Position);
                        if targetPos then
                            ShotId = ShotId + 1;
                            throwRemote:FireServer(ShotId, origin, targetPos, 2);
                            hitRemote:FireServer(ShotId, "RangeTarget", target.Name);
                            twait(0.18);
                        end;
                    end;
                    return true;
                end;
                twait(0.15);
                return true;
            end;

            if osclock() - LastRangeAttempt < 5 then return false; end;
            local wf = getWinterData();
            local completedAt = wf and FindFirstChild(wf, "SnowballRangeCompletedAt");
            local constants = getMod("Constants", "Constants");
            local cd = constants and constants.Winter2026Data and constants.Winter2026Data.SnowballRange and constants.Winter2026Data.SnowballRange.Cooldown or 300;
            if completedAt and completedAt:IsA("ValueBase") and completedAt.Value > 0 then
                local now = Workspace:GetServerTimeNow();
                if now < completedAt.Value + cd then
                    return false;
                end;
            end;

            local stations = CollectionService:GetTagged("Winter2026SnowballRangeStation");
            local best, bestPos, bestDist = nil, nil, mhuge;
            for _, st in ipairs(stations) do
                local pos = GetAttribute(st, "Position");
                if typeof(pos) ~= "Vector3" then
                    if st:IsA("Model") then pos = GetPivot(st).Position;
                    elseif st:IsA("BasePart") then pos = st.Position; end;
                end;
                if typeof(pos) == "Vector3" then
                    local d = getDist(pos);
                    if d < bestDist then
                        best, bestPos, bestDist = st, pos, d;
                    end;
                end;
            end;

            if not best then return false; end;
            LastRangeAttempt = osclock();
            if tpTo(bestPos, 0.25) then
                local ok, started, data = pcall(function()
                    return startRemote:InvokeServer(best.Name);
                end);
                if ok and started and type(data) == "table" and rangeRun.Start then
                    pcall(rangeRun.Start, best, data);
                    twait(0.2);
                    return true;
                end;
            end;
            return false;
        end;

        local doFestiveTree = function()
            if osclock() - LastTreeAttempt < 10 then return false; end;
            LastTreeAttempt = osclock();

            local claimRemote = getRemote("ClaimTreeRewards", "Winter2026ClaimTreeRewards");
            if claimRemote then
                pcall(function() claimRemote:InvokeServer(); end);
            end;

            local offerRemote = getRemote("OfferOrnament", "Winter2026OfferOrnament");
            local constants = getMod("Constants", "Constants");
            local treeCfg = constants and constants.Winter2026Data and constants.Winter2026Data.FestiveTree;
            if not (offerRemote and treeCfg) then return false; end;

            local wf = getWinterData();
            local dailyVal = wf and FindFirstChild(wf, "TreeDailyOrnaments");
            local maxDaily = treeCfg.DailyOrnaments or 5;
            if dailyVal and dailyVal:IsA("ValueBase") and dailyVal.Value >= maxDaily then
                return false;
            end;

            local shapes = treeCfg.Shapes;
            local colors = treeCfg.Colors;
            local shapeName = shapes and shapes[1] and (shapes[1].Name or shapes[1].Id) or "Ball";
            local colorName = colors and colors[1] and (colors[1].Name or colors[1].Id) or "Red";

            local ev = FindFirstChild(Workspace, "Event");
            local inter = getInteractions();
            local treeFolder = (ev and FindFirstChild(ev, treeCfg.TreeFolder or "FestiveTree")) or (inter and FindFirstChild(inter, treeCfg.TreeFolder or "FestiveTree"));
            if treeFolder then
                local pos = GetAttribute(treeFolder, "Winter2026TreePosition") or GetAttribute(treeFolder, "Position") or (treeFolder:IsA("Model") and GetPivot(treeFolder).Position);
                local radius = GetAttribute(treeFolder, "Winter2026TreeRadius") or 40;
                if typeof(pos) == "Vector3" and getDist(pos) > (radius + 25) then
                    tpTo(pos, 0.25);
                end;
            end;

            local ok, res = pcall(function()
                return offerRemote:InvokeServer(shapeName, colorName);
            end);
            if ok and (res == "DailyLimit" or res == "CantAfford") then
                LastTreeAttempt = osclock() + 50;
            end;
            return ok;
        end;

        local doSnowMinawii = function()
            local inter = getInteractions();
            local folder = inter and FindFirstChild(inter, "Winter2026SnowMinawiis");
            if not folder then return false; end;

            local eatRemote = getRemote("EatIceCream", "Winter2026EatIceCream");
            local voteRemote = getRemote("SnowMinawiiVote", "Winter2026SnowMinawiiVote");
            local acted = false;

            if eatRemote then
                for _, ic in ipairs(CollectionService:GetTagged("Winter2026IceCream")) do
                    local pos = GetAttribute(ic, "Position") or (ic:IsA("Model") and GetPivot(ic).Position);
                    if typeof(pos) == "Vector3" then
                        if tpTo(pos, 0.08) then
                            eatRemote:FireServer(ic.Name);
                            acted = true;
                            twait(0.1);
                        end;
                    end;
                end;
            end;

            if voteRemote then
                for _, mina in ipairs(GetChildren(folder)) do
                    if GetAttribute(mina, "State") == "Voting" then
                        local voted = tostring(GetAttribute(mina, "VotedIds") or "");
                        if not string.find(voted, tostring(LP.UserId), 1, true) then
                            local pos = GetAttribute(mina, "Position");
                            if typeof(pos) == "Vector3" and getDist(pos) > 35 then
                                tpTo(pos, 0.1);
                            end;
                            voteRemote:FireServer(mina.Name, Config.Christmas.SnowMinawiiEffect or "IceCream");
                            acted = true;
                            twait(0.15);
                        end;
                    end;
                end;
            end;

            return acted;
        end;

        if CoruTask then
            CoruTask.New("CoSMas-Loop", function()
                while true do
                    if CoruTask.CoreDestroyed or not isAnyEnabled() then
                        CoruTask.Close("CoSMas-Loop");
                        continue;
                    end;
                    local did = false;
                    local ok, err = pcall(function()
                        local wes = getMod("WinterEventState", "WinterEventState");
                        if wes and wes.IsEventLive and not wes.IsEventLive() then
                            return;
                        end;
                        local char = Client and Client.Char;
                        if not (char and char.Parent) then
                            return;
                        end;

                        local c = Config.Christmas;
                        if c.AutoSnowballRange then
                            did = doSnowballRange();
                        end;
                        if not did and c.AutoCandyCanes then
                            did = doCandyCanes();
                        end;
                        if not did and c.AutoZakrathTrail then
                            did = doZakrathTrail();
                        end;
                        if not did and c.AutoSnowMinawii then
                            did = doSnowMinawii();
                        end;
                        if not did and c.AutoFestiveTree then
                            did = doFestiveTree();
                        end;
                    end);
                    if not ok then
                        warn("[CoSMas-Loop]", err);
                    end;

                    twait(did and 0.12 or 0.5);
                end;
            end);
        end;

        local CoSMas = {};

        CoSMas.InitConfig = function()
            Config.Christmas = Config.Christmas or {};
            local c = Config.Christmas;
            if c.AutoCandyCanes == nil then c.AutoCandyCanes = false; end;
            if c.AutoZakrathTrail == nil then c.AutoZakrathTrail = false; end;
            if c.AutoSnowballRange == nil then c.AutoSnowballRange = false; end;
            if c.AutoFestiveTree == nil then c.AutoFestiveTree = false; end;
            if c.AutoSnowMinawii == nil then c.AutoSnowMinawii = false; end;
            if c.SnowMinawiiEffect == nil then c.SnowMinawiiEffect = "IceCream"; end;
        end;

        CoSMas.Bind = function(_, deps)
            Deps = deps;
        end;

        CoSMas.IsActive = function()
            return isAnyEnabled();
        end;

        CoSMas.AutoData = {
            {type = "Toggle", EN = "Auto Collect Candy Canes", EN2 = "Teleport and collect Candy Cane pickups around the map.", TH1 = "ออโต้เก็บ Candy Cane", TH2 = "วาปและเก็บ Candy Cane รอบแมพอัตโนมัติ", VN1 = "Tự động nhặt Candy Cane", VN2 = "Dịch chuyển và nhặt Candy Cane trên bản đồ.", Path = "AutoCandyCanes", Indicator = "Auto Candy Canes", Callback = function(state)
                if state and CoruTask then CoruTask.Handle("CoSMas-Loop"); end;
            end};
            {type = "Toggle", EN = "Auto Zakrath Trail", EN2 = "Teleport to Zakrath Present Sacks and channel them automatically.", TH1 = "ออโต้เปิดถุงของขวัญ Zakrath", TH2 = "วาปไปเปิดถุงของขวัญ Zakrath อัตโนมัติ", VN1 = "Tự động mở túi Zakrath", VN2 = "Dịch chuyển đến túi quà Zakrath và mở tự động.", Path = "AutoZakrathTrail", Indicator = "Auto Zakrath", Callback = function(state)
                if state and CoruTask then CoruTask.Handle("CoSMas-Loop"); end;
            end};
            {type = "Toggle", EN = "Auto Snowball Range", EN2 = "Automatically start and complete Snowball Target Range for Candy Canes.", TH1 = "ออโต้เล่น Snowball Range", TH2 = "เริ่มและปาเป้า Snowball Range อัตโนมัติ", VN1 = "Tự động chơi Snowball Range", VN2 = "Tự động bắt đầu và bắn bia Snowball Range nhận Candy Cane.", Path = "AutoSnowballRange", Indicator = "Auto Range", Callback = function(state)
                if state and CoruTask then CoruTask.Handle("CoSMas-Loop"); end;
            end};
            {type = "Space"}; {type = "Divider"}; {type = "Space"};
            {type = "Toggle", EN = "Auto Festive Tree", EN2 = "Automatically offer daily ornaments and claim Festive Tree rewards.", TH1 = "ออโต้ต้นคริสต์มาส Festive Tree", TH2 = "ส่งเครื่องประดับรายวันและรับรางวัล Festive Tree อัตโนมัติ", VN1 = "Tự động cây thông Festive Tree", VN2 = "Tự động dâng đồ trang trí hàng ngày và nhận thưởng Festive Tree.", Path = "AutoFestiveTree", Indicator = "Auto Tree", Callback = function(state)
                if state and CoruTask then CoruTask.Handle("CoSMas-Loop"); end;
            end};
            {type = "Dropdown", EN = "Snow Minawii Vote Effect", EN2 = "Select effect to vote for on Snow Minawii.", TH1 = "เลือกเอฟเฟกต์โหวต Snow Minawii", TH2 = "เลือกเอฟเฟกต์ที่จะโหวตใน Snow Minawii", VN1 = "Chọn hiệu ứng bình chọn Snow Minawii", VN2 = "Chọn hiệu ứng để bình chọn cho Snow Minawii.", Path = "SnowMinawiiEffect", Values = {"IceCream", "StormShelter", "LuckyCatch"}};
            {type = "Toggle", EN = "Auto Snow Minawii", EN2 = "Vote on Snow Minawii and collect spawned Ice Cream.", TH1 = "ออโต้ Snow Minawii", TH2 = "โหวต Snow Minawii และเก็บไอศกรีมอัตโนมัติ", VN1 = "Tự động Snow Minawii", VN2 = "Bình chọn Snow Minawii và nhặt kem tự động.", Path = "AutoSnowMinawii", Indicator = "Auto Minawii", Callback = function(state)
                if state and CoruTask then CoruTask.Handle("CoSMas-Loop"); end;
            end};
        };

        return CoSMas;
    end;
};

