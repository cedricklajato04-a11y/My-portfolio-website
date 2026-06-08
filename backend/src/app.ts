import cors from "cors";
import express from "express";
import helmet from "helmet";
import { env } from "./config/env.js";
import { analyticsRouter } from "./modules/analytics/routes.js";
import { contactRouter } from "./modules/contact/routes.js";
import { projectsRouter } from "./modules/projects/routes.js";
import { timelineRouter } from "./modules/timeline/routes.js";
import { errorHandler } from "./shared/middleware/errorHandler.js";
import { globalLimiter } from "./shared/middleware/rateLimiter.js";

export const app = express();

// Security & parsing
app.use(helmet());
app.use(
  cors({
    origin: env.frontendOrigin,
    methods: ["GET", "POST"],
    allowedHeaders: ["Content-Type"],
  }),
);
app.use(express.json({ limit: "16kb" }));
app.use(globalLimiter);

// Health check
app.get("/health", (_req, res) => {
  res.json({ status: "ok", env: env.nodeEnv });
});

// API routes
app.use("/api/projects", projectsRouter);
app.use("/api/contact", contactRouter);
app.use("/api/timeline", timelineRouter);
app.use("/api/analytics", analyticsRouter);

// 404 handler
app.use((_req, res) => {
  res.status(404).json({ error: "Route not found" });
});

// Error handler
app.use(errorHandler);
