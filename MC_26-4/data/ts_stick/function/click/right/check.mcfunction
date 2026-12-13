#tellraw @a "click_checks"


execute if block ~ ~ ~ minecraft:decorated_pot run return run function ts_stick:process/check_state/deco_pot with entity @s
execute if block ~ ~ ~ #ts_stick:cave_spikes run return run function ts_stick:process/check_state/dripstone with entity @s

execute if block ~ ~ ~ #minecraft:fences run return run function ts_stick:process/check_state/fence with entity @s
execute if block ~ ~ ~ #ts_stick:ts_walls run return run function ts_stick:process/check_state/walls with entity @s
execute if block ~ ~ ~ #minecraft:stairs run return run function ts_stick:process/check_state/stairs with entity @s
execute if block ~ ~ ~ #ts_stick:ts_amethyst run return run function ts_stick:process/check_state/amethyst with entity @s
execute if block ~ ~ ~ #minecraft:fence_gates run return run function ts_stick:process/check_state/gates with entity @s
execute if block ~ ~ ~ #ts_stick:ts_furnace run return run function ts_stick:process/check_state/furnace with entity @s
execute if block ~ ~ ~ #ts_stick:ts_rs run return run function ts_stick:process/check_state/rs with entity @s
execute if block ~ ~ ~ minecraft:big_dripleaf run return run function ts_stick:process/check_state/dripleaf with entity @s
execute if block ~ ~ ~ minecraft:bamboo run return run function ts_stick:process/check_state/bamboo with entity @s
execute if block ~ ~ ~ #ts_stick:ts_panebars run return run function ts_stick:process/check_state/panebars with entity @s
execute if block ~ ~ ~ #ts_stick:ts_lanterns run return run function ts_stick:process/check_state/lanterns with entity @s
execute if block ~ ~ ~ minecraft:scaffolding run return run function ts_stick:process/check_state/scaffolding with entity @s
execute if block ~ ~ ~ minecraft:barrel run return run function ts_stick:process/check_state/barrel with entity @s
execute if block ~ ~ ~ minecraft:tripwire_hook run return run function ts_stick:process/check_state/tripwire with entity @s
execute if block ~ ~ ~ minecraft:crafter run return run function ts_stick:process/check_state/crafter with entity @s
execute if block ~ ~ ~ #ts_stick:ts_torch run return run function ts_stick:process/check_state/torch with entity @s
execute if block ~ ~ ~ minecraft:sculk_catalyst run return run function ts_stick:process/check_state/sculk with entity @s
execute if block ~ ~ ~ #ts_stick:ts_pumkin_melon run return run function ts_stick:process/check_state/pumpkin_melon with entity @s
execute if block ~ ~ ~ minecraft:bell run return run function ts_stick:process/check_state/bell with entity @s
execute if block ~ ~ ~ #ts_stick:chain run return run function ts_stick:process/check_state/chain with entity @s
execute if block ~ ~ ~ #ts_stick:lightningrod run return run function ts_stick:process/check_state/lightning_rod with entity @s
execute if block ~ ~ ~ minecraft:end_rod run return run function ts_stick:process/check_state/end_rod with entity @s
execute if block ~ ~ ~ #ts_stick:standing_signs run return run function ts_stick:process/check_state/standing_sign with entity @s
execute if block ~ ~ ~ #ts_stick:wall_signs run return run function ts_stick:process/check_state/wall_signs with entity @s
execute if block ~ ~ ~ #ts_stick:ceiling_hanging_signs run return run function ts_stick:process/check_state/ceiling_hanging_sign with entity @s
execute if block ~ ~ ~ #ts_stick:wall_hanging_signs run return run function ts_stick:process/check_state/wall_hanging_signs with entity @s
execute if block ~ ~ ~ #ts_stick:wooden_shelves run return run function ts_stick:process/check_state/shelf with entity @s
execute if block ~ ~ ~ minecraft:deepslate run return run function ts_stick:process/check_state/deepslate with entity @s
execute if block ~ ~ ~ #ts_stick:wood run return run function ts_stick:process/check_state/wood with entity @s
execute if block ~ ~ ~ #ts_stick:log run return run function ts_stick:process/check_state/log with entity @s
execute if block ~ ~ ~ #minecraft:trapdoors run return run function ts_stick:process/check_state/trapdoor with entity @s
execute if block ~ ~ ~ #ts_stick:anvil run return run function ts_stick:process/check_state/anvil with entity @s
execute if block ~ ~ ~ minecraft:grindstone run return run function ts_stick:process/check_state/grindstone with entity @s
execute if block ~ ~ ~ #minecraft:slabs run return run function ts_stick:process/check_state/slab with entity @s
execute if block ~ ~ ~ minecraft:chiseled_bookshelf run return run function ts_stick:process/check_state/chiseled_bookshelf with entity @s
execute if block ~ ~ ~ #ts_stick:piston run return run function ts_stick:process/check_state/piston with entity @s
execute if block ~ ~ ~ #ts_stick:beehive run return run function ts_stick:process/check_state/beehive with entity @s
execute if block ~ ~ ~ minecraft:muddy_mangrove_roots run return run function ts_stick:process/check_state/muddy_mangrove_roots with entity @s
execute if block ~ ~ ~ minecraft:hay_block run return run function ts_stick:process/check_state/hay_block with entity @s
execute if block ~ ~ ~ minecraft:powered_rail run return run function ts_stick:process/check_state/powered_rail with entity @s
execute if block ~ ~ ~ minecraft:rail run return run function ts_stick:process/check_state/rail with entity @s
execute if block ~ ~ ~ minecraft:activator_rail run return run function ts_stick:process/check_state/activator_rail with entity @s
execute if block ~ ~ ~ minecraft:detector_rail run return run function ts_stick:process/check_state/detector_rail with entity @s
execute if block ~ ~ ~ #minecraft:candles run return run function ts_stick:process/check_state/candle with entity @s

