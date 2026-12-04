-- quicksort_testing.hs

--
-- To get quickcheck, you need to install the Haskell Platform, which includes
-- the Cabal package manager. Then you can install quickcheck with:
--
-- $ cabal install --lib QuickCheck
--
-- To run all tests, type runTests in the ghci interpreter:
--
-- > runTests
--

import Test.QuickCheck

quicksortGood :: Ord a => [a] -> [a]
quicksortGood [] = []
quicksortGood (pivot:rest) = (quicksortGood smalls) ++ [pivot] ++ (quicksortGood bigs)
                              where smalls = filter (<=pivot) rest
                                    bigs   = filter (>pivot) rest

quicksortBuggy :: Ord a => [a] -> [a]
quicksortBuggy [] = []
quicksortBuggy (pivot:rest) = (quicksortBuggy smalls) ++ [pivot] ++ (quicksortBuggy bigs)
                              where smalls = filter (<pivot) rest -- BUG: should be (<=pivot)
                                    bigs   = filter (>pivot) rest

-- quickSort is the name of the function the properties will test against
quicksort = quicksortBuggy

--
-- sorting is idempotent
--
-- a function f is idempotent if f (f x) = f x for all x, i.e. applying f twice
-- gives the same result as applying it once
prop_qs1 :: [Int] -> Bool
prop_qs1 lst = quicksort (quicksort lst) == quicksort lst

-- sorting a list, or its reverse, returns the same result
prop_qs2 :: [Int] -> Bool
prop_qs2 lst = quicksort lst == quicksort (reverse lst)

-- sorting [1,2,..n] returns the same list
prop_qs3 :: Int -> Bool
prop_qs3 n = quicksort [1..n] == [1..n]

-- sorting doesn't change the length of a list
prop_qs4 :: [Int] -> Bool
prop_qs4 lst = length lst == length (quicksort lst)

runTests = do
  quickCheck prop_qs1
  quickCheck prop_qs2
  quickCheck prop_qs3
  quickCheck prop_qs4
