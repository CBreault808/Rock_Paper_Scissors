#!/bin/bash

# --- COLOR DEFINITIONS ---
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
NC='\033[0m'  # No Color (Reset)

# --- MOVE-SPECIFIC TRASH TALK ARRAYS ---
# Computer Loses (Player Wins)
WIN_ROCK_INSULTS=("Lucky guess. You crushed me, but you're still a tool." "Heavy hitter, huh? Don't let it go to your head.")
WIN_PAPER_INSULTS=("Paper? Creative. Did you graduate from origami school?" "Oh look, you covered me. Thrilling.")
WIN_SCISSORS_INSULTS=("That victory doesn't make you sharp." "Fine, you snipped me. Want a gold star?")

# Computer Wins (Player Loses)
LOSS_ROCK_INSULTS=("My rock absolutely pulverized you." "Nothing beats solid rock. Total demolition.")
LOSS_PAPER_INSULTS=("Suffocated by paper. How embarrassing." "You just got wrapped up and thrown away.")
LOSS_SCISSORS_INSULTS=("Sliced and diced. You never stood a chance." "Running with scissors? Clearly you can't even play with them.")

# Ties
TIE_ROCK_INSULTS=("Two rocks hitting each other. Just like our brains right now." "Rock on rock. Riveting gameplay.")
TIE_PAPER_INSULTS=("A double paper trail. Are we doing taxes or playing a game?" "Two papers. Are we starting a library?")
TIE_SCISSORS_INSULTS=("Scissor me timbers. Try something else." "Don't cross blades with me.")

# --- SECRET MODE TRASH TALK ARRAYS ---
# Computer Loses (Player Wins) 
WIN_LIZARD_INSULTS=("Your lizard just made a snack out of me." "Cold-blooded victory!")
WIN_SPOCK_INSULTS=("I appear to have miscalculated your capacity for sheer, blind luck." "Logic dictates that I just got outplayed.")

# Computer Wins (Player Loses)
LOSS_LIZARD_INSULTS=("You just got outsmarted by a reptile." "Venomous defeat. How embarrassing.")
LOSS_SPOCK_INSULTS=("Highly illogical move on your part." "Fascinating... how badly you just lost.")

# Ties
TIE_LIZARD_INSULTS=("Two lizards staring at each other. Riveting." "Twin reptiles.")
TIE_SPOCK_INSULTS=("A mind meld! It's a tie." "Two Spocks? That violates the laws of physics.")


# --- Initialize scores ---
player_score=0
computer_score=0

# --- Initialize Stats ---
total_games=0
ties_count=0

# --- Game Mode Flag ---
secret_mode=false

# --- Array to map numbers to choices/emojis ---
choices=("" "🪨  Rock" "📄  Paper" "✂️  Scissors" "🦎  Lizard" "🖖  Spock")

# --- Clear screen and display welcome message ---
clear
echo "========================================"
echo "      🪨📄✂️ BASH BATTLE! ✂️📄🪨"
echo "========================================"
echo "Welcome to the ultimate showdown!"
echo ""

