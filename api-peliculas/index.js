const express = require("express");

const app = express();
app.use(express.json());

const PORT = 3000;

const peliculas = [
    { id: 1, titulo: "El Padrino", anio: 1972, genero: "drama" },
    { id: 2, titulo: "Toy Story", anio: 1995, genero: "animacion" },
    { id:3, titulo: "Matrix", anio: 1999, genero: "ciencia ficcion" },
];

app.get("/", (req, res) => { 
    res.json({ message: "API de peliculas funcionando" });
});

app.get("/peliculas", (req, res) => {
    res.json(peliculas); // Toma el arreglo de JS y lo transforma a texto json luego lo responde al navegador/cliente con codigo http
});

app.get("/peliculas/:id", (req, res) => {
    const id = Number(req.params.id);
    const pelicula = peliculas.find((p) => p.id === id);

    if (!pelicula) {
        return res.status(404).json({ error: "Pelicula no encontrada"});
    }

    res.json(pelicula);
});

app.listen(PORT, () => {
    console.log(`Servidor escuchando en http://localhost:${PORT}`);
});