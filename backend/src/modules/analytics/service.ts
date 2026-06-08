import type { PageView } from "./repository.js";
import { analyticsRepository } from "./repository.js";

export const analyticsService = {
  async track(payload: PageView) {
    await analyticsRepository.trackPageView(payload);
  },

  async getSummary() {
    return analyticsRepository.getSummary();
  },
};
