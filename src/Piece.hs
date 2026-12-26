module Piece where

data Color = White | Black deriving (Show, Eq)

data Kind = Pawn | Rook | Knight | Bishop | Queen | King deriving (Show, Eq)

data Piece = Piece {kind :: Kind, color :: Color} deriving (Show, Eq)
