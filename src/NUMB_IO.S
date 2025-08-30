;/
;/
;/: HOLD ( char -- ) \ 94
;/  HLD @ 1- DUP HLD ! C!

HOLD:
/*	sub	$0x04,%esi	# 19ad 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 19b0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD31,%eax	# 19b3 	*/.byte 0xB8,0x31,0xD,0x0,0x0
	call	load	# 19b8 e8 7 e8 ff ff 
/*	dec	%eax	# 19bd 	*/.byte 0xFF,0xC8
	call	dup	# 19bf e8 a4 e7 ff ff 
/*	sub	$0x04,%esi	# 19c4 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 19c7 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD31,%eax	# 19ca 	*/.byte 0xB8,0x31,0xD,0x0,0x0
	call	save	# 19cf e8 c e8 ff ff 
	call	csave	# 19d4 e8 1f e8 ff ff 
;/;
	ret		# 19d9 c3 
;/
;/: <# ( -- ) \ 94
;/  PAD 1- HLD !


lesshash:
/*	sub	$0x04,%esi	# 19da 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 19dd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xE35,%eax	# 19e0 	*/.byte 0xB8,0x35,0xE,0x0,0x0
/*	dec	%eax	# 19e5 	*/.byte 0xFF,0xC8
/*	sub	$0x04,%esi	# 19e7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 19ea 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD31,%eax	# 19ed 	*/.byte 0xB8,0x31,0xD,0x0,0x0
	call	save	# 19f2 e8 e9 e7 ff ff 
;/  0 PAD 1- C!
/*	sub	$0x04,%esi	# 19f7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 19fa 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 19fd 	*/.byte 0xB8,0x0,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 1a02 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1a05 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xE35,%eax	# 1a08 	*/.byte 0xB8,0x35,0xE,0x0,0x0
/*	dec	%eax	# 1a0d 	*/.byte 0xFF,0xC8
	call	csave	# 1a0f e8 e4 e7 ff ff 
;/;
	ret		# 1a14 c3 
;/
;/: # ( ud1 -- ud2 ) \ 94
;/  0 BASE @


hash:
/*	sub	$0x04,%esi	# 1a15 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1a18 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 1a1b 	*/.byte 0xB8,0x0,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 1a20 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1a23 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 1a26 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	load	# 1a2b e8 94 e7 ff ff 
;/ UM/MOD
	call	UMrslMOD	# 1a30 e8 fc f6 ff ff 
;/ >R
	Push	%rax	# 1a35 50 
	call	drop	# 1a36 e8 41 e7 ff ff 
;/ BASE @ UM/MOD
/*	sub	$0x04,%esi	# 1a3b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1a3e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 1a41 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	load	# 1a46 e8 79 e7 ff ff 
	call	UMrslMOD	# 1a4b e8 e1 f6 ff ff 
;/ R>
	call	dup	# 1a50 e8 13 e7 ff ff 
	pop	%rax	# 1a55 58 
;/  ROT DUP 10 < 0= IF 7 + THEN
	call	rot	# 1a56 e8 59 e7 ff ff 
	call	dup	# 1a5b e8 8 e7 ff ff 
/*	sub	$0x04,%esi	# 1a60 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1a63 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xA,%eax	# 1a66 	*/.byte 0xB8,0xA,0x0,0x0,0x0
	call	less	# 1a6b e8 50 f6 ff ff 
/*	sub	$0x01,%eax	# 1a70 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 1a73 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 1a75 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 1a77 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 1a7a 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	hash+0x7f 	# 1a7e 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 1a84 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1a87 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x7,%eax	# 1a8a 	*/.byte 0xB8,0x7,0x0,0x0,0x0
	call	add	# 1a8f e8 28 e6 ff ff 
;/ 48 + 
/*	sub	$0x04,%esi	# 1a94 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1a97 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x30,%eax	# 1a9a 	*/.byte 0xB8,0x30,0x0,0x0,0x0
	call	add	# 1a9f e8 18 e6 ff ff 
;/  HOLD
	call	HOLD	# 1aa4 e8 4 ff ff ff 
;/;
	ret		# 1aa9 c3 
;/
;/: #S ( ud1 -- ud2 ) \ 94
;/  BEGIN
;/    # 2DUP D0=


hashS:
	call	hash	# 1aaa e8 66 ff ff ff 
	call	_2DUP	# 1aaf e8 d3 f8 ff ff 
	call	D0equ	# 1ab4 e8 fb f5 ff ff 
;/  UNTIL
	test	%eax,%eax	# 1ab9 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 1abb 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 1abe 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	hashS	# 1ac2 	*/.byte 0xF,0x84,0xE2,0xFF,0xFF,0xFF
;/;
	ret		# 1ac8 c3 
;/
;/: #> ( xd -- c-addr u ) \ 94
;/  2DROP HLD @ PAD OVER - 1-


hashgreat:
	call	_2DROP	# 1ac9 e8 ae f8 ff ff 
/*	sub	$0x04,%esi	# 1ace 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1ad1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xD31,%eax	# 1ad4 	*/.byte 0xB8,0x31,0xD,0x0,0x0
	call	load	# 1ad9 e8 e6 e6 ff ff 
/*	sub	$0x04,%esi	# 1ade 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1ae1 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xE35,%eax	# 1ae4 	*/.byte 0xB8,0x35,0xE,0x0,0x0
	call	over	# 1ae9 e8 b2 e6 ff ff 
	call	sub	# 1aee e8 dd e5 ff ff 
/*	dec	%eax	# 1af3 	*/.byte 0xFF,0xC8
;/;
	ret		# 1af5 c3 
;/
;/: SIGN ( n -- ) \ 94
;/  0< IF [CHAR] - HOLD THEN


SIGN:
/*	sar	$0x1F,%eax	# 1af6 	*/.byte 0xC1,0xF8,0x1F
	test	%eax,%eax	# 1af9 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 1afb 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 1afe 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SIGN+0x22 	# 1b02 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 1b08 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1b0b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2D,%eax	# 1b0e 	*/.byte 0xB8,0x2D,0x0,0x0,0x0
	call	HOLD	# 1b13 e8 95 fe ff ff 
