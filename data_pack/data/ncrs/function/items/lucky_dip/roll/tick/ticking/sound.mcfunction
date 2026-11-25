execute if predicate ncrs:items/lucky_dip/roll/slow_stage_3 run return run execute if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:periodic_tick":4}} run function ncrs:items/lucky_dip/roll/tick/ticking/play_sound

execute if predicate ncrs:items/lucky_dip/roll/slow_stage_2 run return run execute if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:periodic_tick":3}} run function ncrs:items/lucky_dip/roll/tick/ticking/play_sound

execute if predicate ncrs:items/lucky_dip/roll/slow_stage_1 run return run execute if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:periodic_tick":2}} run function ncrs:items/lucky_dip/roll/tick/ticking/play_sound

function ncrs:items/lucky_dip/roll/tick/ticking/play_sound