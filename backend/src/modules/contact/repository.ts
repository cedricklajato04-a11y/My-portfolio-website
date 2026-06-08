import { db } from "../../config/database.js";

export interface ContactMessage {
  id: string;
  name: string;
  email: string;
  message: string;
  created_at: string;
}

export interface NewContactMessage {
  name: string;
  email: string;
  message: string;
}

export const contactRepository = {
  async create(payload: NewContactMessage): Promise<ContactMessage> {
    const { data, error } = await db
      .from("contact_messages")
      .insert(payload)
      .select()
      .single();

    if (error) throw error;
    return data as ContactMessage;
  },
};