;/;
	ret		# 1b18 c3 
;/
;/: (D.) ( d -- addr len )
;/  DUP >R DABS <# #S R> SIGN #>


cbigDdotcend:
	call	dup	# 1b19 e8 4a e6 ff ff 
	Push	%rax	# 1b1e 50 
	call	drop	# 1b1f e8 58 e6 ff ff 
	call	DABS	# 1b24 e8 c1 f9 ff ff 
	call	lesshash	# 1b29 e8 ac fe ff ff 
	call	hashS	# 1b2e e8 77 ff ff ff 
	call	dup	# 1b33 e8 30 e6 ff ff 
	pop	%rax	# 1b38 58 
	call	SIGN	# 1b39 e8 b8 ff ff ff 
	call	hashgreat	# 1b3e e8 86 ff ff ff 
;/;
	ret		# 1b43 c3 
;/
;/: HOLDS_ ( addr u -- ) \ from eserv src
;/  TUCK + SWAP 0 ?DO DUP  I


HOLDS_:
	call	TUCK	# 1b44 e8 49 f8 ff ff 
	call	add	# 1b49 e8 6e e5 ff ff 
	call	swap	# 1b4e e8 3d e6 ff ff 
/*	sub	$0x04,%esi	# 1b53 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1b56 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 1b59 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	cbigqueDOcend	# 1b5e e8 af f6 ff ff 
/*	xor	%eax,(%rax)	# 1b63 	*/.byte 0x31,0x0
	call	dup	# 1b65 e8 fe e5 ff ff 
	call	dup	# 1b6a e8 f9 e5 ff ff 
/*	mov	(%rsp),%eax	# 1b6f 	*/.byte 0x8B,0x4,0x24
/*	add	0x08(%rsp),%eax	# 1b72 	*/.byte 0x3,0x44,0x24,0x8
;/ - 1- C@ HOLD ( /CHAR +LOOP FIXME) LOOP
	call	sub	# 1b76 e8 55 e5 ff ff 
/*	dec	%eax	# 1b7b 	*/.byte 0xFF,0xC8
	call	cload	# 1b7d e8 4e e6 ff ff 
	call	HOLD	# 1b82 e8 26 fe ff ff 
/*	inc	(%rsp)	# 1b87 	*/.byte 0xFF,0x4,0x24
/*	jNo	HOLDS_+0x21 	# 1b8a 	*/.byte 0xF,0x81,0xD5,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 1b90 	*/.byte 0x8D,0x64,0x24,0x10
;/ DROP
	call	drop	# 1b94 e8 e3 e5 ff ff 
;/;
	ret		# 1b99 c3 
;/
;/: SPACES       ( N  -- )
;/    0MAX 80 MIN ?DUP


SPACES:
	call	_0MAX	# 1b9a e8 79 f9 ff ff 
/*	sub	$0x04,%esi	# 1b9f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1ba2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x50,%eax	# 1ba5 	*/.byte 0xB8,0x50,0x0,0x0,0x0
	call	MIN	# 1baa e8 15 f4 ff ff 
	call	queDUP	# 1baf e8 f7 f3 ff ff 
;/    IF      0 ?DO SPACE LOOP 
	test	%eax,%eax	# 1bb4 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 1bb6 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 1bb9 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	SPACES+0x4d 	# 1bbd 	*/.byte 0xF,0x84,0x24,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 1bc3 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1bc6 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 1bc9 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	cbigqueDOcend	# 1bce e8 3f f6 ff ff 
/*	adc	$0x00,%al	# 1bd3 	*/.byte 0x14,0x0
	call	SPACE	# 1bd5 e8 2d f9 ff ff 
/*	inc	(%rsp)	# 1bda 	*/.byte 0xFF,0x4,0x24
/*	jNo	SPACES+0x3b 	# 1bdd 	*/.byte 0xF,0x81,0xF2,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 1be3 	*/.byte 0x8D,0x64,0x24,0x10
;/    THEN
;/;
	ret		# 1be7 c3 
;/
;/: D. ( d -- ) \ 94 DOUBLE
;/  (D.) TYPE SPACE ;


Ddot:
	call	cbigDdotcend	# 1be8 e8 2c ff ff ff 
	call	TYPE	# 1bed e8 1b f7 ff ff 
	call	SPACE	# 1bf2 e8 10 f9 ff ff 
	ret		# 1bf7 c3 
;/
;/: S>U  0 ;


SgreatU:
/*	sub	$0x04,%esi	# 1bf8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1bfb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 1bfe 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	ret		# 1c03 c3 
;/
;/: . ( n -- )  S>D D. ;


dot:
	call	SgreatD	# 1c04 e8 93 f4 ff ff 
	call	Ddot	# 1c09 e8 da ff ff ff 
	ret		# 1c0e c3 
;/
;/: U. ( u -- )   0 D. ;


Udot:
/*	sub	$0x04,%esi	# 1c0f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1c12 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 1c15 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	Ddot	# 1c1a e8 c9 ff ff ff 
	ret		# 1c1f c3 
;/
;/\ : U.R ( u n -- ) \ 94 CORE EXT
;/\  >R  0 <# #S #>  R> OVER - 0MAX SPACES TYPE ;
;/
;/: U.R  ( u n -- ) \ 94 CORE EXT
;/  >R 0 (D.) R> OVER - SPACES TYPE  ;


UdotR:
	Push	%rax	# 1c20 50 
	call	drop	# 1c21 e8 56 e5 ff ff 
/*	sub	$0x04,%esi	# 1c26 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1c29 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 1c2c 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	cbigDdotcend	# 1c31 e8 e3 fe ff ff 
	call	dup	# 1c36 e8 2d e5 ff ff 
	pop	%rax	# 1c3b 58 
	call	over	# 1c3c e8 5f e5 ff ff 
	call	sub	# 1c41 e8 8a e4 ff ff 
	call	SPACES	# 1c46 e8 4f ff ff ff 
	call	TYPE	# 1c4b e8 bd f6 ff ff 
	ret		# 1c50 c3 
;/
;/T: .R  ( n1 n -- ) \ 94 CORE EXT
;/  >R S>D (D.) R> OVER - SPACES TYPE  ;


dotR:
	Push	%rax	# 1c51 50 
	call	drop	# 1c52 e8 25 e5 ff ff 
	call	SgreatD	# 1c57 e8 40 f4 ff ff 
	call	cbigDdotcend	# 1c5c e8 b8 fe ff ff 
	call	dup	# 1c61 e8 2 e5 ff ff 
	pop	%rax	# 1c66 58 
	call	over	# 1c67 e8 34 e5 ff ff 
	call	sub	# 1c6c e8 5f e4 ff ff 
	call	SPACES	# 1c71 e8 24 ff ff ff 
	call	TYPE	# 1c76 e8 92 f6 ff ff 
	ret		# 1c7b c3 
;/
;/: H.R ( n1 n2 -- )
;/ BASE @  >R HEX U.R


HdotR:
/*	sub	$0x04,%esi	# 1c7c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1c7f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 1c82 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	load	# 1c87 e8 38 e5 ff ff 
	Push	%rax	# 1c8c 50 
	call	drop	# 1c8d e8 ea e4 ff ff 
/*	sub	$0x04,%esi	# 1c92 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1c95 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x10,%eax	# 1c98 	*/.byte 0xB8,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 1c9d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1ca0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 1ca3 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	save	# 1ca8 e8 33 e5 ff ff 
	call	UdotR	# 1cad e8 6e ff ff ff 
