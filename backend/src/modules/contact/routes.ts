import { Router } from "express";
import { contactLimiter } from "../../shared/middleware/rateLimiter.js";
import { validate } from "../../shared/validators/validate.js";
import { submitContact } from "./controller.js";
import { contactValidator } from "./validator.js";

export const contactRouter = Router();

contactRouter.post("/", contactLimiter, contactValidator, validate, submitContact);