#glazed terracotta
execute if block ~ ~ ~ minecraft:white_glazed_terracotta run return run function ts_stick:process/check_state/glaze_terracotta/white with entity @s
execute if block ~ ~ ~ minecraft:light_gray_glazed_terracotta run return run function ts_stick:process/check_state/glaze_terracotta/light_gray with entity @s
execute if block ~ ~ ~ minecraft:gray_glazed_terracotta run return run function ts_stick:process/check_state/glaze_terracotta/gray with entity @s
execute if block ~ ~ ~ minecraft:black_glazed_terracotta run return run function ts_stick:process/check_state/glaze_terracotta/black with entity @s
execute if block ~ ~ ~ minecraft:brown_glazed_terracotta run return run function ts_stick:process/check_state/glaze_terracotta/brown with entity @s
execute if block ~ ~ ~ minecraft:red_glazed_terracotta run return run function ts_stick:process/check_state/glaze_terracotta/red with entity @s
execute if block ~ ~ ~ minecraft:orange_glazed_terracotta run return run function ts_stick:process/check_state/glaze_terracotta/orange with entity @s
execute if block ~ ~ ~ minecraft:yellow_glazed_terracotta run return run function ts_stick:process/check_state/glaze_terracotta/yellow with entity @s
execute if block ~ ~ ~ minecraft:lime_glazed_terracotta run return run function ts_stick:process/check_state/glaze_terracotta/lime with entity @s
execute if block ~ ~ ~ minecraft:green_glazed_terracotta run return run function ts_stick:process/check_state/glaze_terracotta/green with entity @s
execute if block ~ ~ ~ minecraft:cyan_glazed_terracotta run return run function ts_stick:process/check_state/glaze_terracotta/cyan with entity @s
execute if block ~ ~ ~ minecraft:light_blue_glazed_terracotta run return run function ts_stick:process/check_state/glaze_terracotta/light_blue with entity @s
execute if block ~ ~ ~ minecraft:blue_glazed_terracotta run return run function ts_stick:process/check_state/glaze_terracotta/blue with entity @s
execute if block ~ ~ ~ minecraft:purple_glazed_terracotta run return run function ts_stick:process/check_state/glaze_terracotta/purple with entity @s
execute if block ~ ~ ~ minecraft:magenta_glazed_terracotta run return run function ts_stick:process/check_state/glaze_terracotta/magenta with entity @s
execute if block ~ ~ ~ minecraft:pink_glazed_terracotta run return run function ts_stick:process/check_state/glaze_terracotta/pink with entity @s