;/ R> BASE ! ;
	call	dup	# 1cb2 e8 b1 e4 ff ff 
	pop	%rax	# 1cb7 58 
/*	sub	$0x04,%esi	# 1cb8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1cbb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 1cbe 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	save	# 1cc3 e8 18 e5 ff ff 
	ret		# 1cc8 c3 
;/
;/: H.N           ( n1 n2 -- )    \ display n1 as a HEX number of n2 digits
;/                BASE @ >R HEX >R


HdotN:
/*	sub	$0x04,%esi	# 1cc9 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1ccc 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 1ccf 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	load	# 1cd4 e8 eb e4 ff ff 
	Push	%rax	# 1cd9 50 
	call	drop	# 1cda e8 9d e4 ff ff 
/*	sub	$0x04,%esi	# 1cdf 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1ce2 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x10,%eax	# 1ce5 	*/.byte 0xB8,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 1cea 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1ced 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 1cf0 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	save	# 1cf5 e8 e6 e4 ff ff 
	Push	%rax	# 1cfa 50 
	call	drop	# 1cfb e8 7c e4 ff ff 
;/                0 <# R> 0 ?DO # LOOP #> TYPE
/*	sub	$0x04,%esi	# 1d00 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1d03 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 1d06 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	lesshash	# 1d0b e8 ca fc ff ff 
	call	dup	# 1d10 e8 53 e4 ff ff 
	pop	%rax	# 1d15 58 
/*	sub	$0x04,%esi	# 1d16 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1d19 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 1d1c 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	cbigqueDOcend	# 1d21 e8 ec f4 ff ff 
/*	adc	$0x00,%al	# 1d26 	*/.byte 0x14,0x0
	call	hash	# 1d28 e8 e8 fc ff ff 
/*	inc	(%rsp)	# 1d2d 	*/.byte 0xFF,0x4,0x24
/*	jNo	HdotN+0x5f 	# 1d30 	*/.byte 0xF,0x81,0xF2,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 1d36 	*/.byte 0x8D,0x64,0x24,0x10
	call	hashgreat	# 1d3a e8 8a fd ff ff 
	call	TYPE	# 1d3f e8 c9 f5 ff ff 
;/                R> BASE ! ;
	call	dup	# 1d44 e8 1f e4 ff ff 
	pop	%rax	# 1d49 58 
/*	sub	$0x04,%esi	# 1d4a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1d4d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 1d50 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	save	# 1d55 e8 86 e4 ff ff 
	ret		# 1d5a c3 
;/
;/
;/: H.H C@ 2 H.N SPACE ;


HdotH:
	call	cload	# 1d5b e8 70 e4 ff ff 
/*	sub	$0x04,%esi	# 1d60 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1d63 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2,%eax	# 1d66 	*/.byte 0xB8,0x2,0x0,0x0,0x0
	call	HdotN	# 1d6b e8 59 ff ff ff 
	call	SPACE	# 1d70 e8 92 f7 ff ff 
	ret		# 1d75 c3 
;/\ : TAB 9 EMIT ;
;/
;/: .SN ( n --)
;/  DUP 0< IF ." Stack exhaustion" SP0 @ SP! THEN


dotSN:
	call	dup	# 1d76 e8 ed e3 ff ff 
/*	sar	$0x1F,%eax	# 1d7b 	*/.byte 0xC1,0xF8,0x1F
	test	%eax,%eax	# 1d7e 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 1d80 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 1d83 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	dotSN+0x57 	# 1d87 	*/.byte 0xF,0x84,0x40,0x0,0x0,0x0
/*	jmp	dotSN+0x2d 	# 1d8d 	*/.byte 0xE9,0x11,0x0,0x0,0x0

	DD 0x61745310,0x65206B63,0x75616878
	DB 0x73,0x74
	DB 0x69,0x6F,0x6E

/*	sub	$0x04,%esi	# 1da3 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1da6 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1D92,%eax	# 1da9 	*/.byte 0xB8,0x92,0x1D,0x0,0x0
	call	COUNT	# 1dae e8 da f2 ff ff 
	call	TYPE	# 1db3 e8 55 f5 ff ff 
/*	sub	$0x04,%esi	# 1db8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1dbb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20048,%eax	# 1dbe 	*/.byte 0xB8,0x48,0x0,0x2,0x0
	call	load	# 1dc3 e8 fc e3 ff ff 
	call	SPsave	# 1dc8 e8 12 f4 ff ff 
;/   >R BEGIN
	Push	%rax	# 1dcd 50 
	call	drop	# 1dce e8 a9 e3 ff ff 
;/         R@
	call	dup	# 1dd3 e8 90 e3 ff ff 
