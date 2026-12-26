module Board where

import Data.Array
import Piece

type Board = Array Int (Maybe Piece)

emptyBoard :: Board
emptyBoard = listArray (0, 63) (replicate 64 Nothing)

backRank :: [Kind]
backRank = [Rook, Knight, Bishop, Queen, King, Bishop, Knight, Rook]

blackRank :: [Maybe Piece]
blackRank = map (\kind -> Just (Piece kind Black)) backRank

whiteRank :: [Maybe Piece]
whiteRank = map (\kind -> Just (Piece kind White)) backRank

startPos :: [Maybe Piece]
startPos =
  whiteRank
    ++ replicate 8 (Just (Piece Pawn White))
    ++ replicate 32 Nothing
    ++ replicate 8 (Just (Piece Pawn Black))
    ++ blackRank
