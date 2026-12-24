---
title: "¡Querida, mi equipo de desarrollo son IAs!"
description: "Cómo terminé coordinando un equipo de inteligencias artificiales para desarrollar el sistema de gestión de activos informáticos de mi proyecto final de carrera."
date: 2026-12-17
draft: true
---

Nos tocó pertenecer a una generación que nació con la antena de UHF en la terraza, los discos de vinilo y los casetes, y como dicen que “Dios los cría y ellos se juntan”, nos encontramos en la adolescencia con otros nerds para programar en los distintos BASIC de la Sinclair, la CZ Spectrum y mi Commodore 64 (sí, amigos bien nerds, como la gente de bien debe ser).

Hace unos días le mandé al de la CZ Spectrum una foto en la que se veían OpenCode y el portal que estoy desarrollando para mi proyecto final de carrera y, medio en broma, me preguntó si valía que la inteligencia artificial me ayudara a aprobar.

El de la Sinclair, que además de seguir siendo mi amigo hoy es mi jefe en Sistemas, fue justamente quien me orientó para que armara mi propio equipo de desarrollo con inteligencias artificiales.

Con los años se dedicó al desarrollo de software y yo me fui más para el lado de la infraestructura. Él empezó a experimentar con la generación de código con IA desde la primera camada de estas herramientas y, entre lo que fue aprendiendo por su cuenta y los años que lleva coordinando equipos de desarrollo, tenía unas cuantas recomendaciones para hacerme.

## ¿Y vale que me ayude a aprobar?

Más allá de la cargada, me quedé pensando en esa asociación casi automática entre usar inteligencia artificial para estudiar y hacer trampa. Si me preguntás cuánto del código que hace funcionar el portal que le mostré a mi amigo hubiera podido escribir yo solo, con mis conocimientos de programación, te diría que bastante poco.

Estoy cursando la Licenciatura en Tecnología y Gestión de las Organizaciones y para el trabajo final elegí un tema con el que convivo desde hace unos cuantos años en Sistemas, que es la gestión de los recursos informáticos de una empresa.

Supongamos que le entregás a alguien un celular con su correspondiente línea y un cargador, y a los seis meses se le rompe la pantalla y le das otro teléfono para que pueda seguir trabajando mientras mandás el primero a reparar. ¿Qué te devolvió? ¿Se quedó con el cargador? ¿Qué pasó con la línea? ¿Y si cuando vuelve el teléfono del servicio técnico se lo entregás a otra persona?

Y si dentro de un año alguien te pregunta quién tenía ese teléfono cuando se rompió la pantalla, más vale que al cambiarle el nombre al titular no hayas hecho desaparecer al anterior.

De esos circuitos te puedo hablar un buen rato y, si me das a probar un sistema que los administra, seguramente se me van a ocurrir unas cuantas situaciones con las que complicarle la vida al programador. Esta vez, además, me tocó organizarle el trabajo.

## Cómo armé el equipo

Con ChatGPT fui analizando los circuitos, discutiendo alternativas y preparando las especificaciones que después le pasaba al encargado de programar. A Claude le di a revisar parte de la documentación para que buscara contradicciones entre los requisitos que habíamos ido definiendo.

