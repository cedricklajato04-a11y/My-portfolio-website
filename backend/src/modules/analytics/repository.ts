import { db } from "../../config/database.js";

export interface PageView {
  page: string;
  country: string | null;
}

export const analyticsRepository = {
  async trackPageView(payload: PageView): Promise<void> {
    const { error } = await db.from("visitor_analytics").insert({
      page: payload.page,
      country: payload.country ?? null,
      visited_at: new Date().toISOString(),
    });
    if (error) throw error;
  },

  async getSummary() {
    const { data, error } = await db
      .from("visitor_analytics")
      .select("page, country, visited_at")
      .order("visited_at", { ascending: false })
      .limit(500);

    if (error) throw error;
    return data ?? [];
  },
};
