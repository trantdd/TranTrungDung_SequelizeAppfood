import express from "express";
import { rateResController } from "../controllers/rate_res.controller.js";

const rateResRouter = express.Router();

// Thêm/cập nhật đánh giá nhà hàng
rateResRouter.post("/", rateResController.addRating);

// Lấy danh sách đánh giá theo nhà hàng
rateResRouter.get("/restaurant/:res_id", rateResController.getByRestaurant);

// Lấy danh sách đánh giá theo user
rateResRouter.get("/user/:user_id", rateResController.getByUser);

export default rateResRouter;