Para escribir el código usé [OpenCode](https://opencode.ai/docs/agents/), una herramienta que le permite a un agente de IA trabajar directamente sobre los archivos del proyecto y ejecutar pruebas en mi computadora. Podés elegir con qué modelo trabajar y hasta cambiarlo en el transcurso del desarrollo. Uno de los que usé fue [DeepSeek V4.1 Flash](https://api-docs.deepseek.com/quick_start/agent_integrations/opencode/).

Dentro de OpenCode abrí distintas sesiones a las que bauticé según la tarea que les asigné. Al Codificador le encargué el desarrollo y a QAS, el control de calidad de lo que me entregaba el primero. El Documentador se ocupa de mantener actualizada la documentación y a Pentest le asigné la revisión de seguridad.

Por si te estás imaginando a todas estas inteligencias artificiales reunidas discutiendo cómo resolver mis problemas, buena parte de la comunicación entre ellas la hago yo (bastante a mano, por cierto), llevando y trayendo instrucciones, archivos e informes de una sesión a otra.

Después me siento a probar el sistema haciendo lo que hago habitualmente en el trabajo.

## ¿Adónde lo despacho?

Probando una de las versiones del portal me encontré con que, para registrar la firma de un remito, primero tenía que despacharlo y después registrar la recepción. ¿Adónde cuernos te lo iba a despachar si acababas de firmármelo del otro lado del escritorio?

En otra oportunidad, con ChatGPT le pedimos al Codificador que cerrara automáticamente el ticket de retiro al recuperar el último recurso asignado. El Codificador hizo exactamente lo que le pedimos y en las pruebas de QAS saltó que los que nos habíamos equivocado éramos nosotros, porque habíamos establecido que el cierre tenía que ser manual y justificado.

## Esto de coordinar gente…

Algunos de los problemas que tengo con este equipo se parecen bastante a los que tenemos cuando trabajamos entre humanos, aunque la forma de resolverlos a veces sea otra. Si mañana quiero retomar un tema con un compañero de trabajo, por ahí con preguntarle “¿Te acordás de lo que habíamos hablado de los remitos?” ya nos entendemos. Con una IA puedo llegar a tener que explicarle hasta de qué proyecto estamos hablando.

Terminé dejando por escrito en archivos de texto qué habíamos decidido y por qué, qué se había probado y por dónde había que seguir. Cuando una conversación se hace inmanejable, abro otra y le doy a leer esos archivos. Hasta tengo un chat de ChatGPT que me ayuda a coordinar las pruebas de calidad y al que, llegado el caso, le pido que me prepare las instrucciones para su propio reemplazante.

También tuve que pedirle a ChatGPT que aflojara un poco con las instrucciones que preparaba para OpenCode, porque para corregir un par de pavadas terminábamos redactando un pliego de licitación y mandando a probar medio sistema de nuevo.

Al momento de escribir esto estoy probando la versión 2.13 de un prototipo web con datos ficticios que se guardan en el navegador. El Codificador informó que pasaron las 28 comprobaciones automatizadas de esta entrega y todavía tengo pendiente la revisión por separado de QAS. La integración con la API y la base de datos SQL Server queda para otra etapa.

Puedo darme cuenta enseguida de que me sobra un despacho en un remito. Ahora, si me preguntás qué tan bien escrito está el código que hay detrás de ese botón, ahí mi capacidad para evaluar el trabajo de mi equipo es bastante más limitada.

Y volviendo a la cargada de mi amigo, cuando elegí el tema del trabajo final tenía bastante claro que iba a aplicar lo que venía estudiando en la carrera para analizar y organizar los circuitos de trabajo de un departamento de Sistemas. Lo que ni se me había cruzado por la cabeza era que iba a terminar aplicando esos mismos conocimientos para organizar el trabajo de las inteligencias artificiales que me iban a programar el sistema.

## Casi cuarenta años después

Con mis amigos de la Sinclair y la CZ Spectrum seguimos charlando de tecnología y, después de haber vivido prácticamente las mismas transformaciones desde aquellas épocas, cada uno tiene su propia mirada sobre lo que está pasando con la inteligencia artificial.

A mí me da la impresión de que, sobre todo desde que cambiamos de siglo, cada vez tenemos menos tiempo para asimilar un cambio antes de que nos caiga el siguiente, y que buena parte de los temores que genera todo esto tiene que ver también con la velocidad a la que ocurre. Hasta en el tiempo que llevo usando ChatGPT tuve que ir replanteándome qué cosas podía delegarle y de qué manera.

No creo que ninguno de los tres tenga la posta sobre dónde va a terminar todo esto y, que yo sepa, ninguno tiene una bola de cristal.

Por ahí, para cuando termine la carrera, ya hay una IA que se ocupa de coordinar a las demás y el que sobra en mi equipo de desarrollo soy yo.
