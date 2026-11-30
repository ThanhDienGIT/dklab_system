/**
 * Chạy migration + seed dữ liệu demo (idempotent).
 * Tự chạy trong `npm run build` (Vercel) nếu có DATABASE_URL.
 *   npm run db:migrate          # migrate + seed
 *   SEED=0 npm run db:migrate   # chỉ migrate (không tạo dữ liệu demo)
 * Triển khai 1 ngành: đặt TENANT_SLUG, TENANT_NAME, TENANT_INDUSTRY, OWNER_EMAIL, OWNER_PASSWORD
 * (+ TENANT_DOMAINS, TENANT_PLAN, OWNER_NAME, OWNER_PHONE, TENANT_ADDRESS) => tự tạo doanh nghiệp lần đầu.
 */
import { hash } from "@node-rs/argon2";
import { eq } from "drizzle-orm";
import { drizzle } from "drizzle-orm/postgres-js";
import { migrate } from "drizzle-orm/postgres-js/migrator";
import * as schema from "../src/lib/db/schema";
import { DEFAULT_ROLES, getPreset } from "../src/modules/presets";
import { dbEnvNames, resolveDatabaseUrl } from "../src/lib/db/url";
import { DEMO_SEEDS } from "../src/plugins/_seeds";
import type { DemoSeed } from "../src/plugins/types";
import { ensureDatabase, mask, open, preflight } from "./lib/pg";
import { ensureTenant, tenantFromEnv } from "./lib/tenant";
import { addSampleData } from "../src/lib/services/sample-data";
import { INDUSTRY_PRESETS } from "../src/modules/presets";
import { sitePlugins, TRAVEL_DEMO_SLUG } from "../src/site.config";

const url = resolveDatabaseUrl();
if (!url) {
  const names = dbEnvNames();
  console.warn("⚠️  Bỏ qua migrate: chưa có DATABASE_URL");
  console.warn(`   VERCEL_ENV=${process.env.VERCEL_ENV ?? "(không phải Vercel)"} · nhánh=${process.env.VERCEL_GIT_COMMIT_REF ?? "?"}`);
  console.warn(names.length ? `   Biến liên quan DB tìm thấy (không có chuỗi postgres:// hợp lệ): ${names.join(", ")}` : "   Không thấy biến DB nào: database chưa được Connect cho môi trường này.");
  process.exit(0);
}
console.log(`→ Database: ${mask(url)} (${process.env.VERCEL_ENV ?? "local"})`);

const client = open(url);
const db = drizzle(client, { schema });

const days = (n: number) => new Date(Date.now() + n * 86400_000).toISOString().slice(0, 10);

