set -e
set -o pipefail
# Initialize Node.js project and install Express
npm init -y
npm install express

# Create the Express app with in-memory CRUD
mkdir -p routes
echo 'const express = require("express");
const app = express();
const port = 3000;

// Middleware to parse JSON bodies
app.use(express.json());

// In-memory "database"
let items = [];
let idCounter = 1;

// GET all items
app.get("/items", (req, res) => {
  res.json(items);
});

// GET single item by ID
app.get("/items/:id", (req, res) => {
  const item = items.find(i => i.id === parseInt(req.params.id));
  if (!item) {
    return res.status(404).json({ error: "Item not found" });
  }
  res.json(item);
});

// CREATE new item
app.post("/items", (req, res) => {
  if (!req.body || !req.body.name) {
    return res.status(400).json({ error: "Name is required" });
  }
  const newItem = {
    id: idCounter++,
    name: req.body.name,
    description: req.body.description || ""
  };
  items.push(newItem);
  res.status(201).json(newItem);
});

// UPDATE existing item
app.put("/items/:id", (req, res) => {
  const itemIndex = items.findIndex(i => i.id === parseInt(req.params.id));
  if (itemIndex === -1) {
    return res.status(404).json({ error: "Item not found" });
  }
  const updatedItem = {
    id: items[itemIndex].id,
    name: req.body.name || items[itemIndex].name,
    description: req.body.description !== undefined ? req.body.description : items[itemIndex].description
  };
  items[itemIndex] = updatedItem;
  res.json(updatedItem);
});

// DELETE item
app.delete("/items/:id", (req, res) => {
  const itemIndex = items.findIndex(i => i.id === parseInt(req.params.id));
  if (itemIndex === -1) {
    return res.status(404).json({ error: "Item not found" });
  }
  items.splice(itemIndex, 1);
  res.status(204).send();
});

// Start server
app.listen(port, () => {
  console.log(\`CRUD app listening at http://localhost:\${port}\`);
});
' > app.js

# Create routes file (optional structure, but we'll keep it simple with app.js)
# We don't need additional routes for this simple CRUD

git add -A
git commit -m "feat: implement simple in-memory CRUD app with Express.js"
