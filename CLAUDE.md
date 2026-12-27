# CLAUDE.md — family-vault-releases

Sitio estático de descargas (GitHub Pages) para la app Family Vault.

- `site/index.html`: la página. Sin dependencias ni build.
- `scripts/releases.jq`: transforma los releases de GitHub en `site/releases.json` (generado, no se versiona).
- `.github/workflows/pages.yml`: corre al publicar, editar o borrar un release, en push a main y a mano.
- `scripts/publish_release.sh`: crea el release con el APK.

## Reglas

- Este repo está pensado para ser **público**: nada de secretos, código de la app ni datos personales.
- Las notas de release son públicas.
- Los APK van como assets del release, nunca commiteados.
- El texto de los releases se pinta con `textContent`; no usar `innerHTML`.

## Probar en local

```bash
gh api repos/Eddye-Mx/family-vault-releases/releases | jq -f scripts/releases.jq > site/releases.json
python3 -m http.server -d site 8000
```