async function seedTenant() {
  const slug = TRAVEL_DEMO_SLUG;
  const [exists] = await db.select({ id: schema.tenants.id }).from(schema.tenants).where(eq(schema.tenants.slug, slug));
  if (exists) {
    console.log(`✓ Tenant "${slug}" đã tồn tại, bỏ qua seed`);
    return;
  }
  console.log(`→ Seed tenant demo "${slug}"`);
  const preset = getPreset("travel");
  const password = process.env.SEED_ADMIN_PASSWORD || "Admin@123";
  const pw = await hash(password, { memoryCost: 19456, timeCost: 2, parallelism: 1 });

  const tid = await db.transaction(async (tx) => {
    const [t] = await tx
      .insert(schema.tenants)
      .values({
        slug,
        name: "Du Lịch Demo",
        industry: "travel",
        plan: "pro",
        settings: {
          brand: { primaryColor: "#0369a1", tagline: "Hành trình trọn vẹn – Giá minh bạch – Hỗ trợ 24/7" },
          contact: { phone: "0901234567", hotline: "1900 0000", email: "booking@dulichdemo.vn", address: "123 Nguyễn Huệ, Quận 1, TP.HCM", zalo: "0901234567" },
          company: { legalName: "Công ty TNHH Du Lịch Demo", taxCode: "0312345678", address: "123 Nguyễn Huệ, Quận 1, TP.HCM" },
          invoice: { prefix: "DL", defaultVatRate: 8 },
          // Tài khoản minh họa — thay bằng tài khoản thật trong Cài đặt
          bankAccounts: [{ id: "vcb-main", bankBin: "970436", bankName: "Vietcombank", accountNumber: "0123456789", accountName: "CONG TY TNHH DU LICH DEMO", isDefault: true }],
          misa: { enabled: true, env: "mock", invSeries: "1C26TDL", withCode: true },
        },
      })
      .returning();

    await tx.insert(schema.tenantDomains).values([{ tenantId: t.id, domain: "dulich-demo.dklab.vn", isPrimary: true, verifiedAt: new Date() }]);
    await tx.insert(schema.tenantModules).values(preset.modules.map((m) => ({ tenantId: t.id, moduleKey: m })));
    const [branch] = await tx.insert(schema.branches).values({ tenantId: t.id, name: "Văn phòng TP.HCM", address: "123 Nguyễn Huệ, Q.1", phone: "0901234567" }).returning();

    const roles = await tx
      .insert(schema.roles)
      .values(DEFAULT_ROLES.map((r) => ({ tenantId: t.id, key: r.key, name: r.name, description: r.description, permissions: r.permissions, isSystem: true })))
      .returning();
    const roleId = (k: string) => roles.find((r) => r.key === k)!.id;

    const accounts = [
      { fullName: "Nguyễn Văn Chủ", email: "admin@dulichdemo.vn", phone: "0900000001", role: "owner", code: "NV001", position: "Giám đốc" },
      { fullName: "Trần Thị Lễ Tân", email: "letan@dulichdemo.vn", phone: "0900000002", role: "receptionist", code: "NV002", position: "Lễ tân / Sale tour" },
      { fullName: "Lê Văn Kế Toán", email: "ketoan@dulichdemo.vn", phone: "0900000003", role: "accountant", code: "NV003", position: "Kế toán" },
      { fullName: "Phạm Hướng Dẫn", email: "hdv@dulichdemo.vn", phone: "0900000004", role: "staff", code: "NV004", position: "Hướng dẫn viên" },
    ];
    for (const a of accounts) {
      const [u] = await tx.insert(schema.users).values({ tenantId: t.id, fullName: a.fullName, email: a.email, phone: a.phone, passwordHash: pw }).returning();
      await tx.insert(schema.userRoles).values({ userId: u.id, roleId: roleId(a.role) });
      await tx.insert(schema.employees).values({
        tenantId: t.id, branchId: branch.id, userId: u.id, code: a.code, fullName: a.fullName, phone: a.phone, email: a.email,
        position: a.position, department: a.role === "accountant" ? "Kế toán" : "Kinh doanh", startDate: days(-365), baseSalary: 12_000_000,
      });
    }

    return t.id;
  });
  await addSampleData(db, tid);
  await enableTeam(tid);
  console.log(`✓ Seed xong. Đăng nhập: admin@dulichdemo.vn / ${password}`);
}

/* ═════════════ Seed doanh nghiệp demo cho từng plugin ngành (src/plugins/<key>/seed.ts) ═════════════ */

