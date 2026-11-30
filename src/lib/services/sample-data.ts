/**
 * Dữ liệu mẫu theo ngành — dùng chung cho:
 *   - doanh nghiệp demo khi seed (scripts/migrate.ts)
 *   - nút "Thêm dữ liệu mẫu" / ô "Tạo kèm dữ liệu mẫu" ở Super Admin
 *   - CLI `npm run tenant:new -- --sample`
 *
 * Tạo: danh mục (dịch vụ/món/loại phòng hoặc tour), tài nguyên (bàn/phòng/giường), khách hàng,
 * yêu cầu đặt chỗ trải đều 14 ngày qua + vài ngày tới, lịch giữ chỗ, hóa đơn + thanh toán, nhân viên
 * hiện trên website, và (kế toán) hợp đồng + lịch thuế.
 *
 * Mỗi bản ghi tạo ra được lưu id vào tenants.settings.sample => removeSampleData xóa đúng phần mẫu,
 * không đụng dữ liệu thật của khách. Phần danh mục / tài nguyên chỉ thêm khi doanh nghiệp còn trống.
 *
 * KHÔNG import "server-only": script CLI/migrate cũng dùng.
 */
import { randomBytes, randomInt } from "node:crypto";
import { and, eq, gt, inArray, lt, sql } from "drizzle-orm";
import type { PostgresJsDatabase } from "drizzle-orm/postgres-js";
import * as schema from "../db/schema";
import { toTransferText } from "../payments/vietqr";
import { tasksBetween } from "./tax";
import { getPreset } from "@/modules/presets";
import { DEMO_SEEDS } from "@/plugins/_seeds";
import { SAMPLE_TOURS } from "@/plugins/travel/sample";
import type { DemoSeed } from "@/plugins/types";

type DB = PostgresJsDatabase<typeof schema>;
type Tx = Parameters<Parameters<DB["transaction"]>[0]>[0];
const S = schema;

const ALPHA = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
const rand = (n: number) => Array.from({ length: n }, () => ALPHA[randomInt(ALPHA.length)]).join("");
/** Ngày theo giờ Việt Nam, lệch `offset` ngày so với hôm nay */
const vnDay = (offset = 0) => new Date(Date.now() + 7 * 3600_000 + offset * 86400_000).toISOString().slice(0, 10);
const vnAt = (day: string, time: string) => new Date(`${day}T${time}:00+07:00`);
const ymd = (day: string) => day.replace(/-/g, "").slice(2);

const CUSTOMERS = [
  { fullName: "Nguyễn Thu Hà", phone: "0988000101", email: "thuha@example.com" },
  { fullName: "Trần Quốc Việt", phone: "0988000102", email: null },
  { fullName: "Lê Minh Châu", phone: "0988000103", email: "minhchau@example.com" },
  { fullName: "Phạm Gia Bảo", phone: "0988000104", email: null },
  { fullName: "Hoàng Thị Mai", phone: "0988000105", email: "mai.hoang@example.com" },
  { fullName: "Võ Đức Thắng", phone: "0988000106", email: null },
  { fullName: "Đặng Ngọc Ánh", phone: "0988000107", email: "ngocanh@example.com" },
  { fullName: "Bùi Thanh Tùng", phone: "0988000108", email: null },
];

/** Số yêu cầu mỗi ngày trong 14 ngày qua (ngày cũ nhất → hôm nay) */
const PER_DAY = [1, 0, 2, 1, 0, 1, 2, 1, 0, 1, 2, 1, 1, 2];

