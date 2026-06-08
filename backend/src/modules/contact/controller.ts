import type { RequestHandler } from "express";
import { contactService } from "./service.js";

export const submitContact: RequestHandler = async (req, res, next) => {
  try {
    const message = await contactService.submit({
      name: req.body.name as string,
      email: req.body.email as string,
      message: req.body.message as string,
    });
    res.status(201).json({ data: message, message: "Message sent successfully." });
  } catch (err) {
    next(err);
  }
};