/*	mov	(%rsp),%eax	# 1dd8 	*/.byte 0x8B,0x4,0x24
;/      WHILE
	test	%eax,%eax	# 1ddb 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 1ddd 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 1de0 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	dotSN+0xa9 	# 1de4 	*/.byte 0xF,0x84,0x35,0x0,0x0,0x0
;/        SP@ R@ 2- CELLS + @ .
	call	SPload	# 1dea e8 e4 f3 ff ff 
	call	dup	# 1def e8 74 e3 ff ff 
/*	mov	(%rsp),%eax	# 1df4 	*/.byte 0x8B,0x4,0x24
/*	dec	%eax	# 1df7 	*/.byte 0xFF,0xC8
/*	dec	%eax	# 1df9 	*/.byte 0xFF,0xC8
	call	CELLS	# 1dfb e8 b9 f4 ff ff 
	call	add	# 1e00 e8 b7 e2 ff ff 
	call	load	# 1e05 e8 ba e3 ff ff 
	call	dot	# 1e0a e8 f5 fd ff ff 
;/        R> 1- >R
	call	dup	# 1e0f e8 54 e3 ff ff 
	pop	%rax	# 1e14 58 
/*	dec	%eax	# 1e15 	*/.byte 0xFF,0xC8
	Push	%rax	# 1e17 50 
	call	drop	# 1e18 e8 5f e3 ff ff 
;/      REPEAT RDROP
	jmp	dotSN+0x5d 	# 1e1d eb b4 
/*	lea	0x08(%rsp),%rsp	# 1e1f 	*/.byte 0x48,0x8D,0x64,0x24,0x8
;/;
	ret		# 1e24 c3 
;/
;/T: .S DEPTH .SN ;


dotS:
	call	DEPTH	# 1e25 e8 a0 f4 ff ff 
	call	dotSN	# 1e2a e8 47 ff ff ff 
	ret		# 1e2f c3 
;/
;/: H.
;/  BASE @ HEX SWAP U. BASE ! ;


Hdot:
/*	sub	$0x04,%esi	# 1e30 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1e33 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 1e36 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	load	# 1e3b e8 84 e3 ff ff 
/*	sub	$0x04,%esi	# 1e40 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1e43 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x10,%eax	# 1e46 	*/.byte 0xB8,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 1e4b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1e4e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 1e51 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	save	# 1e56 e8 85 e3 ff ff 
	call	swap	# 1e5b e8 30 e3 ff ff 
	call	Udot	# 1e60 e8 aa fd ff ff 
/*	sub	$0x04,%esi	# 1e65 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1e68 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 1e6b 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	save	# 1e70 e8 6b e3 ff ff 
	ret		# 1e75 c3 
;/
;/
;/: 0.R
;/  >R 0 <# #S #> R> OVER - 0 MAX DUP 


_0dotR:
	Push	%rax	# 1e76 50 
	call	drop	# 1e77 e8 0 e3 ff ff 
/*	sub	$0x04,%esi	# 1e7c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1e7f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 1e82 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	lesshash	# 1e87 e8 4e fb ff ff 
	call	hashS	# 1e8c e8 19 fc ff ff 
	call	hashgreat	# 1e91 e8 33 fc ff ff 
	call	dup	# 1e96 e8 cd e2 ff ff 
	pop	%rax	# 1e9b 58 
	call	over	# 1e9c e8 ff e2 ff ff 
	call	sub	# 1ea1 e8 2a e2 ff ff 
/*	sub	$0x04,%esi	# 1ea6 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1ea9 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 1eac 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	MAX	# 1eb1 e8 24 f1 ff ff 
	call	dup	# 1eb6 e8 ad e2 ff ff 
;/    IF 0 DO [CHAR] 0 EMIT LOOP
	test	%eax,%eax	# 1ebb 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 1ebd 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 1ec0 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	_0dotR+0x86 	# 1ec4 	*/.byte 0xF,0x84,0x32,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 1eca 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1ecd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 1ed0 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	cbigDOcend	# 1ed5 e8 76 f3 ff ff 
/*	sub	$0x04,%esi	# 1eda 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1edd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x30,%eax	# 1ee0 	*/.byte 0xB8,0x30,0x0,0x0,0x0
	call	EMIT	# 1ee5 e8 30 f4 ff ff 
/*	inc	(%rsp)	# 1eea 	*/.byte 0xFF,0x4,0x24
/*	jNo	_0dotR+0x64 	# 1eed 	*/.byte 0xF,0x81,0xE7,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 1ef3 	*/.byte 0x8D,0x64,0x24,0x10
;/    ELSE DROP THEN TYPE ;
/*	jmp	_0dotR+0x8b 	# 1ef7 	*/.byte 0xE9,0x5,0x0,0x0,0x0
	call	drop	# 1efc e8 7b e2 ff ff 
	call	TYPE	# 1f01 e8 7 f4 ff ff 
	ret		# 1f06 c3 
;/
;/
;/: >PRT
;/  DUP $20 U< IF DROP [CHAR] . THEN


greatPRT:
	call	dup	# 1f07 e8 5c e2 ff ff 
/*	sub	$0x04,%esi	# 1f0c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1f0f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x20,%eax	# 1f12 	*/.byte 0xB8,0x20,0x0,0x0,0x0
	call	Uless	# 1f17 e8 d3 f1 ff ff 
	test	%eax,%eax	# 1f1c 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 1f1e 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 1f21 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	greatPRT+0x34 	# 1f25 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
	call	drop	# 1f2b e8 4c e2 ff ff 
/*	sub	$0x04,%esi	# 1f30 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1f33 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2E,%eax	# 1f36 	*/.byte 0xB8,0x2E,0x0,0x0,0x0
;/;
	ret		# 1f3b c3 
;/
;/: PTYPE
;/  0 ?DO


PTYPE:
/*	sub	$0x04,%esi	# 1f3c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1f3f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 1f42 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	cbigqueDOcend	# 1f47 e8 c6 f2 ff ff 
/*	sbb	$0x00,%al	# 1f4c 	*/.byte 0x1E,0x0
;/ COUNT >PRT EMIT LOOP DROP ;
	call	COUNT	# 1f4e e8 3a f1 ff ff 
	call	greatPRT	# 1f53 e8 af ff ff ff 
	call	EMIT	# 1f58 e8 bd f3 ff ff 
