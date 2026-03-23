// =============================================
// MongoDB Operations for Product Catalog
// =============================================


// OP1: insertMany() — insert all 3 documents

db.products.insertMany([
{
  product_id: "E1001",
  name: "Samsung 55 inch 4K Smart TV",
  category: "Electronics",
  price: 65000,
  brand: "Samsung",
  warranty_years: 2,
  specifications: {
    screen_size: "55 inch",
    resolution: "4K UHD",
    voltage: "220V"
  },
  features: ["Smart TV", "HDR", "Voice Control"],
  stock: 25
},

{
  product_id: "C2001",
  name: "Men's Cotton Casual Shirt",
  category: "Clothing",
  price: 1499,
  brand: "Levis",
  sizes_available: ["S", "M", "L", "XL"],
  material: "100% Cotton",
  colors: ["Blue", "Black", "White"],
  care_instructions: {
    wash: "Machine Wash",
    dry: "Do not tumble dry"
  },
  stock: 100
},

{
  product_id: "G3001",
  name: "Organic Almond Milk",
  category: "Groceries",
  price: 350,
  brand: "Organic Valley",
  expiry_date: ISODate("2024-12-20"),
  nutrition: {
    calories: 60,
    protein: "1g",
    fat: "2.5g"
  },
  ingredients: ["Almonds", "Water", "Sea Salt"],
  package_size: "1L",
  stock: 50
}
]);


// OP2: find() — retrieve all Electronics products with price > 20000

db.products.find({
  category: "Electronics",
  price: { $gt: 20000 }
});


// OP3: find() — retrieve all Groceries expiring before 2025-01-01

db.products.find({
  category: "Groceries",
  expiry_date: { $lt: ISODate("2025-01-01") }
});


// OP4: updateOne() — add a discount_percent field to a specific product

db.products.updateOne(
  { product_id: "E1001" },
  { $set: { discount_percent: 10 } }
);


// OP5: createIndex() — create index on category field

db.products.createIndex({ category: 1 });

/*
This index improves query performance when filtering
products by category, such as retrieving all Electronics
or Groceries. Indexing reduces the need for full
collection scans and speeds up search operations.
*/
