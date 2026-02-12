#include <fcntl.h>
#include <stdio.h>
#include <unistd.h>
#include "get_next_line.h"

int main(void)
{
	int	fd;
	char *line;

	fd = open("test.txt", O_RDONLY);
	line = get_next_line(fd);
	printf("Result: [%s]\n", line);
	free(line);

	line = get_next_line(fd);
	printf("Result: [%s]\n", line);
	free(line);;
	close(fd);
	return (0);
}
