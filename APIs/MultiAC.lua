return {
    Version = "TTJYStudioERA@MultiAC#1.2";
    Function = function(...)
        local UpperC = hookmetamethod;
        local LowerC = hookfunction or hookfunc;
        local ResetC = restorefunction or restoreclosure;
        
        local GameId = game.GameId;
        local PlaceId = game.PlaceId;
        local selff = game:GetService("Players").LocalPlayer;

        local strfind = string.find;

        local Restore = function(m)
            xpcall(function()
                if m == "namecall" and getrawmetatable then
                    local rawMeta = getrawmetatable(game);
                    if rawMeta and rawMeta.__namecall then
                        ResetC(rawMeta.__namecall);
                    end;
                elseif m == "index" and getrawmetatable then
                    local rawMeta = getrawmetatable(game);
                    if rawMeta and rawMeta.__index then
                        ResetC(rawMeta.__index);
                    end;
                end;
            end, function(...)
                if selff then selff:Kick("TTJY_REM"); end;
            end);
        end;

        if GameId == 2294168059 then
            if PlaceId == 15962819441 then
                local o=nil;o=UpperC(game, "__namecall", function(self, ...)
                    if getnamecallmethod() == "FireServer" then
                        local name = tostring(self);
                        if name == "Sender" or name == "Sender2" then
                            task.delay(2, Restore, "namecall");
                            return wait(9e9);
                        end;
                    end; return o(self, ...);
                end);
            elseif PlaceId == 96354063422506 then
                local o=nil;o=UpperC(game, "__namecall", function(self, ...)
                    local traceBack = debug.traceback();
                    local selfString = tostring(self);
                    
                    if strfind(traceBack, "ReplicatedFirst.Loading.LocalScript") then
                        task.delay(5, Restore, "namecall");
                        return error("Bypassed Anti Cheat [sUNC + Specific]");
                    end; if getnamecallmethod() == "FireServer" then
                        if strfind(selfString, "Sender") or strfind(selfString, "Sender2") then
                            return error("Bypassed Anti Cheat [sUNC + Specific]");
                        end;
                    end; return o(self, ...);
                end);
            end;
        end; return true;
    end;
};
