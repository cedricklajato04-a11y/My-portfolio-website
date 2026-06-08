import { db } from "../../config/database.js";

export interface Project {
  id: string;
  title: string;
  slug: string;
  description: string;
  image_url: string | null;
  github_url: string | null;
  live_url: string | null;
  featured: boolean;
  created_at: string;
  technologies?: Array<{ name: string; logo_url: string | null; category: string }>;
}

export const projectsRepository = {
  async findAll(): Promise<Project[]> {
    const { data, error } = await db
      .from("projects")
      .select(`
        *,
        technologies: project_technologies (
          technology: technologies (name, logo_url, category)
        )
      `)
      .order("created_at", { ascending: false });

    if (error) throw error;

    return (data ?? []).map((row: Record<string, unknown>) => ({
      ...(row as Project),
      technologies: (
        (row.technologies as Array<{ technology: { name: string; logo_url: string | null; category: string } }>) ?? []
      ).map((pt) => pt.technology),
    }));
  },

  async findBySlug(slug: string): Promise<Project | null> {
    const { data, error } = await db
      .from("projects")
      .select(`
        *,
        technologies: project_technologies (
          technology: technologies (name, logo_url, category)
        )
      `)
      .eq("slug", slug)
      .single();

    if (error) {
      if (error.code === "PGRST116") return null;
      throw error;
    }

    if (!data) return null;

    return {
      ...(data as Project),
      technologies: (
        (data.technologies as Array<{ technology: { name: string; logo_url: string | null; category: string } }>) ?? []
      ).map((pt) => pt.technology),
    };
  },
};
