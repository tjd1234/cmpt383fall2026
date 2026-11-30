# "Simple" Haskell Programs

Here we show some "simple" programs that would appear at the beginning of a
programming course using a language like Python or C. But they are not so simple
in Haskell!

The problem is that Haskell promises that all functions are pure, i.e. that give
the same input, a function will *always* return the same output (and not have
any other side effects, like modifying global variables).

For example, imagine a Haskell function called `readChar` that reads one
character from the keyboard typed by the user. While it's type could be
`readChar :: Char`, it cannot be pure because the user could type any function,
i.e. it doesn't always return the same input.

Things like I/O and random numbers --- operations that are fundamentally impure
--- present a challenge for Haskell. Most other languages just bite the bullet
in impure functions and allow them. e.g. this is what LISP does. But Haskell has
a very different strategy: it allows impure functions inside special blocks.
Haskell introduces a special type called `IO` explicitly designed for dealing
with impure functions.

The following example programs show some simple and practical programs that
demonstrate these concepts.

- [helloWorld.hs](helloWorld.hs): prints "Hello, World!" to the console
- [greetUser.hs](greetUser.hs): asks the user for their name and greets them
- [repeatName.hs](repeatName.hs): asks the user for their name and number and
  prints it that many times
- [oneRandomRoll.hs](oneRandomRoll.hs): rolls a 6-sided die and prints the result
- [threeRandomRolls.hs](threeRandomRolls.hs): rolls three 6-sided dice and prints
  the results
- [NrandomRolls.hs](NrandomRolls.hs): asks the user for a number of dice to
  roll, rolls them, printing the results
- [rollUntilSix.hs](rollUntilSix.hs): rolls a 6-sided die until a 6 is rolled,
  printing the number of rolls it took
