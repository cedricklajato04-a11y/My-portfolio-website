import { param } from "express-validator";

export const slugValidator = [
  param("slug")
    .trim()
    .notEmpty()
    .withMessage("Slug is required")
    .matches(/^[a-z0-9-]+$/)
    .withMessage("Slug must be lowercase alphanumeric with dashes"),
];
