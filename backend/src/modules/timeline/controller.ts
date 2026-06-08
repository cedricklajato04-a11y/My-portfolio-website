import type { RequestHandler } from "express";
import { timelineService } from "./service.js";

export const getTimeline: RequestHandler = async (_req, res, next) => {
  try {
    const entries = await timelineService.getAll();
    res.json({ data: entries });
  } catch (err) {
    next(err);
  }
};
