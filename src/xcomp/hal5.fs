: @+, dup @, dup (sz swap HALINV invand HALDIRECT or clrb +n, ;

: -@, $0 over (sz -
      over HALINV invand HALDIRECT or
      clrb +n, @, ;

: popret PSP) dir) -@, $e8294858 , ; immediate
