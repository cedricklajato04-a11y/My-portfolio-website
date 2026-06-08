const timestamp = () => new Date().toISOString();

export const logger = {
  info: (msg: string, meta?: object) =>
    console.log(JSON.stringify({ level: "info", time: timestamp(), msg, ...meta })),
  warn: (msg: string, meta?: object) =>
    console.warn(JSON.stringify({ level: "warn", time: timestamp(), msg, ...meta })),
  error: (msg: string, meta?: object) =>
    console.error(JSON.stringify({ level: "error", time: timestamp(), msg, ...meta })),
};
