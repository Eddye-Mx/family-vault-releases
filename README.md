# Family Vault — descargas

Página de descargas y notas de versión de la app Family Vault (Android).

Cada release de este repositorio aparece en la página con su APK y las notas de su descripción.

## Publicar una versión

1. Escribe las notas en un archivo, una línea por cambio (con o sin `-`).
2. Ejecuta:

```bash
scripts/publish_release.sh 1.0.0+1 ruta/al/app-release.apk notas.md
```

El workflow `pages.yml` regenera `releases.json` y publica la página. También se puede
lanzar a mano desde la pestaña Actions, o editar un release para corregir las notas.
