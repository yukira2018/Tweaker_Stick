
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=north_south] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "shape=north_south"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=east_west] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "shape=east_west"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=ascending_east] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "shape=ascending_east"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=ascending_west] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "shape=ascending_west"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=ascending_north] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "shape=ascending_north"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=ascending_south] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "shape=ascending_south"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=straight] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "shape=straight"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=inner_left] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "shape=inner_left"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=inner_right] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "shape=inner_right"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=outer_left] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "shape=outer_left"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=outer_right] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "shape=outer_right"

$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=south_east] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "shape=south_east"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=south_west] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "shape=south_west"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=north_west] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "shape=north_west"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[shape=north_east] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "shape=north_east"
