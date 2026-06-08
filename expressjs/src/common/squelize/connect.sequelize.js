import { Sequelize } from "sequelize";

const sequelize = new Sequelize("mysql://root:12345@localhost:3307/food_db", {
  timezone: "+07:00", // Giờ Việt Nam (UTC+7)
});

//code test từ web sequelize để kiểm tra kết nối đến database
try {
  await sequelize.authenticate();
  console.log("Connection has been established successfully.");
} catch (error) {
  console.error("Unable to connect to the database:", error);
}

export default sequelize;
