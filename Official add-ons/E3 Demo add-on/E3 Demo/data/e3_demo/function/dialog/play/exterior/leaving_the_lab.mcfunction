#https://www.youtube.com/watch?v=TkdV7Dt72I0

execute unless score #exterior Ticking matches 1 run tag @e[tag=same_room] add abort_dialog_tick
execute unless score #exterior Ticking matches 1 run return 0

execute store result score #temp ID run data get storage luigis_mansion:data dialogs[0].player
execute as @e[tag=player,tag=same_room] if score @s ID = #temp ID run tag @s add this_player
scoreboard players reset #temp ID

execute if data storage luigis_mansion:data current_state run tag @e[tag=player,tag=!this_player,tag=!spectator] remove same_room

execute unless entity @e[tag=this_player,limit=1] run scoreboard players set #dialog Dialog 361
execute if entity @a[tag=this_player,limit=1] run scoreboard players add #dialog Dialog 1
execute if entity @a[tag=skip_dialog,limit=1] run scoreboard players set #dialog Dialog 361
execute if score #dialog Dialog matches ..360 as @a[tag=same_room,tag=!spectator,tag=!dialog_menu,tag=!using_selection_menu] run function luigis_mansion:selection_menu/dialog/original_menu_skip_only
execute if score #dialog Dialog matches 361 as @a[tag=same_room,tag=dialog_menu] run function luigis_mansion:selection_menu/dialog/exit

scoreboard players reset @a[tag=this_player,limit=1] WarpTime
execute as @a[tag=this_player,limit=1,tag=game_boy_horror_menu] run function luigis_mansion:selection_menu/game_boy_horror/exit
tag @e[tag=door,tag=same_room] remove freeze_animation

