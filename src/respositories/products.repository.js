import { pool } from "../config/db.js";

const findAll = async () => {
  try {
    const [rows] = await pool.execute("SELECT * FROM products");
    console.log(rows);
    return rows;
  } catch (error) {
    throw error;
  }
};

export default { findAll };
