import { env } from "../env";

export const getBahanAjarUrl = (fileName: string) =>
  `${env.STATIC_BASE_URL}/${fileName}`;

export const getFullStaticUrl = (fileName: string) =>
  `${env.STATIC_BASE_URL}/${fileName}`;
