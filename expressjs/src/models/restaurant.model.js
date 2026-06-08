import { DataTypes } from "sequelize";
import sequelize from "../common/squelize/connect.sequelize.js";

const Restaurant = sequelize.define(
  "Restaurant",
  {
    res_id: {
      type: DataTypes.INTEGER,
      allowNull: false,
      autoIncrement: true,
      primaryKey: true,
    },
    res_name: {
      type: DataTypes.STRING,
      allowNull: false,
    },
    image: {
      type: DataTypes.STRING,
    },
    desc: {
      type: DataTypes.STRING,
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
    tableName: "restaurant",
    timestamps: false,
  },
);

await Restaurant.sync();
export default Restaurant;
