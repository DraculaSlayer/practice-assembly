NASM = nasm
FLAGS = -f elf64
LINKER = ld

gg: main.o
	$(LINKER) main.o -o gg

main.o: main.s
	$(NASM) $(FLAGS) main.s

clean:
	rm *.o gg
