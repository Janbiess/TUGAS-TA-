import { testClient } from "hono/testing";
import { describe, expect, it } from "vitest";
import { createIndexController } from ".";
import { prisma } from "../prisma";

describe("register", () => {
  const app = createIndexController();
  const client = testClient(app);

  it("should return user info and token ", async () => {
    const res = await client.register.$post({
      json: {
        nama: "John Doe",
        plat_nomor: "AB1234CD",
        merk: "Toyota",
        tipe: "SUV",
        warna: "Hitam",
      },
    });

    // Assertions
    expect(res.status).toBe(200);
    const body = await res.json();
    expect(body).toEqual({
      data: {
        id: expect.any(String),
        nama: "John Doe",
        plat_nomor: "AB1234CD",
        merk: "Toyota",
        tipe: "SUV",
        warna: "Hitam",
        token: expect.any(String),
        created_at: expect.any(String),
        updated_at: expect.any(String),
      },
    });

    // clean up
    await prisma.user.delete({
      where: {
        id: body.data.id,
      },
    });
  });
});
