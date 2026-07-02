# Cull chicken jockies
execute as @e[type=chicken, tag=!pish.spawned] at @s if data entity @s Passengers run function pish:cull
# Main culling
execute as @e[type=#pish:cull_always, tag=!pish.spawned] at @s run function pish:cull
execute as @e[type=#pish:cull_spawner, tag=!pish.spawned] at @s run function pish:try_cull
# Witches can only spawn in swamps
execute as @e[type=witch, tag=!pish.spawned] at @s unless biome ~ ~ ~ swamp run function pish:cull
# Zombie villagers don't attack
execute as @e[type=zombie_villager, tag=!pish.spawned] run attribute @s entity_interaction_range base set 0
execute as @e[type=zombie_villager, tag=!pish.spawned] run attribute @s follow_range base set 0

tag @e[type=#pish:cull_always] add pish.spawned
tag @e[type=#pish:cull_spawner] add pish.spawned
tag @e[type=chicken] add pish.spawned
tag @e[type=witch] add pish.spawned
tag @e[type=zombie_villager] add pish.spawned