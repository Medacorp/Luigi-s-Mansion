tag @s[tag=dummy,tag=!perma_visible] remove visible
execute at @s[tag=dummy,tag=!perma_visible] run particle minecraft:dust{color:16750592,scale:1f} ~ ~ ~ 0.2 0.2 0.2 0 5
data modify entity @s[tag=!dummy] data.animation set value {namespace:"luigis_mansion",id:"haunt"}
execute at @s facing entity @e[tag=target,limit=1] feet rotated ~ 0 run teleport @s ~ ~ ~ ~ 0