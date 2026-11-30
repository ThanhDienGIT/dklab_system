import { ok } from "@/lib/api";
import { withPlatform } from "@/lib/auth/platform";
import { siteInfo } from "@/lib/site";

export const GET = withPlatform(async (req, ctx) => ok({ id: ctx.sub, name: ctx.name, username: ctx.username, site: siteInfo(req) }));
