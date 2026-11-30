import { and, eq, isNotNull, or } from "drizzle-orm";
import { connection } from "next/server";
import { db, schema } from "@/lib/db";
import { ROOT_DOMAIN } from "@/lib/env";

/**
 * Caddy "on_demand_tls → ask": Caddy hỏi trước khi xin chứng chỉ SSL cho một domain lạ.
 * 200 = domain thuộc hệ thống (cấp SSL), 404 = từ chối (chống bị lạm dụng xin chứng chỉ hàng loạt).
 * Cho phép: ROOT_DOMAIN, www, PLATFORM_HOST, <mã>.ROOT_DOMAIN của doanh nghiệp đang có, domain riêng ĐÃ xác minh.
 */
export async function GET(req: Request) {
  await connection();
  const domain = (new URL(req.url).searchParams.get("domain") ?? "").trim().toLowerCase().replace(/\.$/, "");
  const no = () => new Response("no", { status: 404 });
  const platform = (process.env.PLATFORM_HOST ?? "").toLowerCase();
  if (domain && (domain === ROOT_DOMAIN || domain === `www.${ROOT_DOMAIN}` || domain === platform)) return new Response("ok");
  if (!/^(?=.{1,253}$)([a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?\.)+[a-z0-9-]{2,}$/.test(domain)) return no();

  if (domain.endsWith(`.${ROOT_DOMAIN}`)) {
    const sub = domain.slice(0, -(ROOT_DOMAIN.length + 1));
    if (!/^[a-z0-9-]{1,63}$/.test(sub)) return no();
    const T = schema.tenants;
    const [t] = await db.select({ id: T.id }).from(T).where(and(or(eq(T.slug, sub), eq(T.slug, sub.replace(/-/g, "_"))), eq(T.status, "active"))).limit(1);
    return t ? new Response("ok") : no();
  }
  const D = schema.tenantDomains;
  const [d] = await db.select({ id: D.id }).from(D).where(and(eq(D.domain, domain), isNotNull(D.verifiedAt))).limit(1);
  return d ? new Response("ok") : no();
}
