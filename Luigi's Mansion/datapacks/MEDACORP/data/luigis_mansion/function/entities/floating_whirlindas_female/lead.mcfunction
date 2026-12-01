tag @s add leader

scoreboard players add @s[scores={Dialog=200..}] Dialog 1
execute unless data entity @s data.previous_path{pose:0b} run scoreboard players set @s[tag=reached_target] Dialog 200
scoreboard players set @s[scores={Dialog=160}] Dialog 20
execute unless entity @s[scores={Dialog=160..}] run scoreboard players add @s Dialog 1
data modify entity @s[scores={Dialog=60}] data.animation set value {namespace:"luigis_mansion",id:"dance"}
data modify entity @s[scores={Dialog=140}] data.animation set value {namespace:"luigis_mansion",id:"dance_transition"}
data remove entity @s[scores={Dialog=160}] data.animation

data modify entity @s[scores={Dialog=200}] data.animation set value {namespace:"luigis_mansion",id:"raise"}
execute if predicate luigis_mansion:floating_whirlindas/bow_chance run data modify entity @s[scores={Dialog=200}] data.animation set value {namespace:"luigis_mansion",id:"bow"}
tag @s[scores={Dialog=200},nbt={data:{animation:{namespace:"luigis_mansion",id:"bow"}}},tag=can_be_vulnerable] add visible
execute if entity @s[scores={Dialog=200},nbt={data:{animation:{namespace:"luigis_mansion",id:"bow"}}},tag=can_be_vulnerable] run scoreboard players set @s VulnerableTime 100
execute if entity @s[scores={Dialog=200},nbt={data:{animation:{namespace:"luigis_mansion",id:"bow"}}}] at @e[tag=partner,nbt={data:{entity:{namespace:"luigis_mansion",id:"floating_whirlindas_male"}}},limit=1] run playsound luigis_mansion:entity.floating_whirlindas.male.bow hostile @a[tag=same_room] ~ ~ ~ 1
execute if entity @s[scores={Dialog=300},nbt={data:{animation:{namespace:"luigis_mansion",id:"bow"}}}] at @e[tag=partner,nbt={data:{entity:{namespace:"luigis_mansion",id:"floating_whirlindas_male"}}},limit=1] run playsound luigis_mansion:entity.floating_whirlindas.male.bow hostile @a[tag=same_room] ~ ~ ~ 1
execute if entity @s[scores={Dialog=300},nbt=!{data:{animation:{namespace:"luigis_mansion",id:"bow"}}}] at @e[tag=partner,nbt={data:{entity:{namespace:"luigis_mansion",id:"floating_whirlindas_male"}}},limit=1] run playsound luigis_mansion:entity.floating_whirlindas.male.dance hostile @a[tag=same_room] ~ ~ ~ 1
execute if entity @s[scores={Dialog=300},nbt=!{data:{animation:{namespace:"luigis_mansion",id:"bow"}}}] run playsound luigis_mansion:entity.floating_whirlindas.female.dance hostile @a[tag=same_room] ~ ~ ~ 1
data remove entity @s[scores={Dialog=320}] data.animation
scoreboard players set @s[scores={Dialog=320}] Dialog 0

data modify entity @s Rotation set from entity @s data.dance_rotation
execute unless entity @s[scores={Dialog=200..299}] unless score #mirrored Selected matches 1 rotated ~6 ~ positioned ^ ^ ^-0.7 rotated as @s run teleport @s ~ ~ ~ ~6 ~
execute unless entity @s[scores={Dialog=200..299}] if score #mirrored Selected matches 1 rotated ~-6 ~ positioned ^ ^ ^-0.7 rotated as @s run teleport @s ~ ~ ~ ~-6 ~
execute if entity @s[scores={Dialog=200..299}] unless score #mirrored Selected matches 1 rotated ~1 ~ positioned ^ ^ ^-0.7 rotated as @s run teleport @s ~ ~ ~ ~1 ~
execute if entity @s[scores={Dialog=200..299}] if score #mirrored Selected matches 1 rotated ~-1 ~ positioned ^ ^ ^-0.7 rotated as @s run teleport @s ~ ~ ~ ~-1 ~
data modify entity @s data.dance_rotation set from entity @s Rotation