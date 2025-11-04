#include <stdio.h>
#include <unistd.h>

int main() {
    while(1) {
        printf("Hello from C!\n");
        fflush(stdout); // Important pour voir la sortie dans les logs Docker
        sleep(5);
    }
    return 0;
}