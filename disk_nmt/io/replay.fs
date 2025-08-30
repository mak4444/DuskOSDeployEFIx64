needs lib/bm lib/str
unit io/replay

0 value replaybuf
0 value replaypos
0 value replaybufend
0 value replayOldRtype
1 value replaycapture

: _rtype ( a u -- )
  2dup replayOldRtype execute
  replaycapture not if 2drop exit then
  do[] i c@
    dup BS = if drop
	  replaypos 1- dup replaybuf < if drop replaybufend 1- then to replaypos
	else
      replaypos c!
      replaypos 1+ dup replaybufend >= if drop replaybuf then to replaypos
	then
  loop ;

: replay$ ( size -- )
  here to replaybuf dup allot replaybuf + to replaybufend
  replaybuf to replaypos
  replayOldRtype not if RTYPE @ to replayOldRtype then
  ['] _rtype RTYPE ! ;

: replaylines ( cnt -- )
  replaypos >r \ V1 = pos
  0 @!{>replaycapture} >r \ V2 = old replaycapture
  1+ 0 do \ scan backwards cnt lines
    begin
	  V1 replaybuf = if replaybufend to V1 then
      -{>V1 !#1}
	  V1 c@ LF = until
  loop
  begin
    V1 1+ dup replaybufend >= if drop replaybuf then to V1
    V1 c@ emit
    V1 replaypos = until
  V2 to replaycapture
  2rdrop ;
