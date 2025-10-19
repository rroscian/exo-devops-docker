# TP Docker 3

Ce repository contient les solutions pour le TP Docker 3 avec les étapes suivantes :

## Étape 1
Configuration nginx + php-fpm sans Docker Compose
- Port : 8080
- Containers : HTTP (nginx) + SCRIPT (php-fpm)

## Étape 2  
Configuration nginx + php-fpm + mariadb sans Docker Compose
- Port : 8080
- Containers : HTTP (nginx) + SCRIPT (php-fpm) + DATA (mariadb)

## Étape 3
Conversion de l'étape 2 en Docker Compose

## Utilisation
```bash
cd etapeX
./launch.sh
```

Note:
La machine sur laquelle ont été écrits ces scripts utilise MSYS2 couplé avec Chocolatey, et cela cause un conflit avec la gestion du Working Directory avec Bash sous Windows.
Quoi qu'il se passe fasse, MSYS2 redirige la lecture du chemin courant pour accéder aux bons fichiers depuis les volumes.
Avec chemin absolu, le bash fonctionne proprement.
Avec chemin relatif, docker se bat avec MSYS2 et le chemin ne sort jamais proprement, sauf en trichant avec un chemin absolu.
MSYS procède à une redirection des chemins, et la solution est vraiment faisable en local au cas par cas.
C'est une erreur que l'on retrouve dans de vieux posts Reddit Docker et qui n'a jamais été corrigée depuis 9 ans car WSL a gagné en popularité et la solution au problème est devenue "utilisez WSL".
Ainsi sur ma machine, PWD ne renverra pas le Working Directory actuel, mais cela devrait fonctionner autrement sur d'autres machines (?).