tag @e[tag=luigi,tag=this_player,limit=1] add flashlight_selected
tag @e[tag=luigi,tag=this_player,limit=1] remove flashlight_selected
tag @e[tag=luigi,tag=this_player,limit=1] add flashlight_off
execute if score #dialog Dialog matches 1 run tag @a[tag=same_room,tag=!this_player] add camera
execute if score #dialog Dialog matches 1 run function luigis_mansion:room/exterior/open_gate
execute if score #dialog Dialog matches 1 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/move/teleport {teleport:"755 89.9375 8.0 90 0"}
execute if score #dialog Dialog matches 1 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/animation/set/none
execute if score #dialog Dialog matches 2 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/animation/set/leaving_the_lab
execute if score #dialog Dialog matches 1 as @a[tag=same_room] run function luigis_mansion:other/music/set/leaving_the_lab
execute if score #dialog Dialog matches 1 as @a[tag=same_room] run function luigis_mansion:entities/player/camera/teleport {teleport:"826 90 9.0 90 0"}
execute if score #dialog Dialog matches 1..16 as @a[tag=same_room] run function luigis_mansion:entities/player/camera/execute {execute:"at @s rotated 90 0",teleport:"^ ^ ^0.05 ~ ~"}
execute if score #dialog Dialog matches 1..16 as @a[tag=same_room] at @s run particle minecraft:block{block_state:{id:"oak_leaves"}} ^ ^1.4 ^0.75 0.2 0.2 0.2 0 30 normal @s
execute if score #dialog Dialog matches 17..116 as @a[tag=same_room] run function luigis_mansion:entities/player/camera/execute {execute:"at @s rotated 90 0",teleport:"^-0.01 ^ ^ ~ ~"}
execute if score #dialog Dialog matches 17..125 as @a[tag=same_room] run function luigis_mansion:entities/player/camera/execute {execute:"at @s rotated 90 0",teleport:"^ ^ ^0.44 ~ ~"}
execute if score #dialog Dialog matches 81..125 as @a[tag=same_room] run function luigis_mansion:entities/player/camera/execute {execute:"at @s rotated 90 0",teleport:"^ ^0.12 ^ ~ ~"}
execute if score #dialog Dialog matches 25 run summon minecraft:lightning_bolt 690 100 76
execute if score #dialog Dialog matches 54 run summon minecraft:lightning_bolt 694 100 -65
execute if score #dialog Dialog matches 1..125 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/move/teleport {teleport:"^ ^ ^0.05"}
execute if score #dialog Dialog matches 126 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/move/teleport {teleport:"741 94 8.0 90 0"}
execute if score #dialog Dialog matches 126..165 as @a[tag=same_room] run function luigis_mansion:entities/player/camera/execute {execute:"positioned 765.0 93.3 21.5 facing entity @e[tag=luigi,tag=this_player,limit=1] feet rotated ~ ~-10",teleport:"~ ~ ~ ~ ~"}
execute if score #dialog Dialog matches 126..165 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/move/teleport {teleport:"^ ^ ^0.05"}
execute if score #dialog Dialog matches 131 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/move/teleport {teleport:"~ ~0.5 ~"}
execute if score #dialog Dialog matches 151 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/move/teleport {teleport:"~ ~0.5 ~"}
execute if score #dialog Dialog matches 166 as @a[tag=same_room] run function luigis_mansion:entities/player/camera/teleport {teleport:"734 101.5 4 70 -15"}
execute if score #dialog Dialog matches 166..235 as @a[tag=same_room] run function luigis_mansion:entities/player/camera/execute {execute:"at @s rotated 90 0",teleport:"^ ^ ^0.07 70 -15"}
execute if score #dialog Dialog matches 166 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/move/teleport {teleport:"729 100 8.0 90 0"}
execute if score #dialog Dialog matches 166..235 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/move/teleport {teleport:"^ ^ ^0.05"}
execute if score #dialog Dialog matches 171 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/move/teleport {teleport:"~ ~0.5 ~"}
execute if score #dialog Dialog matches 191 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/move/teleport {teleport:"~ ~0.5 ~"}
execute if score #dialog Dialog matches 211 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/move/teleport {teleport:"~ ~0.5 ~"}
execute if score #dialog Dialog matches 231 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/move/teleport {teleport:"~ ~0.5 ~"}
execute if score #dialog Dialog matches 236 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/move/teleport {teleport:"721 102 8 135 0"}
execute if score #dialog Dialog matches 236 as @a[tag=same_room] run function luigis_mansion:entities/player/camera/teleport {teleport:"720.4 101.4 8.0 -90 0"}
execute if score #dialog Dialog matches 236..360 as @a[tag=same_room] run function luigis_mansion:entities/player/camera/execute {execute:"at @s rotated -90 0",teleport:"^0.001 ^ ^ ~ ~"}
execute if score #dialog Dialog matches 250 run data modify entity @e[tag=door,tag=same_room,tag=creacking_door,limit=1] data.animation set value {namespace:"luigis_mansion",id:"crack_open"}
execute if score #dialog Dialog matches 255..274 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/move/teleport {teleport:"~ ~ ~-0.025"}
execute if score #dialog Dialog matches 318 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/make_sound/simple {sound:"luigis_mansion:item.flashlight.on"}
execute if score #dialog Dialog matches 361 if data storage luigis_mansion:data current_state if data storage luigis_mansion:data dialogs[0].opening run tag @a[tag=this_player,limit=1] add first_entrance
execute if score #dialog Dialog matches 361 as @a[tag=same_room] run function luigis_mansion:entities/player/camera/reset
execute if score #dialog Dialog matches 361 run tag @a[tag=same_room] remove camera
execute if score #dialog Dialog matches 361 as @e[tag=luigi,tag=this_player,limit=1] run function luigis_mansion:entities/luigi/animation/set/none
execute if score #dialog Dialog matches 361 as @a[tag=this_player,limit=1] run function luigis_mansion:room/exterior/enter_mansion with storage luigis_mansion:data current_state.luigis_mansion.current_data.mansion_id
execute if score #dialog Dialog matches 361 as @a[tag=same_room,tag=spectator] run function luigis_mansion:room/exterior/enter_mansion with storage luigis_mansion:data current_state.luigis_mansion.current_data.mansion_id
execute if score #dialog Dialog matches 361 run scoreboard players set #dialog Dialog -1

tag @e[tag=this_player] remove this_player