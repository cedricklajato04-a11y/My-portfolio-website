import { AppError } from "../../shared/errors/AppError.js";
import { projectsRepository } from "./repository.js";

export const projectsService = {
  async getAll() {
    return projectsRepository.findAll();
  },

  async getBySlug(slug: string) {
    const project = await projectsRepository.findBySlug(slug);
    if (!project) throw new AppError(404, `Project '${slug}' not found`);
    return project;
  },
};
