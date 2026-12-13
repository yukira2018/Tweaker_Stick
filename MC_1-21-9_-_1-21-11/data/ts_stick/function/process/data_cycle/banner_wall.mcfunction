$execute if block ~ ~ ~ #ts_stick:wall_banners[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_banner.facing set value "east"
$execute if block ~ ~ ~ #ts_stick:wall_banners[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_banner.facing set value "west"
$execute if block ~ ~ ~ #ts_stick:wall_banners[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_banner.facing set value "south"
$execute if block ~ ~ ~ #ts_stick:wall_banners[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_banner.facing set value "north"

$data modify storage ts_stick:blockstatev4 players."$(UUID)".wall_banner.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".wall_banner.facing
$function ts_stick:process/set_block/banner_wall with storage ts_stick:blockstatev4 players."$(UUID)".wall_banner


