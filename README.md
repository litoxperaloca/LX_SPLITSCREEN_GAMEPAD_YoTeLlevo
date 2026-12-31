# LX Yo Te Llevo Split-Screen + Gamepad [B42]

![LX Yo Te Llevo Split-Screen + Gamepad](42/poster.png)

`Project Zomboid B42.23+` · `v0.1.0` · `CC0`

[English](#english) · [Español](#español)

## English

[Yo Te Llevo](https://steamcommunity.com/sharedfiles/filedetails/?id=3862112484) (carry a teammate with wounded legs on your shoulders) for two players on one PC, with a controller each. The original only starts on an online server. It needs that mod enabled and must load after it.

| Who | What to do |
|---|---|
| The helper | Stand next to the wounded player, press X and choose **Carry on your shoulders**. |
| The wounded player | The question shows on their half of the screen: A accepts, B declines. It closes by itself after 20 seconds. |
| Whoever carries | Walk or run. B puts them down. |
| Whoever is carried | B asks to be put down. Y opens their inventory. |

The option only shows when the other player has a leg or foot wound. With keyboard and mouse use right-click; there, aiming also puts them down, like in the original.

Nothing of the original is redistributed: its files are read from your installed copy and patched in memory. If an update changes a snippet, that patch is skipped and you are told on screen when the game starts. So far it was only tested outside the game, with its own Lua engine and two simulated controllers.

## Español

Parche de [Yo Te Llevo](https://steamcommunity.com/sharedfiles/filedetails/?id=3862112484) (cargar al hombro a un compañero herido en las piernas) para dos jugadores en la misma PC, con un mando cada uno. El original solo arranca en un servidor online. Necesita ese mod activo y va después de él. No se redistribuye nada del original: sus archivos se leen de tu copia instalada y se parchean en memoria. Si una actualización cambia un fragmento, ese parche se omite y se avisa en pantalla al empezar la partida.

### Con mando

| Quién | Qué hacer |
|---|---|
| El que ayuda | Pararse al lado del herido, X y elegir **Cargar al hombro**. |
| El herido | Le sale la pregunta en su mitad de la pantalla: A acepta, B rechaza. A los 20 segundos se cierra sola. |
| El que carga | Caminar o correr. B lo baja. |
| El cargado | B pide que lo baje. Y abre su inventario: puede vendarse o comer mientras el otro está quieto. |

La opción aparece solo si el otro tiene una herida en las piernas o los pies. Con teclado y mouse es igual, con clic derecho; ahí apuntar también lo baja, como en el original.

Se sueltan solos si alguno se cae, muere o sube a un vehículo.

### Cómo está hecho

- `42/media/lua/**/AyudarCompanero/*.lua`: parches de texto sobre los archivos del original. Los genera `_claude_work/scripts/gen_yotellevo_split.py`; no se editan a mano.
- `LXYL_Core.lua`: lo que falta sin servidor. Quién es cada jugador, cómo se hablan los dos lados en la misma PC, un reloj que se detiene en pausa y cuándo trabaja cada parte.
- `LXYL_Pad.lua`: la pregunta y los avisos de botones en cada mitad.
- `AnimSets/player/actions/LXYL_*.xml`: la pose no cambia mientras alguno hace otra acción. Usan las animaciones del original.
- `LXYL_Patch.lua`, `LXYL_Notice.lua` y `LXYL_Target.lua` también son generados.
- `workshop/`: lo que se publica en Steam (ver su README).

### Probar

Desde `_claude_work`:

    python scripts/gen_yotellevo_split.py
    bash scripts/test_yotellevo_split.sh

La segunda tarda unos 6 minutos. Corre también el original sin parches y verifica que cada error se reproduzca. `tests/yotellevo_perf_bench.lua` mide las llamadas al motor por cuadro.

### Límites

- Probado solo fuera del juego, con su motor de Lua, dos mandos simulados y personajes de mentira. Falta verlo en partida, sobre todo las animaciones y la pose mientras el cargado se venda.
- Si el que carga trepa una ventana o una cerca con el teclado, el cargado pasa con él.
- Para usarlo online tiene que estar en el servidor y en todas las PC, igual que el original. No se probó en un servidor de verdad.
