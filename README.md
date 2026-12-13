# <img src="./alba-logo.svg" width="52" align="center" /> Alba OS

<div align="center">

### Tu nuevo comienzo en Linux

**Una distribución basada en Debian, ligera, familiar y preparada para jugar.**

[![Sitio web](https://img.shields.io/badge/Sitio_web-Visitar-FF7A4D?style=for-the-badge&logo=internet-explorer&logoColor=white)](https://h3xz4z.github.io/ALBA-OS/)
[![Estado](https://img.shields.io/badge/Estado-Beta_1.0-FFD36B?style=for-the-badge&logo=linux&logoColor=0A1128)](MISION-VISION.md)
[![Licencia](https://img.shields.io/badge/Licencia-GPL--3.0-6B3B72?style=for-the-badge&logo=gnu&logoColor=white)](LICENSE)
[![Instagram](https://img.shields.io/badge/Instagram-Síguenos-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://www.instagram.com/_alba_os/)

</div>

<br>

<img src="./alba-preview.png" alt="Vista previa del escritorio de Alba OS" width="100%">

> Alba OS busca que cambiar de sistema no sea complicado: combina un escritorio XFCE familiar, una instalación gráfica y herramientas listas para usar, sin perder ligereza ni privacidad.

---

## 🌅 ¿Qué es Alba OS?

Alba OS es un proyecto independiente basado en **Debian 13 “trixie”**. Está pensado para personas que llegan desde Windows, macOS u otras distribuciones y quieren una experiencia Linux sencilla, moderna y accesible.

Actualmente se encuentra en **desarrollo activo**, como parte de la versión **Beta 1.0**. La ISO todavía está pendiente de publicación.

| Estado | Plataforma | Arquitectura | Escritorio |
|:---:|:---:|:---:|:---:|
| 🚧 Beta 1.0 | Debian 13 Trixie | 64 bits | XFCE |

---

## ✨ Experiencia familiar

<table>
  <tr>
    <td width="50%">
      <h3>🖥️ Escritorio reconocible</h3>
      XFCE con panel estilo Windows, menú Whisker, bandeja, reloj y un fondo diseñado para ALBA.
    </td>
    <td width="50%">
      <h3>🎮 Lista para jugar</h3>
      Edición Gamer con Steam, Lutris, Wine, GameMode, MangoHud y soporte para controladores.
    </td>
  </tr>
  <tr>
    <td width="50%">
      <h3>📦 Herramientas listas</h3>
      Firefox, LibreOffice, VLC, Flatpak y Flathub disponibles desde el primer arranque.
    </td>
    <td width="50%">
      <h3>🔒 Privacidad ante todo</h3>
      El asistente de voz está diseñado para funcionar localmente, sin enviar voz ni datos a la nube.
    </td>
  </tr>
</table>

---

## 🎮 Elige tu edición

| | Alba OS Normal | Alba OS Gamer |
|:---|:---:|:---:|
| **Ideal para** | Uso diario, oficina y navegación | Juegos y entretenimiento |
| **XFCE** | ✅ | ✅ |
| **Firefox, VLC y LibreOffice** | ✅ | ✅ |
| **Flatpak / Flathub** | ✅ | ✅ |
| **Steam** | ❌ | ✅ |
| **Lutris y Wine** | ❌ | ✅ |
| **GameMode y MangoHud** | ❌ | ✅ |

---

## 💻 Requisitos

### Para construir la ISO

| Componente | Requisito |
|:---|:---|
| Sistema anfitrión | Debian 12/13 recomendado o Ubuntu reciente |
| Permisos | Acceso de administrador (`sudo`) |
| Arquitectura | 64 bits |
| Conexión | Internet |
| Almacenamiento | Al menos 15 GB libres |
| Sistema de archivos | ext4 recomendado |

> ⚠️ Las carpetas compartidas de VirtualBox, NTFS y otros sistemas de archivos con permisos incompatibles pueden provocar errores durante el build.

### Para usar Alba OS

Las cifras siguientes son **estimaciones iniciales** hasta completar pruebas medibles en una máquina virtual y en hardware real.

| Nivel | Procesador | RAM | Almacenamiento | Gráficos |
|:---|:---|:---|:---|:---|
| **Mínimo** | Dual Core 2 GHz | 4 GB estimados | 25 GB estimados | Compatible con XFCE |
| **Recomendado** | Quad Core | 8 GB o más | 50 GB SSD estimados | Aceleración 3D |
| **Gamer** | 4 núcleos o más | 8 GB mínimo / 16 GB recomendado | SSD | GPU compatible |

---

## 🚀 Construir tu propia ISO

```bash
# Instala live-build
sudo apt update
sudo apt install live-build

# Descarga el proyecto
git clone https://github.com/H3XZ4Z/ALBA-OS.git
cd ALBA-OS
chmod +x build.sh

# Edición Normal
sudo ./build.sh

# Edición Gamer
sudo ./build.sh gamer
```

La primera construcción puede tardar entre **20 minutos y 1 hora**.

Las imágenes se guardan en `build/`:

- `alba-normal-FECHA.iso`
- `alba-gamer-FECHA.iso`

Si ocurre un fallo, revisa las últimas líneas de `build/build.log`.

---

## 🗺️ Desarrollo

- [x] Misión, visión e identidad
- [x] Base de construcción con `live-build`
- [x] Tema, fondo, logo y panel estilo Windows
- [x] Ediciones Normal y Gamer
- [x] Construcción inicial de la ISO Beta 1.0
- [ ] Pruebas ampliadas de la ISO Beta 1.0
- [ ] Publicación de la ISO
- [ ] Selector de estilo Windows, macOS o clásico
- [ ] Asistente de voz local “Oye Alba”
- [ ] Pruebas en hardware variado

Consulta la hoja de ruta completa en [`MISION-VISION.md`](./MISION-VISION.md).

---

## 🤝 Contribuir

Toda ayuda suma, especialmente en esta etapa:

- Probar el build en una máquina física o virtual
- Reportar errores y hardware compatible
- Mejorar scripts y documentación
- Diseñar fondos, iconos y variantes del logo
- Traducir guías al inglés y otros idiomas

Abre un issue en GitHub con el entorno usado y las últimas líneas del registro si encuentras un problema.

- [Abrir un issue](https://github.com/H3XZ4Z/ALBA-OS/issues/new/choose)
- [Guía de contribución](CONTRIBUTING.md)
- [Plantilla de reporte de error](.github/ISSUE_TEMPLATE/bug_report.md)

---

## 🌐 Comunidad

<div align="center">

[![Sitio web](https://img.shields.io/badge/ALBA_OS-Sitio_web-FF7A4D?style=for-the-badge)](https://h3xz4z.github.io/ALBA-OS/)
[![GitHub](https://img.shields.io/badge/GitHub-Repositorio-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/H3XZ4Z/ALBA-OS)
[![Instagram](https://img.shields.io/badge/Instagram-@_alba__os-E4405F?style=for-the-badge&logo=instagram&logoColor=white)](https://www.instagram.com/_alba_os/)
[![Facebook](https://img.shields.io/badge/Facebook-Comunidad-1877F2?style=for-the-badge&logo=facebook&logoColor=white)](https://www.facebook.com/share/1FiRNWwqCS/)

</div>

---

## Licencia

La licencia prevista para el proyecto es **GPL-3.0**.

Alba OS es un proyecto independiente basado en Debian. No está afiliado ni respaldado por Debian ni por sus desarrolladores.