/*	inc	(%rsp)	# 1f5d 	*/.byte 0xFF,0x4,0x24
/*	jNo	PTYPE+0x12 	# 1f60 	*/.byte 0xF,0x81,0xE8,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 1f66 	*/.byte 0x8D,0x64,0x24,0x10
	call	drop	# 1f6a e8 d e2 ff ff 
	ret		# 1f6f c3 
;/
;/CREATE DUMP_BASE 0 ,

	DD 0x0
	DB 0x0,0x0,0x0,0x0
;/
;/: DUMP_X ( addr u -- ) \ 94 TOOLS
;/  DUP 0= IF 2DROP EXIT THEN

DUMP_X:
	call	dup	# 1f78 e8 eb e1 ff ff 
/*	sub	$0x01,%eax	# 1f7d 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 1f80 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 1f82 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 1f84 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 1f87 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	DUMP_X+0x1f 	# 1f8b 	*/.byte 0xF,0x84,0x6,0x0,0x0,0x0
	call	_2DROP	# 1f91 e8 e6 f3 ff ff 
	ret		# 1f96 c3 
;/  BASE @ >R HEX
/*	sub	$0x04,%esi	# 1f97 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1f9a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 1f9d 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	load	# 1fa2 e8 1d e2 ff ff 
	Push	%rax	# 1fa7 50 
	call	drop	# 1fa8 e8 cf e1 ff ff 
/*	sub	$0x04,%esi	# 1fad 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1fb0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x10,%eax	# 1fb3 	*/.byte 0xB8,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 1fb8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1fbb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 1fbe 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	save	# 1fc3 e8 18 e2 ff ff 
;/  $F + $10 U/ 0 DO
/*	sub	$0x04,%esi	# 1fc8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1fcb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF,%eax	# 1fce 	*/.byte 0xB8,0xF,0x0,0x0,0x0
	call	add	# 1fd3 e8 e4 e0 ff ff 
/*	sub	$0x04,%esi	# 1fd8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1fdb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x10,%eax	# 1fde 	*/.byte 0xB8,0x10,0x0,0x0,0x0
	call	Ursl	# 1fe3 e8 33 f1 ff ff 
/*	sub	$0x04,%esi	# 1fe8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 1feb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 1fee 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	cbigDOcend	# 1ff3 e8 58 f2 ff ff 
;/\    I IF CR THEN
;/    CR DUP DUMP_BASE @ + 4 0.R SPACE
	call	CR	# 1ff8 e8 b0 f8 ff ff 
	call	dup	# 1ffd e8 66 e1 ff ff 
/*	sub	$0x04,%esi	# 2002 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2005 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1F70,%eax	# 2008 	*/.byte 0xB8,0x70,0x1F,0x0,0x0
	call	load	# 200d e8 b2 e1 ff ff 
	call	add	# 2012 e8 a5 e0 ff ff 
/*	sub	$0x04,%esi	# 2017 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 201a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 201d 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	_0dotR	# 2022 e8 4f fe ff ff 
	call	SPACE	# 2027 e8 db f4 ff ff 
;/    SPACE DUP $10 0
	call	SPACE	# 202c e8 d6 f4 ff ff 
	call	dup	# 2031 e8 32 e1 ff ff 
/*	sub	$0x04,%esi	# 2036 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2039 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x10,%eax	# 203c 	*/.byte 0xB8,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 2041 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2044 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 2047 	*/.byte 0xB8,0x0,0x0,0x0,0x0
;/      DO I 4 MOD 0= IF SPACE THEN
	call	cbigDOcend	# 204c e8 ff f1 ff ff 
	call	dup	# 2051 e8 12 e1 ff ff 
/*	mov	(%rsp),%eax	# 2056 	*/.byte 0x8B,0x4,0x24
/*	add	0x08(%rsp),%eax	# 2059 	*/.byte 0x3,0x44,0x24,0x8
/*	sub	$0x04,%esi	# 205d 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2060 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x4,%eax	# 2063 	*/.byte 0xB8,0x4,0x0,0x0,0x0
	call	MOD	# 2068 e8 8a f2 ff ff 
/*	sub	$0x01,%eax	# 206d 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 2070 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 2072 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2074 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2077 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	DUMP_X+0x10e 	# 207b 	*/.byte 0xF,0x84,0x5,0x0,0x0,0x0
	call	SPACE	# 2081 e8 81 f4 ff ff 
;/        DUP C@ 2 0.R SPACE 1+
	call	dup	# 2086 e8 dd e0 ff ff 
	call	cload	# 208b e8 40 e1 ff ff 
/*	sub	$0x04,%esi	# 2090 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2093 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2,%eax	# 2096 	*/.byte 0xB8,0x2,0x0,0x0,0x0
	call	_0dotR	# 209b e8 d6 fd ff ff 
	call	SPACE	# 20a0 e8 62 f4 ff ff 
/*	inc	%eax	# 20a5 	*/.byte 0xFF,0xC0
;/      LOOP SWAP $10  PTYPE
/*	inc	(%rsp)	# 20a7 	*/.byte 0xFF,0x4,0x24
/*	jNo	DUMP_X+0xd9 	# 20aa 	*/.byte 0xF,0x81,0xA1,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 20b0 	*/.byte 0x8D,0x64,0x24,0x10
	call	swap	# 20b4 e8 d7 e0 ff ff 
/*	sub	$0x04,%esi	# 20b9 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 20bc 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x10,%eax	# 20bf 	*/.byte 0xB8,0x10,0x0,0x0,0x0
	call	PTYPE	# 20c4 e8 73 fe ff ff 
;/  LOOP DROP R> BASE !
/*	inc	(%rsp)	# 20c9 	*/.byte 0xFF,0x4,0x24
/*	jNo	DUMP_X+0x80 	# 20cc 	*/.byte 0xF,0x81,0x26,0xFF,0xFF,0xFF
/*	lea	0x10(%rsp),%esp	# 20d2 	*/.byte 0x8D,0x64,0x24,0x10
	call	drop	# 20d6 e8 a1 e0 ff ff 
	call	dup	# 20db e8 88 e0 ff ff 
	pop	%rax	# 20e0 58 
