import "server-only";
import { revalidateTag } from "next/cache";
import { getEntitlements } from "./entitlements";

type TeamFields = { showOnWebsite?: boolean; photoUrl?: string | null; bio?: string | null };

/** Chưa có module "Đội ngũ" => bỏ qua các trường hiển thị website (không lỗi, các trường khác vẫn lưu) */
export async function teamFieldsAllowed<T extends TeamFields>(tenantId: string, body: T): Promise<T> {
  if ((await getEntitlements(tenantId)).modules.has("team")) return body;
  const { showOnWebsite: _a, photoUrl: _b, bio: _c, ...rest } = body;
  return rest as T;
}

export const invalidateTeam = (tenantId: string) => revalidateTag(`team:${tenantId}`, { expire: 0 });
