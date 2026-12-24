# ToDo (MVP)

- [x] make win detection work properly
- [x] fix protection pricing
- [x] add sharpness upgrade
- [x] make egg bridge care about team color
- [x] add bed gone
- [x] add smoke grenade to rotary item shop + make it work with team colors
- [x] add healpool
- [x] add one last respawn, if you died before bed was destroyed
- [x] respawn info if died
- [x] play sound on team upgrade bought
- [x] Sponges & Water in shop
- [x] map api
- [x] reduce attack damage of axes & tridents
- [x] make bed not destructable by explosions (check if bed is sourrounded by blocks & a player (of a different team) must be nearby)
- [x] fortress map
- [x] cleaner map clear
- [x] move the lobby to 0 0 instead of at 500 500
- [x] add ranged weapons to shop
- [x] add potions to shop (invis, jumpboost, speed)
- [x] improve team player picker, to support not divisible team counts
- [x] add settings menu
- [x] fix bed gone
- [x] integrate map registry with load function
- [x] playtest with 4+ people
- [x] ice map (small)


# BUGS / FIXES / POLISH

- [ ] optimise datapack
    - [x] Popuptower
    - [ ] team upgrades
- [x] Protection does not work somehow (on leather armor)
- [x] allow map to set spawner cooldown
- [x] Curse of vanishing does not work on iron armor
- [x] cabooms block poisons
- [x] jumpscare trap does not work
- [x] make fell out of world damage instead of /kill
- [x] grenade arrows don't have owners
- [x] grenade arrows don't cause the hit person to have the effect
- [x] make caboom thingy destruction thingy at y level of tnt
- [x] make respawn time not show -1
- [ ] make start happen after an amount of time with a countdown
- [x] set spawn on join
- [x] spectators can trigger alarm traps
- [x] check if at least 2 players are present before starting the game
- [x] bed gone message flickers (when dead)
- [ ] anounce team eliminated
- [ ] not have spawners spawn more than necessary (diamond spawners 8 max, ...)
- [x] disable friendly fire
- [x] remove armor recipes
- [x] make shops immovable
- [x] armor is not refunded when already having one (iron armor gives infinit gold, diamond armor voids emeralds)
- [x] Planetoid map: double shop villagers
- [ ] Sunny meadows: issues with rotary item shop?
- [ ] ^ same on skyblock? maybe general issue, not map dependant?
- [x] Bed destoyed appears multiple times (multiple beds on planetoid)
- [x] Statistics
- [x] Shapes map has no bedrock under player spawn
- [ ] extras: animatronics todo
- [ ] extras: make wings on pizzaria map show color of the team


# ToDo (Bonus)

- [x] abstract & simple map
- [x] popup tower arrow (like avm)
- [x] quicker unalive when falling down
- [x] rotary item shop api
- [x] regular item shop api
- [ ] team upgrade api
- [ ] make pickaxes, axes, shears (semi) permanent
- [ ] make most items not drop, like tools, armor, etc
- [1] add traps
- [x] have between 2 and 5 maps total
- [ ] add triggers for the most essential functions
- [ ] a bit of balancing at the end
- [ ] balance healpool
- ~~[ ] make blast resistance changes~~ (impossible)
- [x] ability to not partake in a match at all and spectate from the beginning
- [ ] stone sword for 10 iron

- [x] (for traps) magic milk
- [x] player shuffle (with someone from your own team?)
- [x] explosive sheep
- [x] instant bed protection. can be placed near a bed to cover it with basic protection
- [x] pet wolf


# IDEAS

## Items
- item that freezes projectiles
- block zapper
- player locator
- bundles
- rocket that launches you up
- portable enderchest?
- shulker box
- flint and steel
- unignited tnt
- bed mover. moves a bed up to 5 blocks. might have to be anounced globally and only be usable once per team.

## Maps
- Winter themed map (with mountains and valleys and a bunch of custom trees to make me suffer)
- Spring themed map
- Summer themed map
- A fall themed map
- Pride map
- The oasis map I am actually working on already
- A spooky halloweeny map

## General game behavoir
- sudden death
- disable the locator bar
- show your teamates position on the locator bar
- map specific bed blocks? (like a cake instead of a bed or something like that...)

## Code specifics
- seperate the default content from the game itself
- documentation of apis
- a thing, sortof like CMake, but for datapacks (with a datapacklists.txt, or something like that)

## Stuff that is unlikely to be done
- make the team chest locked (i don't know if it is possible)
- dialogs instead of villagers for shops