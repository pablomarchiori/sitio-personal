---
title: "Sintonía fina para mi viejo Bravia y TV Box de Flow"
description: "Reinicios del televisor, ajustes de Android TV y reproducción de películas desde un pendrive, con la asistencia de la IA."
date: 2026-11-29T11:47:00-03:00
draft: false
featureAlt: "Un hombre cansado, con el control remoto en la mano y la cena servida, frente a un televisor Sony que se reinicia. Debajo del televisor está el decodificador Flow."
---

Llegás a tu casa cansado, te preparás algo para cenar, prendés el televisor para ver cualquier pavada mientras comés y el maldito televisor empieza a reiniciarse.

Tengo un Sony BRAVIA KDL-40R485A, un televisor Full HD de 40 pulgadas del año 2013, conectado a un decodificador Flow Sound Box. Durante unos dos años ambos equipos convivieron sin problemas, hasta que en algún momento empezaron los reinicios.

Encendía ambos equipos, aparecía el logo de Flow, cargaba la pantalla de inicio de Android TV y, de repente, la pantalla se ponía negra y volvía a aparecer el logo de Sony. Y así una y otra vez. No sé si empezó con alguna actualización del decodificador o con algún otro cambio.

Al principio sucedía cada tres o cuatro semanas y no le daba demasiada importancia. Desconectaba el cable HDMI, volvía a conectarlo y generalmente se solucionaba. Pero empezó a ocurrir cada vez con mayor frecuencia.

## El problema con BRAVIA Sync

Sospechaba que el problema estaba relacionado con BRAVIA Sync, el nombre que utiliza Sony para HDMI-CEC, una tecnología que permite controlar ciertas funciones de los equipos conectados mediante HDMI.

De hecho, a veces conseguía solucionar el problema cambiando el decodificador a la otra entrada HDMI del televisor, aunque perdía el encendido simultáneo de ambos equipos.

Sin demasiadas expectativas, le pasé a ChatGPT unas fotos de las etiquetas con los modelos de ambos equipos, le expliqué la falla, mis sospechas sobre BRAVIA Sync y por qué no quería desactivarlo.

Resulta que el control remoto de Flow también puede manejar el televisor por infrarrojos, por separado del decodificador. Una función que desconocía, a pesar de tener los botones TV y STB delante de mis narices desde hacía dos años. Si era una víbora, te picaba, decía mi vieja.

Siguiendo las indicaciones de ChatGPT, programé el control remoto para mi Sony y desactivé BRAVIA Sync en el televisor.

La programación es bastante sencilla. Con el televisor encendido, hay que mantener presionados simultáneamente los botones 1 y 3 durante cinco segundos, hasta que quede encendida la luz del botón STB. Luego, mantener presionado el botón TV apuntando al televisor hasta que este se apague y soltarlo inmediatamente para guardar el código.

Ahora enciendo el televisor con el botón TV y el decodificador con el botón STB. Tengo que apretar dos botones en lugar de uno, pero sigo usando un solo control remoto. Desde entonces, el televisor no volvió a reiniciarse.

Como frutilla del postre, ChatGPT también me sugirió ajustar la salida de video del decodificador a las características del Sony. El Flow Sound Box soporta tecnologías de imagen que mi viejo televisor no admite, así que dejé la resolución en 1080p a 60 Hz y el rango dinámico en SDR.

SDR (Standard Dynamic Range) significa rango dinámico estándar y hace referencia al rango de luminosidad que puede representar una imagen. Tecnologías más modernas, como HDR y Dolby Vision, permiten mostrar mayores diferencias de luminosidad entre las zonas claras y oscuras de una escena.

Al fijar la salida en SDR, evito que el decodificador seleccione automáticamente el rango dinámico y me aseguro de que entregue una señal compatible con mi televisor.

## Un Android TV más independiente

Entusiasmado con el resultado, decidí aprovechar para hacerle un poco de sintonía fina al decodificador.

Tengo pensado dejar de usar los servicios de Telecom y quedarme únicamente con Starlink. Todavía no decidí si voy a seguir pagando Flow como servicio de streaming, pero me interesa conservar el decodificador y usarlo como un TV Box convencional, sin que Flow tenga un papel protagónico cada vez que lo enciendo.

¿Y por qué no cambiar el TV Box y listo? Porque todavía se la banca y, en su momento, me salió dos mangos.

El Flow Sound Box, también conocido como Deco Flow Surround, es un Sagemcom VSB3918 con un procesador de cuatro núcleos, 3 GB de RAM, 32 GB de almacenamiento y Android TV 11. Para el uso que le doy, sigue siendo un muy buen equipo.

Además, tiene algo que no suelen traer otros TV Box: un sistema de sonido identificado como Audio by Bang & Olufsen, con tres parlantes y un subwoofer integrados, compatible con Dolby Atmos. También permite escuchar música desde el teléfono por Bluetooth sin necesidad de encender el televisor.