const TEAM: Record<string, { fullName: string; position: string; bio: string }[]> = {
  tours: [
    { fullName: "Phạm Hướng Dương", position: "Hướng dẫn viên quốc tế", bio: "8 năm dẫn đoàn miền Bắc – Trung, nói tiếng Anh và Hàn." },
    { fullName: "Lý Thu Ngân", position: "Điều hành tour", bio: "Lo trọn khâu xe, khách sạn, vé tham quan cho mọi đoàn." },
    { fullName: "Trịnh Bảo Long", position: "Hướng dẫn viên", bio: "Chuyên tuyến Tây Bắc và trekking Fansipan." },
  ],
  slots: [
    { fullName: "Ngô Thanh Thảo", position: "Kỹ thuật viên trưởng", bio: "10 năm kinh nghiệm massage trị liệu, chứng chỉ Thái Lan." },
    { fullName: "Mai Ngọc Anh", position: "Chuyên viên chăm sóc da", bio: "Chuyên điều trị mụn và phục hồi da nhạy cảm." },
    { fullName: "Đỗ Khánh Linh", position: "Tư vấn viên", bio: "Lắng nghe và gợi ý liệu trình phù hợp từng khách." },
  ],
  tables: [
    { fullName: "Huỳnh Văn Phúc", position: "Bếp trưởng", bio: "15 năm đứng bếp, giữ trọn vị món Việt truyền thống." },
    { fullName: "Lâm Bảo Trâm", position: "Quản lý ca", bio: "Luôn có mặt để khách được phục vụ chu đáo nhất." },
    { fullName: "Tạ Minh Khoa", position: "Barista", bio: "Pha chế cà phê phin, cold brew và trà trái cây." },
  ],
  rooms: [
    { fullName: "Châu Ngọc Diệp", position: "Quản lý khách sạn", bio: "Đảm bảo mỗi kỳ nghỉ của khách trọn vẹn và an tâm." },
    { fullName: "Kiều Văn Hậu", position: "Lễ tân trưởng", bio: "Hỗ trợ khách 24/7, tư vấn điểm đi chơi quanh khu vực." },
    { fullName: "Ông Thị Lan", position: "Trưởng bộ phận buồng phòng", bio: "Phòng luôn sạch, thơm và sẵn sàng đón khách." },
  ],
};
const TEAM_ACCOUNTING = [
  { fullName: "Vương Thị Hạnh", position: "Kế toán trưởng", bio: "Chứng chỉ hành nghề kế toán, 12 năm làm sổ sách doanh nghiệp." },
  { fullName: "Lương Đức Minh", position: "Chuyên viên thuế", bio: "Kê khai, quyết toán thuế GTGT – TNDN – TNCN đúng hạn." },
  { fullName: "Phan Mỹ Duyên", position: "Chuyên viên tư vấn", bio: "Tư vấn thành lập doanh nghiệp, hộ kinh doanh." },
];

export const emptySample = (): schema.SampleIds => ({
  createdAt: new Date().toISOString(), categories: [], items: [], resources: [], tours: [], customers: [], bookings: [], invoices: [], contracts: [], employees: [],
});

const seedFor = (industry: string): DemoSeed | undefined => DEMO_SEEDS.find((x) => x.industry === industry)?.demo;

export type SampleResult = Record<keyof Omit<schema.SampleIds, "createdAt">, number>;

