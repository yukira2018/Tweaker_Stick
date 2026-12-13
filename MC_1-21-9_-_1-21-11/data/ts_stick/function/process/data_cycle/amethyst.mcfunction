$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=up] run data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.facing set value down
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=down] run data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.facing set value north
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.facing set value east
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.facing set value south
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.facing set value west
$execute if block ~ ~ ~ #ts_stick:ts_amethyst[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.facing set value up

#history
$data modify storage ts_stick:blockstatev4 players."$(UUID)".amethyst.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".amethyst.facing

$function ts_stick:process/set_block/amethyst with storage ts_stick:blockstatev4 players."$(UUID)".amethyst
