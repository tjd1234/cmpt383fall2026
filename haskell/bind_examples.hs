-- bind_sol.hs

--
-- The bind operator (>>=) is a function that takes a collection-like value (a
-- monad) and a function that returns a collection-like value, and applies the
-- function to the value inside the collection. It has the following type
-- signature:
--
-- (>>=) :: Monad m => m a -> (a -> m b) -> m b
--
-- This is function lets us to chain together computations that produce
-- collection-like values.
--

--
-- It's helpful to look at some concrete examples. Instead if using (>>=), we'll
-- call it bind, and look at a couple of concrete examples.
--

--
-- bind for lists
---
bindlist :: [a] -> (a -> [b]) -> [b]
bindlist xs foldl = concat (map foldl xs)

-- pairs :: [a] -> [b] -> [(a, b)]
-- pairs xs ys = xs >>= \x ->
--                 ys >>= \y ->
--                   [(x, y)]
pairs :: [a] -> [b] -> [(a, b)]
pairs xs ys = bindlist xs 
                 (\x -> bindlist ys 
                    (\y -> [(x, y)]))


pairs' :: [a] -> [b] -> [(a, b)]
pairs' xs ys = do
  x <- xs
  y <- ys
  [(x, y)]

--
-- concat xs appends all the list in xs together, e.g
-- > concat [[1], [2,3,4], [5,6]]
-- [1,2,3,4,5,6]
--
-- E.g.
-- > bindlist [1,2,3] (\x -> [x,x])
-- [1,1,2,2,3,3]
--
-- > bindlist [-4,0,1,-2,3] (\x -> if x < 0 then [] else [x])
-- [0,1,3]
myfilter :: (a -> Bool) -> [a] -> [a]
myfilter p xs = bindlist xs (\x -> if p x then [x] else [])


--
-- > bindmaybe (Just 3) (\x -> Just (2 * x))
-- Just 6
--
-- > bindmaybe Nothing (\x -> Just (2 * x))
-- Nothing
--
-- > bindmaybe (Just 5) (\x -> Just (show x))
-- Just "5"
--
-- i> bindmaybe (Just "cat") (\x -> Just (length x))
-- Just 3
bindmaybe :: Maybe a -> (a -> Maybe b) -> Maybe b
bindmaybe Nothing  _ = Nothing
bindmaybe (Just x) h = h x


addMaybe_basic :: Maybe Int -> Maybe Int -> Maybe Int
addMaybe_basic (Just x) (Just y) = Just (x + y)
addMaybe_basic _        _        = Nothing

-- addMaybe :: Maybe Int -> Maybe Int -> Maybe Int
-- addMaybe mx my = mx >>= \x ->
--                  my >>= \y ->
--                  Just (x + y)

addMaybe :: Maybe Int -> Maybe Int -> Maybe Int
addMaybe mx my = bindmaybe mx (\x -> 
                     bindmaybe my (\y -> 
                        Just (x + y)))

addMaybe' :: Maybe Int -> Maybe Int -> Maybe Int
addMaybe' mx my = do
  x <- mx
  y <- my
  Just (x + y)
