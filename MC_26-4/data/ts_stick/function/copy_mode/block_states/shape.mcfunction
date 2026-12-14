
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=north_south] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "north_south"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=east_west] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "east_west"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=ascending_east] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "ascending_east"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=ascending_west] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "ascending_west"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=ascending_north] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "ascending_north"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=ascending_south] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "ascending_south"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=straight] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "straight"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=inner_left] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "inner_left"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=inner_right] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "inner_right"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=outer_left] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "outer_left"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=outer_right] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "outer_right"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=south_east] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "south_east"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=south_west] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "south_west"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=north_west] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "north_west"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=north_east] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "north_east"
