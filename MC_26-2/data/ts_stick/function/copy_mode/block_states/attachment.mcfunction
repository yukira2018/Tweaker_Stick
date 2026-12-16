$execute if block ~ ~ ~ #ts_stick:supported_blocks[attachment=floor] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "attachment=floor"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[attachment=ceiling] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "attachment=ceiling"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[attachment=single_wall] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "attachment=single_wall"
$execute if block ~ ~ ~ #ts_stick:supported_blocks[attachment=double_wall] run return run data modify storage ts_stick:pack_data players."$(UUID)".temp.blockdata append value "attachment=double_wall"
