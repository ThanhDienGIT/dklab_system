import "server-only";
import { ROOT_DOMAIN } from "./env";
import type { SiteInfo } from "./site-url";

/** Giao thức / cổng hiện tại + ROOT_DOMAIN: để Super Admin hiện link website đúng (localhost:3000, https://…) */
export function siteInfo(req: Request): SiteInfo {
  const host = (req.headers.get("x-forwarded-host") ?? req.headers.get("host") ?? "").toLowerCase();
  const [hostname, port = ""] = host.split(":");
  const fwd = req.headers.get("x-forwarded-proto")?.split(",")[0]?.trim();
  const proto = (fwd ?? new URL(req.url).protocol.replace(":", "")) === "https" ? "https" : "http";
  // Chỉ giữ cổng khi đang truy cập chính ROOT_DOMAIN (vd localhost:3000); domain thật chạy cổng chuẩn
  const sameRoot = hostname === ROOT_DOMAIN || hostname.endsWith(`.${ROOT_DOMAIN}`);
  return { root: ROOT_DOMAIN, proto, port: sameRoot && port && port !== "80" && port !== "443" ? port : "" };
}
