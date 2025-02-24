##
## EPITECH PROJECT, 2024
## delivery
## File description:
## Makefile
##

NAME	:=	libasm.so

SRC	:=	my_strlen.asm	\
		my_strchr.asm 	\
		my_strrchr.asm 	\
		my_memset.asm	\
		my_strcmp.asm	\
		my_strncmp.asm	\
		my_strcasecmp.asm	\
		my_memcpy.asm	\
		my_memmove.asm	\
		my_strpbrk.asm 	\
		my_strcspn.asm  \
		my_strstr.asm	\
		my_index.asm 	\
		my_rindex.asm 	\

OBJ = $(SRC:.asm=.o)

%.o: %.asm
	nasm -f elf64 $< -o $@

$(NAME): $(OBJ)
	ld -shared $(OBJ) -o $(NAME)

all: $(NAME)

clean:
	rm -f *~
	rm -f #*#
	rm -f $(OBJ)

fclean:	clean
	rm -f $(NAME)

re:	fclean all

.PHONY:	all clean fclean re