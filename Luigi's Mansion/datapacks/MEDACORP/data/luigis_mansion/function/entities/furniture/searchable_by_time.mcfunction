scoreboard players add @s[nbt=!{data:{furniture_type:"fan"}},nbt=!{data:{furniture_type:"rolling"}},nbt=!{data:{furniture_type:"swinging"}},nbt=!{data:{furniture_type:"swirling"}}] FurnitureTime 1
scoreboard players add @s[nbt={data:{furniture_type:"fan"}}] FurnitureTime 50
scoreboard players add @s[nbt={data:{furniture_type:"rolling"}}] FurnitureTime 1
scoreboard players add @s[nbt={data:{furniture_type:"swinging"}}] FurnitureTime 5
scoreboard players add @s[nbt={data:{furniture_type:"swirling"}}] FurnitureTime 5
execute if score @s FurnitureSearch = @s FurnitureTime run scoreboard players operation @s SearcherID = @e[tag=same_room,tag=luigi,sort=nearest,limit=1] ID
execute if score @s FurnitureSearch = @s FurnitureTime run function luigis_mansion:entities/furniture/search/generic
execute if score @s FurnitureSearch = @s FurnitureTime run tag @s remove searchable_by_time