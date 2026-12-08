data modify storage luigis_mansion:data entity set value {room:5,scan_result:{namespace:"luigis_mansion",id:"scan/entity/uncle_grimmly"}}
execute unless data storage luigis_mansion:data current_state.luigis_mansion.current_data.technical_data{caught_grimmly:1b} positioned 678 20 -46.0 rotated -90 0 run function luigis_mansion:spawn_entities/portrait_ghost/uncle_grimmly
execute unless entity @e[x=682.5,y=20,z=-53.5,distance=..0.1,tag=furniture,limit=1] run function luigis_mansion:room/hidden/wardrobe_room/load/room_clear_chest
scoreboard players set #wardrobe_room Wave 100