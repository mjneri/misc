// ---------------------------------------------------------------------
// toggle-gpio.c
//
//   This is an example of simple GPIO access with the libGPIOd library.
//
// Copyright 2018 Christophe BLAESS (christophe@blaess.fr)
// License GPL v2.
// ---------------------------------------------------------------------

#include <gpiod.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main(void)
{
	int value = 1;
	int offset;

    printf("Hook a Logic analyzer on GPIO25 and watch it toggle!\r\n");

	// if (argc != 3) {
	// 	fprintf(stderr, "usage: %s <controler> <offset>\n", argv[0]);
	// 	exit(EXIT_FAILURE);
	// }
	// if (sscanf(argv[2], "%d", &offset) != 1) {
	// 	fprintf(stderr, "invalid offset: %s\n", argv[2]);
	// 	exit(EXIT_FAILURE);
	// }
	for (;;) {
		// gpiod_ctxless_set_value(argv[1], offset, value, 0, argv[0], (void (*)(void *))usleep, (void *)500000);
        gpiod_ctxless_set_value("0", 25, value, 0, "test", (void (*)(void *))usleep, (void *)500000);
		value = 1 - value;
	}
	return EXIT_SUCCESS;
}
