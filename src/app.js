import express from "express";

const app = express();

app.use("/", (req, res) => {
  res.sendStatus(200);
});

export default app;
