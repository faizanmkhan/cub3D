CC = gcc
CFLAGS = -Wall -Wextra -Werror -I../mlx -Ilibft -Ignl -g
LDFLAGS = -L../mlx -lmlx -lX11 -lXext -lm

LIBFT_SRCS = $(wildcard libft/*.c)
GNL_SRCS = gnl/get_next_line.c

SRCS = main.c renderer.c renderer_draw.c renderer_draw_helper2.c renderer_draw_helper.c renderer_ray.c renderer_ray_helper.c movement.c init.c init_helper.c parse_map.c movement_direction.c \
	parse_map_alloc_helper.c parse_map_helpers2.c parse_map_helpers.c parse_map_pctx.c parse_pctx_helper.c parse_map_alloc.c parse_map_texture.c parse_map_flood.c parse_flood_helper.c \
	$(LIBFT_SRCS) $(GNL_SRCS)
OBJS = $(SRCS:.c=.o)

NAME = minimal_cub3d

all: $(NAME)

$(NAME): $(SRCS)
	$(CC) $(CFLAGS) $(SRCS) -o $(NAME) $(LDFLAGS)

clean:
	rm -f $(OBJS)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re