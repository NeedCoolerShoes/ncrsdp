loot replace entity @s weapon.mainhand loot ncrs:items/lucky_dip/rolling

data modify storage ncrs:items/lucky_dip/roll temp.index set compute default integer {type:"minecraft:uniform",min:0,max:{type:"minecraft:sub",left:{type:"minecraft:storage",storage:"ncrs:items/lucky_dip/roll",path:"temp.pool_size",fallback:0},right:1}}

function ncrs:items/lucky_dip/roll/select.macro with storage ncrs:items/lucky_dip/roll temp

function ncrs:items/lucky_dip/roll/replace/single/model.macro with storage ncrs:items/lucky_dip/roll data.roll.cosmetic