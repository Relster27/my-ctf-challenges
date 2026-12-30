#define _GNU_SOURCE
#include <stdio.h>
#include <string.h>

__attribute__((constructor)) void setup(void)
{
        setbuf(stdout, NULL);
        setbuf(stderr, NULL);
}

void main(void)
{
        char buf[128] = {0};

        while (1) {
                printf("> ");
                fgets(buf, sizeof(buf), stdin);

                if (strncmp(buf, "quit", 4) == 0) {
                        exit(0);
                }

                printf(buf);
        }
}
