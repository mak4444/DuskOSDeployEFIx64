
FORTH_SRC = promram.4 \
 disk_nmt/ForthSrc/kernel.fs \
 disk_nmt/ForthSrc/PRIM.4 \
 disk_nmt/ForthSrc/HPROC.4 \
 disk_nmt/ForthSrc/src_VARS.4 \
 disk_nmt/ForthSrc/NUMB_IO.4 \
 disk_nmt/ForthSrc/LITERAL.4 \
 disk_nmt/ForthSrc/INTERP.4 \
 disk_nmt/ForthSrc/dusk.4th \
 disk_nmt/ForthSrc/fstart.4 \
 disk_nmt/ForthSrc/INCLUDE.4 \
 Meta_x86_64/SRC/gasm64.4th \
 Meta_x86_64/SRC/tc.f \
 src/global.4 \
 Meta_x86_64/SRC/mlist.f \
 Meta_x86_64/SRC/lex.4th \
 Meta_x86_64/mhead0.f \
 Meta_x86_64/SRC/macroopt.4 \
 Meta_x86_64/SRC/x86.4th \
 src/xcomp/glue.fs \
 src/xcomp/boot.fs

all:	forth.efi

Meta_x86_64/Mak64CppForth: Meta_x86_64/Mak64Forth.cpp 
	g++ -o $@ $< -Wreturn-type

forth.efi: $(FORTH_SRC) Meta_x86_64/Mak64CppForth
	./FComp.sh

run:	all
	./copyefi.sh
	./qemuboot.sh 

clean:
	rm -f forth.efi
	
