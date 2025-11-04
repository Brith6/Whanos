CC=gcc
CFLAGS=-Wall -Wextra -std=c11
# Ajout des LDFLAGS pour la liaison
LDFLAGS=-static

all: compiled-app

# On ajoute $(LDFLAGS) ici
compiled-app: main.o
	$(CC) $(CFLAGS) $(LDFLAGS) -o compiled-app main.o

main.o: main.c
	$(CC) $(CFLAGS) -c main.c

clean:
	rm -f *.o compiled-app