<p align="center"><a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo"><img src=".github/img/portada.es.jpg" alt="Yo Te Llevo Split. Herido en la pierna, al hombro del otro." width="100%"></a></p>

<p align="center">
  <a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo/archive/refs/heads/main.zip"><img src=".github/img/b-zip.es.svg" alt="Descargar ZIP"></a>
  <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3862112484"><img src=".github/img/b-orig.es.svg" alt="Mod original"></a>
  <a href="#mods"><img src=".github/img/b-todos.es.svg" alt="Todos los mods LX"></a>
</p>

<div align="center">

[English](README.md) · **Español** · [Русский](README.ru.md)

`Project Zomboid B42.23+` · `CC0` · [Novedades](CHANGELOG.md)

</div>

# LX Yo Te Llevo Split-Screen + Gamepad

[Yo Te Llevo](https://steamcommunity.com/sharedfiles/filedetails/?id=3862112484) deja cargar al hombro a un compañero herido en las piernas, pero solo arranca en un servidor online. Acá funciona también en una partida local, con un mando cada uno.

<table>
  <tr>
    <td width="33%" valign="top">X para ofrecerte. A tu amigo le llega la pregunta en su mitad.</td>
    <td width="33%" valign="top">Cualquiera de los dos carga al otro, y B lo baja.</td>
    <td width="33%" valign="top">Mientras el otro está quieto, el cargado puede vendarse o comer.</td>
  </tr>
</table>

> [!NOTE]
> **Versión temprana.** Probada solo fuera del juego, con su motor de Lua, dos mandos simulados y personajes de mentira. Falta verla en partida, sobre todo las animaciones y la pose mientras el cargado se venda.

<h3><img src=".github/img/t-hace.es.svg" alt="Qué hace" width="100%"></h3>

- **Ofrecerse con X.** Parate al lado de tu amigo con una herida en las piernas o los pies, apretá X y elegí cargarlo.
- **La pregunta sale en su mitad.** A acepta, B rechaza. A los 20 segundos se cierra sola y devuelve el mando.
- **B para bajarlo.** Lo puede apretar cualquiera de los dos, con el aviso del botón en cada mitad.
- **El stick derecho no molesta.** En el original, rozarlo cuenta como apuntar y baja a tu amigo.
- **Sin trepar con el otro encima.** Al lado de una ventana o una cerca, B sigue siendo bajarlo.
- **La pausa no corta la animación.** Levantar y bajar te esperan.
- **Liviano.** En pantalla dividida, sin nadie cargado ni pedidos abiertos no trabaja.
- **No se redistribuye nada de Yo Te Llevo.** Sus archivos se leen de tu copia instalada, se parchean en memoria y se ejecutan desde ahí. Si una actualización cambia un fragmento, ese parche se omite y se avisa en pantalla al empezar la partida.

<h3><img src=".github/img/t-mando.es.svg" alt="Con el mando" width="100%"></h3>

| Quién | Qué hacer |
|---|---|
| El que ayuda | Pararse al lado del herido, <kbd>X</kbd> y elegir **Cargar al hombro**. |
| El herido | Le sale la pregunta en su mitad de la pantalla: <kbd>A</kbd> acepta, <kbd>B</kbd> rechaza. A los 20 segundos se cierra sola. |
| El que carga | Caminar o correr. <kbd>B</kbd> lo baja. |
| El cargado | <kbd>B</kbd> pide que lo baje. <kbd>Y</kbd> abre su inventario: puede vendarse o comer mientras el otro está quieto. |

La opción aparece solo si el otro tiene una herida en las piernas o los pies. Con teclado y mouse es igual, con clic derecho; ahí apuntar también lo baja, como en el original. Se sueltan solos si alguno se cae, muere o sube a un vehículo.

<h3><img src=".github/img/t-instalar.es.svg" alt="Instalación" width="100%"></h3>

**Necesita:** [Yo Te Llevo](https://steamcommunity.com/sharedfiles/filedetails/?id=3862112484).

1. **Bajá el ZIP.** Todavía no está en Steam: [descargalo de acá](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo/archive/refs/heads/main.zip), descomprimilo y copiá la carpeta a tus mods, como se explica más abajo. En Steam, suscribite a [Yo Te Llevo](https://steamcommunity.com/sharedfiles/filedetails/?id=3862112484).
2. **Poné el LX abajo.** En **Mods**, en el menú principal, activá todos y dejá este después de Yo Te Llevo. El `mod.info` ya lo declara. Con activarlo una vez alcanza para todos los jugadores. Las partidas guardadas tienen su propia lista: cambiala también ahí.

<details>
<summary><b>Instalar a mano</b></summary>

1. Descargá [el ZIP](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo/archive/refs/heads/main.zip) y descomprimilo.
2. Cambiale el nombre a la carpeta `LX_SPLITSCREEN_GAMEPAD_YoTeLlevo-main` por `LX_SPLITSCREEN_GAMEPAD_YoTeLlevo` y copiala a tu carpeta de mods:
   - Windows: `C:\Users\<vos>\Zomboid\mods\`
   - Linux: `~/Zomboid/mods/`
   - macOS: `~/Library/Application Support/Zomboid/mods/`
3. Tiene que quedar `...\Zomboid\mods\LX_SPLITSCREEN_GAMEPAD_YoTeLlevo\42\mod.info`. Abrí el juego, entrá a **Mods** y activalo.

</details>

### Límites conocidos

- Si el que carga trepa una ventana o una cerca con el teclado, el cargado pasa con él.
- Para usarlo online tiene que estar en el servidor y en todas las PC, igual que el original. No se probó en un servidor de verdad.

<a name="mods"></a>

<h3><img src=".github/img/t-suite.es.svg" alt="Más mods para dos" width="100%"></h3>

**Los mods preguntan por «el jugador». Siempre contesta el 1.** La pantalla dividida es la modalidad con más bugs de la B42 estable, y los mods que valen la pena están pensados para un jugador o para online. Con mando es peor: el apuntado nuevo ni siquiera deja dispararle a un zombi en el suelo. Los mods LX cierran esa brecha. Cada uno funciona por separado: instalá solo los que precises.

<p align="center">
<a href="https://github.com/litoxperaloca/LX_SplitAim"><img src=".github/img/m-split-aim.jpg" alt="Split Aim. Volvé a pegarle al que está en el piso." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BanditsSplit"><img src=".github/img/m-bandits-split.jpg" alt="Bandits Split. Los bandidos ya saben que son dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad"><img src=".github/img/m-extraction.jpg" alt="Extraction Mode. Entren los dos. Salgan los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TaxiDriver"><img src=".github/img/m-taxi-driver.jpg" alt="Taxi Driver. Pedí un taxi en pleno apocalipsis." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS"><img src=".github/img/m-juan-de-los-muertos.jpg" alt="Juan de los Muertos. Matamos a sus seres queridos. ¿En qué le puedo servir?" width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_ALifeSplit"><img src=".github/img/m-a-life-split.jpg" alt="A-Life Split. Los NPC ven a los dos. Y actúan en consecuencia." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_CoopFixes"><img src=".github/img/m-coop-fixes.jpg" alt="Co-op Fixes. El parche que hay que poner primero." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HeliPackSplit"><img src=".github/img/m-heli-pack.jpg" alt="Heli Pack Split. El jugador 2 también vuela." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE"><img src=".github/img/m-joyride.jpg" alt="Joyride Split. Uno maneja. El otro dispara desde el techo." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand"><img src=".github/img/m-companion-command.jpg" alt="Companion Command. Una cuadrilla para cada uno." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING"><img src=".github/img/m-quick-build.jpg" alt="Quick Build. Construí sin abrir la ventana gigante." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE"><img src=".github/img/m-starter-kit.jpg" alt="Starter Kit. Escopeta, machete y mochila desde el minuto uno." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE"><img src=".github/img/m-skills-boost.jpg" alt="Skills Boost. Arrancá peleando, no subiendo niveles." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NextGenNPCSplit"><img src=".github/img/m-nextgen-npc.jpg" alt="NextGen NPC Split. Amy cocina para los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC"><img src=".github/img/m-living-npc.jpg" alt="Living NPC Split. Dos familias. Una pantalla." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend"><img src=".github/img/m-revive-friend.jpg" alt="Revive Friend Split. Un botón para levantar a tu amigo." width="15%"></a>
<img src=".github/img/m-yo-te-llevo-aca.jpg" alt="Yo Te Llevo Split. Herido en la pierna, al hombro del otro." width="15%">
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL"><img src=".github/img/m-last-hospital.jpg" alt="Last Hospital Split. La misma historia, contada a los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me"><img src=".github/img/m-stay-with-me.jpg" alt="Stay With Me Split. Ella se queda con los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod"><img src=".github/img/m-girlfriend.jpg" alt="Girlfriend Mod Split. Una pareja para cada uno." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TheodoreSplit"><img src=".github/img/m-theodore.jpg" alt="Theodore Split. Tu hijo por fin los ve a los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NPCBasesSplit"><img src=".github/img/m-npc-bases.jpg" alt="NPC Bases Split. El mapa se sigue poblando mientras viajan." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HydeCoSplit"><img src=".github/img/m-underground.jpg" alt="Knox Underground Split. Bajen los dos. Cada uno con su máscara." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER"><img src=".github/img/m-texture-optimizer.jpg" alt="Texture Optimizer. Aparece un auto y la pantalla no se congela." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_GunworksSplit"><img src=".github/img/m-gunworks.jpg" alt="Gunworks Split. La granada cae donde apuntás." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_LifestyleSplit"><img src=".github/img/m-lifestyle.jpg" alt="Lifestyle Split. Bailen juntos. El mundo ya se terminó." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_RasBodySplit"><img src=".github/img/m-ras-body.jpg" alt="ra’s Body Split. El jugador 2 vuelve tal como lo dejaste." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp"><img src=".github/img/m-bandits-vehicles.jpg" alt="Bandits Vehicles Split. Vienen en auto. Y ahora van por los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs"><img src=".github/img/m-low-pc.jpg" alt="Better Performance. Que la pila de muertos no te frene el juego." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE"><img src=".github/img/m-split-performance.jpg" alt="Split-Screen Performance. El juego pinta todo dos veces. Este mod lo reparte." width="15%"></a>
</p>

<details>
<summary><b>Qué hace cada uno</b></summary>

- [LX Split Aim](https://github.com/litoxperaloca/LX_SplitAim). Volvé a pegarle al que está en el piso.
- [LX Bandits Split-Screen Fix](https://github.com/litoxperaloca/LX_BanditsSplit). Los bandidos ya saben que son dos.
- [LX Extraction Mode Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad). Entren los dos. Salgan los dos.
- [LX Taxi Driver](https://github.com/litoxperaloca/LX_TaxiDriver). Pedí un taxi en pleno apocalipsis.
- [LX Juan de los Muertos](https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS). Matamos a sus seres queridos. ¿En qué le puedo servir?
- [LX A-Life Split-Screen Fix](https://github.com/litoxperaloca/LX_ALifeSplit). Los NPC ven a los dos. Y actúan en consecuencia.
- [LX Coop Fixes](https://github.com/litoxperaloca/LX_CoopFixes). El parche que hay que poner primero.
- [LX Heli Pack Split-Screen Fix](https://github.com/litoxperaloca/LX_HeliPackSplit). El jugador 2 también vuela.
- [LX Joyride Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE). Uno maneja. El otro dispara desde el techo.
- [LX Companion Command Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand). Una cuadrilla para cada uno.
- [LX Split-Screen Quick Build](https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING). Construí sin abrir la ventana gigante.
- [LX Split-Screen Welcome Package](https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE). Escopeta, machete y mochila desde el minuto uno.
- [LX Split-Screen Skills Boost](https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE). Arrancá peleando, no subiendo niveles.
- [LX NextGen NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_NextGenNPCSplit). Amy cocina para los dos.
- [LX Living NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC). Dos familias. Una pantalla.
- [LX Revive Friend Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend). Un botón para levantar a tu amigo.
- [LX Last Hospital Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL). La misma historia, contada a los dos.
- [LX Stay With Me Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me). Ella se queda con los dos.
- [LX Girlfriend Mod Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod). Una pareja para cada uno.
- [LX Theodore Split-Screen Fix](https://github.com/litoxperaloca/LX_TheodoreSplit). Tu hijo por fin los ve a los dos.
- [LX NPC Bases Split-Screen Fix](https://github.com/litoxperaloca/LX_NPCBasesSplit). El mapa se sigue poblando mientras viajan.
- [LX HydeCo Underground Split-Screen Fix](https://github.com/litoxperaloca/LX_HydeCoSplit). Bajen los dos. Cada uno con su máscara.
- [LX Split-Screen Texture Optimizer](https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER). Aparece un auto y la pantalla no se congela.
- [LX Gunworks Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_GunworksSplit). La granada cae donde apuntás.
- [LX Lifestyle Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_LifestyleSplit). Bailen juntos. El mundo ya se terminó.
- [LX ra's Body Mod Split-Screen Fix](https://github.com/litoxperaloca/LX_RasBodySplit). El jugador 2 vuelve tal como lo dejaste.
- [LX Bandits Vehicles Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp). Vienen en auto. Y ahora van por los dos.
- [LX Better Performance on Low PCs](https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs). Que la pila de muertos no te frene el juego.
- [LX Split-Screen Performance](https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE). El juego pinta todo dos veces. Este mod lo reparte.

</details>

¿Encontraste un error? [Contalo acá](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo/issues) y sumá el final de tu archivo `console.txt`.

Si estos mods te arreglaron el coop, podés invitarme un café.

<a href="https://ko-fi.com/T2O829VMQJ"><img src=".github/img/b-cafe.es.svg" alt="Invitame un café"></a>

### Licencia

**CC0 1.0 Universal**, dominio público. Hacé lo que quieras: copialo, modificalo, metelo en un modpack, publicalo, vendelo. No hace falta permiso ni crédito (aunque siempre se agradece). Ver [`LICENSE`](LICENSE).

<details>
<summary><b>Cómo está hecho</b></summary>

- `42/media/lua/**/AyudarCompanero/*.lua`: parches de texto sobre los archivos del original. Los genera `_claude_work/scripts/gen_yotellevo_split.py`; no se editan a mano.
- `LXYL_Core.lua`: lo que falta sin servidor. Quién es cada jugador, cómo se hablan los dos lados en la misma PC, un reloj que se detiene en pausa y cuándo trabaja cada parte.
- `LXYL_Pad.lua`: la pregunta y los avisos de botones en cada mitad.
- `AnimSets/player/actions/LXYL_*.xml`: la pose no cambia mientras alguno hace otra acción. Usan las animaciones del original.
- `LXYL_Patch.lua`, `LXYL_Notice.lua` y `LXYL_Target.lua` también son generados.
- `workshop/`: lo que se publica en Steam (ver su README).

#### Probar

Desde `_claude_work`:

    python scripts/gen_yotellevo_split.py
    bash scripts/test_yotellevo_split.sh

La segunda tarda unos 6 minutos. Corre también el original sin parches y verifica que cada error se reproduzca. `tests/yotellevo_perf_bench.lua` mide las llamadas al motor por cuadro.

</details>

<p align="center"><sub>Mods hechos por <a href="https://github.com/litoxperaloca">litoxperaloca</a>, sin relación con The Indie Stone. Project Zomboid es de ellos y cada mod original es de su autor.</sub></p>
