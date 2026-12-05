# تشغيل نسخة رافال محليًا

## المتطلبات
- Bun (https://bun.sh) و Docker و Supabase CLI (`npm i -g supabase`)

## الخطوات
```bash
bun install
supabase init            # مرة واحدة فقط إن لم يوجد
supabase start           # يطبع API URL و anon key و service_role key
psql "postgresql://postgres:postgres@127.0.0.1:54322/postgres" -f local-setup/schema.sql
psql "postgresql://postgres:postgres@127.0.0.1:54322/postgres" -f local-setup/data.sql
cp local-setup/.env.example .env   # ثم ضع المفاتيح التي طبعها supabase start
bun dev                  # افتح http://localhost:8080 وكلمة الدخول 777
```

أنشئ مخزن الملفات `crm-attachments` (خاص) من Supabase Studio على http://127.0.0.1:54323.

## ملاحظات
- `schema.sql` = كل الجداول، `data.sql` = الأصناف والأسعار والإعدادات والعملاء وعروض الأسعار.
- البوت (n8n) يجب توجيهه إلى رابط نسختك بدل رابط Lovable.
- لإنشاء نسخة الإنتاج: `bun run build`.
