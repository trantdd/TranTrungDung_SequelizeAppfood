import Order from "../models/order.model.js";
import User from "../models/user.model.js";

export const orderService = {
  // Thêm đơn đặt món
  async addOrder(req) {
    const { user_id, food_id, amount, code, arr_sub_id } = req.body;

    const newOrder = await Order.create({
      user_id,
      food_id,
      amount: amount || 1,
      code: code || null,
      arr_sub_id: arr_sub_id || null,
    });

    return newOrder;
  },

  // Lấy danh sách order theo user
  async getByUser(req) {
    const { user_id } = req.params;

    const orders = await Order.findAll({
      where: { user_id, isDeleted: 0 },
    });

    return orders;
  },
};
