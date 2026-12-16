return {
    Version = "TTJYStudioERA@ESP#1.1";
    Function = function(opts)
        opts = opts or {};

        local CoreGui = game:GetService("CoreGui");
        local Players = game:GetService("Players");
        local RunService = game:GetService("RunService");
        local Workspace = game:GetService("Workspace");

        local twait = task.wait;
        local mmin = math.min;
        local mmax = math.max;
        local V2 = Vector2.new;
        local V3 = Vector3.new;
        local Dim2 = UDim2.new;
        local fromRGB = Color3.fromRGB;
        local Instancen = Instance.new;

        local HasDrawing = type(Drawing) == "table" and type(Drawing.new) == "function";
        local DrawingNew = HasDrawing and Drawing.new or nil;

        local IsA = game.IsA;
        local FindFirstChildWhichIsA = game.FindFirstChildWhichIsA;

        local DIM_FULL = Dim2(1, 0, 1, 0);
        local DIM_BILL = Dim2(0, 120, 0, 30);
        local WHITE = fromRGB(255, 255, 255);
        local VEC5 = V3(5, 5, 5);
        local DEPTH_TOP = Enum.HighlightDepthMode.AlwaysOnTop;
        local FONT_BOLD = Enum.Font.SourceSansBold;

        local BBOX_OFFSETS = {
            V3(-1, -1, -1), V3(-1, -1, 1),
            V3(-1,  1, -1), V3(-1,  1, 1),
            V3( 1, -1, -1), V3( 1, -1, 1),
            V3( 1,  1, -1), V3( 1,  1, 1),
        };

        local ConfigRoot = opts.Config;
        local CurrentMethod = opts.Method or (ConfigRoot and ConfigRoot.Loader and ConfigRoot.Loader.ESPMode) or "Box";

        local Classes = {};
        local ClassStyles = {};
        local TwoDEntries = {};
        local EspRoot, RenderConn, CamRef = nil, nil, nil;

        local function getEspRoot()
            if EspRoot and EspRoot.Parent then return EspRoot; end;
            local folder = Instancen("Folder");
            folder.Name = "TTJY_ESP";
            local ok = pcall(function()
                folder.Parent = CoreGui;
            end);
            if not ok or not folder.Parent then
                local hui = gethui and gethui();
                if hui then
                    pcall(function()
                        folder.Parent = hui;
                    end);
                end;
            end;
            if not folder.Parent then
                local lp = Players.LocalPlayer;
                local pg = lp and FindFirstChildWhichIsA(lp, "PlayerGui");
                if pg then
                    pcall(function()
                        folder.Parent = pg;
                    end);
                end;
            end;
            EspRoot = folder;
            return EspRoot;
        end;

        local function getCam()
            if not (CamRef and CamRef.Parent) then
                CamRef = Workspace.CurrentCamera;
            end;
            return CamRef;
        end;

        local function getClassStyle(cls)
            local st = ClassStyles[cls];
            if not st then
                st = {
                    ShowText = true;
                    TextSize = 14;
                    TextScale = false;
                    Color = nil;
                    Visible = false;
                };
                ClassStyles[cls] = st;
            end;
            return st;
        end;

        local function resolveConfigPath(root, pathStr, createMissing, defaultVal)
            if type(root) ~= "table" or type(pathStr) ~= "string" or pathStr == "" then
                return nil;
            end;
            local parts = string.split(pathStr, "/");
            local len = #parts;
            local cur = root;
            for i = 1, len - 1 do
                local k = parts[i];
                local nxt = cur[k];
                if type(nxt) ~= "table" then
                    if not createMissing then return nil; end;
                    nxt = {};
                    cur[k] = nxt;
                end;
                cur = nxt;
            end;
            local last = parts[len];
            if createMissing and cur[last] == nil and defaultVal ~= nil then
                cur[last] = defaultVal;
            end;
            return cur[last];
        end;

        local function resolveParent(obj, isBasepartOnly)
            if not obj or not obj.Parent then return nil; end;
            if IsA(obj, "Model") then
                if isBasepartOnly then
                    return obj.PrimaryPart or FindFirstChildWhichIsA(obj, "BasePart");
                end;
                return obj;
            elseif IsA(obj, "BasePart") then
                return obj;
            end;
            return nil;
        end;

        local function getBound2D(obj, cam)
            local cf, size;
            if IsA(obj, "Model") then
                cf, size = obj:GetBoundingBox();
            else
                cf, size = obj.CFrame, obj.Size;
            end;
            if not cf or not size then return nil, nil, false; end;

            local half = size * 0.5;
            local minX, minY = 1e5, 1e5;
            local maxX, maxY = -1e5, -1e5;
            local anyFront, anyOnScreen = false, false;

            for i = 1, 8 do
                local sp, onScreen = cam:WorldToViewportPoint(cf * (half * BBOX_OFFSETS[i]));
                if sp.Z > 0 then
                    anyFront = true;
                    if onScreen then anyOnScreen = true; end;
                    minX = mmin(minX, sp.X);
                    minY = mmin(minY, sp.Y);
                    maxX = mmax(maxX, sp.X);
                    maxY = mmax(maxY, sp.Y);
                end;
            end;

            if not anyFront then return nil, nil, false; end;
            local vp = cam.ViewportSize;
            if not anyOnScreen and (maxX < 0 or maxY < 0 or minX > vp.X or minY > vp.Y) then
                return nil, nil, false;
            end;
            minX = mmax(minX, -200);
            minY = mmax(minY, -200);
            maxX = mmin(maxX, vp.X + 200);
            maxY = mmin(maxY, vp.Y + 200);
            return V2(mmax(maxX - minX, 2), mmax(maxY - minY, 2)), V2(minX, minY), true;
        end;

        local function stopRenderLoop()
            if RenderConn then
                RenderConn:Disconnect();
                RenderConn = nil;
            end;
        end;

        local function ensureRenderLoop()
            if RenderConn or not HasDrawing then return; end;
            RenderConn = RunService.RenderStepped:Connect(function()
                if next(TwoDEntries) == nil then
                    stopRenderLoop();
                    return;
                end;
                local cam = getCam();
                if not cam then return; end;
                for entry in next, TwoDEntries do
                    if not entry.Alive or not entry.Object.Parent then
                        entry.Destroy();
                    else
                        entry.Visualize(cam);
                    end;
                end;
            end);
        end;

        local function createBillboard(parent, cfg, style, startVis)
            local size = cfg.Size or VEC5;
            local color = style.Color or cfg.Color or WHITE;

            local billboard = Instancen("BillboardGui");
            billboard.StudsOffset = V3(0, size.Y * 0.5 + 1, 0);
            billboard.Size = DIM_BILL;
            billboard.AlwaysOnTop = true;
            billboard.Adornee = parent;
            billboard.Enabled = startVis and (style.ShowText ~= false);
            billboard.Parent = getEspRoot();

            local label = Instancen("TextLabel", billboard);
            label.Font = FONT_BOLD;
            label.TextStrokeTransparency = 0.2;
            label.BackgroundTransparency = 1;
            label.TextColor3 = color;
            label.Size = DIM_FULL;
            label.Text = cfg.Text or "-";
            label.TextSize = style.TextSize or 14;
            label.TextScaled = style.TextScale == true;

            return billboard, label;
        end;

        local function createBox(parent, cfg, style, data, startVis)
            local size = cfg.Size or VEC5;
            local color = style.Color or cfg.Color or WHITE;

            local box = Instancen("BoxHandleAdornment");
            box.Color3 = color;
            box.AlwaysOnTop = true;
            box.Size = size;
            box.Transparency = cfg.Transparency or 0.5;
            box.Adornee = parent;
            box.ZIndex = 1;
            box.Visible = startVis;
            box.Parent = getEspRoot();

            local billboard, label = createBillboard(parent, cfg, style, startVis);
            data.Box = box;
            data.Billboard = billboard;
            data.Label = label;

            data.SetVisibility = function(vis, allowBill)
                if not data.Alive or not data.Object.Parent then
                    data.Destroy();
                    return;
                end;
                data.Visible = vis;
                box.Visible = vis;
                billboard.Enabled = vis and (allowBill ~= false);
            end;
            data.UpdateColor = function(col)
                if not data.Alive then return; end;
                box.Color3 = col;
                label.TextColor3 = col;
            end;
            data.Destroy = function()
                if not data.Alive then return; end;
                data.Alive = false;
                local clsTbl = Classes[data.Class];
                if clsTbl then clsTbl[data.Object] = nil; end;
                pcall(box.Destroy, box);
                pcall(billboard.Destroy, billboard);
                data.Box = nil;
                data.Billboard = nil;
                data.Label = nil;
            end;
        end;

        local function createHighlight(parent, cfg, style, data, startVis)
            local color = style.Color or cfg.Color or WHITE;

            local hl = Instancen("Highlight");
            hl.Adornee = parent;
            hl.FillColor = color;
            hl.FillTransparency = cfg.FillTransparency or 0.5;
            hl.OutlineColor = cfg.OutlineColor or WHITE;
            hl.OutlineTransparency = cfg.OutlineTransparency or 0;
            hl.DepthMode = cfg.Depth or DEPTH_TOP;
            hl.Enabled = startVis;
            hl.Parent = startVis and getEspRoot() or nil;

            local billboard, label = createBillboard(parent, cfg, style, startVis);
            data.Highlight = hl;
            data.Billboard = billboard;
            data.Label = label;

            data.SetVisibility = function(vis, allowBill)
                if not data.Alive or not data.Object.Parent then
                    data.Destroy();
                    return;
                end;
                data.Visible = vis;
                hl.Parent = vis and getEspRoot() or nil;
                hl.Enabled = vis;
                billboard.Enabled = vis and (allowBill ~= false);
            end;
            data.UpdateColor = function(col)
                if not data.Alive then return; end;
                hl.FillColor = col;
                label.TextColor3 = col;
            end;
            data.Destroy = function()
                if not data.Alive then return; end;
                data.Alive = false;
                local clsTbl = Classes[data.Class];
                if clsTbl then clsTbl[data.Object] = nil; end;
                pcall(hl.Destroy, hl);
                pcall(billboard.Destroy, billboard);
                data.Highlight = nil;
                data.Billboard = nil;
                data.Label = nil;
            end;
        end;

        local function create2D(parent, cfg, style, data, startVis)
            local color = style.Color or cfg.Color or WHITE;

            local outline = DrawingNew("Square");
            outline.Thickness = 3;
            outline.Filled = false;
            outline.Visible = false;
            outline.Transparency = 1;
            outline.Color = cfg.OutlineColor or color;

            local fill = DrawingNew("Square");
            fill.Thickness = 1;
            fill.Filled = false;
            fill.Visible = false;
            fill.Transparency = 1;
            fill.Color = color;

            local label = DrawingNew("Text");
            label.Center = true;
            label.Outline = true;
            label.Visible = false;
            label.Color = color;
            label.Size = style.TextSize or 14;
            label.Text = cfg.Text or "-";

            local allowText = style.ShowText ~= false;

            data.Outline = outline;
            data.Fill = fill;
            data.DrawingLabel = label;

            data.SetVisibility = function(vis, allowBill)
                if not data.Alive or not data.Object.Parent then
                    data.Destroy();
                    return;
                end;
                data.Visible = vis;
                allowText = (allowBill ~= false);
                if vis then
                    TwoDEntries[data] = true;
                    ensureRenderLoop();
                else
                    TwoDEntries[data] = nil;
                    outline.Visible = false;
                    fill.Visible = false;
                    label.Visible = false;
                end;
            end;
            data.Visualize = function(cam)
                if not data.Visible or not data.Alive or not parent.Parent then
                    outline.Visible = false;
                    fill.Visible = false;
                    label.Visible = false;
                    return;
                end;
                local size, pos, onScreen = getBound2D(parent, cam);
                if not onScreen then
                    outline.Visible = false;
                    fill.Visible = false;
                    label.Visible = false;
                    return;
                end;
                outline.Size = size;
                outline.Position = pos;
                outline.Visible = true;

                fill.Size = size;
                fill.Position = pos;
                fill.Visible = true;

                if allowText then
                    label.Position = V2(pos.X + size.X * 0.5, pos.Y - (label.Size + 2));
                    label.Visible = true;
                else
                    label.Visible = false;
                end;
            end;
            data.UpdateColor = function(col)
                if not data.Alive then return; end;
                outline.Color = cfg.OutlineColor or col;
                fill.Color = col;
                label.Color = col;
            end;
            data.UpdateTextSize = function(sz)
                if not data.Alive then return; end;
                label.Size = sz;
            end;
            data.Destroy = function()
                if not data.Alive then return; end;
                data.Alive = false;
                TwoDEntries[data] = nil;
                local clsTbl = Classes[data.Class];
                if clsTbl then clsTbl[data.Object] = nil; end;
                pcall(outline.Remove, outline);
                pcall(fill.Remove, fill);
                pcall(label.Remove, label);
                data.Outline = nil;
                data.Fill = nil;
                data.DrawingLabel = nil;
            end;

            if startVis then
                TwoDEntries[data] = true;
                ensureRenderLoop();
            end;
        end;

        local ESP = {};

        local function buildEntry(cls, obj, cfg, style, visOverride)
            local method = (cfg and cfg.Method) or CurrentMethod;
            if method == "2D" and not HasDrawing then method = "Box"; end;

            local target = resolveParent(obj, cfg and cfg.isBasepartOnly);
            if not target then return nil; end;

            local startVis = visOverride;
            if startVis == nil then
                startVis = not (cfg and cfg.NoStart);
            end;

            local data = {
                Alive = true;
                Class = cls;
                Object = obj;
                Target = target;
                Mode = method;
                Config = cfg or {};
                Visible = startVis;
            };

            if method == "Highlight" then
                createHighlight(target, data.Config, style, data, startVis);
            elseif method == "2D" then
                create2D(target, data.Config, style, data, startVis);
            else
                data.Mode = "Box";
                createBox(target, data.Config, style, data, startVis);
            end;

            Classes[cls][obj] = data;
            return data;
        end;

        ESP.ESP = function(cls, obj, cfg)
            if typeof(obj) ~= "Instance" or not obj.Parent then return nil; end;
            local clsTbl = Classes[cls];
            if not clsTbl then
                clsTbl = setmetatable({}, {__mode = "k"});
                Classes[cls] = clsTbl;
            end;

            local style = getClassStyle(cls);
            local method = (cfg and cfg.Method) or CurrentMethod;
            if method == "2D" and not HasDrawing then method = "Box"; end;

            local old = clsTbl[obj];
            if old and old.Alive then
                if old.Mode == method and old.Object.Parent then
                    if cfg then
                        old.Config = cfg;
                        if cfg.Text then
                            if old.Label then old.Label.Text = cfg.Text; end;
                            if old.DrawingLabel then old.DrawingLabel.Text = cfg.Text; end;
                        end;
                        local col = style.Color or cfg.Color;
                        if col and old.UpdateColor then old.UpdateColor(col); end;
                    end;
                    return old;
                end;
                old.Destroy();
            end;

            return buildEntry(cls, obj, cfg, style);
        end;

        ESP.Remove = function(cls, obj)
            local clsTbl = Classes[cls];
            if not clsTbl then return; end;
            local entry = clsTbl[obj];
            if entry and entry.Destroy then
                entry.Destroy();
            else
                clsTbl[obj] = nil;
            end;
        end;

        ESP.Clear = function(cls)
            if cls then
                local clsTbl = Classes[cls];
                if not clsTbl then return; end;
                for obj, entry in next, clsTbl do
                    if entry and entry.Destroy then entry.Destroy(); end;
                end;
                Classes[cls] = nil;
                return;
            end;
            for cName in next, Classes do
                ESP.Clear(cName);
            end;
        end;

        ESP.Visible = function(cls, bool, allowBill)
            local style = getClassStyle(cls);
            style.Visible = bool == true;
            if allowBill ~= nil then style.ShowText = allowBill == true; end;

            local clsTbl = Classes[cls];
            if not clsTbl then return; end;
            local showText = (allowBill ~= nil and allowBill) or (allowBill == nil and style.ShowText ~= false);
            for obj, entry in next, clsTbl do
                if not obj or not obj.Parent or not entry.Alive then
                    if entry and entry.Destroy then entry.Destroy(); else clsTbl[obj] = nil; end;
                else
                    entry.SetVisibility(bool == true, showText);
                end;
            end;
        end;

        ESP.ShowText = function(cls, bool)
            local style = getClassStyle(cls);
            style.ShowText = bool == true;
            local clsTbl = Classes[cls];
            if not clsTbl then return; end;
            for obj, entry in next, clsTbl do
                if obj and obj.Parent and entry.Alive then
                    entry.SetVisibility(entry.Visible, style.ShowText);
                end;
            end;
        end;

        ESP.Scale = function(cls, bool)
            local style = getClassStyle(cls);
            style.TextScale = bool == true;
            local clsTbl = Classes[cls];
            if not clsTbl then return; end;
            for obj, entry in next, clsTbl do
                if obj and obj.Parent and entry.Alive and entry.Label then
                    entry.Label.TextScaled = style.TextScale;
                end;
            end;
        end;

        ESP.Size = function(cls, size)
            local style = getClassStyle(cls);
            style.TextSize = size;
            local clsTbl = Classes[cls];
            if not clsTbl then return; end;
            for obj, entry in next, clsTbl do
                if obj and obj.Parent and entry.Alive then
                    if entry.Label then entry.Label.TextSize = size; end;
                    if entry.UpdateTextSize then entry.UpdateTextSize(size); end;
                end;
            end;
        end;

        ESP.Color = function(cls, color)
            local style = getClassStyle(cls);
            style.Color = color;
            local clsTbl = Classes[cls];
            if not clsTbl then return; end;
            for obj, entry in next, clsTbl do
                if obj and obj.Parent and entry.Alive and entry.UpdateColor then
                    entry.UpdateColor(color);
                end;
            end;
        end;

        ESP.Method = function(newMode)
            if type(newMode) ~= "string" or newMode == "" then return; end;
            if newMode == "2D" and not HasDrawing then newMode = "Box"; end;
            if CurrentMethod == newMode then return; end;
            CurrentMethod = newMode;

            for cls, clsTbl in next, Classes do
                local style = getClassStyle(cls);
                local snapshot = {};
                for obj, entry in next, clsTbl do
                    snapshot[#snapshot + 1] = {obj = obj, entry = entry};
                end;
                for i = 1, #snapshot do
                    local pair = snapshot[i];
                    local obj, old = pair.obj, pair.entry;
                    local vis, cfg = old.Visible, old.Config;
                    old.Destroy();
                    if obj and obj.Parent then
                        buildEntry(cls, obj, cfg, style, vis);
                    end;
                end;
            end;
        end;

        ESP.InitConfig = function(selfOrData, dataArg, cfgArg)
            local data = (selfOrData == ESP) and dataArg or selfOrData;
            local root = (selfOrData == ESP) and (cfgArg or ConfigRoot) or (dataArg or ConfigRoot);
            if type(root) ~= "table" or type(data) ~= "table" then return; end;

            for i = 1, #data do
                local head = data[i];
                if head and head.Title then
                    local cls = head.Class or head.Title;
                    local base = head.Pointer and root[head.Pointer];
                    if head.Pointer and type(base) ~= "table" then
                        base = {};
                        root[head.Pointer] = base;
                    end;
                    local tbl = base or root;
                    local style = getClassStyle(cls);

                    local showText = resolveConfigPath(tbl, head.TextPath, true, true);
                    local textSize = resolveConfigPath(tbl, head.SizePath, true, 14);
                    local textScale = resolveConfigPath(tbl, head.ScalePath, true, false);
                    local textColor = resolveConfigPath(tbl, head.ColorPath, true, head.DefaultColor or WHITE);

                    if showText ~= nil then style.ShowText = showText == true; end;
                    if type(textSize) == "number" then style.TextSize = textSize; end;
                    if textScale ~= nil then style.TextScale = textScale == true; end;
                    if typeof(textColor) == "Color3" then style.Color = textColor; end;
                end;
            end;
        end;

        ESP.DynamicU = function(selfOrWindy, WindyArg, tabArg, dataArg)
            local Windy, tab, data;
            if selfOrWindy == ESP then
                Windy, tab, data = WindyArg, tabArg, dataArg;
            else
                Windy, tab, data = selfOrWindy, WindyArg, tabArg;
            end;
            if not tab or not Windy or type(data) ~= "table" then return; end;

            ESP.InitConfig(ESP, data, ConfigRoot);

            for i = 1, #data do
                local head = data[i];
                if head and head.Title then
                    local cls = head.Class or head.Title;
                    local sec = {
                        Title = head.Title;
                        EN = head.EN or head.Title;
                        TH1 = head.TH1;
                        Open = head.Open == true;
                        dat = {
                            {type = "Toggle", EN = "Show Text", EN2 = "Show object's text label.", TH1 = "à¹à¸ªà¸”à¸‡à¸‚à¹‰à¸­à¸„à¸§à¸²à¸¡", TH2 = "à¹à¸ªà¸”à¸‡à¸‚à¹‰à¸­à¸„à¸§à¸²à¸¡à¸šà¸™à¸§à¸±à¸•à¸–à¸¸à¸™à¸±à¹‰à¸™à¹†", Bindable = "+", Path = head.TextPath, Callback = function(state)
                                ESP.ShowText(cls, state);
                            end};
                            {type = "Slider", EN = "Text Size", EN2 = "Change object's text size.", TH1 = "à¸‚à¸™à¸²à¸”à¸‚à¹‰à¸­à¸„à¸§à¸²à¸¡", TH2 = "à¹à¸à¹‰à¹„à¸‚à¸‚à¸™à¸²à¸”à¸‚à¹‰à¸­à¸„à¸§à¸²à¸¡à¸—à¸µà¹ˆà¸­à¸¢à¸¹à¹ˆà¸šà¸™à¸§à¸±à¸•à¸–à¸¸", Value = {Min = 8, Max = 30}, Path = head.SizePath, Callback = function(val)
                                ESP.Size(cls, val);
                            end};
                            {type = "Toggle", EN = "Text Scale", EN2 = "Scale label automatically with distance.", TH1 = "à¸ªà¹€à¸à¸¥à¸‚à¹‰à¸­à¸„à¸§à¸²à¸¡", TH2 = "à¸›à¸£à¸±à¸šà¸‚à¸™à¸²à¸”à¸‚à¹‰à¸­à¸„à¸§à¸²à¸¡à¸­à¸±à¸•à¹‚à¸™à¸¡à¸±à¸•à¸´", Path = head.ScalePath, Callback = function(state)
                                ESP.Scale(cls, state);
                            end};
                            {type = "Colorpicker", EN = "Text Color", EN2 = "Change ESP and text color.", TH1 = "à¸ªà¸µà¸‚à¹‰à¸­à¸„à¸§à¸²à¸¡", TH2 = "à¹à¸à¹‰à¹„à¸‚à¸ªà¸µà¸‚à¸­à¸‡ ESP à¹à¸¥à¸°à¸‚à¹‰à¸­à¸„à¸§à¸²à¸¡", Path = head.ColorPath, Callback = function(color)
                                if typeof(color) == "Color3" then ESP.Color(cls, color); end;
                            end};
                        };
                    };
                    Windy:CreateGroupComponent(tab, {sec}, head.Pointer);
                end;
            end;
        end;
        ESP.Dynamic = ESP.DynamicU;

        ESP.Cleanup = function()
            stopRenderLoop();
            ESP.Clear();
            table.clear(TwoDEntries);
            if EspRoot then
                pcall(EspRoot.Destroy, EspRoot);
                EspRoot = nil;
            end;
        end;

        return ESP;
    end;
};
