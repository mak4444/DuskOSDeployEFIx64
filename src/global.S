;/
;/: FORTH-WORDLIST AHEAD THEN ;

FORTHsubWORDLIST:
/*	jmp	FORTHsubWORDLIST+0x5 	# 800000 	*/.byte 0xE9,0x0,0x0,0x0,0x0
	ret		# 800005 c3 
;/: VOC-LIST AHEAD THEN ;


VOCsubLIST:
/*	jmp	VOCsubLIST+0x5 	# 800006 	*/.byte 0xE9,0x0,0x0,0x0,0x0
	ret		# 80000b c3 
;/
;/: CONTEXT_SIZE AHEAD THEN ;


CONTEXT_SIZE:
/*	jmp	CONTEXT_SIZE+0x5 	# 80000c 	*/.byte 0xE9,0x0,0x0,0x0,0x0
	ret		# 800011 c3 
;/: CONTEXT AHEAD THEN ;


CONTEXT:
/*	jmp	CONTEXT+0x5 	# 800012 	*/.byte 0xE9,0x0,0x0,0x0,0x0
	ret		# 800017 c3 
;/: CURRENT AHEAD THEN ;


CURRENT:
/*	jmp	CURRENT+0x5 	# 800018 	*/.byte 0xE9,0x0,0x0,0x0,0x0
	ret		# 80001d c3 
;/: ORIGVIEWLINK AHEAD THEN ;


ORIGVIEWLINK:
/*	jmp	ORIGVIEWLINK+0x5 	# 80001e 	*/.byte 0xE9,0x0,0x0,0x0,0x0
	ret		# 800023 c3 
;/
;/: UZTYPE  AHEAD THEN ;


UZTYPE:
/*	jmp	UZTYPE+0x5 	# 800024 	*/.byte 0xE9,0x0,0x0,0x0,0x0
	ret		# 800029 c3 
;/
;/: SYSTAB AHEAD THEN ;


SYSTAB:
/*	jmp	SYSTAB+0x5 	# 80002a 	*/.byte 0xE9,0x0,0x0,0x0,0x0
	ret		# 80002f c3 
;/: IMAGEHANDLE AHEAD THEN ;


IMAGEHANDLE:
/*	jmp	IMAGEHANDLE+0x5 	# 800030 	*/.byte 0xE9,0x0,0x0,0x0,0x0
	ret		# 800035 c3 
;/
;/\ - DPBuff : DPBuff AHEAD THEN ;
;/
;/
;/