/*	sub	$0x04,%esi	# 20e1 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 20e4 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 20e7 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	save	# 20ec e8 ef e0 ff ff 
;/;
	ret		# 20f1 c3 
;/
;/T: DUMP ( addr u -- ) \ 94 TOOLS
;/  DUMP_BASE 0!


DUMP:
/*	sub	$0x04,%esi	# 20f2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 20f5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1F70,%eax	# 20f8 	*/.byte 0xB8,0x70,0x1F,0x0,0x0
	call	OFF	# 20fd e8 6f ef ff ff 
;/  CR DUMP_X
	call	CR	# 2102 e8 a6 f7 ff ff 
	call	DUMP_X	# 2107 e8 6c fe ff ff 
;/;
	ret		# 210c c3 
;/
;/: DIGIT ( C, N1 -> N2, TF / FF ) 
;/\ N2 - 
;/\ 
;/   >R


DIGIT:
	Push	%rax	# 210d 50 
	call	drop	# 210e e8 69 e0 ff ff 
;/   [CHAR] 0 - 10 OVER U<
/*	sub	$0x04,%esi	# 2113 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2116 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x30,%eax	# 2119 	*/.byte 0xB8,0x30,0x0,0x0,0x0
	call	sub	# 211e e8 ad df ff ff 
/*	sub	$0x04,%esi	# 2123 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2126 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xA,%eax	# 2129 	*/.byte 0xB8,0xA,0x0,0x0,0x0
	call	over	# 212e e8 6d e0 ff ff 
	call	Uless	# 2133 e8 b7 ef ff ff 
;/   IF 
	test	%eax,%eax	# 2138 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 213a 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 213d 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	DIGIT+0x10a 	# 2141 	*/.byte 0xF,0x84,0xD0,0x0,0x0,0x0
;/      DUP [CHAR] A [CHAR] 0 -     < IF  RDROP DROP 0 EXIT      THEN
	call	dup	# 2147 e8 1c e0 ff ff 
/*	sub	$0x04,%esi	# 214c 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 214f 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x41,%eax	# 2152 	*/.byte 0xB8,0x41,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 2157 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 215a 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x30,%eax	# 215d 	*/.byte 0xB8,0x30,0x0,0x0,0x0
	call	sub	# 2162 e8 69 df ff ff 
	call	less	# 2167 e8 54 ef ff ff 
	test	%eax,%eax	# 216c 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 216e 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2171 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	DIGIT+0x84 	# 2175 	*/.byte 0xF,0x84,0x16,0x0,0x0,0x0
/*	lea	0x08(%rsp),%rsp	# 217b 	*/.byte 0x48,0x8D,0x64,0x24,0x8
	call	drop	# 2180 e8 f7 df ff ff 
/*	sub	$0x04,%esi	# 2185 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2188 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 218b 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	ret		# 2190 c3 
;/      DUP [CHAR] a [CHAR] 0 -  1- > IF [CHAR] a  [CHAR] A - -  THEN
	call	dup	# 2191 e8 d2 df ff ff 
/*	sub	$0x04,%esi	# 2196 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2199 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x61,%eax	# 219c 	*/.byte 0xB8,0x61,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 21a1 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 21a4 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x30,%eax	# 21a7 	*/.byte 0xB8,0x30,0x0,0x0,0x0
	call	sub	# 21ac e8 1f df ff ff 
/*	dec	%eax	# 21b1 	*/.byte 0xFF,0xC8
	call	great	# 21b3 e8 17 ef ff ff 
	test	%eax,%eax	# 21b8 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 21ba 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 21bd 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	DIGIT+0xda 	# 21c1 	*/.byte 0xF,0x84,0x20,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 21c7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 21ca 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x61,%eax	# 21cd 	*/.byte 0xB8,0x61,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 21d2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 21d5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x41,%eax	# 21d8 	*/.byte 0xB8,0x41,0x0,0x0,0x0
	call	sub	# 21dd e8 ee de ff ff 
	call	sub	# 21e2 e8 e9 de ff ff 
;/          [CHAR] A [CHAR] 0 - 10 - -
/*	sub	$0x04,%esi	# 21e7 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 21ea 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x41,%eax	# 21ed 	*/.byte 0xB8,0x41,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 21f2 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 21f5 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x30,%eax	# 21f8 	*/.byte 0xB8,0x30,0x0,0x0,0x0
	call	sub	# 21fd e8 ce de ff ff 
/*	sub	$0x04,%esi	# 2202 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2205 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xA,%eax	# 2208 	*/.byte 0xB8,0xA,0x0,0x0,0x0
	call	sub	# 220d e8 be de ff ff 
	call	sub	# 2212 e8 b9 de ff ff 
;/   THEN R> OVER U> DUP 0= IF NIP THEN ;
	call	dup	# 2217 e8 4c df ff ff 
	pop	%rax	# 221c 58 
	call	over	# 221d e8 7e df ff ff 
	call	Ugreat	# 2222 e8 d1 ee ff ff 
	call	dup	# 2227 e8 3c df ff ff 
/*	sub	$0x01,%eax	# 222c 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 222f 	*/.byte 0x19,0xC0
	test	%eax,%eax	# 2231 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2233 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2236 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	DIGIT+0x138 	# 223a 	*/.byte 0xF,0x84,0x5,0x0,0x0,0x0
	call	NIP	# 2240 e8 86 ee ff ff 
	ret		# 2245 c3 
;/
;/: >NUMBER ( ud1 c-addr1 u1 -- ud2 c-addr2 u2 ) \ 94
;/  BEGIN
;/    DUP


greatNUMBER:
	call	dup	# 2246 e8 1d df ff ff 
;/  WHILE
	test	%eax,%eax	# 224b 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 224d 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2250 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	greatNUMBER+0xb3 	# 2254 	*/.byte 0xF,0x84,0x9F,0x0,0x0,0x0
