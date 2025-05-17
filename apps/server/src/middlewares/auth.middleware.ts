import { createMiddleware } from "hono/factory";
import { AuthPayload } from "../types/auth";
import { HTTPException } from "hono/http-exception";
import { verifyJwt } from "../utils/verify-jwt";

export const createAuthMiddleware = () =>
  createMiddleware<{
    Variables: {
      auth: AuthPayload;
    };
  }>(async (c, next) => {
    const authorization = c.req.header().authorization?.split(" ")[1];
    if (!authorization) {
      throw new HTTPException(401, {
        message: "Unauthorized",
      });
    }

    const auth = (await verifyJwt(authorization)) as AuthPayload | null;
    if (!auth || !auth.id) {
      throw new HTTPException(401, {
        message: "Unauthorized",
      });
    }

    c.set("auth", auth);
    await next();
  });
