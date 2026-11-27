-- Simple anti crash script, NOTE YOU MUST EITHER BE AN ADMIN OF THE SERVER YOU ARE USING THIS ON OR YOU NEED TO BE ON A SERVER THAT HAS A OVERIDE THAT ALLOWS YOU TO USE GMOD_ADMIN_CLEANUP LIKE LIBBYS SANDBOX TESTSERVER FOR EXAMPLE
-- Setup: Put this .lua file into your gmod's lua folder which normally is located Steam\steamapps\common\GarrysMod\garrysmod\lua next:
-- You need to go into the gmod console (by pressing `) then type "lua_openscript_cl anticrash, then type in console toggle_autocleanup."

local active = false

concommand.Add("toggle_autocleanup", function()
    active = not active

    if active then
        print("[AutoCleanup] Started.")
        timer.Create("AutoAdminCleanupTimer", 0.01, 0, function()
            RunConsoleCommand("gmod_admin_cleanup")
        end)
    else
        print("[AutoCleanup] Stopped.")
        timer.Remove("AutoAdminCleanupTimer")
    end
end)
