execute store result score #temp Time run data get storage luigis_mansion:data current_state.luigis_mansion.current_data.lowest_difficulty
execute store result storage luigis_mansion:data current_state.luigis_mansion.current_data.lowest_difficulty int 1 run scoreboard players operation #temp Time < #global_difficulty Selected
scoreboard players reset #temp Time

scoreboard players operation #temp Room = @s Room
execute as @e[tag=!model_piece,tag=!reflection,tag=!furniture] unless entity @s[tag=!portrait_ghost,type=!minecraft:player] run function luigis_mansion:main/get_same_room
scoreboard players reset #temp Room
execute store result score #temp Time run data get storage luigis_mansion:data current_state.luigis_mansion.current_data.in_mansion_time
execute unless score #freeze_timer Selected matches 1 store result bossbar 3ds_remake:portrait_battle value run scoreboard players get #temp Time
execute unless score #freeze_timer Selected matches 1 run function 3ds_remake:room/portrait_battle/convert_time
execute unless score #freeze_timer Selected matches 1 run bossbar set 3ds_remake:portrait_battle name {type:"translatable",translate:"3ds_remake:message.gallery.portrait_battle.time",color:"white",with:[{type:"score",score:{name:"#temp6",objective:"Time"}},{type:"score",score:{name:"#temp5",objective:"Time"}},{type:"score",score:{name:"#temp4",objective:"Time"}},{type:"score",score:{name:"#temp3",objective:"Time"}},{type:"score",score:{name:"#temp2",objective:"Time"}},{type:"score",score:{name:"#temp",objective:"Time"}}]}
bossbar set 3ds_remake:portrait_battle players @a
scoreboard players reset #temp Time
scoreboard players reset #temp2 Time
scoreboard players reset #temp3 Time
scoreboard players reset #temp4 Time
scoreboard players reset #temp5 Time
scoreboard players reset #temp6 Time
scoreboard players operation @s LastRoom = @s Room
execute at @s as @a[tag=!same_room] run function luigis_mansion:entities/luigi/move/execute {execute:"positioned ~ ~ ~",teleport:"~ ~ ~"}

#Remove loot
execute as @e run data remove entity @s data.loot_chances
execute as @e run data remove entity @s data.loot_storage.drop_at_0
execute as @e run data remove entity @s data.loot_storage.capture
execute as @e run data remove entity @s data.loot
tag @e[tag=pearl_dropper] remove pearl_dropper
# Remove wind warp and furniture dust
execute as @e[tag=furniture,tag=!no_dust] if data entity @s data.scan_result.x run data modify entity @s data.scan_result set value ""
tag @e[tag=furniture,tag=!no_dust] add no_dust

function 3ds_remake:room/portrait_battle/tick with storage luigis_mansion:data current_state.luigis_mansion.current_data.mansion_id

execute unless entity @e[tag=portrait_ghost,tag=same_room,limit=1] run function luigis_mansion:room/ghost_portrificationizer_room/portrificationize with storage luigis_mansion:data current_state.luigis_mansion.current_data.mansion_id
execute if entity @s[tag=portrificationizing] unless data storage luigis_mansion:data dialogs[0] run function 3ds_remake:room/portrait_battle/clear
execute if entity @s[tag=failed_portrait_battle] unless data storage luigis_mansion:data dialogs[0] run function 3ds_remake:selection_menu/gallery_portrait/retry_portrait_battle
tag @s remove portrificationizing
tag @s remove failed_portrait_battle

execute if entity @s[gamemode=spectator,tag=dead_player] unless data storage luigis_mansion:data dialogs[0] run function 3ds_remake:selection_menu/gallery_portrait/portrait_battle_results_retry
execute if entity @s[gamemode=spectator,tag=!dead_player] run function 3ds_remake:selection_menu/gallery_portrait/end_portrait_battle with storage luigis_mansion:data current_state.luigis_mansion.current_data.portrait_battle.position
tag @e[tag=same_room] remove same_room
tag @e[tag=exact_same_room] remove exact_same_room