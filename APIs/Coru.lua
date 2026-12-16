return {
    Version = "TTJYStudioERA@Coru#1.1";
    Function = function()
        local corus = coroutine.status;
        local corur = coroutine.resume;
        local coruc = coroutine.create;
        local coruy = coroutine.yield;
        local tfind = table.find;
        local twait = task.wait;
        local tspawn = task.spawn;
        local setid = setthreadidentity or (syn and syn.set_thread_identity);
        local PlaceId = game.PlaceId;

        local suspendedRoute, pendingRoute, Routines = {}, {}, {};

        local resumeRoutine = function(name)
            local co = Routines[name];
            if co and corus(co) == "suspended" then
                suspendedRoute[name] = nil;
                local ok, err = corur(co);
                if not ok then
                    warn("[CoruTask] " .. tostring(name) .. ": " .. tostring(err));
                end;
                return ok, err;
            end;
        end;

        return {
            New = function(name, fn)
                if not Routines[name] then
                    Routines[name] = coruc(function()
                        if setid then setid(8); end;
                        return fn();
                    end);
                end;
            end;
            Handle = function(m)
                if not suspendedRoute[m] then return; end;
                local co = Routines[m];
                if co and corus(co) == "suspended" then
                    pendingRoute[m] = true;
                end;
            end;
            Close = function(name)
                suspendedRoute[name] = true;
                coruy();
                if setid then setid(8); end;
            end;
            APC = function(mode, fn, pids, rfn)
                local inList = tfind(pids, PlaceId) ~= nil;
                if (mode == "if not in" and not inList) or (mode ~= "if not in" and inList) then
                    if fn[rfn] ~= nil then
                        fn[rfn] = nil;
                    end;
                end;
            end;
            Init = function(self, WindUI)
                for name, co in next, Routines do
                    twait(0.2);
                    if WindUI then
                        WindUI:Notify({
                            Title = "<font color='rgb(0, 255, 0)'>Thread</font>";
                            Content = "Successfully loaded thread: " .. name .. "\n" .. tostring(co);
                            Icon = "circle-alert";
                            Duration = 5;
                        });
                    end;
                    local ok, err = corur(co);
                    if not ok then
                        warn("[CoruTask] " .. tostring(name) .. ": " .. tostring(err));
                    end;
                end;
                self.CoreReady = true;
                tspawn(function()
                    if setid then setid(8); end;
                    while not self.CoreDestroyed do
                        if next(pendingRoute) then
                            for name in next, pendingRoute do
                                pendingRoute[name] = nil;
                                resumeRoutine(name);
                            end;
                        end;
                        twait(0.05);
                    end;
                end);
            end;
        };
    end;
};
