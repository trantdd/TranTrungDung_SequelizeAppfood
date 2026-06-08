import RateRes from "../models/rate_res.model.js";
import User from "../models/user.model.js";
import Restaurant from "../models/restaurant.model.js";

export const rateResService = {
  // Thêm đánh giá nhà hàng
  async addRating(req) {
    const { user_id, res_id, amount } = req.body;

    // Nếu đã đánh giá thì cập nhật, chưa thì tạo mới
    const existing = await RateRes.findOne({
      where: { user_id, res_id, isDeleted: 0 },
    });

    if (existing) {
      await RateRes.update(
        { amount, date_rate: new Date() },
        { where: { user_id, res_id, isDeleted: 0 } },
      );
      return { message: "Cập nhật đánh giá thành công" };
    }

    const newRate = await RateRes.create({ user_id, res_id, amount });
    return newRate;
  },

  // Lấy danh sách đánh giá theo nhà hàng
  async getByRestaurant(req) {
    const { res_id } = req.params;

    const ratings = await RateRes.findAll({
      where: { res_id, isDeleted: 0 },
      include: [
        {
          model: User,
          as: "user",
          attributes: ["user_id", "full_name", "email"],
        },
      ],
    });

    return ratings;
  },

  // Lấy danh sách đánh giá theo user
  async getByUser(req) {
    const { user_id } = req.params;

    const ratings = await RateRes.findAll({
      where: { user_id, isDeleted: 0 },
      include: [
        {
          model: Restaurant,
          as: "restaurant",
          attributes: ["res_id", "res_name", "image", "desc"],
        },
      ],
    });

    return ratings;
  },
};
