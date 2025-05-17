import { JWTPayload } from "hono/utils/jwt/types";

type BaseAuth = JWTPayload & {
  id: string;
  nama: string | null;
  plat_nomor: string | null;
  merk: string | null;
  tipe: string | null;
  warna: string | null;
};
export type AuthPayload = BaseAuth;
