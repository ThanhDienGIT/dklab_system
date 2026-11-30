import "server-only";
import { siteDefaultTenant, siteDemoMode } from "@/site.config";

export function appSecret(): string {
  const s = process.env.APP_SECRET;
  if (process.env.NODE_ENV === "production" && s && /change-me/i.test(s)) throw new Error("APP_SECRET đang dùng giá trị mẫu, hãy đổi chuỗi ngẫu nhiên");
  if (!s || s.length < 32) {
    if (process.env.NODE_ENV === "production") throw new Error("APP_SECRET phải có ít nhất 32 ký tự");
    return "dev-only-secret-change-me-please-0123456789";
  }
  return s;
}

export const DEFAULT_TENANT = siteDefaultTenant();
export const ROOT_DOMAIN = process.env.ROOT_DOMAIN || "dklab.vn";

export const DEMO_MODE = siteDemoMode();

/**
 * Nơi khách trỏ domain riêng về: IP máy chủ (=> bản ghi A) hoặc tên host (=> CNAME).
 * Không đặt: trên Vercel dùng cname.vercel-dns.com, nơi khác hướng dẫn chung.
 */
export function dnsTarget(): { type: "A" | "CNAME"; value: string } | null {
  const v = (process.env.DOMAIN_TARGET ?? "").trim().toLowerCase();
  if (v) return { type: /^\d{1,3}(\.\d{1,3}){3}$/.test(v) ? "A" : "CNAME", value: v };
  return process.env.VERCEL ? { type: "CNAME", value: "cname.vercel-dns.com" } : null;
}
