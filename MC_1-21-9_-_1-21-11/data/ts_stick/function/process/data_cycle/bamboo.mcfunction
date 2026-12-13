$execute if block ~ ~ ~ bamboo[leaves=none] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bamboo.leaves set value small
$execute if block ~ ~ ~ bamboo[leaves=small] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bamboo.leaves set value large
$execute if block ~ ~ ~ bamboo[leaves=large] run data modify storage ts_stick:blockstatev4 players."$(UUID)".bamboo.leaves set value none

#history
$data modify storage ts_stick:blockstatev4 players."$(UUID)".bamboo.recent_state_leaves set from storage ts_stick:blockstatev4 players."$(UUID)".bamboo.leaves

$function ts_stick:process/set_block/bamboo with storage ts_stick:blockstatev4 players."$(UUID)".bamboo