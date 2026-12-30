# Reasignar los botones del mando LG Magic Remote: cualquier botón hace la función de otro, reversible

![Un pulgar pulsa un mando a distancia junto al título Remap LG TV](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · **Español** · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Română](README.ro.md)

Remap LG Remote hace que un botón de tu mando LG Magic Remote cumpla la función de otro. Dale a Alexa, Netflix o cualquier botón que nunca uses una función que necesites, por ejemplo OK cuando el botón OK está gastado. Funciona en un televisor LG webOS **con root**, desde un PC con Windows, y **Undo.bat** devuelve a cada botón su función original.

**Usado en:** LG 50QNED80 (webOS 25, versión 10.3.2) con un Magic Remote MR24

<p align="center">
<a href="../../archive/refs/heads/main.zip"><img src="https://img.shields.io/badge/Download_for_Windows_%28ZIP%29-1F5FBF?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows (ZIP)" height="46"></a>
&nbsp;
<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="Leave a tip" height="46"></a>
</p>

**Por qué esta**

- **Cualquier botón puede ser OK**: útil cuando el botón OK está gastado
- **Sin buscar códigos**: pulsas los dos botones en el mando
- **Un solo deshacer para todo**: **Undo.bat** devuelve a cada botón su función

> [!NOTE]
> **Versión inicial (0.1), probada en un solo televisor.** Ejecútala primero con `-Simulate`.

## Cuándo te sirve

- **Un botón está gastado.** OK solo responde si lo pulsas con mucha fuerza, o ya no responde. Pasa su función a un botón que no uses y conserva el mando.
- **Siempre pulsas un botón sin querer.** Haz que el botón de Alexa o Netflix haga algo inofensivo.
- **Un botón está mal colocado.** Dale la misma función a un segundo botón, más cerca del pulgar.

Eliges los dos botones pulsándolos en el mando, así que no necesitas saber ningún código.

