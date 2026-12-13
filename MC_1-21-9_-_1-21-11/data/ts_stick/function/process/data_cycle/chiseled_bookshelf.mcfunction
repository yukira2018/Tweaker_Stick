$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=north] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.facing set value east
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=east] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.facing set value west
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=west] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.facing set value south
$execute if block ~ ~ ~ minecraft:chiseled_bookshelf[facing=south] run data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.facing set value north

$data modify storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.recent_state_facing set from storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf.facing

$function ts_stick:process/set_block/chiseled_bookshelf with storage ts_stick:blockstatev4 players."$(UUID)".chiseled_bookshelf