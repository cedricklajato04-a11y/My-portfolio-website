import { Router } from "express";
import { getTimeline } from "./controller.js";

export const timelineRouter = Router();

timelineRouter.get("/", getTimeline);
