summon item_display ~ 1000 ~ {item: {id: "minecraft:barrier", components: {"minecraft:item_name": "Error loading cosmetic..."}}, UUID: [I;199690862,-1789180819,-1512453130,-1272102602]}

$loot replace entity 0be70a6e-955b-446d-a5d9-cbf6b42d4136 container.0 loot $(pool)

data modify storage ncrs:items/lucky_dip/pool result.item set from entity 0be70a6e-955b-446d-a5d9-cbf6b42d4136 item

# Setup default cosmetic data
data modify storage ncrs:items/lucky_dip/pool result.cosmetic set value {name: "Untitled", supports: [], rarity: "common", item: {}, model: {id: "minecraft:barrier"}}

# Merge in proper data
data modify storage ncrs:items/lucky_dip/pool result.cosmetic merge from storage ncrs:items/lucky_dip/pool result.item.components."minecraft:custom_data".ncrs.cosmetic

# Normalise cosmetic data
execute unless data storage ncrs:items/lucky_dip/pool result.cosmetic.item.name run data modify storage ncrs:items/lucky_dip/pool result.cosmetic.item.name set from storage ncrs:items/lucky_dip/pool result.item.components."minecraft:custom_name"
execute unless data storage ncrs:items/lucky_dip/pool result.cosmetic.item.name run data modify storage ncrs:items/lucky_dip/pool result.cosmetic.item.name set from storage ncrs:items/lucky_dip/pool result.item.components."minecraft:item_name"
execute unless data storage ncrs:items/lucky_dip/pool result.cosmetic.item.name run data modify storage ncrs:items/lucky_dip/pool result.cosmetic.item.name set from storage ncrs:items/lucky_dip/pool result.cosmetic.name

execute unless data storage ncrs:items/lucky_dip/pool result.cosmetic.item.model run data modify storage ncrs:items/lucky_dip/pool result.cosmetic.item.model set from storage ncrs:items/lucky_dip/pool result.item.components."minecraft:item_model"
execute unless data storage ncrs:items/lucky_dip/pool result.cosmetic.item.model run data modify storage ncrs:items/lucky_dip/pool result.cosmetic.item.model set from storage ncrs:items/lucky_dip/pool result.cosmetic.model.id

kill 0be70a6e-955b-446d-a5d9-cbf6b42d4136