import express from 'express'
import mongoose from 'mongoose'

//const Animal = mongoose.model('Animal', new mongoose.Schema({
  //tipo: String,
  //estado: String,
//}))

const app = express()

//mongoose.connect('mongodb://usuario:password@servidor:puerto/miapp?authSource=admin')

app.get('/', async (_req, res) => {
  console.log('listando...')
  //const animales = await Animal.find();
  return res.send('hola mundo sisi nono')
})






app.get('/alumno/:id', async (_req, res) => {
  const id =_req.params.id;
  console.log(`Consultando alumno ${id}`)
  return res.send(`Alumno favorito: ${id}`)
})

app.get('/buscar', async (_req, res) => {
  const nombre =_req.query.nombre;
  console.log(`Consultando alumno ${nombre}`)
  return res.send(`Te he encontrado: ${nombre}`)
})

//app.get('/crear', async (_req, res) => {
  //console.log('creando...')
  //await Animal.create({ tipo: 'animalico', estado: 'Feliz' })
  //return res.send('ok')
//})


//examenes?nombre

app.get('/examenes', async (_req, res) => {
  const nombre =_req.query.nombre;
  let fecha;
  //console.log(fecha);
switch (nombre) {
    case "da":
        fecha = new Date(2027, 1, 20);

        break;

    case "psp":
        fecha = new Date (2026, 12, 10);

        break;

    case "di":
        fecha = new Date (2026, 12, 12);

        break;

    case "sge":
        fecha = new Date (2026, 11, 29);

        break;

    default:
        fecha = new Date (9999, 11, 29);        
        break;
}
return res.send(`La fecha del examen es ${fecha.toLocaleDateString('es-ES')}`);})

//suma?

app.get('/sumas', async (_req, res) => {
    let op1 = Number(_req.query.op1);
    let op2 = Number(_req.query.op2);

    let resultado = op1 + op2;

    return res.send(`La suma es ${resultado}`);
});

//resta?

app.get('/restas', async (_req, res) => {
    let op1 = Number(_req.query.op1);
    let op2 = Number(_req.query.op2);

    let resultado = op1 - op2;

    return res.send(`La resta es ${resultado}`);
});

//comparar?

app.get('/comparar', async (_req, res) => {
    let texto1 = _req.query.texto1;
    let texto2 = _req.query.texto2;

    if (texto1 == texto2) {
        return res.send("Los textos son iguales");
    } else {
        return res.send("Los textos son diferentes");
    }
});


app.listen(3000, () => console.log('listening...'))