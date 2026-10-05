## The data about the ranking the player received after completing a certain minigame
class_name GameResult extends Resource

enum Rank {TRYAGAIN, OK, SUPERB}

## The text in white at the top. ("From your jogger pals")
@export var heading: String

## .
@export_multiline() var comment: String

## Obvious
@export var rank: Rank
