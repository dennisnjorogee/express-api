import productsService from "../services/products.service.js";

const getAllProducts = (req, res, next) => {
  try {
    const products = productsService.getAllProducts();

    const users = res.status(200).json({
      success: true,
      data: { products },
    });
  } catch (error) {
    next(error);
  }
};

export default { getAllProducts };
