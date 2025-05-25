import { Hono } from "hono";
import { customValidator } from "../middlewares/validation.middleware";
import { z } from "zod";
import { prisma } from "../prisma";
import * as jose from "jose";
import { AuthPayload } from "../types/auth";
import { env } from "../env";
import { createAuthMiddleware } from "../middlewares/auth.middleware";
import moment from "moment";

export const createIndexController = () => {
  const app = new Hono()
    .post(
      "/register",
      customValidator(
        "json",
        z.object({
          nama: z.string(),
          plat_nomor: z.string(),
          merk: z.string(),
          tipe: z.string(),
          warna: z.string(),
        })
      ),
      async (c) => {
        const body = c.req.valid("json");
        const user = await prisma.user.create({
          data: {
            nama: body.nama,
            plat_nomor: body.plat_nomor,
            merk: body.merk,
            tipe: body.tipe,
            warna: body.warna,
          },
        });

        const token = await new jose.SignJWT({
          id: user.id,
          nama: user.nama,
          plat_nomor: user.plat_nomor,
          merk: user.merk,
          tipe: user.tipe,
          warna: user.warna,
        } satisfies AuthPayload)
          .setProtectedHeader({ alg: "HS256" })
          .sign(new TextEncoder().encode(env.SECRET_KEY));

        return c.json({
          data: {
            ...user,
            token: token,
          },
        });
      }
    )
    .post(
      "/update-locations",
      createAuthMiddleware(),
      customValidator(
        "json",
        z.object({
          latitude: z.number(),
          longitude: z.number(),
          heading: z.number(),
        })
      ),
      async (c) => {
        const auth = c.get("auth");
        const body = c.req.valid("json");

        const [locations] = await Promise.all([
          prisma.user.findMany({
            where: {
              id: {
                not: auth.id,
              },
              locations: {
                some: {
                  created_at: {
                    gte: moment().add(-10, "seconds").toDate(),
                  },
                },
              },
            },
            include: {
              locations: {
                take: 1,
                orderBy: [
                  {
                    created_at: "desc",
                  },
                ],
              },
            },
          }),
          prisma.location.create({
            data: {
              user_id: auth.id,
              latitude: body.latitude,
              longitude: body.longitude,
              heading: body.heading,
            },
          }),
        ]);

        return c.json({
          data: {
            locations: locations.map((location) => ({
              ...location,

              latitude: location.locations.at(0)?.latitude ?? 0,
              longitude: location.locations.at(0)?.longitude ?? 0,
              heading: location.locations.at(0)?.heading ?? 0,
            })),
          },
        });
      }
    );

  return app;
};
