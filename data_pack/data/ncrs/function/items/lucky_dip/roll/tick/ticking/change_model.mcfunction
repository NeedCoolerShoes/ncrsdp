execute if predicate ncrs:items/lucky_dip/roll/slow_stage_2 unless predicate {type:"minecraft:entity_properties",entity:"this",predicate:{"minecraft:periodic_tick":4}} run return -1

execute store result storage ncrs:items/lucky_dip/roll temp.pool_size int 1 run data get storage ncrs:api/lucky_dip pool
data modify storage ncrs:items/lucky_dip/roll temp.index set compute default integer {type:"minecraft:uniform",min:0,max:{type:"minecraft:sub",left:{type:"minecraft:storage",storage:"ncrs:items/lucky_dip/roll",path:"temp.pool_size",fallback:0},right:1}}

function ncrs:items/lucky_dip/roll/select.macro with storage ncrs:items/lucky_dip/roll temp

data modify entity 6de1b597-3a04-4a3e-9f9f-41fec22a506b item.components."minecraft:item_model" set from storage ncrs:items/lucky_dip/roll data.roll.cosmetic.model