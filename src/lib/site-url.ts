/**
 * Dựng địa chỉ website của doanh nghiệp từ mã (slug). Dùng được ở cả client lẫn server.
 * Tên miền không chứa được "_" => spa_hoa_sen → spa-hoa-sen.<ROOT_DOMAIN>
 */
export type SiteInfo = { root: string; proto: "http" | "https"; port: string };

export const subdomainOf = (slug: string) => slug.replace(/_/g, "-");

export function tenantSiteUrl(site: SiteInfo | undefined, slug: string, path = "") {
  if (!site) return null;
  return `${site.proto}://${subdomainOf(slug)}.${site.root}${site.port ? `:${site.port}` : ""}${path}`;
}