async function seedIndustry(industry: string, d: DemoSeed) {
  const [exists] = await db.select({ id: schema.tenants.id }).from(schema.tenants).where(eq(schema.tenants.slug, d.slug));
  if (exists) {
    console.log(`✓ "${d.slug}" đã tồn tại`);
    return;
  }
  const preset = getPreset(industry);
  const password = process.env.SEED_ADMIN_PASSWORD || "Admin@123";
  const pw = await hash(password, { memoryCost: 19456, timeCost: 2, parallelism: 1 });
  const tid = await db.transaction(async (tx) => {
    const [t] = await tx
      .insert(schema.tenants)
      .values({
        slug: d.slug,
        name: d.name,
        industry,
        plan: "pro",
        settings: {
          brand: { primaryColor: preset.color, tagline: preset.tagline },
          contact: d.contact,
          company: { ...d.company, address: d.contact.address },
          invoice: { prefix: d.slug.slice(0, 2).toUpperCase(), defaultVatRate: industry === "accounting" ? 10 : 8 },
          bankAccounts: [{ id: "vcb-main", bankBin: "970436", bankName: "Vietcombank", accountNumber: "0123456789", accountName: d.company.legalName.toUpperCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace(/Đ/g, "D"), isDefault: true }],
          misa: { enabled: true, env: "mock", invSeries: "1C26TDV", withCode: true },
        },
      })
      .returning();
    await tx.insert(schema.tenantModules).values(preset.modules.map((m) => ({ tenantId: t.id, moduleKey: m })));
    const [branch] = await tx.insert(schema.branches).values({ tenantId: t.id, name: "Cơ sở chính", address: d.contact.address, phone: d.contact.phone }).returning();
    const roles = await tx
      .insert(schema.roles)
      .values(DEFAULT_ROLES.map((r) => ({ tenantId: t.id, key: r.key, name: r.name, description: r.description, permissions: r.permissions, isSystem: true })))
      .returning();
    const roleId = (k: string) => roles.find((r) => r.key === k)!.id;
    const people = [
      { local: "admin", fullName: "Chủ doanh nghiệp", role: "owner", position: "Giám đốc" },
      { local: "letan", fullName: "Lễ tân", role: "receptionist", position: "Lễ tân" },
      { local: "ketoan", fullName: "Kế toán", role: "accountant", position: "Kế toán" },
    ];
    for (const [i, a] of people.entries()) {
      const [u] = await tx.insert(schema.users).values({ tenantId: t.id, fullName: a.fullName, email: `${a.local}@${d.domainEmail}`, passwordHash: pw }).returning();
      await tx.insert(schema.userRoles).values({ userId: u.id, roleId: roleId(a.role) });
      await tx.insert(schema.employees).values({ tenantId: t.id, branchId: branch.id, userId: u.id, code: `NV00${i + 1}`, fullName: a.fullName, email: `${a.local}@${d.domainEmail}`, position: a.position });
    }
    return t.id;
  });
  await addSampleData(db, tid);
  await enableTeam(tid);
  console.log(`✓ Seed "${d.slug}" (${industry}). Đăng nhập: admin@${d.domainEmail} / ${password}`);
}

/** Doanh nghiệp demo: bật sẵn module "Đội ngũ" để khách xem thử */
async function enableTeam(tenantId: string) {
  await db.insert(schema.tenantModules).values({ tenantId, moduleKey: "team", source: "manual" }).onConflictDoNothing();
}

/* ═════════════ Super Admin nền tảng ═════════════ */
async function seedPlatformAdmin() {
  const [any] = await db.select({ id: schema.platformAdmins.id }).from(schema.platformAdmins).limit(1);
  if (any) return;
  const username = (process.env.PLATFORM_ADMIN_USER || "dklab").toLowerCase();
  const password = process.env.PLATFORM_ADMIN_PASSWORD || "Dklab@123";
  await db.insert(schema.platformAdmins).values({ username, fullName: "Quản trị nền tảng", passwordHash: await hash(password, { memoryCost: 19456, timeCost: 2, parallelism: 1 }) });
  console.log(`✓ Tạo Super Admin: ${username} (đăng nhập tại /superdklab)`);
}

(async () => {
  // Tạo database nếu chưa có + kiểm tra phiên bản / extension trước khi tạo bảng
  await ensureDatabase(url);
  console.log(`✓ PostgreSQL ${await preflight(client)}`);
  console.log("→ Chạy migration…");
  await migrate(db, { migrationsFolder: "./drizzle" });
  console.log("✓ Migration xong");
  await seedPlatformAdmin();
  const own = tenantFromEnv();
  if (own) await ensureTenant(db, own);
  if (process.env.SEED !== "0") {
    // Dữ liệu demo chỉ cho các ngành được đóng gói (PLUGINS=...)
    const only = sitePlugins(); // PLUGINS=spa => chỉ seed demo ngành spa (kể cả khi image chứa mọi ngành)
    const want = (k: string) => INDUSTRY_PRESETS.some((p) => p.key === k) && (!only.length || only.includes(k));
    if (want("travel")) await seedTenant();
    for (const x of DEMO_SEEDS) if (want(x.industry)) await seedIndustry(x.industry, x.demo);
  }
  await client.end();
})().catch(async (e) => {
  console.error(e);
  await client.end();
  process.exit(1);
});
