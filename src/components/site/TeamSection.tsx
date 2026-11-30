import { Reveal } from "@/components/motion";
import { getPublicTeam } from "@/lib/public-data";
import { getEntitlements } from "@/lib/services/entitlements";

const initials = (name: string) => name.split(/\s+/).slice(-2).map((w) => w[0]).join("").toUpperCase();
const TONES = ["from-sky-400 to-brand", "from-amber-400 to-orange-500", "from-emerald-400 to-teal-600", "from-fuchsia-400 to-pink-600"];

/** Module "Đội ngũ": chỉ hiện khi doanh nghiệp có module và có ít nhất 1 người được chọn hiện trên website */
export async function TeamSection({ tenantId }: { tenantId: string }) {
  if (!(await getEntitlements(tenantId)).modules.has("team")) return null;
  const team = await getPublicTeam(tenantId);
  if (!team.length) return null;
  return (
    <section id="doi-ngu" className="scroll-mt-20 border-t bg-slate-50/70">
      <div className="mx-auto max-w-6xl px-4 py-16">
        <Reveal>
          <h2 className="text-center text-2xl font-bold sm:text-3xl">Đội ngũ của chúng tôi</h2>
          <p className="mx-auto mt-2 max-w-xl text-center text-slate-500">Những người trực tiếp chăm sóc bạn</p>
        </Reveal>
        <div className="mt-10 grid gap-5 sm:grid-cols-2 lg:grid-cols-3">
          {team.map((m, i) => (
            <Reveal key={m.id} i={i % 3} className="rounded-3xl bg-white p-6 text-center shadow-sm ring-1 ring-slate-200/70 transition hover:-translate-y-1 hover:shadow-md">
              {m.photoUrl ? (
                // eslint-disable-next-line @next/next/no-img-element -- ảnh do doanh nghiệp nhập (https), không qua bộ tối ưu ảnh
                <img src={m.photoUrl} alt={m.fullName} loading="lazy" className="mx-auto h-24 w-24 rounded-full object-cover ring-4 ring-white shadow" />
              ) : (
                <span className={`mx-auto flex h-24 w-24 items-center justify-center rounded-full bg-gradient-to-br text-2xl font-bold text-white shadow ${TONES[i % TONES.length]}`} aria-hidden>
                  {initials(m.fullName)}
                </span>
              )}
              <h3 className="mt-4 font-semibold">{m.fullName}</h3>
              {m.position && <p className="text-sm font-medium text-brand">{m.position}</p>}
              {m.bio && <p className="mt-2 text-sm text-slate-600">{m.bio}</p>}
            </Reveal>
          ))}
        </div>
      </div>
    </section>
  );
}
