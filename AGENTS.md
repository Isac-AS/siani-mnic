# Métodos numéricos

Cuando el usuario diga **«organiza el repositorio»**, aplica la organización descrita aquí. La primera vez, incorpora al árbol temático las descargas de OneDrive, las carpetas de clase con fecha y el material suelto. En las siguientes ejecuciones, integra las novedades en ese mismo árbol. Una segunda ejecución sin material nuevo debe dejar el repositorio tal como está.

El profesor actualiza en Teams una carpeta que se descarga completa. Cada descarga es una instantánea del material docente publicado hasta ese día. Las carpetas con fecha también pueden contener modificaciones hechas en clase. Un fichero ausente de la última descarga puede ser la única copia de un ejercicio o de una versión anterior.

## Árbol de la asignatura

Mantén cinco directorios de contenido en la raíz, en el orden del temario aunque las clases se impartan en otra secuencia. Usa los subdirectorios que correspondan al material disponible.

```text
01-edo/
    euler-y-runge-kutta/
    sistemas-y-lotka-volterra/
    ecuaciones-rigidas/
    bibliografia-y-codigo-del-libro/
02-edp/
    00-fundamentos-y-freefem/
        mallado-3d/
    01-calor-y-conduccion/
        conduccion-anisotropa/
        conveccion-en-el-contorno/
        materiales-y-subdominios/
        radiacion-no-lineal/
        aislamiento-de-tuberias/
    02-transporte/
        adveccion-de-una-fuente-puntual/
        conveccion-difusion/
        transporte-con-reaccion/
    03-adaptacion-de-mallas/
    04-fluidos-navier-stokes/
        flujo-en-canal/
        escalon-y-metodo-de-chorin/
        ventilacion-y-transporte/
        doble-entrada/
        perfil-naca012/
    05-ondas/
        fundamentos-y-metodo-de-newmark/
        acustica-y-helmholtz/
        microondas/
        wifi-y-reflexiones/
        tsunami/
03-cadenas-de-markov/
04-monte-carlo/
Entregas/
    01-edo/
    02-edp/
    03-markov/
    04-monte-carlo/
```

Clasifica por lo que hace el material. La extensión `.edp` también se usa para implementar Euler y Runge–Kutta en EDO. En EDP, distingue el intercambio de calor con un fluido en el contorno del transporte por un campo de velocidad en el interior. Guarda juntos el enunciado de práctica, los programas, los datos y los resultados de cada caso. Por ejemplo, el ejercicio de cobre y aluminio va en `materiales-y-subdominios/cobre-aluminio/`. El enunciado de la entrega de la tobera y el trabajo asociado van en `Entregas/02-edp/`. Conserva la autoría y la separación entre trabajo propio y ejemplos dentro de las entregas.

## Incorporar una descarga o una clase

Excluye los instaladores de Windows (`.exe` y `.msi`). Usa 10 MiB como umbral de revisión, no de descarte. En particular, si un PDF no tiene texto extraíble, revisa visualmente sus páginas: puede contener fotos de enunciados, correcciones o apuntes de clase. Conserva lo relevante en una copia ligera si puedes verificar que se leen los enunciados, fórmulas, matrices y anotaciones. Si no puedes reducirlo sin perder información, conserva el original. Si no está clara su relevancia, consulta antes de retirarlo.

Registra las exclusiones con su SHA-256 y su procedencia. En `ruta_conservada` indica `commit:ruta` si consta en Git, `respaldo:<commit>:<ruta>` si está en el bundle local, `respaldo:<ruta-relativa>` para un fichero separado del mismo respaldo, o `-` si no hay copia conservada. Si es un puntero de Git LFS, el SHA-256 corresponde al fichero, no al puntero. Para una versión aligerada o un extracto, conserva la fila del original y añade una fila por derivado con su propio SHA-256, la referencia al original en `ruta_original` y las páginas conservadas en `accion`. Reutiliza el derivado si vuelve a llegar el mismo original. Retira el ZIP y el directorio de OneDrive después de verificar la integración.

1. Revisa el estado de Git y lee el `inventario.tsv` de la raíz. Trabaja sobre los ficheros presentes, incluidos los que aún no estén en Git. Respeta las ediciones y eliminaciones previas del usuario. Excluye los metadatos del repositorio y de las herramientas.
2. Compara el SHA-256 de cada fichero de entrada con el material conservado y con las demás entradas. Un contenido conocido puede llegar con otro nombre. Una ruta conocida con contenido distinto merece una comparación. Abre los documentos o lee el código para distinguir cambios de método, geometría, condiciones de contorno, parámetros o resultados. Conserva las versiones de contenido distinto, también las de clase.
3. Usa nombres descriptivos en minúsculas, sin tildes, con palabras separadas por guiones. Incluye el método o el régimen cuando distinga versiones. Añade la fecha de clase o de descarga en formato `AAAA-MM-DD` cuando identifique una variante. Por ejemplo, los tres programas del 21 de octubre de 2026 corresponden a `canal-malla.edp`, `canal-flujo.edp` y `canal-flujo-con-obstaculo-circular.edp`. Ante una colisión entre contenidos distintos, asigna nombres que permitan recuperar ambos.
4. Mantén los nombres y rutas relativos que necesiten los programas, datos, figuras y documentos. Mueve las bibliotecas del libro como conjunto. Revisa los enlaces relativos existentes, en particular los de MATLAB y los ficheros de datos. Si dos rutas necesarias tienen contenido idéntico, conserva una copia y un enlace relativo funcional. Comprueba la igualdad byte a byte y la existencia de la copia de destino antes de retirar un duplicado. Retira las carpetas de descarga o de clase que queden vacías.
5. Actualiza el inventario conservando sus cuatro columnas separadas por tabuladores: `sha256`, `ruta_original`, `ruta_conservada` y `accion`. Conserva la procedencia histórica, incluso para copias ya retiradas. Cuando muevas una copia, actualiza el destino de todas las filas que la referencian. Registra cada nueva procedencia una sola vez por ruta original y contenido. El propio inventario y este documento quedan fuera del catálogo docente.
6. Verifica que cada fichero no excluido sigue accesible, que cada destino del inventario corresponde al SHA-256 registrado y que los enlaces resuelven tras los movimientos. Conserva las referencias históricas aunque no dispongas del commit al que apuntan e indica cuáles no has podido verificar. Resume las novedades por tema, las versiones que cambiaron y los duplicados retirados. Indica las rutas de los ficheros nuevos o modificados para que el usuario pueda encontrarlos directamente.

## Respaldo anterior a la limpieza del historial

El directorio hermano `../siani-mnic-respaldo/` contiene `siani-mnic-antes-de-aligerar.bundle`, los ficheros separados y `SHA256SUMS`. No se distribuye con el repositorio. Para consultar una referencia `respaldo:<commit>:<ruta>`, clona el bundle en otro directorio y usa `git show <commit>:<ruta>`. Las referencias `respaldo:<ruta-relativa>` se resuelven desde ese directorio de respaldo.
