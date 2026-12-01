tag @s[nbt=!{data:{animation:{namespace:"luigis_mansion",id:"bow"}}}] add visible
tag @s[nbt=!{data:{animation:{namespace:"luigis_mansion",id:"bow"}}}] add can_be_vulnerable
execute if entity @s[nbt=!{data:{animation:{namespace:"luigis_mansion",id:"bow"}}}] at @e[tag=luigi,tag=same_room] unless entity @e[tag=ball_floor,distance=..4.999999,limit=1] run tag @s remove visible
execute if entity @s[nbt=!{data:{animation:{namespace:"luigis_mansion",id:"bow"}}}] at @e[tag=luigi,tag=same_room] unless entity @e[tag=ball_floor,distance=..4.999999,limit=1] run tag @s remove can_be_vulnerable
tag @s[nbt=!{data:{animation:{namespace:"luigis_mansion",id:"bow"}}},tag=portrait_ghost_hide] remove visible
tag @e[nbt={data:{entity:{namespace:"luigis_mansion",id:"floating_whirlindas_female"}}},tag=!hurt,limit=1] add partner
execute unless entity @e[tag=partner,limit=1] run summon minecraft:marker ^ ^ ^1.4 {Tags:["remove_from_existence","partner"]}
tag @s remove spin_move
execute unless data entity @s data.target_pos run tag @s[scores={TargetTime=1..},tag=!vanish] add spin_move
execute at @s[tag=!spin_move] facing entity @e[tag=partner,limit=1] feet rotated ~ 0 positioned ^ ^ ^0.7 run function luigis_mansion:entities/floating_whirlindas_male/lead
execute at @s[tag=spin_move] facing entity @e[tag=partner,limit=1] feet rotated ~ 0 run function luigis_mansion:entities/floating_whirlindas_male/spin
execute if entity @s[tag=!visible] run particle minecraft:dust{color:16777128,scale:1f} ~ ~0.6 ~ 0.3 0.3 0.3 0 5
execute if entity @s[nbt=!{data:{path:{}}},tag=!reached_target,scores={Dialog=..199}] run function luigis_mansion:entities/ghost/set_specific_path {index:0}
scoreboard players set @s[scores={Dialog=200..}] TargetTask 0

execute at @s[tag=visible] if entity @e[tag=same_room,tag=luigi,distance=..1.6,limit=1] run function luigis_mansion:entities/floating_whirlindas_male/collide