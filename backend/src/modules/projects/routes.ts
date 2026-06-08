import { Router } from "express";
import { validate } from "../../shared/validators/validate.js";
import { getProjectBySlug, getProjects } from "./controller.js";
import { slugValidator } from "./validator.js";

export const projectsRouter = Router();

projectsRouter.get("/", getProjects);
projectsRouter.get("/:slug", slugValidator, validate, getProjectBySlug);
