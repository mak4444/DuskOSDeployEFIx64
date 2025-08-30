unit mem/here

0 value _locked
0 value _lvl
0 value _realhere

: herefree# _locked if 0 to _locked abort"allocating to locked HERE!" then ;
: lockhere herefree# 1 to _locked ;
: unlockhere 0 to _locked ;

: here[ ( newhere -- oldhere )
  _lvl not if here to _realhere then
  +{>_lvl !#1}
  HERE @! ;
: ]here ( oldhere -- )
  _lvl not if abort"unbalanced ]here" then
  HERE !
  -{>_lvl !#1}
  _lvl not if here _realhere <> if abort"you lost your here!" then then ;
: realhere _lvl if _realhere else here then ;
: realallot _lvl if +{>_realhere !} else herefree# allot then ;

: here$ 0 @!{>_lvl} if _realhere HERE ! then unlockhere ;
