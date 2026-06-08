import { Router } from "express";
import { getAnalyticsSummary, trackPageView } from "./controller.js";

export const analyticsRouter = Router();

analyticsRouter.post("/track", trackPageView);
analyticsRouter.get("/summary", getAnalyticsSummary);
