-- oneRandomRoll.hs
import System.Random
-- may need to install, e.g.: cabal install --lib random 

--
-- This program simulates rolling a 6-sided die.
--
-- A function that returns a random number is quite impure ... by definition we
-- want it to not always return the same value.
--

main :: IO ()
main = do
    putStrLn "Rolling a 6-sided die ..."
    roll <- randomRIO (1, 6 :: Int)
    putStrLn ("You rolled: " ++ show roll)
