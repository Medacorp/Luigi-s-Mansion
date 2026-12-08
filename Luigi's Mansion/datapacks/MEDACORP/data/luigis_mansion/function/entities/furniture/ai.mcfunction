execute unless entity @s[tag=!remove_from_existence,tag=!dead] run tag @s remove lit
execute unless entity @s[tag=!remove_from_existence,tag=!dead] run tag @s remove idle_furniture
$execute unless entity @s[tag=static,tag=!drop_loot] if entity @s[tag=!idle_furniture,tag=!main_type_freeze] run function luigis_mansion:entities/furniture/type/$(furniture_type)
execute unless entity @s[tag=no_loot_tick] run function luigis_mansion:entities/furniture/loot
execute if entity @s[tag=mirror,tag=reflects_entities] if score #global_mirror_reflections Selected matches 1 run function luigis_mansion:entities/furniture/type/mirror
execute if entity @s[tag=elemental_source] run function luigis_mansion:entities/furniture/type/elemental_source
execute if entity @s[tag=lamp] run function luigis_mansion:entities/furniture/type/lamp
execute if entity @s[scores={FurnitureLightStrength=0..15}] run function luigis_mansion:entities/furniture/spawn/light
execute if entity @s[tag=wind_warp,tag=!interaction_blocked] run function luigis_mansion:entities/furniture/wind_warp with entity @s data.scan_result
execute if entity @s[tag=spawn_particles,tag=!interaction_blocked] run function luigis_mansion:entities/furniture/spawn/particles

execute unless entity @s[tag=!fake_shake,tag=!shake,tag=!long_shake,tag=!was_shaking] run function luigis_mansion:entities/furniture/shake