import express from "express";
import { orderController } from "../controllers/order.controller.js";

const orderRouter = express.Router();

// Đặt món ăn
orderRouter.post("/", orderController.addOrder);

// Lấy danh sách order theo user
orderRouter.get("/user/:user_id", orderController.getByUser);

export default orderRouter;
