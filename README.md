# 📂 Ofolder

**Ofolder** es un sistema ligero y automatizado para Linux diseñado para mantener tus carpetas organizadas en tiempo real. Utiliza `inotify-tools` para monitorear eventos de archivos y un potente script de Bash para clasificar automáticamente todo tu contenido según tus preferencias.

---

## 🚀 Características

* **Clasificación Automática:** Organiza archivos nuevos según su extensión en carpetas ordenadas (`Documents`, `Pictures`, `Compress`, `Audios`, `Videos`, `Software`, `Code`, `Disks`, `Other`).
* **Totalmente Expansible:** No te limites a la carpeta de descargas; puedes adaptar el script para monitorear cualquier directorio y crear tus propias categorías personalizadas fácilmente.
* **Monitoreo en Tiempo Real:** Reacciona instantáneamente ante la finalización de descargas o movimientos de archivos.
* **Ejecución como Servicio:** Se ejecuta de forma persistente en segundo plano mediante `systemd`.
* **Consumo Eficiente:** Utiliza un retardo de evento (`event-action-delay`) para asegurar que el archivo esté completamente escrito antes de ser procesado.

---

## 🛠️ Categorías por Defecto

| Carpeta | Tipos de archivos |
| --- | --- |
| **`Documents`** | `txt`, `md`, `pdf`, `odt`, `docx`, `xlsx`, `epub`, etc. |
| **`Pictures`** | `jpg`, `png`, `webp`, `gif`, `svg`, `ico`, etc. |
| **`Compress`** | `zip`, `rar`, `7z`, `tar`, `gz`, `zst`, etc. |
| **`Audios`** | `mp3`, `wav`, `flac`, `ogg`, `m4a`, etc. |
| **`Videos`** | `mp4`, `mkv`, `avi`, `mov`, `webm`, `srt`, etc. |
| **`Software`** | `AppImage`, `deb`, `rpm`, `flatpak`, `bin`, `exe`, etc. |
| **`Code`** | `sh`, `py`, `cpp`, `js`, `ts`, `html`, `css`, `rs`, `go`, etc. |
| **`Disks`** | `iso`, `img`, `dmg`, `vhd`, `qcow2`, etc. |

---

## 📥 Instalación

### 1. Preparar el script

Asegúrate de que tu script **`Ofolder.sh`** tenga permisos de ejecución:

```bash
chmod +x /ruta/a/tu/Ofolder.sh

```

### 2. Configurar el servicio de Systemd

Crea el archivo de servicio:

```bash
nano ~/.config/systemd/user/Ofolder.service

```

Pega la siguiente configuración.

> **Nota importante:** Asegúrate de reemplazar `/home/TU_USUARIO/Downloads` por la ruta exacta de la carpeta que deseas monitorear y `/home/TU_USUARIO/path/to/Ofolder.sh` por la ruta real donde guardaste el script.

```ini
[Unit]
Description=Vigila la carpeta Downloads y organiza archivos nuevos

[Service]
ExecStart=/usr/bin/inotifywait -m -e close_write -e moved_to /home/TU_USUARIO/Downloads --format '%f' --event-action-delay 1 | while read -r file; do /home/TU_USUARIO/path/to/Ofolder.sh; done
Restart=always

[Install]
WantedBy=default.target

```

### 3. Activar el servicio

Recarga la configuración de usuario, habilita e inicia el servicio:

```bash
systemctl --user daemon-reload
systemctl --user enable --now Ofolder.service

```

Para verificar que esté funcionando correctamente:

```bash
systemctl --user status Ofolder.service

```

---

## 💡 Personalización

El script es altamente flexible. Puedes abrir `Ofolder.sh` en cualquier editor de texto para:

* **Añadir categorías:** Crea nuevos arreglos (arrays) y añade nuevas condiciones para clasificar archivos específicos.
* **Cambiar carpetas:** Si tu carpeta de descargas tiene un nombre distinto (por ejemplo, `~/Downloads-Work`), simplemente modifica la variable de ruta en el script y la ruta dentro del archivo `.service`.

---

## 📜 Licencia

Este proyecto es de código abierto. Siéntete libre de adaptarlo a tus necesidades.