/** Thêm dữ liệu mẫu cho doanh nghiệp. Gọi lại nhiều lần được (mỗi lần thêm 1 lô khách/đặt chỗ/hóa đơn mới). */
export async function addSampleData(db: DB, tenantId: string): Promise<SampleResult> {
  return db.transaction(async (tx) => {
    const [t] = await tx.select().from(S.tenants).where(eq(S.tenants.id, tenantId));
    if (!t) throw new Error("Không tìm thấy doanh nghiệp");
    const preset = getPreset(t.industry);
    const engine = preset.engine;
    const ids = emptySample();
    const settings = t.settings ?? {};
    const vat = settings.invoice?.defaultVatRate ?? 8;
    const prefix = (settings.invoice?.prefix || "HD").toUpperCase();
    const bankId = settings.bankAccounts?.find((b) => b.isDefault)?.id ?? settings.bankAccounts?.[0]?.id ?? null;
    const [branch] = await tx.select({ id: S.branches.id }).from(S.branches).where(eq(S.branches.tenantId, tenantId)).limit(1);

    /* 1. Danh mục (chỉ khi còn trống) */
    type Item = { id: string; name: string; price: number; durationMin: number | null; capacity: number | null };
    const items: Item[] = await tx
      .select({ id: S.catalogItems.id, name: S.catalogItems.name, price: S.catalogItems.price, durationMin: S.catalogItems.durationMin, capacity: S.catalogItems.capacity })
      .from(S.catalogItems)
      .where(and(eq(S.catalogItems.tenantId, tenantId), eq(S.catalogItems.isActive, true)));
    const src = seedFor(t.industry);
    if (!items.length && src && engine !== "tours") {
      let order = 0;
      for (const cat of src.categories) {
        const [c] = await tx.insert(S.catalogCategories).values({ tenantId, name: cat.name, sortOrder: order++ }).returning();
        ids.categories.push(c.id);
        for (const [k, it] of cat.items.entries()) {
          const [row] = await tx.insert(S.catalogItems).values({ tenantId, categoryId: c.id, sortOrder: k, ...it, tags: it.tags ?? [] }).returning();
          ids.items.push(row.id);
          items.push({ id: row.id, name: row.name, price: row.price, durationMin: row.durationMin, capacity: row.capacity });
        }
      }
    }

    /* 1b. Tour + lịch khởi hành (du lịch) */
    type Tour = { id: string; title: string; price: number; child: number; departures: { id: string; date: string }[] };
    const tours: Tour[] = [];
    if (engine === "tours") {
      const existing = await tx.select().from(S.tours).where(eq(S.tours.tenantId, tenantId));
      if (!existing.length) {
        for (const [order, tour] of SAMPLE_TOURS.entries()) {
          const [row] = await tx
            .insert(S.tours)
            .values({
              tenantId, slug: tour.slug, title: tour.title, summary: tour.summary, location: tour.location, departFrom: tour.departFrom,
              durationDays: tour.d, durationNights: tour.n, basePrice: tour.price, childPrice: tour.child, highlights: tour.highlights, sortOrder: order,
              description: `${tour.summary}\n\nGiá bao gồm: xe đưa đón, khách sạn/du thuyền theo chương trình, các bữa ăn chính, vé tham quan, hướng dẫn viên, bảo hiểm du lịch.\nGiá không bao gồm: chi phí cá nhân, đồ uống, tiền tip, VAT (nếu xuất hóa đơn).`,
              itinerary: Array.from({ length: tour.d }, (_, i) => ({
                day: `Ngày ${i + 1}`,
                title: i === 0 ? `Khởi hành – ${tour.location}` : i === tour.d - 1 ? "Mua sắm đặc sản – Trở về" : "Khám phá trọn ngày",
                detail: i === 0 ? "Đón khách tại điểm hẹn, di chuyển, nhận phòng và tham quan buổi chiều." : i === tour.d - 1 ? "Ăn sáng, tự do mua sắm, trả phòng và về lại điểm đón." : "Tham quan các điểm nổi bật theo chương trình, ăn trưa và tối đặc sản địa phương.",
              })),
            })
            .returning();
          ids.tours.push(row.id);
          await tx.insert(S.tourDepartures).values(
            [5, 12, 19, 26, 40].map((d, i) => ({ tenantId, tourId: row.id, departDate: vnDay(d + order), seatsTotal: 20 + (i % 2) * 10, price: i === 4 ? Math.round(tour.price * 0.9) : null })),
          );
        }
      }
      const all = await tx.select().from(S.tours).where(eq(S.tours.tenantId, tenantId));
      const deps = all.length ? await tx.select().from(S.tourDepartures).where(inArray(S.tourDepartures.tourId, all.map((x) => x.id))) : [];
      for (const x of all)
        tours.push({ id: x.id, title: x.title, price: x.basePrice, child: x.childPrice ?? x.basePrice, departures: deps.filter((d) => d.tourId === x.id).map((d) => ({ id: d.id, date: d.departDate })).sort((a, b) => a.date.localeCompare(b.date)) });
    }

    /* 2. Tài nguyên: bàn / phòng / giường / nhân viên phục vụ (chỉ khi còn trống) */
    let res = await tx.select().from(S.resources).where(and(eq(S.resources.tenantId, tenantId), eq(S.resources.isActive, true)));
    if (!res.length && src && engine !== "tours") {
      const byName = new Map(items.map((i) => [i.name, i.id]));
      for (const [k, r] of src.resources.entries()) {
        const [row] = await tx
          .insert(S.resources)
          .values({ tenantId, kind: r.kind, name: r.name, area: r.area ?? null, capacity: r.capacity ?? (r.kind === "room" ? 2 : 1), x: r.x ?? 0, y: r.y ?? 0, shape: r.shape ?? "square", itemId: r.itemName ? byName.get(r.itemName) ?? null : null, sortOrder: k })
          .returning();
        ids.resources.push(row.id);
      }
      res = await tx.select().from(S.resources).where(and(eq(S.resources.tenantId, tenantId), eq(S.resources.isActive, true)));
    }
    const mainKind = engine === "tables" ? "table" : engine === "rooms" ? "room" : "staff";
    const mains = res.filter((r) => r.kind === mainKind);
    const beds = res.filter((r) => r.kind === "bed");

    /* 3. Khách hàng (bỏ qua SĐT đã có) */
    const taken = new Set(
      (await tx.select({ phone: S.customers.phone }).from(S.customers).where(and(eq(S.customers.tenantId, tenantId), inArray(S.customers.phone, CUSTOMERS.map((c) => c.phone))))).map((r) => r.phone),
    );
    const custs: { id: string; fullName: string; phone: string; email: string | null }[] = [];
    for (const [i, c] of CUSTOMERS.entries()) {
      if (taken.has(c.phone)) continue;
      const [row] = await tx
        .insert(S.customers)
        .values({ tenantId, ...c, source: i % 3 === 0 ? "phone" : "website", tags: ["Dữ liệu mẫu"], consentAt: new Date(), createdAt: vnAt(vnDay(-14), "08:00") })
        .returning();
      ids.customers.push(row.id);
      custs.push({ id: row.id, fullName: row.fullName, phone: c.phone, email: c.email });
    }

    /* 4. Đặt chỗ: 14 ngày qua + 3 ngày tới; 5. hóa đơn + thanh toán cho đơn đã phục vụ */
    if (custs.length && (items.length || tours.length || engine === "tours")) {
      let n = 0;
      const plan: { day: number; status: string; time: string }[] = [];
      PER_DAY.forEach((cnt, i) => {
        const day = i - 13; // -13..0
        for (let k = 0; k < cnt; k++) {
          const status = day <= -3 ? ((n + k) % 7 === 3 ? "cancelled" : "completed") : day < 0 ? "confirmed" : k === 0 ? "new" : "contacted";
          plan.push({ day, status, time: ["09:00", "11:00", "14:00", "17:00", "19:00"][(n + k) % 5] });
        }
        n += cnt;
      });
      plan.push({ day: 1, status: "new", time: "10:00" }, { day: 2, status: "confirmed", time: "15:00" }, { day: 3, status: "confirmed", time: "19:00" });

      for (const [i, p] of plan.entries()) {
        const cust = custs[i % custs.length];
        const day = vnDay(p.day);
        const created = p.day <= 0 ? vnAt(day, "08:" + String(10 + (i % 40)).padStart(2, "0")) : new Date(Date.now() - (3 - p.day) * 3600_000);
        const adults = engine === "rooms" ? 2 : engine === "tables" ? 2 + (i % 4) : engine === "tours" ? 2 : 1;
        const children = engine === "tours" && i % 3 === 0 ? 1 : 0;
        const lines: { itemName: string; unit: string; quantity: number; unitPrice: number }[] = [];
        let label = "";
        let resourceType = "service";
        let resourceId: string | null = null;
        let slotId: string | null = null;
        let itemId: string | null = null;
        let preorder: { itemId: string; name: string; qty: number; price: number }[] | null = null;
        let minutes = 60;

        if (engine === "tours") {
          const tour = tours[i % tours.length];
          if (!tour) continue;
          resourceType = "tour";
          resourceId = tour.id;
          label = tour.title;
          if (p.day > 0) slotId = tour.departures[0]?.id ?? null;
          lines.push({ itemName: `${tour.title} – người lớn`, unit: "Khách", quantity: adults, unitPrice: tour.price });
          if (children) lines.push({ itemName: `${tour.title} – trẻ em`, unit: "Khách", quantity: children, unitPrice: tour.child });
        } else if (engine === "tables") {
          resourceType = "table";
          const table = mains[i % Math.max(1, mains.length)];
          resourceId = table?.id ?? null;
          label = table ? `Bàn ${table.name}` : "Đặt bàn";
          minutes = preset.booking.durationMin;
          const picks = [items[i % items.length], items[(i + 3) % items.length], items[(i + 5) % items.length]].filter(Boolean);
          for (const [k, it] of picks.entries()) lines.push({ itemName: it.name, unit: "Phần", quantity: 1 + ((i + k) % 3), unitPrice: it.price });
          if (preset.booking.preorder) preorder = picks.slice(0, 2).map((it, k) => ({ itemId: it.id, name: it.name, qty: 1 + ((i + k) % 2), price: it.price }));
        } else if (engine === "rooms") {
          resourceType = "room";
          const type = items[i % items.length];
          itemId = type.id;
          const rooms = mains.filter((r) => r.itemId === type.id);
          const room = rooms[i % Math.max(1, rooms.length)] ?? mains[i % Math.max(1, mains.length)];
          label = room ? `${type.name} · Phòng ${room.name}` : type.name;
          const nights = 1 + (i % 2);
          minutes = nights * 24 * 60 - 120; // nhận 14:00, trả 12:00
          lines.push({ itemName: `Phòng ${type.name}`, unit: "Đêm", quantity: nights, unitPrice: type.price });
          p.time = "14:00";
        } else {
          const svc = items[i % items.length];
          itemId = svc.id;
          minutes = svc.durationMin ?? preset.booking.durationMin ?? 60;
          const staff = mains[i % Math.max(1, mains.length)];
          label = staff ? `${svc.name} · ${staff.name}` : svc.name;
          lines.push({ itemName: svc.name, unit: t.industry === "accounting" ? "Gói" : "Lượt", quantity: 1, unitPrice: svc.price });
        }
        const subtotal = lines.reduce((s, l) => s + l.quantity * l.unitPrice, 0);
        const startAt = vnAt(day, p.time);
        const endAt = new Date(startAt.getTime() + minutes * 60_000);
        const handled = p.status !== "new";

        const [bk] = await tx
          .insert(S.bookingRequests)
          .values({
            tenantId, code: `DC${ymd(day)}-M${rand(3)}`, resourceType, resourceId: engine === "tables" || engine === "tours" ? resourceId : null, slotId, itemId,
            resourceLabel: label, bookingDate: day, bookingTime: engine === "tours" ? null : p.time,
            startAt: engine === "tours" ? null : startAt, endAt: engine === "tours" ? null : endAt,
            adults, children, fullName: cust.fullName, phone: cust.phone, email: cust.email, items: preorder,
            note: i % 4 === 1 ? "Gọi lại sau 17h giúp mình" : i % 4 === 2 ? "Khách quen, ưu tiên chỗ yên tĩnh" : null,
            status: p.status, source: i % 3 === 0 ? "phone" : "website", estimatedTotal: subtotal, customerId: cust.id,
            handledAt: handled ? new Date(created.getTime() + 30 * 60_000) : null, createdAt: created, updatedAt: created,
          })
          .returning();
        ids.bookings.push(bk.id);

        // Giữ chỗ cho đơn sắp tới (bỏ qua nếu tài nguyên bận — không bao giờ vi phạm ràng buộc chống trùng)
        if (p.day > 0 && engine !== "tours") {
          const main = await freeResource(tx, tenantId, resourceId ? [mains.find((m) => m.id === resourceId)!, ...mains].filter(Boolean) : mains, startAt, endAt);
          if (main) {
            await tx.insert(S.reservations).values({ tenantId, resourceId: main.id, bookingId: bk.id, itemId, startAt, endAt, partySize: adults, status: p.status === "new" ? "pending" : "confirmed" });
            if (engine === "slots" && preset.booking.needsBed) {
              const bed = await freeResource(tx, tenantId, beds, startAt, endAt);
              if (bed) await tx.insert(S.reservations).values({ tenantId, resourceId: bed.id, bookingId: bk.id, itemId, startAt, endAt, partySize: 1, status: p.status === "new" ? "pending" : "confirmed" });
            }
          }
        }

        // Hóa đơn: đơn đã phục vụ => đã thu; đơn xác nhận gần đây => chờ thu (1 đơn thu một phần)
        if (p.status !== "completed" && p.status !== "confirmed") continue;
        if (p.day > 0 && i % 2 === 0) continue;
        const vatLines = lines.map((l, k) => {
          const amount = l.quantity * l.unitPrice;
          return { lineNo: k + 1, itemName: l.itemName, unit: l.unit, quantity: l.quantity, unitPrice: l.unitPrice, vatRate: vat, amount, vatAmount: Math.round((amount * vat) / 100) };
        });
        const vatAmount = vatLines.reduce((s, l) => s + l.vatAmount, 0);
        const total = subtotal + vatAmount;
        const paid = p.status === "completed" ? total : i % 3 === 0 ? Math.round(total * 0.3 / 1000) * 1000 : 0;
        const code = `${prefix}${ymd(day)}-${rand(4)}`;
        const issued = p.day <= 0 ? vnAt(day, "20:00") : new Date();
        const [inv] = await tx
          .insert(S.invoices)
          .values({
            tenantId, code, bookingId: bk.id, customerId: cust.id, buyerName: cust.fullName, buyerPhone: cust.phone, buyerEmail: cust.email,
            issueDate: p.day <= 0 ? day : vnDay(0), status: paid >= total ? "paid" : "issued", subtotal, discount: 0, vatAmount, total, paidAmount: paid,
            bankAccountId: bankId, paymentRef: toTransferText(`${code.replace("-", "")} ${t.slug.replace(/_/g, "")}`, 25),
            publicToken: randomBytes(18).toString("base64url"), note: "Dữ liệu mẫu", createdAt: issued, updatedAt: issued,
          })
          .returning();
        ids.invoices.push(inv.id);
        await tx.insert(S.invoiceItems).values(vatLines.map((l) => ({ ...l, invoiceId: inv.id })));
        if (paid > 0) await tx.insert(S.payments).values({ tenantId, invoiceId: inv.id, method: i % 2 ? "bank_transfer" : "cash", amount: paid, reference: i % 2 ? inv.paymentRef : null, paidAt: issued });
      }

      // Cập nhật số lần đặt / tổng chi tiêu của khách mẫu
      await tx.execute(sql`
        update customers c set
          booking_count = (select count(*) from booking_requests b where b.customer_id = c.id),
          total_spent = coalesce((select sum(i.paid_amount) from invoices i where i.customer_id = c.id), 0)
        where c.id in ${ids.customers.length ? sql`(${sql.join(ids.customers.map((x) => sql`${x}::uuid`), sql`, `)})` : sql`(null)`}`);
    }

    /* 6. Nhân viên hiện trên website (module Đội ngũ) */
    const team = t.industry === "accounting" ? TEAM_ACCOUNTING : TEAM[engine] ?? TEAM.slots;
    const hasCode = new Set((await tx.select({ code: S.employees.code }).from(S.employees).where(eq(S.employees.tenantId, tenantId))).map((r) => r.code));
    for (const [k, m] of team.entries()) {
      const code = `MAU${String(k + 1).padStart(2, "0")}`;
      if (hasCode.has(code)) continue;
      const [e] = await tx
        .insert(S.employees)
        .values({ tenantId, branchId: branch?.id ?? null, code, fullName: m.fullName, position: m.position, bio: m.bio, showOnWebsite: true, startDate: vnDay(-400 + k * 90), note: "Dữ liệu mẫu" })
        .returning();
      ids.employees.push(e.id);
    }

    /* 7. Kế toán: khách doanh nghiệp + hợp đồng + lịch thuế */
    if (t.industry === "accounting") {
      const [has] = await tx.select({ id: S.contracts.id }).from(S.contracts).where(eq(S.contracts.tenantId, tenantId)).limit(1);
      if (!has) {
        const pkg = items[0]?.id ?? null;
        const companies = [
          { fullName: "Công ty TNHH Thương mại Hải Đăng", taxCode: "0316789012", phone: "0283800111", period: "quarterly", fee: 1_000_000 },
          { fullName: "Công ty CP Công nghệ Sao Mai", taxCode: "0317890123", phone: "0283800222", period: "monthly", fee: 2_500_000 },
          { fullName: "Hộ kinh doanh Cà phê Gió", taxCode: "8023456789", phone: "0909111222", period: "quarterly", fee: 600_000 },
        ];
        const today = vnDay(0);
        for (const [k, co] of companies.entries()) {
          const [cust] = await tx.insert(S.customers).values({ tenantId, fullName: co.fullName, taxCode: co.taxCode, phone: co.phone, tags: ["Doanh nghiệp", "Dữ liệu mẫu"], source: "referral" }).onConflictDoNothing().returning();
          if (!cust) continue;
          ids.customers.push(cust.id);
          const [c] = await tx
            .insert(S.contracts)
            .values({ tenantId, customerId: cust.id, itemId: pkg, code: `HD-MAU${k + 1}${rand(2)}`, title: "Dịch vụ kê khai thuế trọn gói", monthlyFee: co.fee, taxPeriod: co.period, startDate: `${today.slice(0, 4)}-01-01` })
            .returning();
          ids.contracts.push(c.id);
          const tasks = tasksBetween(co.period as "monthly" | "quarterly", vnDay(-40), vnDay(100));
          if (tasks.length) await tx.insert(S.taxTasks).values(tasks.map((x) => ({ ...x, tenantId, contractId: c.id, customerId: cust.id, status: x.dueDate < today ? "done" : "pending" })));
        }
      }
    }

    // Ghi lại id phần mẫu (gộp với lần thêm trước)
    const prev = settings.sample;
    const merged: schema.SampleIds = prev
      ? (Object.fromEntries(Object.entries(ids).map(([k, v]) => [k, k === "createdAt" ? prev.createdAt : [...((prev as Record<string, unknown>)[k] as string[] ?? []), ...(v as string[])]])) as schema.SampleIds)
      : ids;
    await tx.update(S.tenants).set({ settings: { ...settings, sample: merged } }).where(eq(S.tenants.id, tenantId));
    return Object.fromEntries(Object.entries(ids).filter(([k]) => k !== "createdAt").map(([k, v]) => [k, (v as string[]).length])) as SampleResult;
  });
}

