# How to play it

## What you have

| | |
|---|---|
| Time | 1.25 for each Klimzon |
| Bases | One for every twelve Klimzons, plus one |
| Energy and shield | 9,000 and 9,000 |
| Torpedoes | 20 |
| Crew | 430 |

Energy and shield **come from the same purse**: at every order they are added up and shared out again. To begin with, half and half.

## Warp

With T quadrants and speed S:

- It uses **1/S of time**, whatever the distance.
- It uses **128 x T x S** of energy.
- It heats the engine by **6.4 x T x S degrees**. Above 300 it won't start, and it cools by 10 degrees per unit of time.

Going fast is expensive. **At speed 1** you have time to spare: our game ended with more than half of it left.

The galaxy wraps round: leave by one side and you come in by the other.

## The fight

- Each Klimzon has **from 999 to 4,000** of energy, more often little than a lot. One in fifty has a good deal more, and the computer won't tell you how much.
- They fire in turn, and each shot costs them the energy it uses: **from a quarter to a tenth of their own**. They are dangerous at the start.
- **The phaser**: set the power to "what the strongest one has, times the number of Klimzons". They all fall at once.
- **Ramming** one destroys it for certain, and the shield loses exactly the energy it had.
- With the shield at zero, each blow kills up to twenty of the crew and nearly always breaks something.

## Where to get energy

- **Docking at a base** fills everything, cools the engines and **uses the base up**.
- **A star** gives 64 per unit of time. With six in the quadrant, 384.
- **A torpedo** can be swapped for 500.

## A game

With thirty Klimzons, our program won in **31 steps**: twelve fights, three bases used and **not one casualty**. At the end it had 19.7 of time left, out of 37.5. It cheats in one thing: it looks in memory to see which quadrants have Klimzons, without spending time on the long sensor.

In another game it lost with a single Klimzon left to destroy, having run out of bases and energy.

## The score

Ten per crew member, a hundred per Klimzon destroyed, minus 4,300. If you win, also **10,000 for each base left** and ten per unit of time. What really scores is winning without docking.
