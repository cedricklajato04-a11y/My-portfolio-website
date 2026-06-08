import { db } from "../../config/database.js";

export interface TimelineEntry {
  id: string;
  year: number;
  title: string;
  description: string;
}

export const timelineRepository = {
  async findAll(): Promise<TimelineEntry[]> {
    const { data, error } = await db
      .from("journey")
      .select("*")
      .order("year", { ascending: true });

    if (error) throw error;
    return (data ?? []) as TimelineEntry[];
  },
};
