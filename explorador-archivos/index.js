const os = require('os') // Importa las herramientas del sistema operativo y las guarda en la constante
const path = require('path');
const fs = require('fs/promises'); //File systems=fs, version moderna fs/promise como leer el disco duro tarda, con estas promesas le dicen a js que espere a que el disco responsa con la lista de archivos antes de pasar a la siguiente linea sin bugear todo el programa

console.log('Explorador de archivos iniciado /v1');
console.log('Sistema operativo:', os.platform()); // Sistema en el que opera
console.log('Carpeta de usuario:', os.homedir()); // Ruta de la carpeta personal
console.log('Memoria Libre:', Math.round(os.freemem() / 1024 / 1024));

console.log('Carpeta actual del proyecto:', __dirname); // Ruta de la carpeta donde vive mi archivo
console.log('Ruta al package.json:', path.join(__dirname, 'package.json')) // Une la carpeta actual dirname con el nombre del archivo

async function listarCarpeta(ruta) { // Funcion asociada con tareas asincronas con await
    try {
        const elementos = await fs.readdir(ruta); // Lee nombres de los archivos y carpetas que hay en ruta y devuelve un arreglo array
        console.log('\nContenido de la carpeta'); // Salto de linea para que la salida en terminal sea mas ordenada
        elementos.forEach((elemento) => { // Recorre el arreglo e imprime cada archivo en una linea nueva con un guion adelante
            console.log('-', elemento);
        });
    } catch (error) {
        console.log('No se pudo leer la carpeta:', error.message);
    }
}

listarCarpeta(__dirname);