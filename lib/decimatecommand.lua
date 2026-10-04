
-- thin out a vertical stripe 128 tiles wide
-- eg decimate 0 thins out columns x=-128..128
-- decimate 1 things out columns 128 .. 384
-- only affects chunks that have been generated.
commands.add_command("decimate", "thin out the biters", function(command)
    local player = game.players[command.player_index];
    if player ~= nil and player.admin then
        local enemy_force = game.forces['enemy']
        local evo = 0
        if enemy_force then
            if enemy_force.get_evolution_factor then
                local success, val = pcall(function() return enemy_force.get_evolution_factor(player.surface) end)
                if success then evo = val end
            else
                evo = 0
            end
        end
        local kk = tonumber(command.parameter)
        local high = 16000; 
        local wide = 128; 
        local pos = { x=kk * 2 * wide, y=0 }  
        local area = {{pos.x - wide, pos.y - high}, {pos.x + wide, pos.y + high}}
        local things =  { "small-spitter", "medium-spitter", "big-spitter", "behemoth-spitter", "small-biter", "medium-biter", "big-biter", "behemoth-biter", "spitter-spawner", "biter-spawner", "small-worm-turret", "medium-worm-turret", "big-worm-turret" }
        local surface = player.surface 
        for _, enemyName in pairs( things ) do
            player.print(enemyName);
            player.print(surface.count_entities_filtered{area = area, name = enemyName})     
            for _, entity in pairs(surface.find_entities_filtered{area = area, name = enemyName}) do 
                entity.die() 
            end 
        end
        if enemy_force and enemy_force.set_evolution_factor then
            pcall(function() enemy_force.set_evolution_factor(evo, player.surface) end)
        end
    end
end)