execute if block ~ ~ ~ minecraft:observer run return run function ts_stick:process/check_state/observer with entity @s
execute if block ~ ~ ~ minecraft:dispenser run return run function ts_stick:process/check_state/dispenser with entity @s
execute if block ~ ~ ~ minecraft:dropper run return run function ts_stick:process/check_state/dropper with entity @s
execute if block ~ ~ ~ minecraft:basalt run return run function ts_stick:process/check_state/basalt with entity @s
execute if block ~ ~ ~ minecraft:purpur_pillar run return run function ts_stick:process/check_state/purpur_pillar with entity @s
execute if block ~ ~ ~ minecraft:polished_basalt run return run function ts_stick:process/check_state/polished_basalt with entity @s
execute if block ~ ~ ~ minecraft:quartz_pillar run return run function ts_stick:process/check_state/quartz_pillar with entity @s

execute if block ~ ~ ~ minecraft:lectern run return run function ts_stick:process/check_state/lectern with entity @s

execute if block ~ ~ ~ minecraft:wildflowers run return run function ts_stick:process/check_state/flower/wildflowers with entity @s
execute if block ~ ~ ~ minecraft:pink_petals run return run function ts_stick:process/check_state/flower/pink_petals with entity @s
execute if block ~ ~ ~ minecraft:leaf_litter run return run function ts_stick:process/check_state/flower/leaf_litter with entity @s

execute if block ~ ~ ~ minecraft:ochre_froglight run return run function ts_stick:process/check_state/froglights/ochre with entity @s
execute if block ~ ~ ~ minecraft:verdant_froglight run return run function ts_stick:process/check_state/froglights/verdant with entity @s
execute if block ~ ~ ~ minecraft:pearlescent_froglight run return run function ts_stick:process/check_state/froglights/pearlescent with entity @s

execute if block ~ ~ ~ minecraft:comparator run return run function ts_stick:process/check_state/comparator with entity @s
execute if block ~ ~ ~ minecraft:repeater run return run function ts_stick:process/check_state/repeater with entity @s
execute if block ~ ~ ~ minecraft:stonecutter run return run function ts_stick:process/check_state/stonecutter with entity @s
execute if block ~ ~ ~ #ts_stick:standing_banners run return run function ts_stick:process/check_state/banner with entity @s
execute if block ~ ~ ~ #ts_stick:wall_banners run return run function ts_stick:process/check_state/banner_wall with entity @s
execute if block ~ ~ ~ #minecraft:campfires run return run function ts_stick:process/check_state/campfire with entity @s
execute if block ~ ~ ~ minecraft:pale_moss_carpet run return run function ts_stick:process/check_state/pale_carpet with entity @s
execute if block ~ ~ ~ #ts_stick:coral_wall_fan run return run function ts_stick:process/check_state/coral_wall_fan with entity @s

execute if block ~ ~ ~ minecraft:calcite_pillar run return run function ts_stick:process/check_state/calcite_pillar with entity @s
execute if block ~ ~ ~ minecraft:ice_crystal run return run function ts_stick:process/check_state/ice_crystal with entity @s
execute if block ~ ~ ~ minecraft:icicle run return run function ts_stick:process/check_state/icicle with entity @s
execute if block ~ ~ ~ #ts_stick:beds run return run function ts_stick:process/check_state/bed with entity @s



title @s actionbar "Selected block has no properties"