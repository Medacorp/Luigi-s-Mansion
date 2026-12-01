function luigis_mansion:entities/ghost/get_target
execute if entity @s[tag=hurt] run function luigis_mansion:entities/floating_whirlindas_female/ai/hurt
execute if entity @s[tag=!hurt,scores={StunTime=0}] run function luigis_mansion:entities/floating_whirlindas_female/ai/not_hurt with entity @s data.mansion

data modify entity @s[tag=leader,scores={StunTime=0},tag=!vanish] Rotation set from entity @s data.dance_rotation
execute at @s[tag=leader,scores={StunTime=0},tag=!vanish,tag=!keep_my_position] run teleport @s ^ ^ ^0.7
execute at @s run function luigis_mansion:entities/ghost/ai
data modify entity @s[tag=leader,scores={StunTime=0},tag=!vanish] Rotation set from entity @s data.dance_rotation
execute at @s[tag=leader,scores={StunTime=0},tag=!vanish,tag=!keep_my_position] run teleport @e[tag=partner,limit=1] ^ ^ ^0.7 ~-180 ~
execute at @s[tag=leader,scores={StunTime=0},tag=!vanish,tag=!keep_my_position] run teleport @s ^ ^ ^-0.7 ~ ~
execute at @s[tag=leader,scores={StunTime=0},tag=!vanish,tag=keep_my_position] run teleport @e[tag=partner,limit=1] ^ ^ ^1.4 ~-180 ~
execute at @s[tag=leader,scores={StunTime=0},tag=!vanish,tag=keep_my_position] run teleport @s ^ ^ ^ ~ ~
tag @s remove keep_my_position
tag @e[tag=partner,limit=1] remove partner
execute at @s[scores={VulnerableTime=1..}] run function luigis_mansion:entities/ghost/heart/show

execute if entity @s[scores={Sound=0,ActionTime=0},tag=!dying,tag=!vanish,tag=!hidden] run function luigis_mansion:entities/floating_whirlindas_female/ambient_sound

execute if entity @s[tag=dead] run function luigis_mansion:entities/floating_whirlindas_female/at_death with entity @s data.mansion