tag @s[tag=always_present] remove dark_room
execute if entity @s[tag=!dead,tag=!remove_from_existence,tag=!always_present] run function luigis_mansion:room/dark_room

tag @s[tag=!dark_room,tag=!visible,tag=!no_instant_appear] add visible
data modify entity @s[tag=visible,tag=!no_instant_appear] item.components."minecraft:custom_model_data".floats[1] set value 0f
tag @s add no_instant_appear
data modify entity @s[tag=!dark_room,tag=!visible] data.animation set value {namespace:"luigis_mansion",id:"room_clear_chest/appear"}
data remove entity @s[tag=!dark_room,tag=visible] data.animation{namespace:"luigis_mansion",id:"room_clear_chest/appear"}
data modify entity @s[tag=dark_room,tag=visible] data.animation set value {namespace:"luigis_mansion",id:"room_clear_chest/disappear"}
data remove entity @s[tag=dark_room,tag=!visible] data.animation{namespace:"luigis_mansion",id:"room_clear_chest/disappear"}

execute if entity @s[tag=!visible] run fill ~ ~-0.8 ~ ~ ~0.8 ~ minecraft:air replace minecraft:light_gray_stained_glass
execute if entity @s[tag=visible] run fill ~ ~-0.8 ~ ~ ~0.8 ~ minecraft:light_gray_stained_glass replace minecraft:air

tag @s[tag=!visible] add interaction_blocked
tag @s[tag=visible] remove interaction_blocked

function luigis_mansion:entities/furniture/type/delayed
tag @s remove idle_furniture