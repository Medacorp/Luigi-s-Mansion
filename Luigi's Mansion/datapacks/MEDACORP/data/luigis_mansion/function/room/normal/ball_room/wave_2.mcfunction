data modify storage luigis_mansion:data entity set value {room:17,scan_result:{namespace:"luigis_mansion",id:"scan/entity/floating_whirlindas_female"}}
execute positioned 699 11 -53 rotated -180 0 run function luigis_mansion:spawn_entities/portrait_ghost/floating_whirlindas/female
data modify storage luigis_mansion:data entity set value {room:17,paths:"luigis_mansion:room/normal/ball_room/floating_whirlindas_path",scan_result:{namespace:"luigis_mansion",id:"scan/entity/floating_whirlindas_male"}}
execute positioned 699 11 -54 rotated -180 0 run function luigis_mansion:spawn_entities/portrait_ghost/floating_whirlindas/male
tag @e[scores={Room=17},tag=ball_floor] add enabled
scoreboard players set #ball_room Wave 2