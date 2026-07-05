import productsRepository from "../respositories/products.repository.js";

const getAllProducts = () => productsRepository.findAll();

export default { getAllProducts };
