{-# LANGUAGE MultilineStrings #-}

import Control.Monad (foldM)
import Data.HashMap.Strict (HashMap)
import qualified Data.HashMap.Strict as HM
import Data.Maybe (isJust)

parsedInput :: [String]
parsedInput = lines """
  rgbrgbrgbr
  ?rv
  o??v???y
  ??bg?v??
  ??b?????
  ???
  """
  
worksHelper :: Int -> HashMap Int Char -> (Int, Char) -> Maybe (HashMap Int Char)
worksHelper len hm (i, c) =
  case (HM.lookup i hm) of
    Just v -> if (v == c) then Just hm else Nothing
    Nothing -> Just (HM.insert i c hm)
    
-- foldM :: (b -> a -> Maybe b) -> b -> [a] -> Maybe b
works :: Int -> [Char] -> Bool
works len str = 
  let moddedInds = map ((flip mod) len) [0..] in
  let zippedInds = zip moddedInds (str) in
  let filtered = filter (\(_, c) -> c /= '?')  zippedInds in
  isJust (foldM (worksHelper len) (HM.empty) filtered)

getMinSeq :: String -> Int
getMinSeq s = head [p | p <- [1..], works p s]

main :: IO ()
main = do
  print (sum (map getMinSeq parsedInput))
