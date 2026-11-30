-- rollUntilSix.hs
import System.Random
-- may need to install, e.g.: cabal install --lib random 

--
-- Keeps rolling a 6-sided die unti a 6 is rolled.
--

main :: IO ()
main = do
    putStrLn "Rolling until we get a 6 ..."
    rollUntilSix 1

--
-- The input int is the counter: it should be initially called with 1.
--
rollUntilSix :: Int -> IO ()
rollUntilSix n = do
    roll <- randomRIO (1, 6 :: Int)
    putStrLn ("You rolled a " ++ show roll)
    if roll == 6
    then putStrLn ("Got a 6 after " ++ show n ++ " rolls.")
    else rollUntilSix (n + 1)
