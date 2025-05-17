import { describe, expect, it } from "vitest";
import { createIndexController } from ".";
import { testClient } from "hono/testing";

const headers = {
  Authorization:
    "Bearer eyJhbGciOiJIUzI1NiJ9.eyJpZCI6ImNtYXJ4MHN5OTAwMDBpdHFiZHZwa2t3cTgiLCJuYW1hIjoiSm9obiBEb2UiLCJwbGF0X25vbW9yIjoiQUIxMjM0Q0QiLCJtZXJrIjoiVG95b3RhIiwidGlwZSI6IlNVViIsIndhcm5hIjoiSGl0YW0ifQ.2OBu65gMSrBQi6w0tUY_hEdufn8n95QI6NSxZj4NVYQ",
};

describe("location", () => {
  const app = createIndexController();
  const client = testClient(app);

  it("should return last locations of active users ", async () => {
    const res = await client["update-locations"].$post(
      {
        json: {
          heading: 1,
          latitude: 1,
          longitude: 1,
        },
      },
      {
        headers,
      }
    );

    const body = await res.json();
    console.log(body);
    expect(res.status).toBe(200);
    expect(body.data).toEqual({
      locations: expect.any(Array),
    });
  });
});

describe("register and send locations", () => {
  const app = createIndexController();
  const client = testClient(app);

  it("should return last locations of active users ", async () => {
    for (const user of [
      {
        latitude: -5.379285,
        longitude: 105.252555,
        heading: 1,
      },
      {
        latitude: -5.379385,
        longitude: 105.253555,
        heading: 33,
      },
      {
        latitude: -5.379185,
        longitude: 105.251555,
        heading: 23,
      },
      {
        latitude: -5.379185,
        longitude: 105.250555,
        heading: 102,
      },
      {
        latitude: -5.378585,
        longitude: 105.251555,
        heading: 143,
      },
    ]) {
      const auth = await client.register.$post({
        json: {
          nama: Math.random().toString(36).substring(7),
          plat_nomor: Math.random().toString(36).substring(7),
          merk: "Toyota",
          tipe: "SUV",
          warna: "Hitam",
        },
      });
      expect(auth.status).toBe(200);
      const authBody = await auth.json();

      const res = await client["update-locations"].$post(
        {
          json: {
            heading: user.heading,
            latitude: user.latitude,
            longitude: user.longitude,
          },
        },
        {
          headers: {
            Authorization: `Bearer ${authBody.data.token}`,
          },
        }
      );

      const body = await res.json();
      expect(res.status).toBe(200);
      expect(body.data).toEqual({
        locations: expect.any(Array),
      });
    }
  });
});