async function freeResource<T extends { id: string }>(tx: Tx, tenantId: string, candidates: T[], startAt: Date, endAt: Date): Promise<T | null> {
  for (const r of candidates) {
    const [busy] = await tx
      .select({ id: S.reservations.id })
      .from(S.reservations)
      .where(and(eq(S.reservations.tenantId, tenantId), eq(S.reservations.resourceId, r.id), inArray(S.reservations.status, ["pending", "confirmed", "checked_in"]), lt(S.reservations.startAt, endAt), gt(S.reservations.endAt, startAt)))
      .limit(1);
    if (!busy) return r;
  }
  return null;
}

/** Xóa đúng các bản ghi do dữ liệu mẫu tạo ra. Dữ liệu khách tự nhập không bị đụng. */
export async function removeSampleData(db: DB, tenantId: string): Promise<SampleResult | null> {
  return db.transaction(async (tx) => {
    const [t] = await tx.select({ settings: S.tenants.settings }).from(S.tenants).where(eq(S.tenants.id, tenantId));
    const s = t?.settings?.sample;
    if (!s) return null;
    const del = async (key: keyof Omit<schema.SampleIds, "createdAt">, table: string) => {
      const list = s[key] ?? [];
      if (!list.length) return;
      await tx.execute(sql`delete from ${sql.identifier(table)} where tenant_id = ${tenantId} and id in (${sql.join(list.map((x) => sql`${x}::uuid`), sql`, `)})`);
    };
    // Thứ tự: con trước, cha sau
    await del("invoices", "invoices");
    await del("bookings", "booking_requests");
    await del("contracts", "contracts");
    await del("customers", "customers");
    await del("employees", "employees");
    await del("tours", "tours");
    await del("resources", "resources");
    await del("items", "catalog_items");
    await del("categories", "catalog_categories");
    const { sample: _drop, ...rest } = t!.settings ?? {};
    void _drop;
    await tx.update(S.tenants).set({ settings: rest }).where(eq(S.tenants.id, tenantId));
    return Object.fromEntries(Object.entries(s).filter(([k]) => k !== "createdAt").map(([k, v]) => [k, (v as string[]).length])) as SampleResult;
  });
}

/** Doanh nghiệp đang có dữ liệu mẫu chưa (để hiện nút Xóa) */
export const sampleSummary = (settings: schema.TenantSettings | null | undefined) =>
  settings?.sample ? { createdAt: settings.sample.createdAt, bookings: settings.sample.bookings.length, invoices: settings.sample.invoices.length } : null;
