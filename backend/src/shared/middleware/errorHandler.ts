import type { ErrorRequestHandler } from "express";
import { AppError } from "../errors/AppError.js";
import { logger } from "../logger/index.js";

export const errorHandler: ErrorRequestHandler = (err, _req, res, _next) => {
  if (err instanceof AppError) {
    res.status(err.statusCode).json({ error: err.message });
    return;
  }

  logger.error("Unhandled error", { message: (err as Error).message });
  res.status(500).json({ error: "Internal server error" });
};
