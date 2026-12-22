data modify storage luigis_mansion:data furniture set value {room:26,no_ai:1b,animation:{frozen:1b},scan_result:{namespace:"luigis_mansion",id:"scan/scanner/would_fetch_pretty_penny"}}
scoreboard players add #mirrored Selected 1
execute positioned 709.93 14.5 -28 rotated 90 0 run function luigis_mansion:spawn_furniture/portrait/fruit_basket
scoreboard players remove #mirrored Selected 1