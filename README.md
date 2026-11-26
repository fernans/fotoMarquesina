# fotoMarquesina (Adobe AIR / ActionScript 3)

> **This project is shared ONLY for educational purposes. Its use, direct or derived, for professional or economic purposes is not permitted.**

An ActionScript 3 photo-kiosk application packaged for Adobe AIR 2.0: the user picks one of six backgrounds, takes a webcam picture, composites it into the selected template, saves the JPEG to the user's Documents folder with a sequential code and then displays that code. Included are the FLA authoring file, the document class, the published SWF, the AIR descriptor/package, third-party SWC libraries and the historical client artwork in `docs/`.

For security reasons, some parts of the project may have been edited or removed. No keygens, cracks, serials, passwords, private keys or certificate/key files were found: legacy local paths, third-party stock-photo URLs and original third-party headers are preserved as-is. The signed AIR package keeps its public X.509 signature certificate metadata in `META-INF/signatures.xml` (no private key is present). The only files excluded from the repository are OS/editor metadata and temporary artifacts listed in `.gitignore`.

## Requirements / How to run

- ActionScript 3 and Flash Player 10 or later; document class `FotoMarquesina` (`FotoMarquesina.as`). The FLA is an Adobe Flash Professional CS5 authoring file (1024x600, 12 fps).
- Adobe AIR 2.0 runtime on Windows: install `fotoMarquesina.air` with AIR, or extract `air/fotoMarquesina.zip` and run `fotoMarquesina.exe` (packaged Windows build with its SWF).
- A webcam is required; AIR asks for camera permission. The app starts in full-screen interactive mode.
- Libraries: `as3corelib.swc` (JPGEncoder) and `coreAS3Definitions.swc`; the FLA publish settings also reference Adobe's `textLayout` RSL.
- `marquesina.xml` sets the `prefijo` used for saved filenames; images are written to the AIR `File.documentsDirectory` (Ctrl+Alt+Q shows/resets the counter, Ctrl+Alt+R resets it).
- To rebuild, open `fotoMarquesina.fla` in Flash Professional/Animate and publish; no command-line build script is provided.

## Excluded files

`._fotoMarquesina.swf` is AppleDouble metadata and is ignored via `.gitignore`, together with `.DS_Store`, `Thumbs.db`, `desktop.ini`, `*.tmp` and `*.swp`. No source code, library, artwork or compiled build was removed. No keygen, crack, serial, password, private key or certificate/key file was present to exclude.

## Large assets / Releases

No Release asset is required: every individual file is below 100 MB (the largest is `fotoMarquesina.fla`, 22.1 MB). All artwork, including the PSD and RAR files under `docs/`, stays in the repository.

## Disclaimer

The software is provided "as is", without warranty of any kind. No liability is accepted for any errors or damages resulting from its use.

> **AI training**: the use of the content of this repository (code, assets, documentation) to train or fine-tune machine learning models or AI systems is expressly **not permitted**. All of the repository is licensed under CC-BY-NC-4.0 (see the `LICENSE` file).

---

# fotoMarquesina (Adobe AIR / ActionScript 3)

> **Este proyecto se comparte SOLO con valor educativo. No está permitido su uso (directo o derivado) para fines profesionales o económicos.**

Una aplicación de cabina fotográfica en ActionScript 3 empaquetada para Adobe AIR 2.0: el usuario elige uno de seis fondos, toma una foto con la webcam, la compone sobre la plantilla elegida, guarda el JPEG en la carpeta Documentos del usuario con un código secuencial y muestra dicho código. Se incluyen el archivo de autoría FLA, la clase documento, el SWF publicado, el descriptor/paquete AIR, las librerías SWC de terceros y el material gráfico histórico del cliente en `docs/`.

Por motivos de seguridad, es posible que algunas partes se encuentren editadas o eliminadas. No se encontraron keygens, cracks, seriales, contraseñas, claves privadas ni archivos de certificado/clave: las rutas locales antiguas, las URLs de imágenes de stock de terceros y las cabeceras originales de terceros se conservan tal cual. El paquete AIR firmado mantiene los metadatos de su certificado X.509 público de firma en `META-INF/signatures.xml` (no contiene clave privada). Los únicos archivos excluidos del repositorio son metadatos/artefactos temporales del sistema operativo y del editor, indicados en `.gitignore`.

## Requisitos / Cómo ejecutar

- ActionScript 3 y Flash Player 10 o posterior; clase documento `FotoMarquesina` (`FotoMarquesina.as`). El FLA es un proyecto de Adobe Flash Professional CS5 (1024x600, 12 fps).
- Entorno Adobe AIR 2.0 en Windows: instala `fotoMarquesina.air` con AIR o extrae `air/fotoMarquesina.zip` y ejecuta `fotoMarquesina.exe` (compilación de Windows empaquetada con su SWF).
- Se necesita una webcam; AIR solicitará permiso de cámara. La aplicación se inicia en modo pantalla completa interactivo.
- Librerías: `as3corelib.swc` (JPGEncoder) y `coreAS3Definitions.swc`; los ajustes de publicación del FLA también referencian el RSL `textLayout` de Adobe.
- `marquesina.xml` define el `prefijo` usado en los nombres de archivo guardados; las imágenes se escriben en `File.documentsDirectory` de AIR (Ctrl+Alt+Q muestra/restablece el contador, Ctrl+Alt+R lo reinicia).
- Para recompilar, abre `fotoMarquesina.fla` en Flash Professional/Animate y publica; no se proporciona script de compilación por línea de comandos.

## Archivos excluidos

`._fotoMarquesina.swf` son metadatos AppleDouble y se ignoran mediante `.gitignore`, junto con `.DS_Store`, `Thumbs.db`, `desktop.ini`, `*.tmp` y `*.swp`. No se eliminó código fuente, ninguna librería, ningún recurso gráfico ni ninguna compilación. No había keygens, cracks, seriales, contraseñas, claves privadas ni archivos de certificado/clave que excluir.

## Archivos grandes / Releases

No se necesita ningún asset en Releases: todos los archivos individuales están por debajo de 100 MB (el mayor es `fotoMarquesina.fla`, 22,1 MB). Todo el material gráfico, incluidos los archivos PSD y RAR de `docs/`, permanece en el repositorio.

## Aviso

El software se proporciona «tal cual», sin ningún tipo de garantía. No se acepta responsabilidad alguna por los errores o daños que puedan producir como consecuencia de su uso.

> **Entrenamiento de IA**: no se permite expresamente el uso del contenido de este repositorio (código, recursos, documentación) para entrenar o ajustar (*fine-tune*) modelos de aprendizaje automático o sistemas de IA. Todo el repositorio se publica con licencia CC-BY-NC-4.0 (ver el archivo `LICENSE`).
