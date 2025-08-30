needs lib/bm lib/struct
unit mem/stack

struct Stack
  field size
  field ptr
  reference buf(
endstruct

: )buf W@A buf( +{>size A} ;
: empty? bi buf( | ptr = ;
: empty W@A buf( !{>ptr A} ;
: count W@A buf( -{>ptr A} 4/ ;
: stack[] ( stack -- a u ) bi buf( | count ;
: push ( n stack -- )
  dup )buf swap W@A ptr = ?abort"Stack overflow"
  ( n stack ) @{>ptr A} ! +{>ptr A!#4} ;
: peek' ( stack -- 'n )
  dup empty? ?abort"Stack underflow" ptr 4- ;
: peek ( stack -- n ) peek' @ ;
: pop ( stack -- n ) dup peek swap -{>ptr !#4} ;
: newstack ( nbelems -- stack ) here# swap 4* dup , here 4+ , allot ;
