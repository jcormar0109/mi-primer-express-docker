const express = require('express');
const app = express();
const port = 3000;

// Ruta principal
app.get('/', (req, res) => {
    res.send('Hola, esta es mi primera aplicación Express dentro de Docker');
});

// Arrancamos el servidor
app.listen(port, () => {
    console.log(`Servidor Express escuchando en el puerto ${port}`);
});
