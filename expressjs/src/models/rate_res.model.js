import { DataTypes } from "sequelize";
import sequelize from "../common/squelize/connect.sequelize.js";
import User from "./user.model.js";
import Restaurant from "./restaurant.model.js";

const RateRes = sequelize.define(
  "RateRes",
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
    amount: {
      type: DataTypes.INTEGER,
      allowNull: false,
      defaultValue: 0,
    },
    date_rate: {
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
    tableName: "rate_res",
    timestamps: false,
  },
);

// Associations
RateRes.belongsTo(User, { foreignKey: "user_id", as: "user" });
RateRes.belongsTo(Restaurant, { foreignKey: "res_id", as: "restaurant" });

await RateRes.sync();
export default RateRes;
