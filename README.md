# Number Guessing Game

A PostgreSQL-backed command-line number guessing game written in Bash.

The game generates a random integer between 1 and 1000, prompts the player for guesses, and reports whether each guess is too high or too low. Player information and statistics are stored in PostgreSQL, including:

- Total games played
- Best (fewest guesses) game
- Username-based return visits

## Requirements

- Bash
- PostgreSQL and `psql`
- A PostgreSQL role named `freecodecamp`
- A database named `number_guess`

## Setup

1. Create a PostgreSQL user if it does not already exist:

   ```bash
   sudo -u postgres createuser --createdb freecodecamp
   ```

2. Import the database dump:

   ```bash
   psql -U postgres -f number_guess.sql
   ```

   The dump creates the `number_guess` database and the `users` table. It expects the `freecodecamp` PostgreSQL role to exist.

3. Make the script executable:

   ```bash
   chmod +x number_guess.sh
   ```

4. Run the game:

   ```bash
   ./number_guess.sh
   ```

## How to Play

Enter a username, then guess an integer between 1 and 1000. The game will tell you whether the secret number is higher or lower than your guess.

Example:

```text
Enter your username:
Ada
Welcome, Ada! It looks like this is your first time here.
Guess the secret number between 1 and 1000:
500
It's lower than that, guess again:
250
It's higher than that, guess again:
375
You guessed it in 3 tries. The secret number was 375. Nice job!
```

## Database Schema

The `users` table contains:

| Column | Type | Description |
| --- | --- | --- |
| `user_id` | `integer` | Primary key |
| `username` | `varchar(22)` | Unique player username |
| `games_played` | `integer` | Number of completed games |
| `best_game` | `integer` | Fewest guesses used in a winning game |

## Project Files

- `number_guess.sh` — interactive Bash game
- `number_guess.sql` — PostgreSQL database dump

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE).
