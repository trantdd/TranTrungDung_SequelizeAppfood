import LikeRes from "../models/like_res.model.js";
import User from "../models/user.model.js";
import Restaurant from "../models/restaurant.model.js";

export const likeResService = {
  // Like a restaurant
  async like(req) {
    const { user_id, res_id } = req.body;

    // Kiểm tra đã like chưa
    const existing = await LikeRes.findOne({
      where: { user_id, res_id, isDeleted: 0 },
    });

    if (existing) {
      return { message: "Bạn đã like nhà hàng này rồi" };
    }

    const newLike = await LikeRes.create({ user_id, res_id });
    return newLike;
  },

  // Unlike a restaurant
  async unlike(req) {
    const { user_id, res_id } = req.body;

    const existing = await LikeRes.findOne({
      where: { user_id, res_id, isDeleted: 0 },
    });

    if (!existing) {
      return { message: "Bạn chưa like nhà hàng này" };
    }

    await LikeRes.destroy({ where: { user_id, res_id } });
    return { message: "Unlike thành công" };
  },

  // Lấy danh sách like theo nhà hàng
  async getByRestaurant(req) {
    const { res_id } = req.params;

    const likes = await LikeRes.findAll({
      where: { res_id, isDeleted: 0 },
      include: [
        {
          model: User,
          as: "user",
          attributes: ["user_id", "full_name", "email"],
        },
      ],
    });

    return likes;
  },

  // Lấy danh sách like theo user
  async getByUser(req) {
    const { user_id } = req.params;

    const likes = await LikeRes.findAll({
      where: { user_id, isDeleted: 0 },
      include: [
        {
          model: Restaurant,
          as: "restaurant",
          attributes: ["res_id", "res_name", "image", "desc"],
        },
      ],
    });

    return likes;
  },
};
