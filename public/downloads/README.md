# downloads/ — descargas

Aquí ya no se guardan binarios: los instaladores oficiales se publican en
GitHub Releases (`NO-OPEN-YOLA/yola-releases`) y la web (`/instalar`) los
enlaza directo. La detección de sistema es en el navegador; los enlaces son
siempre clics directos a estos archivos.

## Enlaces oficiales (nombres fijos)

| Plataforma | Archivo | URL |
|---|---|---|
| Windows (instalador) | `YOLA-windows-setup.exe` | `https://github.com/NO-OPEN-YOLA/yola-releases/releases/latest/download/YOLA-windows-setup.exe` |
| Windows (MSI) | `YOLA-windows.msi` | `https://github.com/NO-OPEN-YOLA/yola-releases/releases/latest/download/YOLA-windows.msi` |
| Linux (AppImage) | `YOLA-linux.AppImage` | `https://github.com/NO-OPEN-YOLA/yola-releases/releases/download/linux/YOLA-linux.AppImage` |
| Linux (deb) | `YOLA-linux.deb` | `https://github.com/NO-OPEN-YOLA/yola-releases/releases/download/linux/YOLA-linux.deb` |
| Android (APK) | `YOLA-android.apk` | `https://github.com/NO-OPEN-YOLA/yola-releases/releases/download/android/YOLA-android.apk` |

- **Windows**: cada release estable (`vX.Y.Z`) publica el instalador con su
  nombre versionado (`YOLA_X.Y.Z_x64-setup.exe`) y además los alias de nombre
  fijo de la tabla. El feed del autoupdate es
  `https://github.com/NO-OPEN-YOLA/yola-releases/releases/latest/download/latest.json`.
- **Linux y Android**: releases rolling (prerelease) `linux` y `android`, que
  se reemplazan en cada publicación manteniendo el mismo nombre de archivo.

## Scripts

- `install.ps1` — descarga y ejecuta `YOLA-windows-setup.exe`.
- `install.sh` — Linux x86_64: descarga `YOLA-linux.AppImage` a
  `~/.local/bin/YOLA-linux.AppImage`, le da permiso de ejecución y la abre.

## Retirado

- `yola-daemon-0.1.4-windows-amd64.exe` y `yola-daemon-windows-amd64.exe`:
  daemon viejo (0.1.4), reemplazado por el instalador oficial del desktop.
  Queda en el historial de git.
