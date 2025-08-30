#sudo apt -y install ovmf
#https://github.com/queso-fuego/UEFI-GPT-image-creator - ./bios64_app.bin ./bios64.bin 
set PATH=C:\qemu;%PATH%
qemu-system-x86_64  -boot order=c -boot menu=on -serial stdio  -bios ./OVMF.fd   -hda fat:rw:disk_nmt



