import { responseSuccess } from "../common/helpers/response.helper.js";
import { rateResService } from "../services/rate_res.service.js";

export const rateResController = {
  async addRating(req, res, next) {
    try {
      const result = await rateResService.addRating(req);
      const response = responseSuccess(result, "Đánh giá nhà hàng thành công");
      res.json(response);
    } catch (err) {
      next(err);
    }
  },

  async getByRestaurant(req, res, next) {
    try {
      const result = await rateResService.getByRestaurant(req);
      const response = responseSuccess(
        result,
        "Lấy danh sách đánh giá theo nhà hàng thành công",
      );
      res.json(response);
    } catch (err) {
      next(err);
    }
  },

  async getByUser(req, res, next) {
    try {
      const result = await rateResService.getByUser(req);
      const response = responseSuccess(
        result,
        "Lấy danh sách đánh giá theo user thành công",
      );
      res.json(response);
    } catch (err) {
      next(err);
    }
  },
};
