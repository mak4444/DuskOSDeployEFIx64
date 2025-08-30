#sudo apt -y install ovmf
#https://github.com/queso-fuego/UEFI-GPT-image-creator - ./bios64_app.bin ./bios64.bin 
qemu-system-x86_64  -boot order=c -boot menu=on -serial stdio \
 -enable-kvm \
 -bios ./OVMF.fd \
  -hda fat:rw:disk_nmt
# -hdb /home/max/work/os/simpleboot-main/example/disk.img
#-hdb fat:rw:Forth64S/Meta_x86_64 -cdrom kernel.iso   -hdb  fat:rw:../disk_efi
# -bios /usr/share/ovmf/OVMF.fd \



