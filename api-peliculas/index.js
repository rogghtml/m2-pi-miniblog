const express = require("express");

const app = express();
app.use(express.json());

const PORT = 3000;

const movies = [

    { id: 1, title: "El Padrino", year: 1972, genre: "Drama" },
    { id: 2, title: "Toy Story", year: 1995, genre: "animacion" },
    { id:3, title: "Matrix", year: 1999, genre: "Sci-Fi" },
    { id:4, title: "The shawshank Redemption", year: 1994, genre: "Drama"},
    { id:5, title: "The Dark Knight", year: 2008, genre: "Action"},

];

app.get("/", (req, res) => { 

    res.json({ message: "API de peliculas funcionando" });

});

app.get("/movies", (req, res) => {

    const { genre } = req.query;

    if (!genre) { 

        return res.status(200).json(movies);

    }

    const filtered = movies.filter(
        (m) => m.genre.toLowerCase() === genre.toLowerCase()
    );

    res.status(200).json(filtered); // Transforma el array a JSON y responde con 200 ok

});

app.get("/movies/:id", (req, res) => {

    const id = Number(req.params.id);
    // Si el id no es un numero valido -> 400 Bad Request

    if (Number.isNaN(id)) {
        return res.status(400).json({ error: "id must be a number" });
        }

    const movie = movies.find((m) => m.id === id);
    // Si la pelicula no existe-> 404 Not Found

    if (!movie) {
        return res.status(404).json({ error: "movie not found"});
    }

    res.status(200).json(movie);

});

app.listen(PORT, () => {

    console.log(`Servidor escuchando en http://localhost:${PORT}`);

}); 