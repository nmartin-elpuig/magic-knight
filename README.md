📖 Descripción

Este es un videojuego de plataformas en 2D desarrollado con Godot Engine. El proyecto se ha creado siguiendo el tutorial de iniciación a Godot de Brackeys, con el objetivo de aprender los fundamentos del desarrollo de videojuegos.

Controla a tu personaje, recorre el nivel, salta entre plataformas, recoge monedas y evita a los enemigos y obstáculos que encuentres por el camino. ¡Ten cuidado de no caer ni tocar a los enemigos!

🕹️ ¿Cómo se juega?

Muévete por el escenario: Explora el nivel y encuentra el camino hasta el final.

Salta entre plataformas: Supera obstáculos, evita caer al vacío y alcanza plataformas más altas.

Recoge monedas: Consigue las monedas repartidas por el nivel.

Evita a los enemigos: Esquiva a los enemigos y las zonas peligrosas para sobrevivir.

Completa el nivel: Llega hasta el final y demuestra tus habilidades como jugador.

⌨️ Controles


Moverse a la izquierda

A o ←

Moverse a la derecha

D o →

Saltar

Espacio

🛠️ Tecnologías utilizadas

Godot Engine: Motor utilizado para desarrollar el videojuego.

GDScript: Lenguaje de programación utilizado para implementar las mecánicas del juego.

🎯 Objetivo del proyecto

Este proyecto tiene como objetivo aprender y practicar los conceptos básicos del desarrollo de videojuegos en 2D, incluyendo:

Movimiento y salto del personaje.

Animaciones y colisiones.

Diseño de niveles y plataformas.

Sistema de monedas y coleccionables.

Enemigos y obstáculos.

Mecánicas básicas de juego.

🙌 Créditos

Tutorial original: Brackeys – Tutorial de Godot.

Motor de desarrollo: Godot Engine.

Este proyecto se ha desarrollado con fines educativos como parte del aprendizaje del desarrollo de videojuegos. Se podrán añadir nuevas características y mejoras en el futuro.


✨ Novedades

Disparo mágico: pulsa F o X para lanzar un proyectil que elimina slimes y murciélagos (máx. 3 disparos a la vez).

Enemigos nuevos:
- Murciélago (scenes/bat.tscn): vuela ondulando de lado a lado. Se configura en el Inspector (speed, patrol_range, bob_amplitude).
- Pinchos (scenes/spikes.tscn): obstáculo fijo; cada instancia cubre 16 px de ancho.
- Rey Slime (scenes/boss.tscn): jefe del nivel 6 con barra de vida, salto y fase de furia.

Nivel 6 "Jefe": arena final (scenes/level_6.tscn). La meta aparece al derrotar al jefe.

Sonido y música: música de fondo en bucle, efectos para salto, monedas, disparo, golpes, muerte y meta, y sonido en todos los botones.

Ajustes: volumen de música y efectos y pantalla completa (también con F11). Se guardan en user://settings.cfg.

Transiciones: fundido a negro al cambiar de nivel, reiniciar o volver al menú.

🧩 Cómo añadir cosas nuevas

- Un enemigo que se pueda matar con disparos necesita un nodo Area2D en el grupo "hurtbox" (capa de colisión 3) y un método hit(damage) en su script raíz.
- Para que algo mate al jugador, instancia scenes/killzone.tscn dentro de él (o usa scenes/spikes.tscn).
- Efectos de sonido: Audio.play_sfx("nombre"). Los nombres disponibles están en scripts/audio.gd.
