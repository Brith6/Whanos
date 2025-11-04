# On utilise l'image de base que l'on vient de construire
FROM whanos-c-base

# On copie le code source
COPY . .

# On compile
RUN make

# On définit la commande d'exécution
CMD ["./compiled-app"]