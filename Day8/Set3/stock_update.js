/*
Day 8 Set 3 - Task 5
MongoDB 8.0 single-document atomic stock reservation using $inc.
Run in mongosh. This example changes one product document only.
*/
const retailDb = db.getSiblingDB("RetailInventoryReservationLab");
const products = retailDb.products;

products.createIndex({ productId: 1 }, { unique: true });

products.updateOne(
  { productId: 100 },
  {
    $setOnInsert: {
      productId: 100,
      productName: "Wireless Mouse",
      category: "Electronics",
      stockQuantity: 40,
      unitPrice: NumberDecimal("799.00")
    }
  },
  { upsert: true }
);

const productId = 100;
const reserveQuantity = 2;

// One-document conditional update is atomic.
// The predicate ensures the stock cannot become negative.
const result = products.updateOne(
  {
    productId,
    stockQuantity: { $gte: reserveQuantity }
  },
  {
    $inc: { stockQuantity: -reserveQuantity },
    $set: { lastStockUpdate: new Date() }
  }
);

if (result.modifiedCount === 1) {
  print("Stock reservation successful.");
} else {
  print("Stock reservation failed: product missing or insufficient stock.");
}

print("\nProduct after update:");
products.findOne({ productId }, { _id: 0 }).forEach
  ? printjson(products.findOne({ productId }, { _id: 0 }))
  : printjson(products.findOne({ productId }, { _id: 0 }));

/*
Why no multi-document transaction here?
A single MongoDB document update is atomic. If the operation only decrements
one product's stock, a conditional $inc is sufficient.

Use a multi-document transaction if one business operation must atomically
change multiple product documents and also create an order and order-line
documents, or update other documents that must commit/abort together.
Transactions add coordination, conflict handling and commit overhead.
*/
