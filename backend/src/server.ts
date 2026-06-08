import { app } from "./app.js";
import { env } from "./config/env.js";
import { logger } from "./shared/logger/index.js";

app.listen(env.port, () => {
  logger.info(`Backend server running`, {
    port: env.port,
    env: env.nodeEnv,
    url: `http://localhost:${env.port}`,
  });
});

app.on("error", (error: Error) => {
  logger.error("Server error", { message: error.message });
  process.exit(1);
});
