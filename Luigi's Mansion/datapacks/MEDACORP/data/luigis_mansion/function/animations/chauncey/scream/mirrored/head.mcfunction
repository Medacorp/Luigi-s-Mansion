scoreboard players add @s AnimationProgress 1
scoreboard players remove @s[scores={AnimationProgress=1..3}] AnimationRotationY 30
scoreboard players add @s[scores={AnimationProgress=8..13}] AnimationRotationY 30
scoreboard players remove @s[scores={AnimationProgress=18..20}] AnimationRotationY 30
scoreboard players set @s[scores={AnimationProgress=20..}] AnimationProgress 0
execute if entity @s[scores={AnimationProgress=3}] run playsound luigis_mansion:entity.chauncey.scream hostile @a[tag=same_room] ~ ~ ~ 3
data modify entity @s[scores={AnimationProgress=3}] item merge from entity @s item.components."minecraft:custom_data".model_data.screaming
data modify entity @s[scores={AnimationProgress=13}] item merge from entity @s item.components."minecraft:custom_data".model_data.default