CC	:=	gcc
NAME	:=	recursive-octal-convertor
C_SRC	:=	main.c
C_OBJ	:=	$(C_SRC:.c=.o)
ASM_SRC	:=	octal.asm
ASM_OBJ	:=	$(ASM_SRC:.asm=.o)

all:  $(NAME)

$(NAME):	$(C_OBJ)	$(ASM_OBJ)
	gcc $(C_OBJ) $(ASM_OBJ) -o $(NAME)

%.o:	%.c
	gcc -c $< -o $@

%.o:	%.asm
	nasm -f elf64 $< -o $@

clean:
	rm -rf $(C_OBJ) $(ASM_OBJ)

fclean:	clean
	rm -rf $(NAME)

re:	fclean all
