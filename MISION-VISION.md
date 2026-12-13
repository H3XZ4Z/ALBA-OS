# Alba OS: misión, visión y plan

## Misión
Hacer que dar el salto a Linux sea fácil, familiar y sin miedo. Alba OS ofrece un sistema ligero, listo para jugar y con un asistente de voz local, pensado para quien viene de Windows, macOS u otros sistemas.

## Visión
Ser la distro a la que cualquiera pueda cambiarse en minutos: se instala sin complicaciones, se ve como el sistema que ya conoces, corre bien en equipos modestos y respeta tu privacidad. Y tener una comunidad abierta y global que la mejore cada día.

## Valores
- **Facilidad**: instalación gráfica, todo funcionando de caja.
- **Ligereza**: una ISO aproximada de 3.4 GB y poco consumo de RAM.
- **Familiaridad**: selector de estilo (Windows, macOS, clásico).
- **Privacidad**: el asistente de voz funciona 100% en local, sin telemetría.
- **Comunidad**: código abierto, transparente y abierto a colaborar.

## Qué es Alba OS
- **Base**: Debian estable (trixie), con el repositorio de backports habilitado para kernel y Mesa más recientes.
- **Escritorio**: XFCE + LightDM, con Whisker Menu y Plank para los distintos estilos.
- **Instalador**: Calamares.
- **Ediciones**:
  - **Alba OS Normal**: ligera, con lo esencial (Firefox, LibreOffice, VLC, Flatpak/Flathub).
  - **Alba OS Gamer**: suma Steam, Lutris, Wine, GameMode, MangoHud, Gamescope y driver NVIDIA.
- **Asistente de voz** "Oye Alba" (Vosk, español, local).

## Qué NO es Alba OS
- No es una distro para expertos que quieren configurarlo todo desde cero.
- No es un proyecto con telemetría ni servicios en la nube obligatorios.

## Estado actual
**Versión actual: Beta 1.0. La ISO todavía está pendiente de publicación.**

- [x] Misión, visión e identidad (nombre, colores, eslogan)
- [x] Esqueleto de construcción con `live-build` (ediciones normal y gamer)
- [x] ISO Beta 1.0 construida y probada inicialmente en máquina virtual
- [x] Tema (Greybird + Papirus), fondo de pantalla, logo y panel estilo Windows incluidos y probados en la ISO construida
- [ ] Más fondos de pantalla y variantes de logo
- [ ] Selector de estilo
- [ ] Asistente de voz
- [ ] Proton-GE preinstalado (hoy se usa el Proton incluido en Steam)
- [ ] Kernel y Mesa desde backports instalados por defecto (hoy solo está habilitado el repositorio)

## Plan de desarrollo
1. **Beta 1.0**: preparar la ISO inicial con `live-build`, XFCE y Calamares. *(ISO construida; pendiente de publicación y pruebas ampliadas)*
2. **Identidad visual**: tema, iconos, fondos de pantalla y logo.
3. **Selector de estilo**: script que cambia panel, tema, dock y atajos.
4. **Edición Gamer**: pulir paquetes y drivers; evaluar si pasa a ser casilla del instalador en vez de ISO aparte.
5. **Asistente de voz**: Vosk + reglas + palabra de activación.
6. **Pruebas internas** en hardware variado con 2-3 personas.
7. **Publicación de la ISO**: publicar la imagen y habilitar donaciones (Ko-fi / Sponsors).
8. **Comunidad**: Discord, plantillas de bugs, colaboradores y hoja de ruta pública.

## Identidad
- **Nombre**: Alba OS (amanecer, nuevo comienzo).
- **Logo**: semicírculo (sol) sobre una línea de horizonte.
- **Colores**: degradado naranja coral a amarillo cálido sobre azul noche.
- **Tipografía**: Nunito o Poppins para títulos, Inter para texto.
- **Eslogan**: "Tu nuevo comienzo en Linux".

## Donaciones
Todo lo recaudado se usa para equipos de pruebas, dominio y hosting, y más tiempo de desarrollo. Se publicarán metas y gastos de forma transparente.