![Decodificador Flow Surround con Android TV y parlantes integrados](deco-flow-surround-con-android-tv-parlantes.png)

Buscando cómo quitarle protagonismo a Flow, encontré en GitHub un proyecto llamado [CleanYourTV](https://github.com/gathin23/cleanyourtv), orientado a deshabilitar aplicaciones preinstaladas y reemplazar la pantalla de inicio en equipos con Android TV, y le consulté a ChatGPT si podía usarlo en mi decodificador.

ChatGPT me sugirió revisar primero los paquetes instalados mediante ADB (Android Debug Bridge). Hacía muchísimo tiempo que no usaba esa herramienta y ya no recordaba los comandos.

Habilité las Opciones para desarrolladores en Android TV, descargué las [herramientas oficiales de Google](https://developer.android.com/tools/releases/platform-tools) y me conecté al decodificador desde la computadora a través de la red local. ADB permite hacerlo por Wi-Fi, sin necesidad de un cable USB.

Fui pasándole a ChatGPT ese listado hasta que identificó un componente de Sagemcom encargado de parte de la integración de Flow con Android TV.

Bastó con deshabilitarlo mediante el siguiente comando:

```cmd
adb shell pm disable-user --user 0 com.sagemcom.teco.partnerinterface
```

Después de reiniciarlo, el equipo arrancó directamente en la pantalla de inicio de Android TV, con Flow disponible entre las demás aplicaciones. No necesité reemplazar el launcher.

![Pantalla de inicio de Android TV en el decodificador Flow](deco-flow-pantalla.png)

Ya que estaba, deshabilité Netflix, Prime Video, Spotify, Google Play Games y Google Play Películas, desinstalé Pluto TV y reduje la duración de las animaciones de la interfaz al 50 %.

También surgió la sugerencia de deshabilitar algunos servicios internos del sistema. Después de revisar el consumo de memoria y procesador, decidí no hacerlo. El equipo estaba bastante holgado de recursos, con unos 770 MB de memoria libre o recuperable, funcionaba con fluidez y no tenía sentido arriesgarme a perder alguna funcionalidad.

Revisé además si existía alguna actualización oficial de Android. El equipo sigue usando Android TV 11, con un parche de seguridad de octubre de 2022, y el actualizador no ofrecía ninguna versión posterior.

No encontré un firmware alternativo cuya compatibilidad estuviera comprobada, así que preferí conservar el original. Al final, ni siquiera necesité instalar CleanYourTV.

## Películas desde un pendrive

Pensando en dar de baja algunos de los tantos $treaming$ que vengo pagando, quise ver películas en MKV desde un pendrive.

El decodificador detectaba el pendrive, avisaba que había un problema con el dispositivo y terminaba expulsándolo.

Después de probar distintos sistemas de archivos, comprobé que esta implementación de Android TV 11 no reconoce NTFS ni exFAT de forma nativa. FAT32 funciona, pero no admite archivos individuales de 4 GB o más, y muchas de mis películas superan ese tamaño.

Con ChatGPT evaluamos alternativas como montar un servidor FTP en el teléfono o compartir los archivos desde la notebook. Pero si tengo que dejar la notebook encendida para ver una película desde la cama, directamente la veo en la notebook.

La solución terminó siendo instalar MLUSB Mounter, una aplicación que permite acceder al pendrive formateado en NTFS, y usar VLC como reproductor. Sin root ni nada raro.

Así pude reproducir las películas directamente desde el pendrive, sin convertirlas, dividirlas ni depender de otro dispositivo.

## ¿Cuánto tiempo me habría llevado sin IA?

Posiblemente habría resuelto todos estos problemas por mi cuenta. Hay manuales, documentación técnica, foros, tutoriales y videos sobre prácticamente todo lo que hice.

Pero tendría que haber buscado cómo programar el control remoto de Flow, revisado las especificaciones de un televisor de 2013, investigado la compatibilidad de los sistemas de archivos del decodificador, repasado el uso de ADB y averiguado qué componentes de Android podía deshabilitar sin romper nada.

¿Valía la pena invertir tanto tiempo en todo eso? Lo que repasé de ADB seguramente me sirva con otros dispositivos Android, pero ¿cuántas veces voy a necesitar programar ese control remoto o investigar las particularidades de un televisor de 2013? No todo lo que uno necesita resolver justifica dedicarle horas de estudio.

Además, difícilmente un tutorial sobre cómo programar el control remoto de Flow me habría sugerido revisar el rango dinámico de la salida HDMI del decodificador.

La IA, en cambio, se va adaptando a medida que aparecen los problemas. Le pasás una foto del equipo, una captura de pantalla, el resultado de un comando o le contás qué pasó después de cambiar una configuración, y la conversación continúa a partir de ahí.
