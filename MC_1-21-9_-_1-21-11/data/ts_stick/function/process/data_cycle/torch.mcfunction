$execute if block ~ ~ ~ #ts_stick:ts_torch[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".torch.facing set value east
$execute if block ~ ~ ~ #ts_stick:ts_torch[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".torch.facing set value west
$execute if block ~ ~ ~ #ts_stick:ts_torch[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".torch.facing set value south
$execute if block ~ ~ ~ #ts_stick:ts_torch[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".torch.facing set value north

#history
$data modify storage ts_stick:blockstatev4 players."$(UUID)".torch.recent_state set from storage ts_stick:blockstatev4 players."$(UUID)".torch.facing

$function ts_stick:process/set_block/torch with storage ts_stick:blockstatev4 players."$(UUID)".torch