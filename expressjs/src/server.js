import express from "express";
import rootRouter from "./routers/root.router.js";
import { appError } from "./common/helpers/appError.helper.js";

const app = express();

app.use(express.json());
app.use(express.urlencoded({ extended: true }));

app.use("/api", rootRouter);

app.use(appError);

const PORT = 3069;
app.listen(PORT, () => {
  console.log(`server online at port: ${PORT}`);
});
