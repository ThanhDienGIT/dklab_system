import { revalidateTag } from "next/cache";
import { eq } from "drizzle-orm";
import { ApiError, ok } from "@/lib/api";
import { platformAudit, withPlatform } from "@/lib/auth/platform";
import { db, schema } from "@/lib/db";
import { invalidateTenant } from "@/lib/services/cache";
import { addSampleData, removeSampleData } from "@/lib/services/sample-data";

const refresh = (id: string) => {
  invalidateTenant();
  revalidateTag(`catalog:${id}`, { expire: 0 });
  revalidateTag(`tours:${id}`, { expire: 0 });
  revalidateTag(`team:${id}`, { expire: 0 });
};

/** Thêm dữ liệu mẫu theo ngành (danh mục, tài nguyên, khách, đặt chỗ 14 ngày, hóa đơn, đội ngũ) */
export const POST = withPlatform<{ id: string }>(async (_req, ctx, { id }) => {
  const [t] = await db.select({ settings: schema.tenants.settings }).from(schema.tenants).where(eq(schema.tenants.id, id));
  if (!t) throw new ApiError(404, "Không tìm thấy doanh nghiệp");
  if (t.settings?.sample) throw new ApiError(409, "Doanh nghiệp đã có dữ liệu mẫu — xóa trước nếu muốn tạo lại");
  const added = await addSampleData(db, id);
  refresh(id);
  await platformAudit(ctx, "tenant.sample.add", id, added);
  return ok(added);
});

/** Xóa đúng phần dữ liệu mẫu (không đụng dữ liệu khách tự nhập) */
export const DELETE = withPlatform<{ id: string }>(async (_req, ctx, { id }) => {
  const removed = await removeSampleData(db, id);
  if (!removed) throw new ApiError(404, "Doanh nghiệp không có dữ liệu mẫu");
  refresh(id);
  await platformAudit(ctx, "tenant.sample.remove", id, removed);
  return ok(removed);
});
