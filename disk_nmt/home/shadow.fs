\ Iterate the system dict, looking for shadows of a word.
\ For each shadows found, list the entry's address as well as its associated
\ unit name. Example usage: .shadow foobar
needs mem/dict

create name STR_MAXSZ allot
: .shadow ( -- )
  word dup name strmove ( name )
  SYSDICT findentry begin ( e )
    ?dup while
    dup entryname[] rtype spc> dup .x spc>
    dup unitofentry ?dup if unitname stype else ."(none)" then nl> ( e )
    name swap @ findentry repeat ;
