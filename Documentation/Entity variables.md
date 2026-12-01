Entity spawning takes certain variables, they are listed and categorized below. The variables are saved in the storage "luigis_mansion:data entity" object and overwrite the values provided by mansion data.

Sawning a key additionally requires a macro string called "door", which matches the door the key belongs to.

```
entity:{
    //Interaction
    scan_result: //Result from GBH scan. Has several formats and behaviors. Any value provided prevents GBH scan from passing through, but has no result.
        * { //Dialog as a result from GBH scan. Gooigi scan always results in the "3ds_remake:scan/scanner/gooigi" dialog if the ID starts with "scan/scanner/".
            namespace:"luigis_mansion", //Namespace of the dialog
            id:"scan/scanner/1" //ID of the dialog
        },
        * "warp", //Warps the scanner to the default position in the mansion if they're not Gooigi and the can_warp global variable is turned on.
    talk_dialog:{ //Dialog to trigger when trying to talk to this entity.
        namespace:"luigis_mansion", //The dialog namespace.
        id:"toad_1" //The dialog ID.
    },
    
    //General
    rotation:[0.0f,0.0f], //Sets the direction this entity will face.
    spawn_time:X, //How much to skip in the vanish timer. Does not affect entities that cannot vanish.
    room:X, //Room number that this entity is in. Default = room number of whoever is @s on function call, if absent = 0.
    animation:{ //Animation info.
        namespace:"luigis_mansion", //The namespace of the animation to use. Default = "luigis_mansion".
        id:"idle", //The namespace of the animation to use. Default = "idle".
        progress:X, //The progress the animation already has on the first tick. Default = 0.
        frozen:1b //Whether or not the animation is frozen. Default = 0b.
    },
    no_ai:1b, //Whether this entity's AI is disabled. Default = 0b.
    
    //Ghosts
    spawn:1b, //How this ghost spawns: 0b = 3 second wait before it can spawn, 1b = forced initial spawn, 2b = initially can spawn immediately if under the correct conditions. 3b = initially hiding in furniture, not spawned by player facing. 4b = forced spawn only (initially and subquentially), only a direct spawn tag will spawn this ghost. Default = 0b.
    disappear_on_vanish:"", //When set this ghost disappears when it vanishes. If set to a non-empty string, will save the value to the money_spawned list.
    appear_type:"<type>", //Ghost appear type to use, differs per ghost, see IDs in use for valid values.
    attack_type:"<type>", //Ghost attack type to use, differs per ghost, see IDs in use for valid values.
    second_flee_damage:X, //How much damage this ghost can take in one suction before it enters its second flee state, escaping 2.5 seconds later. If absent, never enters second flee state.
    room_search:{ //What types of entities this portrait ghost should look for when tagging for same room; the less enabled, the more optimized. Model pieces and reflections are never tagged, and players are always tagged.
        furniture:1b, //Whether furniture entities get tagged. Default = 0b.
        non_players:1b //Whether entity types other than listed above get tagged. Default = 0b.
    },
    affected_by:["<method>"], //The methods this portrait ghost is affected by aside from vacuuming. Allowed values: dust, fire, water, ice. Default = none.
    drop_pearls:0b, //Whether this portrait ghost should drop pearls. Default = 1b.
    drop_timer_loot:0b, //Whether this portrait ghost should drop loot based on how long it is being vacuumed. Default = 1b.
    training_room_score:X, //Score granted to the one who reeled in the ghost in the training room. Default = 0.
    
    //Ghost default overwrites
    pull: { //Pulling information.
        strength:X, //Percentage of chance the ghost will pull the player, even if it is pulled.
        angle:X //Angle in degrees where the player can move to damage the ghost, where 0 is directly opposite of the ghost. Widend and decreased based on difficulty; the value provided is for normal difficulty. Capped at 180. 
    },
    health:X, //Health at spawn. Only applies to ghost types that have health.
    loot:{ //Loot this ghost drops upon defeat.
        drop_at_0:{ //Spawns the provided loot contents the moment health drops to 0, the other loot contents spawn the moment the ghost is captured. Mansions can modify this loot with their "loot_chances_ghost" function. Only applies to ghost types that have health.
            //See loot documentation for other variables.
        },
        //See loot documentation for other variables.
    },
    speed:X, //The movement speed of the ghost.
    flee_speed:X, //The movement speed of the ghost while fleeing from the Poltergust.
    flee_task:"circle", //The flee task of the ghost while fleeing from the Poltergust. Allowed values are "random", "alternate", "circle", "random_in_range", "loops" and "straight_line".
    vanish_time:X, //How many ticks the ghost can stay in the world, haunting, but not attacking, laughing, complaining, being collided with, etc. before it vanishes. -1 means never.
    damage:{ //Damage values the ghost uses in its functions.
        <type>:X, //The amount of damage dealt. Type is usually collision and attack (also used by created projectiles), but can be other values.
        breathe_fire:X, //Bowser's breathe fire attack and resulting burning floors.
        vacuum:X, //Bowser's vacuum attack.
        tail:X, //Bowser's tail attack.
        spike_ball:X, //Bowser's spike balls' explosion and resulting burning floor.
        spit_ice:X //Bowser's spit ice attack (when decapitated; decapitating takes the full bowser's spit_ice value).
    },
    
    //Boos
    boo:{ //The boo ID to get data for.
        namespace:"luigis_mansion", //The namespace of the boo. Default = "luigis_mansion".
        id:"boo_b_hatch" //The ID of the boo. Default = "null".
    },
    name:'JSON', //Name of this boo. Default = '{"type":"translatable","translate":"luigis_mansion:entity.boo"}'.
    say_message:1b, //Whether or not this boo says one of its messages after its appear animation. Default = 0b.
    can_attack:1b, //Whether or not this boo can attack. Default = 0b.
    show_health:1b, //Whether or not this boo shows health and is affected by the poltergust. Also applies to King Boo. Default = 1b.
    
    //Items
    variant:1b, //Sets the item variant to spawn, bill: (0b is green, 1b is gold. Default = random).
    type:"", //Sets the type of poison mushroom or small heart to spawn. Small hearts: ("small" or "medium"; default = set based on money), Poison mushrooms: ("shrink", "choke" or (3DS Remake exclusive) "super", default = shrink). 
    ignore_amiibo:1b, //3DS REMAKE ONLY; Whether the mushroom should ignore the Mario amiibo, and spawn the defined type, rather than a super mushroom. Default = 0b.
    silent:1b, //When set, makes no spawn sound for this item. Default = 0b.
    assign_rank:{ //The portrait ghost rank this pearl modifies. Is set by pearl droppers to their entity ID (or, if present their pearl_assign_rank data). Default value prevents saving anything.
        namespace:"luigis_mansion", //The namespace of the mansion. Default = "luigis_mansion".
        id:"neville" //The ID of the mansion. Default = "null".
    },
    
    //Non-default setup
    paths: ... //Paths this entity can follow; used by the target task "follow path"; if that task is selected, but this is empty, it turns into the "do nothing" task. Default = none.
        "luigis_mansion:room/normal/hallway_2/blue_mouse_path", //Function reference format; the function will need to provide "luigis_mansion:data paths" data in the in-line format. Only supported for ghosts.
        [ //In-line format. Unlike the function reference format, this format allows "set_specific_path" to select any path, whereas the function reference only provides acceptable paths. Supported by ghosts and wool.
            { //A single option; using the "set_random_path" function selects a random option; using "set_specific_path" sets the path to the index specified in the macro "index".
                id:"...", //Optional, this path is unable to get selected using "set_random_path" if there is a path in use with this in the disable_ids list. Not used for function reference.
                disable_ids:["..."], //Optional, used to disable path selection for other entities using "set_random_path".
                loop:1b, //Whether this path loops or not. If not, the entity stops at the end of the path. Default = 0b.
                path:X, //Used by the Floating Whirlindas, this is checked the select the next corresponding path.
                pose:1b, //Used by the Floating Whirlindas, if they should strike a pose at the end of this path. Default = 1b.
                force_move:1b, //If set, the entity will move forward, even into invalid positions such as walls. Otherwise if path is obstructed the entity moves to the next step. Default = 0b.
                steps:[ //Individual path steps to go to.
                    {
                        instant:1b, //If the entity warps to this step position, rather than progressing towards it. Default = 0b.
                        wait:X, //The amount of ticks to stay in place when reaching the position. In case of the Floating Whirlindas, the partner will spin around the leader as they wait this timer out. Default = 0.
                        position:[X,Y,Z] //The XYZ coodinates to go to.
                    }
                ]
            }
        ],
    mansion:{ //The mansion this portrait ghost, boo or mario belongs to, this is used to run mansion specific functions (such as AI and resetting). If not provided, defaults to loaded mansion ID, if absent, defaults to "luigis_mansion:empty".
        namespace:"luigis_mansion", //The namespace of the mansion. Default = "luigis_mansion".
        id:"empty" //The ID of the mansion. Default = "empty".
    },
    owner:[I;...], //The UUID of the entity that owns this projectile. A hit of miss will add the laugh or complain tag respectively to the owner.
    door:{ //Required for and used only by fake doors.
        model:{ //Required, the ID of the door model. See IDs in use for valid IDs.
            namespace:"luigis_mansion", //Required, the namespace of the door model.
            id:"mansion/1" //Required, the id of the door model.
        },
        frame:{ //Optional, the ID of the frame model. See IDs in use for valid IDs.
            namespace:"luigis_mansion", //The namespace of the frame model.
            id:"normal" //The ID of the frame model.
        },
        left_hinge:1b //If the hinge is on the left of the door itself (your right when facing it). Default = 0b.
    },
    tags:[] //A list of tags to append to the entity's default tags used to target the entity in functions. Default = none.
}
```