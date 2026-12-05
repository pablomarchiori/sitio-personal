---
title: "Una app de TV en vivo a medida"
description: "Una aplicación para Android TV y celulares con mis canales de televisión, radios y favoritos, hecha con ChatGPT."
date: 2026-12-05
draft: false
featureAlt: "TV en Vivo en el televisor Sony BRAVIA, con el último acceso, favoritos y canales de Córdoba."
---

Y seguimos toqueteando y repensando cosas con el [TV Box de Flow](../sintonia-fina-bravia-flow/). Flow lo uso más que nada como ruido de fondo y termino mirando *El mentalista* o cayendo en el canal de noticias que miente (funciona tanto para izquierdas como para derechas 😂). Así que Flow se va a ir de mis TV Box y de mi billetera.

[Saltar la palabrería y descargar](#descarga)

Pasé por las listas IPTV, pero son kilométricas y tienen canales que no me interesan para nada. Pensé en Kodi y terminé probando [HIOX TV](https://hiox.com.ar/tv/en-vivo/), una página que está muy buena para ver TV argentina, pero que no resulta cómoda de manejar desde el televisor.

En el medio también probé hacerle un APK con [ATV Launcher APK Builder](https://atvlauncher.trekgonewild.de/) para facilitar el acceso, pero no sé qué esperaba. Seguía siendo la misma página, igual de incómoda con el control remoto. ¡Y así nació este otro Labs!

La mayoría de los canales tiene alguna forma de streaming. Algunos transmiten en vivo directamente por YouTube, otros publican fragmentos de sus programas y otros tienen dos o más señales, como eltrece. Por un lado, IPTV para ver la señal en vivo y, por otro, YouTube para ver a Pergolini (sí, ¿qué otra cosa voy a ver? ¿¡Puro Show!? 😂).

La idea es simple. Una lista con los canales que me gustan, desde la que pueda abrir YouTube o VLC según corresponda. Sin más software intermedio ni nada raro. La embellecí un poco con los logos de los canales, le agregué favoritos y un acceso al último canal visto. Los favoritos se guardan por fuente, así que puedo tener el mismo canal por YouTube y por IPTV.

YouTube es medio quisquilloso y para volver a la aplicación hay que presionar unas cuatro veces el botón Atrás, pero bueno, la idea era mantener las cosas simples.

Ya que estaba, le agregué unas radios. En este caso sí utilicé un reproductor integrado en la aplicación, [Media3 (ExoPlayer)](https://developer.android.com/media/media3/exoplayer), por sugerencia de ChatGPT, que también se encargó del 100 % del código y de configurar la compilación mediante GitHub Actions. Así me ahorré tener que instalar y configurar Android Studio en mi PC.

El reproductor muestra el logo de la emisora y los datos de lo que está sonando, cuando están disponibles. Después de unos segundos oculta los controles y desplaza suavemente el contenido para no dejar una imagen fija en el televisor. También tiene una opción para dejar la pantalla completamente negra mientras sigue sonando la radio.

![Reproductor integrado de radio con Play Radio FM de Marcos Juárez](tv-en-vivo-radio.png)

Además, dejé un acceso directo a una de esas listas kilométricas, la de [iptv-org](https://github.com/iptv-org/iptv/blob/master/streams/ar.m3u), que se abre en VLC. Tampoco la iba a desperdiciar. “¡Pero es tan barato!”, diría Homero. 😂

![Sección de radios y acceso a la lista externa de iptv-org](tv-en-vivo-radios-lista-externa.png)

Aunque la pensé para usarla en Android TV con el control remoto, también funciona en teléfonos Android con la pantalla táctil. YouTube tiene una aplicación distinta para cada tipo de dispositivo, así que la aplicación detecta en cuál está funcionando y abre la versión de YouTube que corresponde. El APK es el mismo.

Aclaro que la selección de canales y radios responde a mis preferencias personales. Esta aplicación no está pensada para el público general, pero el [repositorio está en GitHub](https://github.com/pablomarchiori/tv-en-vivo).

## Descarga

El APK se puede descargar desde [GitHub Releases](https://github.com/pablomarchiori/tv-en-vivo/releases/latest), sin necesidad de una cuenta de GitHub. Para los canales de televisión hay que tener instalados YouTube y VLC.

Si alguien quiere modificarla y armar su propia lista, ¡a darle átomos!

<img src="a-darle-atomos.gif" alt="A darle átomos, del episodio del Hombre Radioactivo de Los Simpson" width="250">
