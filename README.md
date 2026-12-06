# Rock Paper Scissors

**Author:** Christopher Breault  |  **Script:** `rps.sh`

## Getting Started

To make the script executable in a Linux shell:

```bash
chmod +x rps.sh
./rps.sh
```

## Overview

The program welcomes the user to a Bash Battle and prompts them to choose between **Rock (`1`)**, **Paper (`2`)**, or **Scissors (`3`)**, or enter **`Q`** to quit. The computer randomly generates its own selection, and the winner is determined using classic rules:


* **Rock** beats Scissors
* **Scissors** beat Paper
* **Paper** beats Rock
* **Same choice** = Tie

## Features

* **Color-Coded Outcomes:** Round results are highlighted using ANSI colors (**Green** = Win, **Yellow** = Tie, **Red** = Loss).
* **Trash-Talking Opponent:** Dynamic, move-specific insults tailored to the exact matchup and outcome.
* **End-of-Game Statistics:** Tracks total games played, wins, losses, ties, and overall win percentage (calculated via `awk`).


## Secret Mode 

Entering **`42`** at the weapon selection prompt toggles **Secret Mode** mode on or off, unlocking options `4` (Lizard) and `5` (Spock) along with custom matchup insults.

Additional rules in Secret Mode:

* **Lizard** beats Paper and Spock (loses to Rock and Scissors)
* **Spock** beats Scissors and Rock (loses to Paper and Lizard)




