-- SETUP INSTRUCTIONS, VERY IMPORTANT!!!: The first step for you to do is edit the messages table, which has instructions 
--  next to it already. Then, Once you are done with your messages. Put this script in your gmod lua folder, Which is normally located
-- in Steam\steamapps\common\GarrysMod\garrysmod\lua. Afterwards go into gmod and load the script by typing "lua_openscript_cl Template Chatspam"
-- make sure to replace template chatspam with whatever you rename this script if you do. Afterwards type toggle_chatspam in the console then your done! Enjoy!



local active = false


-- IMPORTANT NOTE: If you put more than one message in here make SURE to put a , all intill the last one. as shown below.
local messages = {
      "Text1",
      "Text2",
      "Text3"

}

-- Execute the Delicous SPAM
concommand.Add("toggle_chatspam", function()
    active = not active

    if active then
        print("[Chatspam] Started. >:3")
        timer.Create("Spam", 0.1, 0, function()
            local randomMessage = messages[math.random(1, #messages)]
            RunConsoleCommand("say", randomMessage)
        end)
    else
        print("[Chatspam] Stopped. 3:")
        timer.Remove("Spam")
    end
end)
