# Mastermind

A command-line implementation of the classic Mastermind code-breaking game, built with Ruby.

## About the Project

Mastermind is a code-breaking game where a player attempts to identify a hidden sequence of four colours within 12 attempts.

This project was built as part of The Odin Project's Ruby curriculum to practise object-oriented programming, classes, methods, arrays, loops, and problem-solving.

## How to Play

When you run the program, you can choose between two game modes:

1. **Guess the Computer's Code:** The computer generates a secret code, and you try to crack it within 12 attempts.
2. **Let the Computer Guess:** You create a secret code, and the computer attempts to figure it out using feedback from each guess.

## Colour Codes

The game uses four colours:

- `R` – Red
- `G` – Green
- `B` – Blue
- `Y` – Yellow

Each code consists of four colours.

## Feedback System

After each guess, the game provides two types of feedback:

- **Exact Matches:** The number of colours in the correct positions.
- **Misplaced Matches:** The number of correct colours in the wrong positions.

The computer uses candidate elimination to narrow down possible secret codes based on previous feedback.

## Requirements

- Ruby installed on your computer.
- A terminal or command-line interface.

## How to Run

1. Clone this repository:

   ```bash
   git clone YOUR_REPOSITORY_URL
   ```

2. Navigate into the project directory:

   ```bash
   cd YOUR_PROJECT_FOLDER
   ```

3. Run the game:

   ```bash
   ruby mastermind.rb
   ```

## Concepts Practised

- Object-oriented programming
- Ruby classes and objects
- Instance variables and methods
- Arrays and hashes
- Loops and conditional statements
- Array iteration and filtering
- Input validation
- Problem-solving and basic game logic

## Author

Built by Yusuf Abdulhadi as part of The Odin Project Ruby curriculum.
