import express from "express";

const app = express();

app.get("/", (req, res) => {
  res.sendStatus(200);
});

app.use((req, res, next) => {
  res.sendStatus(400);
});

app.use((error, req, res, next) => {
  if (error instanceof AppError) {
    res.status(error.statusCode).json({
      status: "Error",
      message: error.message,
    });
  }

  console.error(error);

  res.status(500).json({
    status: "Error",
    message: "Something went wrong on our side.",
  });
});

export default app;
