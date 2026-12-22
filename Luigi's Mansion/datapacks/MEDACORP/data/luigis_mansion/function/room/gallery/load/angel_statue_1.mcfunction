data modify storage luigis_mansion:data furniture set value {room:-4,searchable:["interact","vacuum"],shake_animation:["interact","vacuum"],sound:{namespace:"luigis_mansion",id:"stone"},search_command:"execute if entity @s[tag=search] run function luigis_mansion:room/gallery/clear",scan_result:{namespace:"luigis_mansion",id:"scan/scanner/tall_angel_statue"}}
execute positioned 772.0 77 -22.0 rotated -90 0 run function luigis_mansion:spawn_furniture/angel_statue
data modify storage luigis_mansion:data furniture set value {room:-4,hitbox:{box:{width:8,height:2}},scan_result:{namespace:"luigis_mansion",id:"scan/scanner/made_in_japan"}}
execute positioned 771.4 78 -22.0 run function luigis_mansion:spawn_furniture/invisible/scan_area
