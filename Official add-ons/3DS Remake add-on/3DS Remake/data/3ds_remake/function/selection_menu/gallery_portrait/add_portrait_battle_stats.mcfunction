data modify storage luigis_mansion:data menu_options.options[-1].components."minecraft:custom_data".option.value set from storage luigis_mansion:data portrait_battle.mansion

execute unless entity @a[tag=gooigi,limit=1] run function 3ds_remake:selection_menu/gallery_portrait/add_portrait_battle_stats_solo
execute if entity @a[tag=gooigi,limit=1] run function 3ds_remake:selection_menu/gallery_portrait/add_portrait_battle_stats_gooigi