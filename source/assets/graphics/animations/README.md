# Native-resolution animations

## Scene replays

These GIFs use the ares SNES PPU's active 256 × 224 fields with no scaling or overscan. Each replay starts from the original cartridge or a retained save and uses the recorded controller route. Identical fields share one GIF frame. Frame durations are rounded to centiseconds, and source fields with more than 256 colors use GIF palette reduction. The [export index](index.json) records each take's field interval, inputs, save SHA-256, GIF timing and checksum.

| Scene | Animated GIF |
| --- | --- |
| Boot and title | [Card and logo intro](boot-intro.gif), [title portrait and prompt](title.gif) |
| Setup | [Rules menu](rules-menu.gif), [opponent selection](opponent-select.gif) |
| Card table | [Shuffle and deal](card-table-deal.gif), [winning play and scoring](match-victory.gif), [game over](game-over.gif) |
| Matching board 1 | [Entrance](matching-board-1-entrance.gif), [clear](matching-board-1-clear.gif) |
| Matching board 2 | [Entrance](matching-board-2-entrance.gif), [clear](matching-board-2-clear.gif) |
| Matching board 3 | [Entrance](matching-board-3-entrance.gif), [clear](matching-board-3-clear.gif) |
| Match restart | [Return to rules](match-restart.gif) |
| Magic menu | [Reveal](magic-menu.gif), selections [0](magic-menu-choice-0.gif), [1](magic-menu-choice-1.gif), [2](magic-menu-choice-2.gif), [3](magic-menu-choice-3.gif), [4](magic-menu-choice-4.gif), [5](magic-menu-choice-5.gif), [6](magic-menu-choice-6.gif), [7](magic-menu-choice-7.gif) |
| Magic effects | [Single exchange](magic-choice-0.gif), [multiple exchanges](magic-choice-1.gif), [effect 2](magic-choice-2.gif), [effect 3](magic-choice-3.gif), [effect 4 for the player](magic-choice-4.gif), [effect 4 for an opponent](magic-choice-4-opponent.gif) |
| Optional PPU diagnostic | [Copyright warning](optional-ppu-warning.gif) |

The title GIF contains the full 4,256-field loop, verified against the next repeat. Matching scene replays use the three boards cleared during the recorded match.

## Portrait cycles

The cartridge maps each portrait to five sequences through the tables at `$00:CAE5` and `$00:CAFF`. Each GIF repeats the corresponding eight frame slots at one slot per 32 NTSC VBlanks. The source frame addresses and palette pointers are in the export index.

The captured tilemap at VRAM byte offset `$C000` places the first 48 tiles in six columns of eight. The `$0700`-byte packets append a seventh column; they are 56 × 64 pixels. The `$0600`-byte packets are 48 × 64 pixels. The GIFs use the original portrait palette with transparent color index zero.

The player’s BG1 tiles select palette 2 at CGRAM `$20–$2F`. The opponent-selection and card-table captures agree on those colors, which come from ROM offsets `$048040` and `$008540` respectively. Entry zero in the opponent palette table aliases opponent 1.

| Portrait | Sequences |
| --- | --- |
| Player | [1](portrait-00-cycle-1.gif) · [2](portrait-00-cycle-2.gif) · [3](portrait-00-cycle-3.gif) · [4](portrait-00-cycle-4.gif) · [5](portrait-00-cycle-5.gif) |
| 01 | [1](portrait-01-cycle-1.gif) · [2](portrait-01-cycle-2.gif) · [3](portrait-01-cycle-3.gif) · [4](portrait-01-cycle-4.gif) · [5](portrait-01-cycle-5.gif) |
| 02 | [1](portrait-02-cycle-1.gif) · [2](portrait-02-cycle-2.gif) · [3](portrait-02-cycle-3.gif) · [4](portrait-02-cycle-4.gif) · [5](portrait-02-cycle-5.gif) |
| 03 | [1](portrait-03-cycle-1.gif) · [2](portrait-03-cycle-2.gif) · [3](portrait-03-cycle-3.gif) · [4](portrait-03-cycle-4.gif) · [5](portrait-03-cycle-5.gif) |
| 04 | [1](portrait-04-cycle-1.gif) · [2](portrait-04-cycle-2.gif) · [3](portrait-04-cycle-3.gif) · [4](portrait-04-cycle-4.gif) · [5](portrait-04-cycle-5.gif) |
| 05 | [1](portrait-05-cycle-1.gif) · [2](portrait-05-cycle-2.gif) · [3](portrait-05-cycle-3.gif) · [4](portrait-05-cycle-4.gif) · [5](portrait-05-cycle-5.gif) |
| 06 | [1](portrait-06-cycle-1.gif) · [2](portrait-06-cycle-2.gif) · [3](portrait-06-cycle-3.gif) · [4](portrait-06-cycle-4.gif) · [5](portrait-06-cycle-5.gif) |
| 07 | [1](portrait-07-cycle-1.gif) · [2](portrait-07-cycle-2.gif) · [3](portrait-07-cycle-3.gif) · [4](portrait-07-cycle-4.gif) · [5](portrait-07-cycle-5.gif) |
| 08 | [1](portrait-08-cycle-1.gif) · [2](portrait-08-cycle-2.gif) · [3](portrait-08-cycle-3.gif) · [4](portrait-08-cycle-4.gif) · [5](portrait-08-cycle-5.gif) |
| 09 | [1](portrait-09-cycle-1.gif) · [2](portrait-09-cycle-2.gif) · [3](portrait-09-cycle-3.gif) · [4](portrait-09-cycle-4.gif) · [5](portrait-09-cycle-5.gif) |
| 10 | [1](portrait-10-cycle-1.gif) · [2](portrait-10-cycle-2.gif) · [3](portrait-10-cycle-3.gif) · [4](portrait-10-cycle-4.gif) · [5](portrait-10-cycle-5.gif) |
| 11 | [1](portrait-11-cycle-1.gif) · [2](portrait-11-cycle-2.gif) · [3](portrait-11-cycle-3.gif) · [4](portrait-11-cycle-4.gif) · [5](portrait-11-cycle-5.gif) |
| 12 | [1](portrait-12-cycle-1.gif) · [2](portrait-12-cycle-2.gif) · [3](portrait-12-cycle-3.gif) · [4](portrait-12-cycle-4.gif) · [5](portrait-12-cycle-5.gif) |
