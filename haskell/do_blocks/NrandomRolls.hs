-- NrandomRolls.hs
import System.Random
-- may need to install, e.g.: cabal install --lib random 

--
-- This program rolls a 6-sided die a number of times specified by the user.
--
-- Note the type of rollDive :: Int -> IO (), i.e. it takes an Int and returns
-- an IO () value. Since it returns an IO () value, it can be called in a do
-- block.
--

main :: IO ()
main = do
    putStr "How many dice would you like to roll? "
    numStr <- getLine
    let n = read numStr :: Int
    rollDice n

rollDice :: Int -> IO ()
rollDice n =
    if n <= 0
        then return ()
        else do
            roll <- randomRIO (1, 6 :: Int)
            putStrLn ("You rolled a " ++ show roll)
            rollDice (n - 1)