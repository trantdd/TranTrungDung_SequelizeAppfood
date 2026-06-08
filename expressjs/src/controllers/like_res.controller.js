import { responseSuccess } from "../common/helpers/response.helper.js";
import { likeResService } from "../services/like_res.service.js";

export const likeResController = {
  async like(req, res, next) {
    try {
      const result = await likeResService.like(req);
      const response = responseSuccess(result, "Like nhà hàng thành công");
      res.json(response);
    } catch (err) {
      next(err);
    }
  },

  async unlike(req, res, next) {
    try {
      const result = await likeResService.unlike(req);
      const response = responseSuccess(result, "Unlike nhà hàng thành công");
      res.json(response);
    } catch (err) {
      next(err);
    }
  },

  async getByRestaurant(req, res, next) {
    try {
      const result = await likeResService.getByRestaurant(req);
      const response = responseSuccess(
        result,
        "Lấy danh sách like theo nhà hàng thành công",
      );
      res.json(response);
    } catch (err) {
      next(err);
    }
  },

  async getByUser(req, res, next) {
    try {
      const result = await likeResService.getByUser(req);
      const response = responseSuccess(
        result,
        "Lấy danh sách like theo user thành công",
      );
      res.json(response);
    } catch (err) {
      next(err);
    }
  },
};
