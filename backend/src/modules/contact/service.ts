import type { NewContactMessage } from "./repository.js";
import { contactRepository } from "./repository.js";

export const contactService = {
  async submit(payload: NewContactMessage) {
    const message = await contactRepository.create(payload);
    // TODO: send email notification via Resend/Nodemailer in Phase 2
    return message;
  },
};
