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

serve(
  {
    fetch: app.fetch,
    port,
  },
  (info) => {
    console.log(`Server is running on port http://localhost:${info.port}`);
  }
);
