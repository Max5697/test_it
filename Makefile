# ชื่อ Library (มาตรฐานต้องขึ้นต้นด้วย lib และนามสกุล .a)
NAME		= libgnl.a

# Compiler และ Flags
CC			= gcc
CFLAGS		= -Wall -Wextra -Werror

# คำสั่งสำหรับสร้าง Static Library
# r = replace (เพิ่ม/แทนที่ไฟล์), c = create (สร้างถ้ายังไม่มี), s = index (สร้างดัชนีเพื่อค้นหาเร็วขึ้น)
AR			= ar rcs

# การจัดการ BUFFER_SIZE
BUFFER_SIZE	?= 42
D_FLAGS		= -D BUFFER_SIZE=$(BUFFER_SIZE)

# ไฟล์ที่เกี่ยวข้อง
SRC			= get_next_line.c get_next_line_utils.c
OBJ			= $(SRC:.c=.o)

# --- Rules ---

all: $(NAME)

# สร้าง Library จาก Object files
$(NAME): $(OBJ)
	$(AR) $(NAME) $(OBJ)

# คอมไพล์ .c เป็น .o โดยใส่ BUFFER_SIZE
%.o: %.c
	$(CC) $(CFLAGS) $(D_FLAGS) -c $< -o $@

clean:
	rm -f $(OBJ)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re
