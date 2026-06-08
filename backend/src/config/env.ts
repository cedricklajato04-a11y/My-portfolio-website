const required = (key: string): string => {
  const value = process.env[key];
  if (!value) throw new Error(`Missing required environment variable: ${key}`);
  return value;
};

const optional = (key: string, fallback = ""): string => {
  return process.env[key] ?? fallback;
};

const isDev = (process.env.NODE_ENV ?? "development") === "development";

export const env = {
  port: Number(process.env.PORT ?? 3000),
  nodeEnv: process.env.NODE_ENV ?? "development",
  // In development allow placeholder values so the server boots without Supabase
  supabaseUrl: isDev ? optional("SUPABASE_URL") : required("SUPABASE_URL"),
  supabaseServiceKey: isDev ? optional("SUPABASE_SERVICE_KEY") : required("SUPABASE_SERVICE_KEY"),
  frontendOrigin: process.env.FRONTEND_ORIGIN ?? "http://localhost:5174",
} as const;
