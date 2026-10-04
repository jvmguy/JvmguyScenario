commands.add_command("item", "<item-name> <count>", function(command)
    local player = game.players[command.player_index]
    if player == nil then
      return
    end
    if player.admin then
      local p = {}
      for i in string.gmatch(command.parameter or "nil", "%S+") do
        table.insert(p, i)
      end
      if #p ~= 2 then
        player.print("Invalid Parameters")
      else
        local name = p[1]
        local count = tonumber(p[2])
        if count then
          local ok, err = pcall(function() player.insert({name=name, count=count}) end)
            if ok then
              player.print(name .. "(" .. count .. ")" .. " added to inventory.")
            else
              player.print("Invalid Parameters: " .. tostring(err))
            end
        else
          player.print("Invalid Parameters")
        end
      end
    else
      player.print("Unable to run command, must be an admin.")
    end
end)