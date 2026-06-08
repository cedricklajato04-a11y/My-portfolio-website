import type { RequestHandler } from "express";
import { projectsService } from "./service.js";

export const getProjects: RequestHandler = async (_req, res, next) => {
  try {
    const projects = await projectsService.getAll();
    res.json({ data: projects });
  } catch (err) {
    next(err);
  }
};

export const getProjectBySlug: RequestHandler<{ slug: string }> = async (req, res, next) => {
  try {
    const project = await projectsService.getBySlug(req.params.slug);
    res.json({ data: project });
  } catch (err) {
    next(err);
  }
};