¿Es el botón o el televisor? Probablemente el botón, si las flechas, Home y el volumen responden con normalidad, las pilas nuevas no cambian nada y OK funciona al pulsarlo muy fuerte. Vale la pena limpiar antes alrededor del botón (consulta las [FAQ](#faq)).

## Qué se ha probado

| Configuración | Resultado |
|---|---|
| LG 50QNED80, webOS 10.3.2, mando MR24, con CleanYourTV instalado | El botón Alexa envía OK. Simulación, instalación, estado y deshacer. |
| Encendido tras desenchufar el televisor | Aún sin probar |
| OK con el puntero en pantalla | Sin confirmar. Ahí el televisor usa otro código, consulta las [FAQ](#faq). |
| Otras parejas, por ejemplo Rakuten TV con la función de Home | Probadas solo en un televisor simulado |
| Televisor simulado | Elegir pulsando los dos botones, dos botones a la vez, simulación, estado, deshacer y conservar las reglas de otras herramientas |
| Otros televisores y mandos LG, otras versiones de webOS | Sin probar. La herramienta se detiene si no encuentra lo que necesita. |
| Televisores LG sin root | No funciona |

## Qué hace

| Paso | Qué cambia |
|---|---|
| Escucha | Pulsas el botón que quieres cambiar |
| Pregunta | Pulsas Enter para OK, o **P** y después el botón cuya función quieres |
| Reasigna | Desde ese momento, el televisor recibe el código del segundo botón |
| Lo mantiene | Un pequeño script en el televisor lo aplica de nuevo en cada encendido, al cabo de un minuto aproximadamente |

El botón reasignado pierde su función original. Los demás botones y las reglas de otras herramientas no se tocan. Puedes reasignar varios botones: ejecuta la herramienta una vez para cada uno.

Hay dos límites: OK no se puede cambiar, porque ya no podrías seleccionar nada, y la herramienta tiene que poder detectar el botón. Tampoco cambies Power ni Back, para que siempre puedas apagar el televisor y volver atrás.

## Requisitos y dependencias

| Qué | ¿Obligatorio? | Cómo conseguirlo |
|---|---|---|
| Televisor LG webOS **con root** | Sí | Busca tu modelo en [CanI.RootMy.TV](https://cani.rootmy.tv/) y sigue la [guía de webosbrew](https://www.webosbrew.org/rooting/). Hacer root tiene sus propios riesgos. |
| [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel) con SSH Server activado | Sí | En el televisor: Homebrew Channel → Settings → **SSH Server**, y después reinicia el televisor |
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | Sí | Esta herramienta usa el componente con el que CleanYourTV intercepta los botones. No se incluye aquí. |
| Windows 10 u 11, con PowerShell 5.1 y OpenSSH Client | Sí | Incluidos en Windows. Si falta `ssh`: Configuración → Sistema → Características opcionales. |
| Televisor y PC en la misma red | Sí | |
| Conexión a internet | Solo para descargar | |

## Inicio rápido

![Cuatro pasos: abrir Start.bat, pulsar el botón, elegir su nueva función, deshacer](images/steps.png)

1. Enciende el televisor y busca su dirección IP en los ajustes de red.
2. Extrae todo el ZIP. No ejecutes nada desde dentro del archivo comprimido.
3. Abre **Start.bat** y escribe la dirección IP.
4. Cuando te lo pida, pulsa dos o tres veces el botón que quieres cambiar.
5. Pulsa Enter para que funcione como OK. Para cualquier otra función, escribe `P`, pulsa Enter y después pulsa el botón que debe imitar.
6. Pruébalo en el televisor.

## Deshacer

Abre **Undo.bat** y escribe la dirección IP. Todos los botones reasignados vuelven a funcionar como antes al instante. Si no tienes el PC a mano, ejecuta esto en el televisor como root:

```sh
sh /var/lib/webosbrew/init.d/70-remap-lg-remote undo
```

El componente que intercepta los botones sigue cargado, sin reglas de esta herramienta, hasta que se reinicia el televisor.

## Línea de comandos

```powershell
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Learn
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1044=773 -Simulate
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1044=773,1086=ok
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Status
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Undo
```

- `-Learn`: muestra los códigos de los botones que pulses en los próximos 15 segundos
- `-Map`: `button=code`, separados por comas. En el ejemplo, Rakuten TV funciona como Home y Alexa como OK. Cada nueva ejecución se suma a la anterior.
- `-Simulate`: muestra lo que haría `-Map`
- `-Key`: la ruta de tu clave SSH, si no está en la ubicación predeterminada

Códigos vistos en el mando MR24. Los tuyos pueden ser distintos, así que compruébalos con `-Learn`:

| Botón | Código |
|---|---|
| Alexa | 1086 |
| Rakuten TV | 1044 |
| Home | 773 |
| Flecha derecha | 106 |
| OK, al moverte con las flechas | 28 |
| OK, con el puntero en pantalla | 272 |

## Úsalo con Claude Code, Codex u otra IA de terminal

[`AGENTS.md`](AGENTS.md) le explica al agente cómo trabajar en el televisor de forma segura. Codex lo lee automáticamente y Claude Code lo carga a través de `CLAUDE.md`. En cualquier otra herramienta, pídele que lea primero `AGENTS.md`.

> Lee AGENTS.md. Mi televisor LG con root está en 192.168.1.50. Ayúdame a que un botón del mando funcione como otro y pregúntame antes de cambiar nada.

## Comparación con otras herramientas

| Herramienta | Tamaño | Cómo eliges el botón |
|---|---|---|
| **Remap LG Remote** | **0,5 MB, más CleanYourTV** | **Lo pulsas en el mando** |
| [LG Input Hook 1.5.1](https://github.com/Simon34545/lginputhook) | 2,9 MB | Buscas su código en un registro |

Comprobado el 30 de diciembre de 2026. LG Input Hook funciona sin CleanYourTV y también puede desactivar un botón o ejecutar un comando.

## Alternativas

| Herramienta | Es mejor si quieres |
|---|---|
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | Un botón que abra una aplicación o una entrada, desde un menú en el televisor. Ese menú no incluye la acción OK. |
| [LG Input Hook](https://github.com/Simon34545/lginputhook) | Una aplicación en el televisor que desactiva un botón, lo sustituye o ejecuta un comando, sin CleanYourTV |

¿Además el televisor va lento? [Debloat LG TV](https://github.com/johhhnny-sins/debloat-lg-tv) libera memoria, también en televisores LG con root.

## FAQ

**¿Puedo reasignar el botón de Netflix, Alexa o Prime Video?** Sí, si la herramienta detecta el botón cuando lo pulsas. Hasta ahora, en un televisor real solo se ha reasignado el botón de Alexa.

**El botón OK de mi mando LG no funciona. ¿Lo limpio primero?** Sí. Quita las pilas y limpia alrededor de la rueda con un bastoncillo humedecido en alcohol isopropílico. Si no mejora, pasa su función a otro botón.

**¿Funciona sin root?** No. LG no permite que las aplicaciones normales cambien lo que envía un botón.

**¿Puede estropear el televisor?** No modifica el firmware ni las particiones del sistema. Carga un componente en el servicio de LG que lee el mando mientras el televisor está encendido. Si ese servicio se cierra dos veces al poco tiempo, el script desiste y el mando queda como lo hizo LG. El componente desaparece al deshacer o al reiniciar sin el script.

**Mi nuevo botón OK no hace clic donde está el puntero.** El televisor usa el código 28 con las flechas y el 272 con el puntero, y un botón solo puede enviar uno de ellos. Pulsa primero una flecha y después el botón.

**Al encender el televisor, el botón sigue con su función original.** El script arranca aproximadamente un minuto después que el televisor. Salir del modo de espera no cuenta como reinicio.

**¿Aparece "Button already has another rule"?** CleanYourTV u otra herramienta usa ese botón. Quita la regla allí e inténtalo de nuevo.

## Contribuir

Abre un [issue](../../issues) con el modelo del televisor, la versión de webOS, el modelo del mando (por ejemplo, MR24) y los códigos que hayas encontrado. No publiques contraseñas ni claves SSH.

¿Tienes una pregunta o una idea? Escríbela en [Discussions](../../discussions).

## Licencia

[PolyForm Noncommercial 1.0.0](LICENSE). Gratis para uso no comercial. Para uso comercial, pregunta antes en un [issue](../../issues). Proyecto independiente, sin relación con LG, Amazon, Rakuten ni el proyecto webosbrew. Úsalo bajo tu propia responsabilidad.

El componente que intercepta los botones, [inputhookpp](https://github.com/sundermann/inputhookpp) (GPL-3.0), viene con CleanYourTV. Aquí no se incluye ni se modifica.

El banner usa dos fotos de Pixabay ([foto principal](https://pixabay.com/photos/remote-control-isolated-cut-out-hand-2116231/), [pulgar hacia arriba](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)), que siguen sujetas a la [licencia de contenido de Pixabay](https://pixabay.com/service/license-summary/).
