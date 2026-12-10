return {
    Version = "TTJYStudioERA@Menu#1.0";
    Function = function(opts)
        opts = opts or {};

        local CoreGui = game:GetService("CoreGui");
        local Workspace = game:GetService("Workspace");
        local UserInputService = game:GetService("UserInputService");

        if Workspace:GetAttribute("TJYS_RC") then return; end;
        Workspace:SetAttribute("TJYS_RC", true);

        local GG = opts.GG or (getgenv and getgenv()) or _G or shared or {};
        local HTTPSBASE = "https://";
        local SetClip = opts.SetClip or setclipboard or toclipboard or (syn and syn.write_clipboard);
        local Banner = opts.Banner or "";
        local GameId = opts.GameId or game.GameId;
        local PlaceId = opts.PlaceId or game.PlaceId;
        local DeviceType = opts.Device or (
            if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then "Mobile"
            elseif UserInputService.KeyboardEnabled and UserInputService.MouseEnabled then "PC"
            elseif UserInputService.GamepadEnabled then "Console"
            else "Unknown"
        );

        local Dim = UDim.new;
        local Dim2 = UDim2.new;
        local UDim2s = UDim2.fromScale;
        local UDim2o = UDim2.fromOffset;
        local Vec2 = Vector2.new;
        local fromRGB = Color3.fromRGB;
        local Instancen = Instance.new;
        local tspawn = task.spawn;
        local tdefer = task.defer;
        local tinsert = table.insert;
        local tremove = table.remove;
        local strformat = string.format;

        local DirHorizontal = Enum.FillDirection.Horizontal;
        local VAlignMiddle = Enum.VerticalAlignment.Center;
        local SizeXY = Enum.AutomaticSize.XY;
        local SizeY = Enum.AutomaticSize.Y;
        local AlignLeft = Enum.TextXAlignment.Left;
        local AlignTop = Enum.TextYAlignment.Top;
        local AlignMiddle = Enum.TextYAlignment.Center;
        local StrokeBorder = Enum.ApplyStrokeMode.Border;
        local ScaleCrop = Enum.ScaleType.Crop;

        local ColButton = fromRGB(32, 33, 36);
        local ColButtonHover = fromRGB(46, 47, 52);
        local ColPrimary = fromRGB(25, 40, 110);
        local ColPrimaryHover = fromRGB(34, 54, 140);
        local ColText = fromRGB(255, 255, 255);
        local ColSub = fromRGB(190, 190, 195);
        local ColLine = fromRGB(58, 59, 64);
        local FontMain = Enum.Font.GothamMedium;
        local FontBold = Enum.Font.GothamBold;
        local VEC05 = Vec2(0.5, 0.5);
        local ARROWS = { {"‹", 0, -1}, {"›", 1, 1} };
        local Gap, Height = 8, 52;
        local emptyfunction = function() end;

        local New = function(class, props, kids)
            local inst, parent = Instancen(class), nil;
            if props then
                for k, v in pairs(props) do
                    if k == "Parent" then parent = v; continue; end;
                    inst[k] = v;
                end;
            end;
            if kids then
                for i = 1, #kids do
                    kids[i].Parent = inst;
                end;
            end;
            inst.Parent = parent;
            return inst;
        end;

        local Merge = function(base, props)
            if not props then return base; end;
            for k, v in pairs(props) do
                base[k] = v;
            end;
            return base;
        end;

        local WaitPath = function(inst, pathList)
            for i = 1, #pathList do
                inst = inst and inst:WaitForChild(pathList[i], 9e9);
                if not inst then return nil; end;
            end;
            return inst;
        end;

        local Hover = function(inst, fn)
            inst.MouseEnter:Connect(function() fn(true); end);
            inst.MouseLeave:Connect(function() fn(false); end);
        end;

        local Corner = function(px)
            return New("UICorner", {CornerRadius = Dim(0, px)});
        end;

        local Stroke = function(thickness, enabled)
            return New("UIStroke", {
                Thickness = thickness;
                Color = ColText;
                Enabled = enabled;
                ApplyStrokeMode = StrokeBorder;
            });
        end;

        local List = function(props)
            return New("UIListLayout", Merge({
                SortOrder = Enum.SortOrder.LayoutOrder;
            }, props));
        end;

        local Label = function(props)
            return New("TextLabel", Merge({
                BackgroundTransparency = 1;
                Font = FontMain;
                TextColor3 = ColText;
                TextSize = 16;
            }, props));
        end;

        local MakeButton = function(o)
            local primary = o.Primary == true;
            local base = primary and ColPrimary or ColButton;
            local over = primary and ColPrimaryHover or ColButtonHover;
            local stroke = Stroke(2, false);
            local parts = {
                List({FillDirection = DirHorizontal, VerticalAlignment = VAlignMiddle, Padding = Dim(0, 12)});
                Label({Text = o.Text, Font = FontBold, AutomaticSize = SizeXY, LayoutOrder = 2});
            };
            if o.Key then
                local long = #o.Key > 1;
                tinsert(parts, New("Frame", {
                    Size = UDim2o(long and 34 or 24, 24);
                    BackgroundTransparency = 1;
                    LayoutOrder = 1;
                }, {
                    Corner(4);
                    Stroke(1.5, true);
                    Label({Text = o.Key, Font = FontBold, TextSize = long and 11 or 14, Size = UDim2s(1, 1)});
                }));
            end;
            local btn = New("TextButton", {
                Text = "";
                AutoButtonColor = false;
                BorderSizePixel = 0;
                BackgroundColor3 = base;
                Size = o.Size or Dim2(1, 0, 0, Height);
            }, {
                Corner(8);
                stroke;
                New("Frame", {
                    AnchorPoint = VEC05;
                    Position = UDim2s(0.5, 0.5);
                    AutomaticSize = SizeXY;
                    BackgroundTransparency = 1;
                }, parts);
            });
            Hover(btn, function(on)
                btn.BackgroundColor3 = on and over or base;
                stroke.Enabled = on;
            end);
            if o.Callback then
                btn.Activated:Connect(o.Callback);
            end;
            return btn;
        end;

        local Page = {};
        Page.__index = Page;

        local Add = function(self, inst)
            self.Order += 1;
            inst.LayoutOrder = self.Order;
            inst.Parent = self.Root;
            return inst;
        end;

        local Wire = function(self, o)
            local go, cb = o.Goto, o.Callback;
            if go or o.Back then
                o.Callback = function()
                    if cb then cb(); end;
                    if go then self.Router:Go(go); else self.Router:Back(); end;
                end;
            end;
            return o;
        end;

        Page.new = function(parent)
            local root = New("ScrollingFrame", {
                Size = UDim2s(1, 1);
                BackgroundTransparency = 1;
                BorderSizePixel = 0;
                ScrollBarThickness = 4;
                CanvasSize = Dim2();
                AutomaticCanvasSize = SizeY;
                Parent = parent;
            }, {
                List({Padding = Dim(0, Gap)});
                New("UIPadding", {
                    PaddingTop = Dim(0, 5);
                    PaddingLeft = Dim(0, 4);
                    PaddingRight = Dim(0, 10);
                });
            });
            return setmetatable({Root = root, Order = 0}, Page);
        end;

        Page.Text = function(self, o)
            local size = o.Size or 22;
            return Add(self, Label({
                Text = o.Text;
                Font = FontBold;
                TextSize = size;
                TextXAlignment = AlignLeft;
                Size = Dim2(1, 0, 0, size + 10);
            }));
        end;

        Page.Paragraph = function(self, o)
            return Add(self, Label({
                Text = o.Text;
                TextSize = o.Size or 14;
                TextColor3 = o.Color or ColSub;
                TextWrapped = true;
                RichText = o.Rich == true;
                TextXAlignment = AlignLeft;
                TextYAlignment = AlignTop;
                AutomaticSize = SizeY;
                Size = Dim2(1, 0, 0, 0);
            }));
        end;

        Page.Divider = function(self, o)
            o = o or {};
            return Add(self, New("Frame", {
                BackgroundColor3 = o.Color or ColLine;
                BorderSizePixel = 0;
                Size = Dim2(1, 0, 0, o.Thickness or 1);
            }));
        end;

        Page.Image = function(self, o)
            local img = o.Image;
            if type(img) == "number" then img = "rbxassetid://" .. img; end;
            return Add(self, New("ImageLabel", {
                Image = img;
                ScaleType = o.Scale or ScaleCrop;
                BackgroundColor3 = ColButton;
                BorderSizePixel = 0;
                ImageTransparency = o.Transparency or 0;
                Size = Dim2(1, 0, 0, o.Height or 120);
            }, {Corner(o.Radius or 8)}));
        end;

        Page.Button = function(self, o)
            return Add(self, MakeButton(Wire(self, o)));
        end;

        Page.ButtonGroup = function(self, list)
            local n, buttons = #list, {};
            local holder = New("Frame", {
                BackgroundTransparency = 1;
                Size = Dim2(1, 0, 0, Height);
            }, {List({FillDirection = DirHorizontal, Padding = Dim(0, Gap)})});
            for i = 1, n do
                local o = list[i];
                o.Size = Dim2(1 / n, -Gap * (n - 1) / n, 1, 0);
                buttons[i] = MakeButton(Wire(self, o));
                buttons[i].LayoutOrder = i;
                buttons[i].Parent = holder;
            end;
            Add(self, holder);
            return {Frame = holder, Buttons = buttons};
        end;

        Page.Selector = function(self, o)
            local options, index = o.Options, o.Default or 1;
            local row = New("Frame", {BackgroundTransparency = 1, Size = Dim2(1, 0, 0, o.Desc and 64 or 48)}, {
                Label({
                    Text = o.Text;
                    Font = FontBold;
                    TextSize = 17;
                    TextYAlignment = o.Desc and AlignTop or AlignMiddle;
                    Size = UDim2s(0.4, o.Desc and 0.45 or 1);
                    TextXAlignment = AlignLeft;
                });
            });
            if o.Desc then
                Label({
                    Text = o.Desc;
                    TextSize = 12;
                    TextColor3 = ColSub;
                    TextWrapped = true;
                    TextXAlignment = AlignLeft;
                    TextYAlignment = AlignTop;
                    Position = UDim2s(0, 0.45);
                    Size = UDim2s(0.4, 0.55);
                    Parent = row;
                });
            end;
            local control = New("Frame", {
                AnchorPoint = Vec2(1, 0.5);
                Position = UDim2s(1, 0.5);
                Size = UDim2s(0.58, 1);
                BackgroundTransparency = 1;
                Parent = row;
            });
            local value = Label({
                Text = tostring(options[index]);
                AnchorPoint = VEC05;
                Position = UDim2s(0.5, 0.5);
                Size = Dim2(1, -90, 1, 0);
                Parent = control;
            });
            local set = function(i)
                index = (i - 1) % #options + 1;
                value.Text = tostring(options[index]);
                if o.Callback then tspawn(o.Callback, options[index], index); end;
            end;
            for i = 1, #ARROWS do
                local a = ARROWS[i];
                local arrow = Label({
                    Text = a[1];
                    Font = FontBold;
                    TextSize = 34;
                    AnchorPoint = Vec2(a[2], 0.5);
                    Position = UDim2s(a[2], 0.5);
                    Size = UDim2o(40, 40);
                    Parent = control;
                });
                local hit = New("TextButton", {
                    Text = "";
                    BackgroundTransparency = 1;
                    Size = UDim2s(1, 1);
                    Parent = arrow;
                });
                Hover(hit, function(on)
                    arrow.TextColor3 = on and ColSub or ColText;
                end);
                hit.Activated:Connect(function() set(index + a[3]); end);
            end;
            Add(self, row);
            return {
                Frame = row;
                Set = function(_, i) set(i); end;
                Get = function() return options[index], index; end;
            };
        end;

        local Router = {};
        Router.__index = Router;

        Router.new = function(parent)
            return setmetatable({Parent = parent, Pages = {}, History = {}}, Router);
        end;

        Router.Page = function(self, name)
            local page = Page.new(self.Parent);
            page.Root.Visible = false;
            page.Router = self;
            self.Pages[name] = page;
            return page;
        end;

        Router.Go = function(self, name, back)
            local nxt = self.Pages[name];
            if not nxt then return; end;
            local current = self.Current;
            if current then
                self.Pages[current].Root.Visible = false;
                if not back then tinsert(self.History, current); end;
            end;
            self.Current = name;
            nxt.Root.Visible = true;
        end;

        Router.Back = function(self)
            local previous = tremove(self.History);
            if previous then self:Go(previous, true); end;
        end;

        local okMenu = pcall(function()
            local menu = WaitPath(CoreGui, {"RobloxGui", "SettingsClippingShield", "SettingsShield", "MenuContainer", "Page"});
            if not menu then return; end;
            local clipper = menu:WaitForChild("PageViewClipper", 9e9);
            local hubBar = menu:WaitForChild("HubBar", 9e9);
            if not (clipper and hubBar) then return; end;
            if menu:FindFirstChild("TTJYClipper") then return; end;

            local isNewUI = false;
            local drawerList, peopleBtn, tabs, peopleTab = nil, nil, nil, nil;
            while true do
                local drawer = CoreGui:FindFirstChild("Drawer");
                if drawer then
                    local dc = drawer:FindFirstChild("DrawerContent");
                    local daf = dc and dc:FindFirstChild("DrawerAnimatedFrame");
                    local dc2 = daf and daf:FindFirstChild("DrawerContent");
                    local one = dc2 and dc2:FindFirstChild("1");
                    local content = one and one:FindFirstChild("Content");
                    local sc = content and content:FindFirstChild("ScrollableContent");
                    local sf = sc and sc:FindFirstChild("ScrollingFrame");
                    local bf = sf and sf:FindFirstChild("BelowFoldList");
                    local pBtn = bf and bf:FindFirstChild("people");
                    if bf and pBtn then
                        isNewUI = true;
                        drawerList = bf;
                        peopleBtn = pBtn;
                        break;
                    end;
                end;
                local thc = hubBar:FindFirstChild("TabHeaderContainer");
                if thc and thc.Visible then
                    local hbc = thc:FindFirstChild("HubBarContainer");
                    local pTab = hbc and hbc:FindFirstChild("PeopleTab");
                    if hbc and pTab then
                        isNewUI = false;
                        tabs = hbc;
                        peopleTab = pTab;
                        break;
                    end;
                end;
                task.wait(0.1);
            end;

            local mine = clipper:Clone();
            mine.Visible = false;
            mine:ClearAllChildren();
            mine.Name = "TTJYClipper";
            mine.Size = DeviceType == "Mobile" and Dim2(1, 0, 0.7, -10) or Dim2(1, 0, 0.98, -10);
            mine.Parent = menu;
            if opts.OnClipper then opts.OnClipper(mine); end;

            local shield, show = nil, nil;

            if isNewUI then
                if drawerList:FindFirstChild("TTJYButton") then
                    mine:Destroy();
                    return;
                end;
                local titleHeader = hubBar:FindFirstChild("PageTitleHeader");
                local titleLabel = titleHeader and titleHeader:FindFirstChild("Title");

                local tab = peopleBtn:Clone();
                tab.Name = "TTJYButton";
                tab.LayoutOrder = 0;
                local lbl = tab:FindFirstChild("Label");
                if lbl then lbl.Text = "TTJY Studio"; end;
                local icon = WaitPath(tab, {"IconContainer", "Icon"});
                if icon then icon.Text = "sparkles"; end;
                tab.Parent = drawerList;

                shield = menu.Parent and menu.Parent.Parent and menu.Parent.Parent.Parent;

                show = function(on)
                    mine.Visible = on;
                    clipper.Visible = not on;
                    if on then
                        if shield and not shield.Visible then
                            shield.Visible = true;
                        end;
                        if titleLabel then
                            titleLabel.Text = "TTJY Studio";
                        end;
                    elseif GG.SetStreamerMode then
                        GG.SetStreamerMode();
                    end;
                end;

                local hook = function(t)
                    if t ~= tab and t:IsA("GuiButton") then
                        t.Activated:Connect(function() show(false); end);
                    end;
                end;

                tab.Activated:Connect(function() show(true); end);
                local initChildren = drawerList:GetChildren();
                for i = 1, #initChildren do
                    hook(initChildren[i]);
                end;
                drawerList.ChildAdded:Connect(hook);
            else
                if tabs:FindFirstChild("TTJYTab") then
                    mine:Destroy();
                    return;
                end;

                local fit = function(t)
                    local apply = function()
                        local size = t.Size;
                        if math.abs(size.X.Scale - 0.174) > 0.001 or size.X.Offset ~= 0 then
                            t.Size = Dim2(0.174, 0, size.Y.Scale, size.Y.Offset);
                        end;
                    end;
                    apply();
                    t:GetPropertyChangedSignal("Size"):Connect(apply);
                end;

                local tab = peopleTab:Clone();
                tab.Name = "TTJYTab";
                tab.LayoutOrder = -1;
                tab.TabLabel.Icon.Text = "x";
                tab.TabLabel.Title.Text = "TJYS";
                tab.TabSelection.Visible = false;
                fit(tab);
                tab.Parent = tabs;

                shield = menu.Parent and menu.Parent.Parent;

                show = function(on)
                    mine.Visible = on;
                    clipper.Visible = not on;
                    local children = tabs:GetChildren();
                    for i = 1, #children do
                        local t = children[i];
                        local mark = t:FindFirstChild("TabSelection");
                        if mark and (on or t == tab) then
                            mark.Visible = on and t == tab;
                        end;
                    end;
                    if not on and GG.SetStreamerMode then
                        GG.SetStreamerMode();
                    end;
                end;

                local hook = function(t)
                    if t ~= tab and t:IsA("GuiButton") then
                        fit(t);
                        t.Activated:Connect(function() show(false); end);
                    end;
                end;

                tab.Activated:Connect(function() show(true); end);
                local initChildren = tabs:GetChildren();
                for i = 1, #initChildren do
                    hook(initChildren[i]);
                end;
                tabs.ChildAdded:Connect(hook);
            end;

            local Nav = Router.new(mine);
            local PageDefs = {
                {Name = "home", Elements = {
                    {Type = "Text", Text = "Script not working?"};
                    {Type = "Paragraph", Text = "Find the answer by scrolling down."};
                    {Type = "Divider"};
                    {Type = "Image", Image = Banner, Height = 350};
                    {Type = "ButtonGroup", Buttons = {
                        {Text = "Help", Goto = "tut"};
                        {Text = "Check Bug", Goto = "bug"};
                        {Text = "Settings", Primary = true, Goto = "settings"};
                    }};
                }};
                {Name = "tut", Elements = {
                    {Type = "Text", Text = "Please Select"};
                    {Type = "ButtonGroup", Buttons = {
                        {Text = "The Mimic", Goto = "themimicmain"};
                    }};
                    {Type = "ButtonGroup", Buttons = {
                        {Text = "YouTube Video", Goto = "ytvid"};
                        {Text = "Community Hub", Goto = "community"};
                    }};
                    {Type = "Button", Text = "Back", Back = true};
                }};
                {Name = "ytvid", Elements = {
                    {Type = "Button", Text = "Back", Back = true};
                }};
                {Name = "community", Elements = {
                    {Type = "Button", Text = "Back", Back = true};
                }};
                {Name = "bug", Elements = {
                    {Type = "Text", Text = "Key System Error"};
                    {Type = "Paragraph", Text = "Continue button not working - Report Bug."};
                    {Type = "Paragraph", Text = "300 - Invalid Key/Expire. Try copy the key again."};
                    {Type = "Paragraph", Text = "500 - Report Bug with Compatability Test on Discord."};
                    {Type = "Paragraph", Text = "7 - Rare case of executor runtime. If it happen multiple times, just report bug."};
                    {Type = "Paragraph", Text = "Others - Security check failed. Report bug"};
                    {Type = "Divider"};
                    {Type = "Text", Text = "Report Bug"};
                    {Type = "Paragraph", Text = "Please follow these step by step"};
                    {Type = "Paragraph", Text = "1. /console in the roblox chat or press F9"};
                    {Type = "Paragraph", Text = "2. Screenshot/Record what are inside the step 1 and make sure to scroll down/up if possible"};
                    {Type = "Paragraph", Text = "3. Press 'Copy Informations' below then game data & executor data will be in your clipboard"};
                    {Type = "Paragraph", Text = "4. Join Discord Server -> Go to Support Channal at the script category -> Create a post"};
                    {Type = "Paragraph", Text = "5. @ttjy in your post and send the screenshot/video you got including the Informations that you copied"};
                    {Type = "ButtonGroup", Buttons = {
                        {Text = "Copy Informations", Callback = function()
                            local base = strformat(
                                "G:%s\nP:%s\nX:%s\nD:%s",
                                tostring(GameId),
                                tostring(PlaceId),
                                getexecutorname and tostring(getexecutorname()) or "Unknown",
                                DeviceType
                            );
                            return SetClip and SetClip(base);
                        end};
                        {Text = "Copy Discord Link", Callback = function()
                            return SetClip and SetClip(HTTPSBASE .. "discord.gg/G7CX2rD9p2");
                        end};
                    }};
                    {Type = "Divider"};
                    {Type = "Text", Text = "Can't find Support Channal?"};
                    {Type = "Paragraph", Text = "Click server settings -> Enable 'Show All Channals'"};
                    {Type = "Button", Text = "Back", Back = true};
                }};
                {Name = "settings", Elements = {
                    {Type = "Text", Text = "Settings"};
                    {Type = "Selector", Text = "Auto Execute", Options = {"On", "Off"}, Callback = emptyfunction};
                    {Type = "Selector", Text = "Notifications", Desc = "Show a popup when something happens.", Options = {"All", "Errors only", "Off"}, Callback = emptyfunction};
                    {Type = "Button", Text = "Back", Key = "ESC", Back = true};
                }};
                {Name = "themimicmain", Elements = {
                    {Type = "Text", Text = "Select a chapter to see problems and solving."};
                    {Type = "ButtonGroup", Buttons = {
                        {Text = "Control IV", Goto = "settings"};
                        {Text = "Jealousy I", Goto = "settings"};
                        {Text = "Jealousy II", Goto = "settings"};
                    }};
                    {Type = "ButtonGroup", Buttons = {
                        {Text = "Jealousy III", Goto = "settings"};
                        {Text = "Jealousy IV", Goto = "settings"};
                        {Text = "Rage I", Goto = "settings"};
                    }};
                    {Type = "Divider"};
                    {Type = "Button", Primary = true, Text = "Back", Back = true};
                }};
            };

            local builders = {
                Text = function(t, d) t:Text(d); end;
                Paragraph = function(t, d) t:Paragraph(d); end;
                Divider = function(t) t:Divider(); end;
                Image = function(t, d) t:Image(d); end;
                ButtonGroup = function(t, d) t:ButtonGroup(d.Buttons); end;
                Button = function(t, d) t:Button(d); end;
                Selector = function(t, d) t:Selector(d); end;
            };

            for i = 1, #PageDefs do
                local def = PageDefs[i];
                local page = Nav:Page(def.Name);
                local elems = def.Elements;
                for j = 1, #elems do
                    local data = elems[j];
                    local build = builders[data.Type];
                    if build then build(page, data); end;
                end;
            end;

            Nav:Go("home");

            show(true);
            if not shield or shield.Visible then return; end;
            local opened = nil;
            opened = shield:GetPropertyChangedSignal("Visible"):Connect(function()
                if not shield.Visible then return; end;
                opened:Disconnect();
                tdefer(show, true);
            end);
        end);

        if not okMenu then
            Workspace:SetAttribute("TJYS_RC", nil);
        end;
    end;
};

