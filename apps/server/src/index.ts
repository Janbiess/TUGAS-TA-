import { serve } from "@hono/node-server";
import { serveStatic } from "@hono/node-server/serve-static";
import { Hono } from "hono";
import { cors } from "hono/cors";
import { logger as l } from "hono/logger";
import moment from "moment";
import { env } from "./env";
import { globalErrorMiddleware } from "./middlewares/error.middleware";
import { notFoundMiddleware } from "./middlewares/notfound.middleware";
import { createIndexController } from "./controllers";
import { prisma } from "./prisma";

const app = new Hono();

env.NODE_ENV != "PRODUCTION" &&
  app.use(
    l((...params) => {
      params.map((e) => console.log(`${moment().toISOString()} | ${e}`));
    })
  );
app.use(cors());

app.use(
  "/public/*",
  serveStatic({
    root: "./",
  })
);

app.onError(globalErrorMiddleware);
app.notFound(notFoundMiddleware);

app.route("/", createIndexController());

const port = env.PORT;

setInterval(async () => {
  // clear locations data every 10 minutes
  try {
    await prisma.location.deleteMany({
      where: {
        created_at: {
          lt: new Date(Date.now() - 1000 * 60 * 10),
        },
      },
    });
  } catch (error) {
    console.error("Error clearing locations data:", error);
  }
}, 1000 * 60 * 10);

serve(
  {
    fetch: app.fetch,
    port,
  },
  (info) => {
    console.log(`Server is running on port http://localhost:${info.port}`);
  }
);
