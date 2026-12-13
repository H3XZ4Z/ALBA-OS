# Contribuir a Alba OS

Gracias por ayudar a mejorar Alba OS. El proyecto está en desarrollo activo y las contribuciones más útiles ahora mismo son pruebas, documentación, diseño y corrección de scripts.

## Antes de empezar

- Lee el estado del proyecto en [`MISION-VISION.md`](MISION-VISION.md).
- Busca si ya existe un issue relacionado.
- Usa una rama nueva para cada cambio.
- No incluyas archivos ISO, imágenes temporales ni registros completos dentro de los commits.

## Construir la ISO

El build requiere Debian 12/13 o Ubuntu reciente, permisos de administrador, conexión a internet y al menos 15 GB libres en una ruta ext4.

```bash
sudo apt update
sudo apt install live-build
git clone https://github.com/H3XZ4Z/ALBA-OS.git
cd ALBA-OS
chmod +x build.sh

sudo ./build.sh          # Normal
sudo ./build.sh gamer    # Gamer
```

La salida se guarda en `build/`. Consulta `build/build.log` si el proceso falla.

## Reportar problemas

Incluye:

- Edición de Alba OS probada: Normal o Gamer
- Método de ejecución: ISO instalada, máquina virtual o hardware físico
- Máquina virtual o modelo del equipo
- CPU, RAM y GPU
- Versión de Debian utilizada para construir
- Pasos exactos para reproducir el problema
- Fragmento relevante de `build/build.log` o mensaje de error

No adjuntes contraseñas, claves privadas ni datos personales.

## Cambios de código y documentación

- Mantén los cambios pequeños y enfocados.
- Usa nombres y rutas existentes.
- Prueba los scripts antes de abrir un pull request.
- Verifica que `README.md`, `MISION-VISION.md` y `index.html` no contradigan el estado del proyecto.
- Para cambios visuales, incluye una captura o descripción del resultado.

## Código de conducta

Sé respetuoso, constructivo y paciente. Los reportes deben centrarse en el problema técnico, no en atacar a las personas.
