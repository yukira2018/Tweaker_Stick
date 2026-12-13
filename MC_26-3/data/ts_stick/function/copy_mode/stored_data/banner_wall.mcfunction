$execute if block ~ ~ ~ #ts_stick:wall_banners[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_banner.facing set value "north"
$execute if block ~ ~ ~ #ts_stick:wall_banners[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_banner.facing set value "east"
$execute if block ~ ~ ~ #ts_stick:wall_banners[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_banner.facing set value "west"
$execute if block ~ ~ ~ #ts_stick:wall_banners[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_banner.facing set value "south"

$execute unless data storage ts_stick:blockstatev4 players."$(UUID)".wall_banner.recent_state run \
    data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_banner.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".wall_banner.facing


$execute if block ~ ~ ~ #ts_stick:wall_banners[facing=north] if data storage ts_stick:blockstatev4 players."$(UUID)".wall_banner{recent_state:"north"} run return run \
    function ts_stick:process/data_cycle/banner_wall with entity @s
$execute if block ~ ~ ~ #ts_stick:wall_banners[facing=east] if data storage ts_stick:blockstatev4 players."$(UUID)".wall_banner{recent_state:"east"} run return run \
    function ts_stick:process/data_cycle/banner_wall with entity @s
$execute if block ~ ~ ~ #ts_stick:wall_banners[facing=west] if data storage ts_stick:blockstatev4 players."$(UUID)".wall_banner{recent_state:"west"} run return run \
    function ts_stick:process/data_cycle/banner_wall with entity @s
$execute if block ~ ~ ~ #ts_stick:wall_banners[facing=south] if data storage ts_stick:blockstatev4 players."$(UUID)".wall_banner{recent_state:"south"} run return run \
    function ts_stick:process/data_cycle/banner_wall with entity @s

$data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_banner.facing set from storage ts_stick:blockstatev4 players."$(UUID)".wall_banner.recent_state

$function ts_stick:process/set_block/banner_wall with storage ts_stick:blockstatev4 players."$(UUID)".wall_banner
