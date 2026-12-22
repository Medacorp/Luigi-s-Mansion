data modify storage luigis_mansion:data furniture set value {room:14,searchable:["time"],cannot_search_when_open:1b,use_medium_shake:1b,sound:{namespace:"luigis_mansion",id:"chest"},no_dust:1b,tags:["no_camera_focus"]}
execute store result score #temp Time run data get storage luigis_mansion:data current_state.luigis_mansion.current_data.rooms.dining_room.time_spent_in
execute unless data storage luigis_mansion:data current_state.luigis_mansion.current_data{money_spawned:["dining_room_room_clear_chest"]} run function e3_demo:room/original/room_clear_chest_coins
scoreboard players reset #temp Time
execute unless data storage luigis_mansion:data current_state.luigis_mansion.current_data{money_spawned:["dining_room_room_clear_chest"]} run data modify storage luigis_mansion:data furniture.loot.name set value "dining_room_room_clear_chest"
execute if data storage luigis_mansion:data current_state.luigis_mansion.current_data{money_spawned:["dining_room_room_clear_chest"]} run data modify storage luigis_mansion:data furniture merge value {searched:1b,no_search_animation:1b}
execute positioned 704 12 43 rotated -90 0 run function e3_demo:spawn_furniture/chest/room_clear