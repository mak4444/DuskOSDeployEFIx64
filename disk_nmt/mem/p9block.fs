needs mem/scratch comp/c
unit mem/p9block

$400 newscratchpad bindrun1 _pad1
: _pad_allot _pad1 allot@ ;
AnyPtr 1 DWord 1 annotate _pad_allot

cc<< /mem/p9block.c
