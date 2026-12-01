tag @s add leader

scoreboard players set @s[scores={Dialog=160}] Dialog 20
execute unless entity @s[scores={Dialog=160..}] run scoreboard players add @s Dialog 1
data modify entity @s[scores={Dialog=60}] data.animation set value {namespace:"luigis_mansion",id:"dance"}
data modify entity @s[scores={Dialog=140}] data.animation set value {namespace:"luigis_mansion",id:"dance_transition"}
data remove entity @s[scores={Dialog=160}] data.animation

data modify entity @s Rotation set from entity @s data.dance_rotation
execute unless score #mirrored Selected matches 1 rotated as @s run teleport @s ~ ~ ~ ~6 ~
execute if score #mirrored Selected matches 1 rotated as @s run teleport @s ~ ~ ~ ~-6 ~
data modify entity @s data.dance_rotation set from entity @s Rotation
tag @s add keep_my_position