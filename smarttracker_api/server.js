const express = require('express');
const fs = require('fs');
const { v4: uuid } = require('uuid');
const cors = require('cors');

const app = express();
app.use(cors());
app.use(express.json({ limit: '15mb' }));

function load() {
  if (!fs.existsSync('data.json')) return [];
  return JSON.parse(fs.readFileSync('data.json'));
}

function save(list) {
  fs.writeFileSync('data.json', JSON.stringify(list, null, 2));
}

app.post('/api/activities', (req, res) => {
  const list = load();
  const entry = {
    id: uuid(),
    latitude: req.body.latitude,
    longitude: req.body.longitude,
    timestamp: req.body.timestamp,
    imageBase64: req.body.imageBase64
  };
  list.push(entry);
  save(list);
  res.status(201).json(entry);
});

app.get('/api/activities', (req, res) => {
  res.json(load());
});

app.get('/api/activities/:id', (req, res) => {
  const list = load();
  const item = list.find(x => x.id === req.params.id);
  if (!item) return res.status(404).json({ error: "Not found" });
  res.json(item);
});

app.delete('/api/activities/:id', (req, res) => {
  const list = load();
  save(list.filter(x => x.id !== req.params.id));
  res.json({ message: "Deleted" });
});

app.listen(3000);
