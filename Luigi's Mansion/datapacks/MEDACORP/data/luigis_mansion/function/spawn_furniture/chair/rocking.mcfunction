summon minecraft:item_display ~ ~0.2 ~ {CustomName:{type:"translatable",translate:"luigis_mansion:furniture.rocking_chair"},Tags:["furniture","rocking_chair","standing_furniture","this_entity"],data:{entity:{namespace:"luigis_mansion",id:"furniture"},furniture_type:"rocking_chair"},item_display:"head",item:{id:"minecraft:diamond_pickaxe",count:1,components:{"minecraft:item_model":"luigis_mansion:furniture/rocking_chair"}}}
teleport @e[tag=this_entity,limit=1] ~ ~0.2 ~ ~ ~
scoreboard players set @e[tag=this_entity,limit=1] FurniturePoseX -100
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSizeWidth 20
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSizeHeight 20
scoreboard players set @e[tag=this_entity,limit=1] FurnitureSearch 20
function luigis_mansion:spawn_furniture/setup/default
tag @e[tag=this_entity,limit=1] remove this_entity
data remove storage luigis_mansion:data furniture