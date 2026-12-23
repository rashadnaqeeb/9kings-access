# 9 Kings Access

A screen reader mod for 9 Kings. It speaks the whole game and lets you play it with the keyboard, on Windows and on the Mac.

**The whole game is playable with this mod.** Choosing a king and its perks, building your kingdom, battles, quests and multiplayer all speak and work from the keyboard.

New to the game? The game's tutorial boxes are read aloud as they appear, rewritten for the keyboard, and they explain each step at the moment you need it. F1 repeats the last one. The rest of this read me is a reference, for when you forget a key or want to know what a screen can do.

Lost? Press the question mark (Shift+Slash) at any time. It lists every key that works at that moment.

## Installing

### With Loadstone

The easiest way to install is [Loadstone](https://github.com/bradjrenshaw/loadstone), an accessible mod manager for screen reader mods.

1. Download a Loadstone build for my mods from its **[latest release](https://github.com/rashadnaqeeb/loadstone-registry/releases/latest)**: `RashadsAccessMods.exe` on Windows, or `RashadsAccessMods.dmg` on the Mac. On Windows, SmartScreen may warn that the file is unrecognized, because it isn't signed: choose More info, then Run anyway. On the Mac, open the disk image and drag the app to Applications.
2. Choose 9 Kings Access in the list of mods and press Install. Loadstone finds your Steam copy of the game on its own.
3. On the Mac, Loadstone puts a line on the clipboard. In Steam, open 9 Kings' Properties, and under General paste it into Launch Options. Until you do, start the game with Loadstone's Launch button.
4. Press Launch in Loadstone, or start the game from Steam.

On Windows, the first start with the mod takes a few minutes before the game appears, while the mod loader prepares itself for your copy of the game. Later starts are quick.

To update, open Loadstone and press Update on the mod's page. The same page uninstalls the mod.

### By hand on Windows

1. Quit the game.
2. Find your 9 Kings folder. In Steam, open the game's menu and choose Manage, then Browse local files. It is usually `C:\Program Files (x86)\Steam\steamapps\common\9 Kings`.
3. Download `NineKingsAccess-vX.Y.Z-Windows.zip` from the [latest release](https://github.com/rashadnaqeeb/9kings-access/releases/latest).
4. Extract the contents of the zip straight into the game folder, so that the `BepInEx` folder and `winhttp.dll` sit beside `9Kings.exe`.
5. Start the game from Steam. The first start takes a few minutes before the game appears. As the game starts, the mod says "9 Kings Access loaded".

To update, quit the game and extract the new zip over the old files.

To uninstall, delete `BepInEx`, `dotnet`, `winhttp.dll`, `doorstop_config.ini` and `.doorstop_version` from the game folder. If you use other BepInEx mods, delete only `BepInEx\plugins\NineKingsAccess`.

### By hand on the Mac

1. Quit the game.
2. Download `NineKingsAccess-vX.Y.Z-macOS.zip` from the [latest release](https://github.com/rashadnaqeeb/9kings-access/releases/latest), and open it in Finder. You get a folder of the same name.
3. Open Terminal, type `sh ` with a space after it, drag `install.sh` from that folder into the Terminal window, and press Return. If the game is not in Steam's default library, add the game folder after it, in quotes.
4. The script installs the mod beside `9Kings.app` and puts a line on the clipboard. In Steam, open 9 Kings' Properties, and under General paste it into Launch Options. It looks like this:

   `"/Users/you/Library/Application Support/Steam/steamapps/common/9 Kings/NineKingsAccess.app" %command%`

5. Start the game from Steam. As it starts, the mod says "9 Kings Access loaded".

To update, run the new release's `install.sh` the same way. The launch option stays the same.

To uninstall, clear the launch option in Steam, then delete `BepInEx`, `libdoorstop.dylib`, `.doorstop_version`, `run-modded.sh` and `NineKingsAccess.app` from the game folder. The game folder is the one Steam opens with Manage, then Browse local files.

### Requirements

- Windows 10 or 11, 64-bit. Windows on Arm works too.
- macOS 11 or later, on Apple Silicon or Intel.
- 9 Kings from Steam.
- A screen reader. Without one, the mod speaks with your system's voice.

Your settings for the mod are kept with the game's saves, so updating or reinstalling keeps them.

---

## Getting around

Every menu and screen in the game works the same way.

A screen is split into parts. Tab and Shift+Tab move between the parts, and the arrow keys move around inside one. Past the last part, Tab goes back to the first. Within a part, the arrows stop at the ends.

- Tab / Shift+Tab: Next and previous part of the screen
- Arrows: Move within a part
- Home/End: First and last item. In a grid, the top and bottom of the column.
- Enter: Press a button, flip a switch, pick a choice, pick up or place a card or perk
- Escape: Back, or close. It presses the screen's own Back or Close button where there is one.
- Space: Read the details of what you are on
- F2: Hear what it looks like
- Shift+F2: Hear what the picture behind the screen looks like, where there is one
- G: Go to the screen's grid. Press it again for the next grid, where a screen has two.
- Delete: Take a perk off the perk board, or a card out of the Joker's deck
- Backspace: A second action, where a control has one. Only the mod's settings use it.
- F1: Repeat the game's last tutorial box
- Ctrl+Up/Down (Cmd+Up/Down on the Mac): Jump between the sections of a long text, such as the credits

On a slider, or a control with arrows on either side such as a king's difficulty, Left and Right change the value instead of moving.

Each control is read with its name, its kind (button, toggle, slider), its value, its short description, and where it is in its list, such as "3 of 9". You can turn any of these off; see Settings.

For anyone watching, the game shows where you are: the control lights up, a card is shown large, a plot is highlighted as if the mouse rested on it, and the list scrolls to it.

### Grids

The kingdom, the perk board, the merchant's wares and a few other screens are grids. Entering one says its name and "grid", and each cell is read with its column and its row, such as "2, 3". Column 1, row 1 is the bottom left. The arrows move along rows and columns, and skip gaps to the next cell in that direction.

### Details

Space opens the details of what you are on, as a list of lines: a card's type, description and stats, a plot's stats, a perk or a decree. Up and Down move through the lines, and Escape closes it.

When the text names other cards, they are listed at the end as links. Enter or Space on one opens that card's details, and Escape goes back one step.

### Groups

The mod's settings and the game's options are trees of groups. A group starts closed. Right opens it, and Right again goes into it. Left goes back up to the group, and Left again closes it.

### Text fields

The multiplayer nickname and backup code are text fields. Enter starts typing, each letter is spoken as you type, and Enter again finishes.

---

## Keys That Work Everywhere

- Question mark (Shift+Slash): The keys that work right now, one per line: the screen's own keys first, then moving around, then the keys that work everywhere. Escape closes it.
- Ctrl+M: The mod menu, with the settings. Ctrl+M again, or Escape, closes it. It is Ctrl on the Mac too.

While the mod menu is open, the game's own keys don't reach the game behind it.

---

## Menus

### Main menu

The game shows one panel of buttons at a time: Start, Options, Extras and Quit, then Start's Continue, Single Player, Quests and Multiplayer, and so on. Escape goes back a panel. A second part holds the Discord and bug report buttons and the game's version.

Quests and Multiplayer stay in the list while they are locked, read as disabled, and their description says how to unlock them. Multiplayer unlocks after three runs.

Shift+F2 describes the menu's backdrop: a small kingdom on the land of the king you last played.

### Options

A group per section of the game's options. Left and Right move a slider, Enter flips a switch, and Enter on a list of choices opens them. The buttons are in the second part. Escape applies the options and goes back, as the game's own Back does.

### Compendium

In Extras. The first part is the kings: moving onto one shows its cards. The second part is that king's cards. Space or Enter on a card opens its details with its stats. Cards the game keeps hidden read as "Hidden card".

### Achievements

In Extras. Each achievement reads its name, whether it is unlocked, and its description.

---

## Choosing a King

The king select screen is a row of kings. Moving onto one turns the carousel to it, and Enter opens its page. A locked king says how to unlock it, with your progress. The second part has Random king and Back to Menu.

### A king's page

1. Play, the difficulty, and Perks. Left and Right change the difficulty. A difficulty you have won with this king says "won".
2. The king's level and its progress, and its story.
3. Cards: the king's nine cards. Space or Enter opens one with its stats.
4. Previous king, Next king and Back.

If you press Play with perks unlocked but none on your board, the game asks whether you want to go to the perks first.

### Perks

The perks screen has a board and a hand of perks.

1. Perk board: a grid of the slots you have unlocked. Each slot reads its perk and level, or Empty.
2. Your perks: the perks you own.
3. The category, when the game pages your perks. Left and Right change it.
4. Loadouts: three saved boards. Enter loads one.
5. Reset and Back.

To put a perk on the board, press Enter on it in Your perks. You are taken to the board. Press Enter on a slot to place it there. On a slot that already holds a perk, a perk from your hand replaces it, and a perk from another slot swaps with it. Enter on a perk on the board picks it up, to move it. Escape puts a held perk back.

- Delete: Take the perk off the slot you are on
- H: Go to Your perks

### The Joker

The Joker plays with a deck you build. Its page has:

- Cards: the deck, a grid of three by three. The base card goes in the top left slot, 1, 3, and the other slots stay locked until it is in.
- The cards you can add. First choose a base card, then the rest. When the game pages them by king, Left and Right on the first line change the king.
- Perks, Conditions and Play, once the deck is full.
- Loadouts: three saved decks.
- Previous king and Next king, Reset and Back.

Enter on a card picks it up and takes you to the first slot it can go in. Enter on a slot places it. Delete takes a card out of the deck.

Conditions is a list of groups for the run's rules: difficulty, gold, rerolls and lives; which events happen; each king at peace, at war or banished; and which kings' decrees can appear.

---

## Starting a Run

If your king has the Banisher perk, you first choose the enemy kings to banish. Enter on a king banishes it, and the mod says how many picks are left.

Then the game shows the year and your enemies. The mod reads them as they appear. Any key moves on: the first shows the enemies at once, the next starts the run.

---

## The Kingdom

This is where a run happens. Tab goes through these parts, and a part is there only while the game shows it:

1. The offer you hid with View Base (see Between the Years)
2. Battle, during a battle
3. Kingdom: the grid of plots
4. Hand: your cards, then the Pit
5. The Expansion Tower, when it stands beside the kingdom
6. Timeline: the enemy king's reroll and the years
7. Kings, in multiplayer
8. Gold, lives, and the decrees you have

Keys on this screen:

- H: Your hand, on the card you were last on
- P: The Pit
- G: The kingdom
- T: The timeline
- S: Gold, lives and decrees
- Backquote: Pause, which opens the pause menu
- 1, 2, 3: Normal, fast and fastest speed
- 4: Auto attack on or off

Escape puts back a card you are holding. Otherwise it opens the pause menu.

### The kingdom grid

The kingdom is drawn as a diamond. The grid follows the game's own plot coordinates, which run along the diamond's edges: columns go from its left corner towards its bottom corner, and rows from its left corner towards its top corner. So 1, 1 is the left corner of the diamond.

The full kingdom is five by five, and a plot keeps its coordinates as you unlock more. You start with the nine plots in columns 2 to 4 and rows 2 to 4. Plots you have not bought are in the grid too, read as "Locked".

Each plot reads its card, or Empty, then its level and its units. After a battle, it also says how much damage it dealt. When a blessing or disaster will strike it, it says so, with the year.

- Space: The plot's stats, as the game's popup shows them. While you hold a card, each stat shows what the card would change it to.
- F2: The building or units on the plot, or the ground on an empty one
- Shift+F2: The land your kingdom stands on

### Adjacent plots

Two plots are adjacent when they share an edge: one step along a row or a column. Diagonals do not count, so a plot has at most four adjacent plots. On the grid, the plot one arrow press away is adjacent.

Many cards act only on adjacent plots. A Forest adds health to them, a Blacksmith adds damage, a Farm adds units, and a Raptor or Boar can be ridden by an adjacent troop. The one exception is the Distillery decree, which makes Cauldrons affect diagonal plots as well.

### Playing a card

1. Press Enter on a card in your hand. You hear "Picked up", and you are taken to the plot you were last on.
2. Move to a plot and press Enter. You hear "Placed", or "can't place here" if the card can't go there. While you hold a card, plots it can't go on say so as you move.
3. Escape puts the card back in your hand.

When you place a card on an empty plot, you hear the plot with its new card, level and units. When you place one on a plot that already has a card, such as an upgrade, an enchantment or a boost, you hear only what changed: first the changes the game shows floating over the plots, such as "+20% Damage", with the plot's card first when it is another plot; then any enchantment the plot gains; and when the game shows nothing, the lines of the plot's stats that changed, such as "Level 2".

To get rid of a card, pick it up, press P to go to the Pit, and press Enter.

When two cards are left in your hand, the year's battle starts.

### The Expansion Tower

When the tower rises, the game's message about it is read. The tower is a switch for expansion mode. In expansion mode, each locked plot says its price, and whether you can afford it, and Enter buys it.

### Timeline

The first line is the reroll for the next enemy king, with its price. Enter rerolls him, and the mod reads the new king. Then the year, and each year of the timeline with its event, marked past or this year. A year with a blessing or disaster says which plots it will strike.

### Gold, lives and decrees

Gold and lives, then the decrees you have, each with its description. Space on a decree reads it in full, with links to the cards it names.

### What you hear during a year

- Gold as it changes, such as "+5 Gold, 42", and your lives when they change.
- "Max Cards" when your hand is full.
- The game's warnings before a year, such as a final assault or rising chaos, and a blessing coming next year.
- A blessing, disaster or cataclysm when it strikes.

Many cards act on their own as a battle begins or a year ends: a Farm adds units, a Temple boosts its neighbours. When they have finished, you hear one line, plot by plot, such as "Vault: +9 Gold. Paladin: RECRUIT!, +2% Stats Boost. Archer, Soldier: +2% Hits/Second, Damage (3x)." To keep it short:

- Numbers of the same kind on one plot are added up. Any other change heard more than once on a plot is followed by how many times it happened, such as "RECRUIT! (3x)".
- When health, damage, hits per second and move speed all rise by the same percent, you hear the game's "Stats Boost" instead.
- Changes by the same number that happened equally often are read together, with the number and the count said once.
- Plots with exactly the same changes are named together.

When the last card you play starts the battle, you first hear what the card itself changed, then this line.

---

## Battles

A battle is an automatic fight between your troops and one enemy king's army. During it you control only your base's attack and the game's speed. Everything else comes from what you built beforehand.

When it starts, you hear "Battle Start", then the enemy's army once it arrives, and you are taken to the Battle part of the screen. It holds your base attack and its charge, your army and the enemy's with how many units are left, and the health of any champion.

- Right Bracket / Left Bracket: Choose a group of enemies to aim at. The largest groups come first, favouring those nearest your base. Each is read with its units.
- Backslash: Fire the base attack at the chosen group, or at the best one if you chose none. Enter on the base attack does the same.
- 4: Auto attack, where the game aims and fires for you

During the fight you hear the losses on both sides as they happen, such as "You lost 2 Wolves, 12 left", "Base attack ready" when it has charged, and what each shot killed and hit. At the end you hear the final count on both sides.

### How a battle works

Your troops leave their plots and march out between the enemy and your kingdom. They form one block, sorted by unit type rather than by where their plots are: melee units at the front, the strongest nearest the enemy, and ranged units behind them, the weakest at the very back. The enemy lines up the same way. Buildings and towers do not march; they act from their plots. The fighting starts once both sides are in place, or after 4 seconds.

Each unit picks a target, walks towards it until it is in range, and attacks until the target dies. Most units go for the nearest enemy and prefer enemy melee units, so the front lines meet and ranged units shoot at the front. Some break that rule:

- The Thief and the Elf target a random enemy ranged unit, so they hit the archers and casters at the back.
- The Raptor charges once at the start, straight through the enemy army, hitting every enemy it runs through.
- Towers shoot the enemy nearest your base.

Your base attack charges up, and you fire it at a group of enemies. What it does depends on your king's base. The King of Nothing's castle throws a stone that lands after about a second and damages everything in a circle. The Bastion damages enemies in a circle and sends the survivors back to where the enemy army first formed up.

You win when every enemy is dead: you get gold, then pick one of three cards. Once all your troops are dead, the enemies left walk straight to your base. Your towers and base attack can still kill them on the way. If one reaches your base, you lose a life and the battle is lost. Losing all your lives ends the run.

Since troops are sorted by type in battle, a plot's place in the kingdom does not change where its units fight. What placement changes is which cards are adjacent, and so which cards boost each other.

---

## Between the Years

After a battle, and at some years, the game offers you a choice. Each of these screens reads its title as it opens. Most have a reroll button with its price, which reads the new offer, and end with your gold.

- Loot: "Battle Won, Pick Your Loot" or "Battle Lost, Pick Your Spoil". Enter on a card takes it.
- Merchant: a grid of cards for sale, each with its price. Enter buys one. You can reroll the merchant for a new store, or the stock for new cards from this store. Escape leaves.
- Royal decree: Enter on a decree takes it. The decrees you already have come after the buttons.
- Prophet: the prophet's words, then Continue. Then the blessing, with the plots it will strike, and Accept or reroll.
- Diplomat: the diplomat's words, then Continue. Then choose a king to make peace with, wage war against or eliminate. Space on a king opens it in the compendium. A third part lists every king, with "War" on those at war with you.

View Base, the eye button, hides the offer so you can look at your kingdom. While it is hidden, the first part of the kingdom screen is the offer's name: Enter on it, or Escape, brings the offer back. Your cards can be read but not played until you choose.

---

## The Pause Menu

Escape on the kingdom, or Backquote, opens it. The first part has Resume, Perks, Compendium, Options, Forfeit current battle during a battle, Quit, and Missions in multiplayer. The second part lists your enemies; Enter opens one in the compendium. The third part is the time played. Escape resumes.

Quit leads to End run, Quick Restart, Retry Quest in a quest, Save and quit, and Back. Questions that end a run or a battle start on No.

## The End of a Run

The result is read, and any key moves on. Then your reign's stats, with any new records, and the king's level. After that come the pages for anything you unlocked, then the choice of what to do next. Each page is read as it appears, and you are taken to its buttons.

---

## Quests

Quests is a tree with a group per king, holding that king's quests, and the daily quest first when it is open. Each quest says whether you have won it. Enter opens its page, with Play and Close, the king, the story, the conditions and the enemies. The second part of the map has your progress, the quest difficulty (Knight, King or Chaos) and Back.

The daily quest's page also lists its cards, its starting decrees and its enemies, and when the next one comes.

---

## Multiplayer

The first time, you create a profile with a nickname, or log in with a backup code. The game's errors, such as a nickname already in use, are read as they appear.

The hub has three parts:

1. King Selection: the king (Left and Right change it), Customize, Casual Mode, Play and Back.
2. 9 Kings Profile: your name and stars, your rank and rank points, medals, the shop and your backup code.
3. Season: the time left, Season Cards, Rankings and Missions.

- Customize: Left and Right change your king's head, eyes, mouth, background and victory track. F2 describes each.
- Missions: up to three daily missions with their rewards. Right on a mission reaches its reroll.
- Rankings: the season, kingly and country rankings as tabs. Enter on a player opens their details.
- Season Cards: the season's cards and decrees, as grids.

Play goes to your perks, which work as in single player, with Play to start.

During a run, the Kings part of the kingdom screen lists the other players with their king, year, lives, and whether they are at war with you or defeated. Enter shows a player's kingdom, and Escape comes back. You hear when a player is defeated. At the end, the results list every player in finishing order, with your rewards read as they appear.

---

## Pictures

F2 describes the picture of what you are on:

- cards, kings' cards and faces, decrees, perks, blessings and achievements: their pictures and icons;
- a plot with something on it: the building or the units as they stand there, at their level;
- an empty plot: the ground of your kingdom;
- a multiplayer king's face, or a part of it on the customize page;
- a quest's castle on the quest map, or its page: the quest's picture; the enemy kings on a quest page: their faces.

Units are drawn in shades, and the game colors them with their king's color, so their descriptions give light and dark rather than colors.

Shift+F2 describes the picture behind the screen: the main menu's backdrop, the scene behind the king select screen, your kingdom's land, or a quest page's picture.

The intro video is described as it plays. Any key skips it.

---

## Settings

Ctrl+M opens the mod menu, and Settings opens the settings. Three tabs come first, then the chosen tab's settings, then a button to reset that tab and one to reset everything. Settings are saved as soon as you change them, in the `NineKingsAccess` folder beside the game's saves: `~/Library/Application Support/SadSocket/9Kings` on the Mac, `%USERPROFILE%\AppData\LocalLow\SadSocket\9Kings` on Windows.

### Input

The keys, in groups: General, Menus, Battle, Kingdom and Perks. Enter on a key sets a new one in place of the old. Backspace offers Add binding, to give it a second key, and Clear bindings. If the new key is already used in the same group, it moves to the action you are setting, and the mod says so.

### Speech

Voice is set to Automatic, which uses your screen reader, or your system's voice when no screen reader is running. Enter on Voice lists the others by kind. A voice that can change its rate, pitch and volume shows sliders for them.

### UI

Announcements has Verbosity, with three presets: Verbose, the default, reads everything; Standard leaves out positions such as "3 of 9"; Concise also leaves out the kind of control and its description. Below it, each part of what is read can be turned on or off: label, role, value, tooltip, position, and a grid's coordinates. Per-element overrides set these for one kind of control, such as only buttons.

---

## Languages

The mod speaks the language you choose in the game's options. Its own words and the picture descriptions are in all 30 of the game's languages: Bulgarian, Simplified Chinese, Traditional Chinese, Czech, Danish, Dutch, English, Filipino, Finnish, French, German, Greek, Hungarian, Indonesian, Italian, Japanese, Korean, Malay, Norwegian, Polish, Brazilian Portuguese, European Portuguese, Romanian, Russian, Slovak, Spanish, Latin American Spanish, Swedish, Turkish and Ukrainian.

---

## Reporting a problem

Open an issue at https://github.com/rashadnaqeeb/9kings-access/issues. Say what you did, what you heard, and what you expected. Attach `BepInEx/LogOutput.log` from the game folder, copied before you start the game again.

## License

MIT. The mod also contains other software, each under its own license; see `THIRD-PARTY-NOTICES.md`. In a release, the licenses are in `BepInEx/plugins/NineKingsAccess/licenses`.
