data modify storage luigis_mansion:data temp set from storage luigis_mansion:data dialogs[0].rank
execute at @a[tag=same_room,limit=1] run summon minecraft:text_display ^1.25 ^0.75 ^2 {Tags:["mansion_rank_title"],text:{type:"translatable",translate:"luigis_mansion:dialog.mansion_rank.title.h_rank"},billboard:"center",line_width:173,background:0,alignment:"center",brightness:{block:15,sky:0},text_opacity:25b}
scoreboard players set @e[tag=mansion_rank_title,limit=1] Room 0
execute if data storage luigis_mansion:data {temp:"g"} run data modify entity @e[tag=mansion_rank_title,limit=1] text set value {type:"translatable",translate:"luigis_mansion:dialog.mansion_rank.title.g_rank"}
execute if data storage luigis_mansion:data {temp:"f"} run data modify entity @e[tag=mansion_rank_title,limit=1] text set value {type:"translatable",translate:"luigis_mansion:dialog.mansion_rank.title.f_rank"}
execute if data storage luigis_mansion:data {temp:"e"} run data modify entity @e[tag=mansion_rank_title,limit=1] text set value {type:"translatable",translate:"luigis_mansion:dialog.mansion_rank.title.e_rank"}
execute if data storage luigis_mansion:data {temp:"d"} run data modify entity @e[tag=mansion_rank_title,limit=1] text set value {type:"translatable",translate:"luigis_mansion:dialog.mansion_rank.title.d_rank"}
execute if data storage luigis_mansion:data {temp:"c"} run data modify entity @e[tag=mansion_rank_title,limit=1] text set value {type:"translatable",translate:"luigis_mansion:dialog.mansion_rank.title.c_rank"}
execute if data storage luigis_mansion:data {temp:"b"} run data modify entity @e[tag=mansion_rank_title,limit=1] text set value {type:"translatable",translate:"luigis_mansion:dialog.mansion_rank.title.b_rank"}
execute if data storage luigis_mansion:data {temp:"a"} run data modify entity @e[tag=mansion_rank_title,limit=1] text set value {type:"translatable",translate:"luigis_mansion:dialog.mansion_rank.title.a_rank"}
execute if data storage luigis_mansion:data {temp:"s"} run data modify entity @e[tag=mansion_rank_title,limit=1] text set value {type:"translatable",translate:"3ds_remake:dialog.mansion_rank.title.s_rank"}
data remove storage luigis_mansion:data temp