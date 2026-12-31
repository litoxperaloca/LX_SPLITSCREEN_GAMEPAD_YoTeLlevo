# Cambios

## 0.1.0 (2026-12-30)

Primera versión, para Yo Te Llevo 0.7.1 y el juego 42.23. Probada solo fuera del juego.

### Pantalla partida

- Funciona sin servidor, y cualquiera de los dos puede cargar al otro. El original no arrancaba.
- Cada orden sale a nombre de quien la da, y cada aviso le llega a quien le toca. También online con dos jugadores en la misma PC.
- La pregunta sale en la mitad de quien tiene que contestar.

### Mando

- La pregunta toma el mando de esa persona: A acepta, B rechaza. Un botón que ya venía apretando no contesta.
- B baja al compañero, o pide que te bajen, con el aviso en cada mitad. Al lado de una ventana o una cerca, B ya no la trepa con el otro encima.
- Rozar el stick derecho ya no baja al compañero ni corta el paso.
- X abre el menú aunque no haya otra cosa alrededor.

### Arreglos

- Si el cargado venía apuntando, ya no queda apuntando todo el viaje.
- La pausa ya no saltea la animación de levantar o bajar.
- Una caída justo después de pedir que lo baje lo suelta en el momento.
- Si no contesta en 20 segundos, la pregunta se cierra, devuelve el mando y el otro se entera.
- El cargado puede vendarse, comer o usar su inventario sin cambiar de pose.

### Rendimiento

- En pantalla partida, sin nadie cargado ni pedidos abiertos, no hace nada por cuadro.
- Cargando a alguien pasa de 56 a 50 llamadas al motor por cuadro. El original ya era liviano.
