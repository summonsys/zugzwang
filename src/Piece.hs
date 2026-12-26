module Piece where

data Color = White | Black deriving (Show, Eq)

data Kind = Pawn | Knight | Bishop | Queen | King | Empty deriving (Show, Eq)

data Piece = Piece {kind :: Kind, color :: Color} deriving (Show, Eq)