# --- MAIN GAME LOOP ---
while true; do
    echo "Choose your weapon!"
    echo "1) Rock"
    echo "2) Paper"
    echo "3) Scissors"
    if [[ "$secret_mode" == true ]]; then
        echo "4) Lizard"
        echo "5) Spock"
    fi
    echo "Q) Quit"
    echo ""
    
    # Read user input
    read -r -p "Your choice: " user_input
    echo ""

    # Check for quit option (handles both uppercase and lowercase)
    if [[ "$user_input" == "Q" || "$user_input" == "q" ]]; then
        break
    fi

    # Secret Mode Toggle (42)
    if [[ "$user_input" == 42 ]]; then
        if [[ "$secret_mode" == false ]]; then
            secret_mode=true
            echo "SECRET MODE ACTIVATED: Lizard and Spock unlocked!"
        else
            secret_mode=false
            echo "STANDARD MODE RESTORED: Back to Rock, Paper, Scissors."
        fi
        echo "----------------------------------------"
        continue
    fi

    # Set max choices based on game mode and validate input
    if [[ "$secret_mode" == true ]]; then
        max_choice=5
        if [[ "$user_input" != [1-5] ]]; then
            echo "❌ Invalid choice! Please select 1, 2, 3, 4, 5, or Q."
            echo "----------------------------------------"
            continue
        fi
    else
        max_choice=3
        if [[ "$user_input" != [1-3] ]]; then
            echo "❌ Invalid choice! Please select 1, 2, 3, or Q."
            echo "----------------------------------------"
            continue
        fi
    fi

    # Generate random computer choice (1-3 in standard mode, 1-5 in secret mode)
    comp_choice=$(( (RANDOM % max_choice) + 1 ))

    # Begins tracking total number of games
    ((total_games++))

    # Display choices
    echo "You chose: ${choices[$user_input]}"
    echo "Computer chose: ${choices[$comp_choice]}"
    echo ""

    # --- CORE GAME LOGIC ---
    
    # 1. TIE SCENARIOS
    if [[ "$user_input" -eq "$comp_choice" ]]; then
        ((ties_count++))
        case "$comp_choice" in
            1) TAUNT=${TIE_ROCK_INSULTS[$RANDOM % ${#TIE_ROCK_INSULTS[@]}]} ;;
            2) TAUNT=${TIE_PAPER_INSULTS[$RANDOM % ${#TIE_PAPER_INSULTS[@]}]} ;;
            3) TAUNT=${TIE_SCISSORS_INSULTS[$RANDOM % ${#TIE_SCISSORS_INSULTS[@]}]} ;;
            4) TAUNT=${TIE_LIZARD_INSULTS[$RANDOM % ${#TIE_LIZARD_INSULTS[@]}]} ;;
            5) TAUNT=${TIE_SPOCK_INSULTS[$RANDOM % ${#TIE_SPOCK_INSULTS[@]}]} ;;
        esac
        echo -e "${YELLOW}🤝 IT'S A TIE! $TAUNT${NC}"
    
    # 2. PLAYER WINS (All 10 winning pairs: user-comp)
    elif [[ "$user_input-$comp_choice" == @(1-3|1-4|2-1|2-5|3-2|3-4|4-2|4-5|5-3|5-1) ]]; then
        case "$user_input-$comp_choice" in
            1-3) ACTION="ROCK CRUSHES SCISSORS!"; INSULT=${WIN_ROCK_INSULTS[$RANDOM % ${#WIN_ROCK_INSULTS[@]}]} ;;
            1-4) ACTION="ROCK CRUSHES LIZARD!";   INSULT=${WIN_ROCK_INSULTS[$RANDOM % ${#WIN_ROCK_INSULTS[@]}]} ;;
            2-1) ACTION="PAPER COVERS ROCK!";     INSULT=${WIN_PAPER_INSULTS[$RANDOM % ${#WIN_PAPER_INSULTS[@]}]} ;;
            2-5) ACTION="PAPER DISPROVES SPOCK!"; INSULT=${WIN_PAPER_INSULTS[$RANDOM % ${#WIN_PAPER_INSULTS[@]}]} ;;
            3-2) ACTION="SCISSORS CUT PAPER!";   INSULT=${WIN_SCISSORS_INSULTS[$RANDOM % ${#WIN_SCISSORS_INSULTS[@]}]} ;;
            3-4) ACTION="SCISSORS DECAPITATE LIZARD!"; INSULT=${WIN_SCISSORS_INSULTS[$RANDOM % ${#WIN_SCISSORS_INSULTS[@]}]} ;;
            4-2) ACTION="LIZARD EATS PAPER!";     INSULT=${WIN_LIZARD_INSULTS[$RANDOM % ${#WIN_LIZARD_INSULTS[@]}]} ;;
            4-5) ACTION="LIZARD POISONS SPOCK!";  INSULT=${WIN_LIZARD_INSULTS[$RANDOM % ${#WIN_LIZARD_INSULTS[@]}]} ;;
            5-3) ACTION="SPOCK SMASHES SCISSORS!"; INSULT=${WIN_SPOCK_INSULTS[$RANDOM % ${#WIN_SPOCK_INSULTS[@]}]} ;;
            5-1) ACTION="SPOCK VAPORIZES ROCK!";  INSULT=${WIN_SPOCK_INSULTS[$RANDOM % ${#WIN_SPOCK_INSULTS[@]}]} ;;
        esac
        echo "💥 $ACTION"
        echo -e "${GREEN}🏆 YOU WIN! $INSULT${NC}"
        ((player_score++))

    # 3. COMPUTER WINS (Everything else, checked as comp-user)
    else
        case "$comp_choice-$user_input" in
            1-3) ACTION="ROCK CRUSHES SCISSORS!"; INSULT=${LOSS_ROCK_INSULTS[$RANDOM % ${#LOSS_ROCK_INSULTS[@]}]} ;;
            1-4) ACTION="ROCK CRUSHES LIZARD!";   INSULT=${LOSS_ROCK_INSULTS[$RANDOM % ${#LOSS_ROCK_INSULTS[@]}]} ;;
            2-1) ACTION="PAPER COVERS ROCK!";     INSULT=${LOSS_PAPER_INSULTS[$RANDOM % ${#LOSS_PAPER_INSULTS[@]}]} ;;
            2-5) ACTION="PAPER DISPROVES SPOCK!"; INSULT=${LOSS_PAPER_INSULTS[$RANDOM % ${#LOSS_PAPER_INSULTS[@]}]} ;;
            3-2) ACTION="SCISSORS CUT PAPER!";   INSULT=${LOSS_SCISSORS_INSULTS[$RANDOM % ${#LOSS_SCISSORS_INSULTS[@]}]} ;;
            3-4) ACTION="SCISSORS DECAPITATE LIZARD!"; INSULT=${LOSS_SCISSORS_INSULTS[$RANDOM % ${#LOSS_SCISSORS_INSULTS[@]}]} ;;
            4-2) ACTION="LIZARD EATS PAPER!";     INSULT=${LOSS_LIZARD_INSULTS[$RANDOM % ${#LOSS_LIZARD_INSULTS[@]}]} ;;
            4-5) ACTION="LIZARD POISONS SPOCK!";  INSULT=${LOSS_LIZARD_INSULTS[$RANDOM % ${#LOSS_LIZARD_INSULTS[@]}]} ;;
            5-3) ACTION="SPOCK SMASHES SCISSORS!"; INSULT=${LOSS_SPOCK_INSULTS[$RANDOM % ${#LOSS_SPOCK_INSULTS[@]}]} ;;
            5-1) ACTION="SPOCK VAPORIZES ROCK!";  INSULT=${LOSS_SPOCK_INSULTS[$RANDOM % ${#LOSS_SPOCK_INSULTS[@]}]} ;;
        esac
        echo "💥 $ACTION"
        echo -e "${RED}💻 COMPUTER WINS! $INSULT${NC}"
        ((computer_score++))
    fi

    # Display current score
    echo ""
    echo "Score:"
    echo "You: $player_score"
    echo "Computer: $computer_score"
    echo "----------------------------------------"
    echo "Play again?"
    echo ""
done

# --- GAME OVER / EXIT SECTION ---
clear
echo "========================================"
echo "              GAME OVER                "
echo "========================================"
echo "Thanks for playing!"
echo ""
echo "🏆 You: $player_score  |  💻 Computer: $computer_score  |  🤝 Ties: $ties_count"
echo "Total Games Played: $total_games"

# Calculate win percentage using awk since Bash only supports integer math
if [[ "$total_games" -gt 0 ]]; then
    win_percentage=$(awk "BEGIN {print ($player_score / $total_games) * 100}")
    printf "Win Percentage: %.2f%%\n" "$win_percentage"
else
    echo "Win Percentage: 0.00%"
fi
echo "========================================"
