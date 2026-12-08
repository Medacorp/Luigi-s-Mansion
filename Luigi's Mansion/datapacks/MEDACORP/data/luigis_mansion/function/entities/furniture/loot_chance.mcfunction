data modify storage luigis_mansion:data furniture.loot set from entity @s data.loot
$function $(namespace):entities/furniture/loot_chance/$(id)
execute unless data storage luigis_mansion:data furniture.loot run tag @s add no_loot
data remove entity @s data.loot
data modify entity @s data.loot set from storage luigis_mansion:data furniture.loot
data remove entity @s data.loot_chance
data remove storage luigis_mansion:data furniture.loot