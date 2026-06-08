import { timelineRepository } from "./repository.js";

export const timelineService = {
  async getAll() {
    return timelineRepository.findAll();
  },
};
