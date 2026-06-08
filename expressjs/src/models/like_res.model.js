import { DataTypes } from "sequelize";
import sequelize from "../common/squelize/connect.sequelize.js";
import User from "./user.model.js";
import Restaurant from "./restaurant.model.js";

const LikeRes = sequelize.define(
  "LikeRes",
  {
    id: {
      type: DataTypes.INTEGER,
      allowNull: false,
      autoIncrement: true,
      primaryKey: true,
    },
    user_id: {
      type: DataTypes.INTEGER,
      allowNull: false,
    },
    res_id: {
      type: DataTypes.INTEGER,
      allowNull: false,
    },
    date_like: {
      type: DataTypes.DATE,
      allowNull: false,
      defaultValue: DataTypes.NOW,
    },
    deletedBy: {
      type: DataTypes.INTEGER,
      defaultValue: 0,
    },
    isDeleted: {
      type: DataTypes.BOOLEAN,
      defaultValue: 0,
    },
    deletedAt: {
      type: "TIMESTAMP",
      defaultValue: null,
      allowNull: true,
    },
    createdAt: {
      type: "TIMESTAMP",
      allowNull: false,
      defaultValue: DataTypes.NOW,
    },
    updatedAt: {
      type: "TIMESTAMP",
      allowNull: false,
      defaultValue: DataTypes.NOW,
    },
  },
  {
    tableName: "like_res",
    timestamps: false,
  },
);

// Associations
LikeRes.belongsTo(User, { foreignKey: "user_id", as: "user" });
LikeRes.belongsTo(Restaurant, { foreignKey: "res_id", as: "restaurant" });

await LikeRes.sync();
export default LikeRes;
