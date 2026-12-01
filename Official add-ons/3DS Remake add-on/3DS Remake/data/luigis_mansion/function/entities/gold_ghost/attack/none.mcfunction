scoreboard players set @s TargetTask 0
scoreboard players set @s SpawnTime 0
scoreboard players add @s ActionTime 1
$execute if entity @s[tag=!visible] run playsound $(namespace):entity.$(id).laugh hostile @a[tag=same_room] ~ ~ ~ 1
data modify entity @s[tag=!visible] data.animation set value {namespace:"luigis_mansion",id:"laugh"}
tag @s[scores={ActionTime=1}] add visible
tag @s[scores={ActionTime=1}] add perma_visible
tag @s[scores={ActionTime=100}] add vanish
tag @s[scores={ActionTime=100}] remove attack
scoreboard players set @s[scores={ActionTime=100}] ActionTime 0
execute at @s facing entity @e[tag=target,limit=1] feet rotated ~ 0 run teleport @s ~ ~ ~ ~ 0
execute at @s positioned ^ ^ ^0.7 unless entity @e[tag=luigi,distance=..0.7,tag=target,limit=1] run scoreboard players set @s ActionTime 0
execute at @s positioned ^ ^ ^0.7 unless entity @e[tag=luigi,distance=..0.7,tag=target,limit=1] run tag @s remove attack