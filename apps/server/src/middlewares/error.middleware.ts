import { ErrorHandler } from "hono";
import { HTTPException } from "hono/http-exception";
import { ContentfulStatusCode } from "hono/utils/http-status";
import { env } from "../env";
import { ApplicationError } from "../utils/errors/error";
import { Prisma } from "@prisma/client";

export const globalErrorMiddleware: ErrorHandler = (err, c) => {
  if (err instanceof HTTPException && err.message) {
    return c.json(
      {
        message: err.message,
      },
      err.status
    );
  }

  if (ApplicationError.isApplicationError(err)) {
    return c.json(err.getResponseMessage(), err.code as ContentfulStatusCode);
  }

  // handling custom prisma error
  if (err instanceof Prisma.PrismaClientKnownRequestError) {
    // code P2024 - Timed out fetching a new connection from the connection pool
    if (err.code == "P2024") {
      console.error("Server Busy: Prisma Error Code P2024");
      return c.json(
        {
          message: "Sorry, server sedang sibuk. Mohon coba lagi!",
        },
        503
      );
    }
    if (err.code == "P2003") {
      return c.json(
        {
          message: "Sorry, data ini terhubung dengan data lain!",
        },
        400
      );
    }
  }

  if (env.NODE_ENV == "PRODUCTION")
    err.message = "Error, please try again later!";
  console.error(err);
  return c.json({ message: err.message }, 500);
};
