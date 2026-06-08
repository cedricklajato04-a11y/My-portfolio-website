import type { RequestHandler } from "express";
import { analyticsService } from "./service.js";

export const trackPageView: RequestHandler = async (req, res, next) => {
  try {
    const page = (req.body.page as string) ?? "/";
    const country = (req.headers["x-country"] as string) ?? null;
    await analyticsService.track({ page, country });
    res.status(204).end();
  } catch (err) {
    next(err);
  }
};

export const getAnalyticsSummary: RequestHandler = async (_req, res, next) => {
  try {
    const summary = await analyticsService.getSummary();
    res.json({ data: summary });
  } catch (err) {
    next(err);
  }
};
