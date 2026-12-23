const express = require("express");

const app = express();
const PORT = 3000;

app.get("/", (req, res) => {
    res.json({ messaje: "API de peliculas funcionando" });
});

app.listen(PORT, () => {
    console.log(`Servidor escuchando en http:localhost:${PORT}`);
});