import express from "express";
import { likeResController } from "../controllers/like_res.controller.js";

const likeResRouter = express.Router();

// Like nhà hàng
likeResRouter.post("/", likeResController.like);

//  Unlike nhà hàng
likeResRouter.delete("/", likeResController.unlike);

// Lấy danh sách like theo nhà hàng
likeResRouter.get("/restaurant/:res_id", likeResController.getByRestaurant);

// Lấy danh sách like theo user
likeResRouter.get("/user/:user_id", likeResController.getByUser);

export default likeResRouter;