;/    >R
	Push	%rax	# 225a 50 
	call	drop	# 225b e8 1c df ff ff 
;/    DUP >R
	call	dup	# 2260 e8 3 df ff ff 
	Push	%rax	# 2265 50 
	call	drop	# 2266 e8 11 df ff ff 
;/    C@ BASE @ DIGIT 0=     \ ud n flag
	call	cload	# 226b e8 60 df ff ff 
/*	sub	$0x04,%esi	# 2270 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2273 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 2276 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	load	# 227b e8 44 df ff ff 
	call	DIGIT	# 2280 e8 88 fe ff ff 
/*	sub	$0x01,%eax	# 2285 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 2288 	*/.byte 0x19,0xC0
;/    IF R> R> EXIT THEN     \ ud n  ( ud = udh udl )
	test	%eax,%eax	# 228a 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 228c 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 228f 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	greatNUMBER+0x60 	# 2293 	*/.byte 0xF,0x84,0xD,0x0,0x0,0x0
	call	dup	# 2299 e8 ca de ff ff 
	pop	%rax	# 229e 58 
	call	dup	# 229f e8 c4 de ff ff 
	pop	%rax	# 22a4 58 
	ret		# 22a5 c3 
;/    SWAP BASE @ UM* DROP   \ udl n udh*base
	call	swap	# 22a6 e8 e5 de ff ff 
/*	sub	$0x04,%esi	# 22ab 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 22ae 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 22b1 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	load	# 22b6 e8 9 df ff ff 
	call	UMmul	# 22bb e8 68 ee ff ff 
	call	drop	# 22c0 e8 b7 de ff ff 
;/    ROT BASE @ UM* D+      \ (n udh*base)+(udl*baseD)
	call	rot	# 22c5 e8 ea de ff ff 
/*	sub	$0x04,%esi	# 22ca 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 22cd 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xF35,%eax	# 22d0 	*/.byte 0xB8,0x35,0xF,0x0,0x0
	call	load	# 22d5 e8 ea de ff ff 
	call	UMmul	# 22da e8 49 ee ff ff 
	call	Dadd	# 22df e8 d0 ec ff ff 
;/    R> 1+ R> 1-
	call	dup	# 22e4 e8 7f de ff ff 
	pop	%rax	# 22e9 58 
/*	inc	%eax	# 22ea 	*/.byte 0xFF,0xC0
	call	dup	# 22ec e8 77 de ff ff 
	pop	%rax	# 22f1 58 
/*	dec	%eax	# 22f2 	*/.byte 0xFF,0xC8
;/  REPEAT
/*	jmp	greatNUMBER	# 22f4 	*/.byte 0xE9,0x4D,0xFF,0xFF,0xFF
;/;
	ret		# 22f9 c3 
;/
;/
;/\  0 0 S" 1234"  >NUMBER H. H. H. H.
;/
;/: /STRING DUP>R - SWAP R> + SWAP ;


rslSTRING:
	Push	%rax	# 22fa 50 
	call	sub	# 22fb e8 d0 dd ff ff 
	call	swap	# 2300 e8 8b de ff ff 
	call	dup	# 2305 e8 5e de ff ff 
	pop	%rax	# 230a 58 
	call	add	# 230b e8 ac dd ff ff 
	call	swap	# 2310 e8 7b de ff ff 
	ret		# 2315 c3 
;/
;/VARIABLE &DOUBLE?

	DB 0x0,0x0
	DB 0x0,0x0
;/VARIABLE &?MINUS
	DB 0x0,0x0,0x0,0x0
;/
;/: DOUBLE? &DOUBLE? @ ;

DOUBLEque:
/*	sub	$0x04,%esi	# 231e 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2321 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2316,%eax	# 2324 	*/.byte 0xB8,0x16,0x23,0x0,0x0
	call	load	# 2329 e8 96 de ff ff 
	ret		# 232e c3 
;/: ?MINUS  &?MINUS @ ;


queMINUS:
/*	sub	$0x04,%esi	# 232f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2332 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x231A,%eax	# 2335 	*/.byte 0xB8,0x1A,0x23,0x0,0x0
	call	load	# 233a e8 85 de ff ff 
	ret		# 233f c3 
;/
;/: NUMBER?       ( addr len -- d1 f1 )
;/                FALSE &DOUBLE? !                \ initially not a double #


NUMBERque:
/*	sub	$0x04,%esi	# 2340 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2343 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 2346 	*/.byte 0xB8,0x0,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 234b 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 234e 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2316,%eax	# 2351 	*/.byte 0xB8,0x16,0x23,0x0,0x0
	call	save	# 2356 e8 85 de ff ff 
;/                OVER C@ [CHAR] - =
	call	over	# 235b e8 40 de ff ff 
	call	cload	# 2360 e8 6b de ff ff 
/*	sub	$0x04,%esi	# 2365 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2368 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2D,%eax	# 236b 	*/.byte 0xB8,0x2D,0x0,0x0,0x0
	call	equ	# 2370 e8 31 ed ff ff 
;/                OVER AND DUP>R
	call	over	# 2375 e8 26 de ff ff 
	call	and	# 237a e8 65 dd ff ff 
	Push	%rax	# 237f 50 
;/                IF      1 /STRING
	test	%eax,%eax	# 2380 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 2382 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2385 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	NUMBERque+0x5f 	# 2389 	*/.byte 0xF,0x84,0x10,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 238f 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2392 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 2395 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	call	rslSTRING	# 239a e8 5b ff ff ff 
;/                THEN
;/                DUP 0=
	call	dup	# 239f e8 c4 dd ff ff 
/*	sub	$0x01,%eax	# 23a4 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 23a7 	*/.byte 0x19,0xC0
;/                IF      R>DROP      FALSE &?MINUS !
	test	%eax,%eax	# 23a9 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 23ab 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 23ae 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	NUMBERque+0xbf 	# 23b2 	*/.byte 0xF,0x84,0x47,0x0,0x0,0x0
