execute if block ~ ~-1 ~ bone_block run return 0
execute if entity @a[distance=..128,nbt={active_effects:[{id:"minecraft:bad_omen"}]}] run return 0

data modify entity @s NoGravity set value 1b
tp ~ -88 ~
