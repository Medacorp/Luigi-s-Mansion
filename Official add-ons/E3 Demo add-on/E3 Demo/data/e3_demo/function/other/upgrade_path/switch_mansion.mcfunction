function luigis_mansion:room/reset_mansion with storage luigis_mansion:data current_state.luigis_mansion.current_data.mansion_id
function luigis_mansion:room/load_exterior {namespace:"e3_demo",id:"original_mansion"}
execute if data storage luigis_mansion:data current_state.luigis_mansion.current_data{obtained_keys:["parlor"]} run data modify storage luigis_mansion:data temp set value {has_key:1b}
execute if data storage luigis_mansion:data current_state.luigis_mansion.current_data{used_keys:["parlor"]} run data modify storage luigis_mansion:data temp.used_key set value 1b
data modify storage luigis_mansion:data current_state.luigis_mansion.current_data set value {nothing_loaded:1b}
execute as @e[tag=luigi,scores={Room=1..}] run function luigis_mansion:entities/luigi/move/execute {execute:"at @s in e3_demo:original",teleport:"~ ~ ~"}
tag @a[scores={Room=0}] add first_entrance
execute as @a[scores={Room=0}] run function luigis_mansion:data/joined_save with entity @s
execute as @a[scores={Room=0}] run function luigis_mansion:room/exterior/enter_mansion with storage luigis_mansion:data current_state.luigis_mansion.current_data.mansion_id
execute as @a run function luigis_mansion:entities/player/camera/reset
function e3_demo:room/original/load_data
execute if data storage luigis_mansion:data temp.has_key run data modify storage luigis_mansion:data current_state.luigis_mansion.current_data.used_keys append value "living_room"
execute if data storage luigis_mansion:data temp.used_key run data modify storage luigis_mansion:data current_state.luigis_mansion.current_data.obtained_keys append value "living_room"
data remove storage luigis_mansion:data temp
data modify storage luigis_mansion:data dialogs set value []