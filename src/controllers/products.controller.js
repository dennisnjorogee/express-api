import productsService from "../services/products.service.js";

const getAllProducts = async (req, res, next) => {
  try {
    const products = await productsService.getAllProducts();

    const users = res.status(200).json({
      success: true,
      data: { products },
    });
  } catch (error) {
    next(error);
  }
};

export default { getAllProducts };
