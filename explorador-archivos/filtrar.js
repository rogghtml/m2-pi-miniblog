const fs = require('fs/promises');
const os = require('os');
const path = require('path');

async function filtrarJavaScript() {
    try {
        const dirUsuario = os.homedir();
        const items = await fs.readdir(dirUsuario);
        const archivosJS = [];

        for(const item of items) {
            if (path.extname(item) === '.js') {
                const rutaCompleta = path.join(dirUsuario, item);
                const info = await fs.stat(rutaCompleta);
                archivosJS.push({ nombre: item, tamanio: info.size });
            }
        }

        console.log(`Encontrados ${archivosJS.length} archivos JavaScript`);

        if (archivosJS.length ===0){
            console.log('No hay archivos .js sueltos en tu directorio de usuario.');
            return;
        }

        archivosJS.forEach((archivo) => {
        console.log(`- ${archivo.nombre} (${archivo.tamanio} bytes)`);
    });
    } catch (error) {
        console.log('Error:' , error.message);
    }
}

filtrarJavaScript();
