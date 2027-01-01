advancement grant @a only 3ds_remake:3ds_remake/root
execute if data storage luigis_mansion:data current_state.luigis_mansion.high_scores[{data_index:0}] run advancement grant @a only 3ds_remake:3ds_remake/unlock_hidden_mansion

execute if entity @a[advancements={luigis_mansion:vanilla/clear_hidden_mansion=true}] unless data storage luigis_mansion:data current_state.luigis_mansion.high_scores[{data_index:1}] run data modify storage luigis_mansion:data current_state.3ds_remake.trophy.hard.task_5 set value 1b
execute if entity @a[advancements={luigis_mansion:vanilla/clear_hidden_mansion=true}] unless data storage luigis_mansion:data current_state.luigis_mansion.high_scores[{data_index:1}] if data storage luigis_mansion:data current_state.luigis_mansion.high_scores[{data_index:0}] run function 3ds_remake:other/upgrade_path/clone_high_score
execute if entity @a[advancements={luigis_mansion:vanilla/clear_hidden_mansion=true}] run advancement grant @a only 3ds_remake:3ds_remake/unlock_hidden_mansion
execute if entity @a[advancements={luigis_mansion:vanilla/clear_hidden_mansion=false}] unless data storage luigis_mansion:data current_state.3ds_remake.trophy.master{done:1b} run advancement revoke @a only luigis_mansion:vanilla/unlock_hidden_mansion
execute if data storage luigis_mansion:data current_state.luigis_mansion.high_scores[{data_index:0}] run advancement grant @a only 3ds_remake:3ds_remake/unlock_hidden_mansion
execute if data storage luigis_mansion:data current_state.3ds_remake.trophy.hard{task_5:1b} run advancement grant @a only 3ds_remake:3ds_remake/clear_hidden_mansion
execute if data storage luigis_mansion:data current_state.3ds_remake{unlocked_an_amiibo:1b} run advancement grant @a only 3ds_remake:3ds_remake/amiibo
execute if data storage luigis_mansion:data current_state.3ds_remake.trophy.beginner{done:1b} run advancement grant @a only 3ds_remake:3ds_remake/amiibo/toad
execute if data storage luigis_mansion:data current_state.3ds_remake.trophy.easy{done:1b} run advancement grant @a only 3ds_remake:3ds_remake/amiibo/mario
execute if data storage luigis_mansion:data current_state.3ds_remake.trophy.normal{done:1b} run advancement grant @a only 3ds_remake:3ds_remake/amiibo/boo
execute if data storage luigis_mansion:data current_state.3ds_remake.trophy.hard{done:1b} run advancement grant @a only 3ds_remake:3ds_remake/amiibo/luigi

execute if entity @a[advancements={3ds_remake:3ds_remake/hard_labor=true}] run advancement grant @a only 3ds_remake:3ds_remake/hard_labor
execute if entity @a[advancements={3ds_remake:3ds_remake/no_touchy=true}] run advancement grant @a only 3ds_remake:3ds_remake/no_touchy

execute if entity @a[advancements={3ds_remake:3ds_remake/hard_labor=false}] run function 3ds_remake:selection_menu/gallery_trophy/get_count/portrait_hard
execute if entity @a[advancements={3ds_remake:3ds_remake/hard_labor=false}] if score #temp Time matches 23 run advancement grant @a only 3ds_remake:3ds_remake/hard_labor
scoreboard players reset #temp Time
execute if entity @a[advancements={3ds_remake:3ds_remake/no_touchy=false}] run function 3ds_remake:selection_menu/gallery_trophy/get_count/portrait_no_damage
execute if entity @a[advancements={3ds_remake:3ds_remake/no_touchy=false}] if score #temp Time matches 23 run advancement grant @a only 3ds_remake:3ds_remake/no_touchy
scoreboard players reset #temp Time