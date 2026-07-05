# Express API

A lightweight Express.js API for managing product inventory data backed by a MySQL database.

## Overview

This project provides a simple REST API that exposes product data through a clean modular structure. It uses:

- Node.js + Express
- MySQL with `mysql2`
- Environment-based configuration with `dotenv`
- A layered architecture with routes, controllers, services, and repositories

## Features

- Health check endpoint
- Product listing endpoint
- MySQL connection pooling
- Structured error handling

## Project Structure

```text
src/
  app.js
  config/
    db.js
  controllers/
    products.controller.js
  routes/
    products.routes.js
  services/
    products.service.js
  repositories/
    products.repository.js
  utils/
    AppError.js
index.js
package.json
db.sql
```

## Requirements

- Node.js (recommended: 18+)
- MySQL server
- npm

## Installation

1. Install dependencies:

```bash
npm install
```

2. Create a `.env` file in the project root with your database configuration:

```env
PORT=3000
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=your_password
DB_NAME=inventory_db
```

3. Create the database and seed sample data:

```bash
mysql -u root -p < db.sql
```

## Running the Server

Start the development server:

```bash
npm run dev
```

The API will run on `http://localhost:3000` by default.

## API Endpoints

### Health Check

- `GET /`
- Returns `200 OK`

### Products

- `GET /v1/products`
- Returns all products from the database

Example response:

```json
{
  "success": true,
  "data": {
    "products": [
      {
        "id": 1,
        "sku": "SKU001",
        "name": "Wireless Mouse",
        "description": "Ergonomic wireless mouse",
        "category": "Electronics",
        "brand": "Logitech",
        "price": 25.99,
        "stock": 120,
        "status": "Active"
      }
    ]
  }
}
```

## Database Schema

The SQL script in `db.sql` creates a `products` table and inserts sample product records.

## Notes

This is a starter project focused on demonstrating a simple Express API structure. The current implementation includes listing products; additional CRUD endpoints can be added as the project grows.