/*	lea	0x08(%rsp),%rsp	# 23b8 	*/.byte 0x48,0x8D,0x64,0x24,0x8
/*	sub	$0x04,%esi	# 23bd 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 23c0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 23c3 	*/.byte 0xB8,0x0,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 23c8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 23cb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x231A,%eax	# 23ce 	*/.byte 0xB8,0x1A,0x23,0x0,0x0
	call	save	# 23d3 e8 8 de ff ff 
;/                        2DROP 0 0 FALSE EXIT   \ always return zero on failure
	call	_2DROP	# 23d8 e8 9f ef ff ff 
/*	sub	$0x04,%esi	# 23dd 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 23e0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 23e3 	*/.byte 0xB8,0x0,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 23e8 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 23eb 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 23ee 	*/.byte 0xB8,0x0,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 23f3 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 23f6 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 23f9 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	ret		# 23fe c3 
;/                THEN
;/                0 0 2SWAP >NUMBER
/*	sub	$0x04,%esi	# 23ff 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2402 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 2405 	*/.byte 0xB8,0x0,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 240a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 240d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 2410 	*/.byte 0xB8,0x0,0x0,0x0,0x0
	call	_2SWAP	# 2415 e8 f0 eb ff ff 
	call	greatNUMBER	# 241a e8 27 fe ff ff 
;/                OVER C@ [CHAR] . =              \ next char is a '.'
	call	over	# 241f e8 7c dd ff ff 
	call	cload	# 2424 e8 a7 dd ff ff 
/*	sub	$0x04,%esi	# 2429 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 242c 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2E,%eax	# 242f 	*/.byte 0xB8,0x2E,0x0,0x0,0x0
	call	equ	# 2434 e8 6d ec ff ff 
;/                OVER SWAP 0< AND                     \ more chars to look at
	call	over	# 2439 e8 62 dd ff ff 
	call	swap	# 243e e8 4d dd ff ff 
/*	sar	$0x1F,%eax	# 2443 	*/.byte 0xC1,0xF8,0x1F
	call	and	# 2446 e8 99 dc ff ff 
;/                IF \     DUP 1- TO DP-LOCATION
	test	%eax,%eax	# 244b 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 244d 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 2450 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	NUMBERque+0x18c 	# 2454 	*/.byte 0xF,0x84,0x72,0x0,0x0,0x0
;/			BEGIN
;/                        1 /STRING >NUMBER
/*	sub	$0x04,%esi	# 245a 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 245d 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x1,%eax	# 2460 	*/.byte 0xB8,0x1,0x0,0x0,0x0
	call	rslSTRING	# 2465 e8 90 fe ff ff 
	call	greatNUMBER	# 246a e8 d7 fd ff ff 
;/                        DUP 0=
	call	dup	# 246f e8 f4 dc ff ff 
/*	sub	$0x01,%eax	# 2474 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 2477 	*/.byte 0x19,0xC0
;/                        IF      TRUE &DOUBLE? ! \ mark as a double number
	test	%eax,%eax	# 2479 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 247b 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 247e 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	NUMBERque+0x163 	# 2482 	*/.byte 0xF,0x84,0x1B,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 2488 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 248b 	*/.byte 0x89,0x4,0x2E
/*	mov	$0xFFFFFFFF,%eax	# 248e 	*/.byte 0xB8,0xFF,0xFF,0xFF,0xFF
/*	sub	$0x04,%esi	# 2493 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2496 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2316,%eax	# 2499 	*/.byte 0xB8,0x16,0x23,0x0,0x0
	call	save	# 249e e8 3d dd ff ff 
;/                        THEN
;/  OVER C@ [CHAR] . <>			UNTIL 
	call	over	# 24a3 e8 f8 dc ff ff 
	call	cload	# 24a8 e8 23 dd ff ff 
/*	sub	$0x04,%esi	# 24ad 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 24b0 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x2E,%eax	# 24b3 	*/.byte 0xB8,0x2E,0x0,0x0,0x0
	call	lessgreat	# 24b8 e8 21 ec ff ff 
	test	%eax,%eax	# 24bd 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 24bf 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 24c2 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	NUMBERque+0x11a 	# 24c6 	*/.byte 0xF,0x84,0x8E,0xFF,0xFF,0xFF
;/                THEN    NIP 0=
	call	NIP	# 24cc e8 fa eb ff ff 
/*	sub	$0x01,%eax	# 24d1 	*/.byte 0x83,0xE8,0x1
/*	sbb	%eax,%eax	# 24d4 	*/.byte 0x19,0xC0
;/                R> ?MINUS XOR
	call	dup	# 24d6 e8 8d dc ff ff 
	pop	%rax	# 24db 58 
	call	queMINUS	# 24dc e8 4e fe ff ff 
	call	xor	# 24e1 e8 3e dc ff ff 
;/                IF      >R DNEGATE R>
	test	%eax,%eax	# 24e6 85 c0 
/*	mov	(%rsi,%rbp,1),%eax	# 24e8 	*/.byte 0x8B,0x4,0x2E
/*	lea	0x04(bp),%esi	# 24eb 	*/.byte 0x67,0x8D,0x76,0x4
/*	jz	NUMBERque+0x1c6 	# 24ef 	*/.byte 0xF,0x84,0x11,0x0,0x0,0x0
	Push	%rax	# 24f5 50 
	call	drop	# 24f6 e8 81 dc ff ff 
	call	DNEGATE	# 24fb e8 f0 ea ff ff 
	call	dup	# 2500 e8 63 dc ff ff 
	pop	%rax	# 2505 58 
;/                THEN  FALSE &?MINUS !
/*	sub	$0x04,%esi	# 2506 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2509 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x0,%eax	# 250c 	*/.byte 0xB8,0x0,0x0,0x0,0x0
/*	sub	$0x04,%esi	# 2511 	*/.byte 0x83,0xEE,0x4
/*	mov	%eax,(%rsi,%rbp,1)	# 2514 	*/.byte 0x89,0x4,0x2E
/*	mov	$0x231A,%eax	# 2517 	*/.byte 0xB8,0x1A,0x23,0x0,0x0
	call	save	# 251c e8 bf dc ff ff 
;/;
	ret		# 2521 c3 
;/
