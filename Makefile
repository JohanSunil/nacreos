FILES = ./build/kernel.asm.o ./build/kernel.o
INLCUDES = -I./src # for johan: This is a flag group. hence the -I. DO NOT REMOVE IT.
FLAGS = -g -ffreestanding -falign-jumps -falign-functions -falign-labels -falign-loops -fstrength-reduce -fomit-frame-pointer -finline-functions -Wno-unused-functions -fno-builtin -Werror -Wno-unused-label -Wno-cpp -Wno-unused-parameter -nostdlib -nostartfiles -nodefaultlibs -Wall -O0 -Iinc
.PHONY: build clean run

./bin/kernel.bin: $(FILES)
	mkdir -p ./bin ./build
	i686-elf-ld -g -relocatable $(FILES) -o ./build/kernelfull.o
	i686-elf-gcc $(FLAGS) -T ./src/linker.ld -o ./bin/kernel.bin -ffreestanding -O0 -nostdlib ./build/kernelfull.o
./bin/boot.bin: ./src/boot/boot.asm
	mkdir -p ./bin ./build
	nasm -f bin ./src/boot/boot.asm -o ./bin/boot.bin
./build/kernel.asm.o: ./src/kernel.asm
	mkdir -p ./bin ./build
	nasm -f elf -g ./src/kernel.asm -o ./build/kernel.asm.o
./build/kernel.o: ./src/kernel.c
	i686-elf-gcc $(INCLUDES) $(FLAGS) -c ./src/kernel.c -o ./build/kernel.o

clean:
	rm -f ./bin/boot.bin ./bin/kernel.bin ./bin/os.bin ./build/kernel.asm.o ./build/kernelfull.o
	
build: ./bin/boot.bin ./bin/kernel.bin 
	mkdir -p ./bin ./build
	rm -f ./bin/os.bin
	dd if=./bin/boot.bin >> ./bin/os.bin
	dd if=./bin/kernel.bin >> ./bin/os.bin
	dd if=/dev/zero bs=512 count=100 >> ./bin/os.bin

run: build
	qemu-system-x86_64 -hda ./bin/os.bin
