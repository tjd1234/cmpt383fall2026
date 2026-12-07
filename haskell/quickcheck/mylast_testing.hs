-- mylast_testing.hs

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

mylast_good1 :: [a] -> a
mylast_good1 []     = error "empty list"
mylast_good1 [x]    = x
mylast_good1 (_:xs) = mylast_good1 xs

mylast_good2 :: [a] -> a
mylast_good2 []  = error "empty list"
mylast_good2 lst = head (drop (n-1) lst)
                   where n = length lst

mylast_good3 :: [a] -> a
mylast_good3 []  = error "empty list"
mylast_good3 lst = head (reverse lst)

mylast_bad1 :: [a] -> a
mylast_bad1 xs = head xs  -- should be head (reverse xs)

mylast_bad2 :: [a] -> a
mylast_bad2 [] = error "empty list"
mylast_bad2 xs = xs !! (length xs)  -- should be length xs - 1


mylast = mylast_good1

-- bad property: it assumes a and b are not empty, but a list could be empty
prop_mylast1_bad :: [Int] -> [Int] -> Bool
prop_mylast1_bad a b = mylast (a ++ b) == mylast b

-- good property: does not allow b to be empty; note return type is Property,
-- not Bool, and ===> is used instead of == to indicate that the property is
-- conditional; tests where b is empty are discarded
prop_mylast1 :: [Int] -> [Int] -> Property
prop_mylast1 a b = b /= [] ==> mylast (a ++ b) == mylast b

-- good property: the type NonEmptyList Int is never empty
prop_mylast1b :: NonEmptyList Int -> NonEmptyList Int -> Bool
prop_mylast1b (NonEmpty a) (NonEmpty b) = mylast (a ++ b) == mylast b

-- empty lists values are discarded
prop_mylast2 :: [Int] -> Property
prop_mylast2 a = a /= [] ==> mylast (reverse a) == head a

prop_mylast2b :: NonEmptyList Int -> Bool
prop_mylast2b (NonEmpty a) = mylast (reverse a) == head a

-- you can replace inc with any other Int -> Int function
prop_mylast3 :: NonEmptyList Int -> Bool
prop_mylast3 (NonEmpty a) = mylast (map inc a) == inc (mylast a)
                            where inc n = n + 1 

runTests :: IO ()
runTests = do
    quickCheck prop_mylast1
    quickCheck prop_mylast1b
    quickCheck prop_mylast2
    quickCheck prop_mylast2b
    quickCheck prop_mylast3
  