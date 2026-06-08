import { responseSuccess } from "../common/helpers/response.helper.js";
import { orderService } from "../services/order.service.js";

export const orderController = {
  async addOrder(req, res, next) {
    try {
      const result = await orderService.addOrder(req);
      const response = responseSuccess(result, "Đặt món thành công");
      res.json(response);
    } catch (err) {
      next(err);
    }
  },

  async getByUser(req, res, next) {
    try {
      const result = await orderService.getByUser(req);
      const response = responseSuccess(
        result,
        "Lấy danh sách order theo user thành công",
      );
      res.json(response);
    } catch (err) {
      next(err);
    }
  },
};
