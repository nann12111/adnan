# SINGGAH DULU

Website ruang cerita dengan tampilan gelap-elegan, formulir kiriman cerita, panel admin di /deccc, pengelolaan status, pengaturan halaman depan, dan sertifikat yang dapat dicetak sebagai PDF.

## Setup Supabase
1. Buat project di https://supabase.com.
2. Jalankan seluruh file `supabase/schema.sql` di SQL Editor.
3. Authentication > Users: buat user admin dengan email dan password yang kuat.
4. Salin UUID user admin, lalu jalankan di SQL Editor:
   `insert into public.admins(user_id) values ('UUID-USER-ADMIN');`
5. Di `index.html`, ganti `ISI_URL_SUPABASE_DI_SINI` dengan Project URL dan `ISI_PUBLISHABLE_KEY_DI_SINI` dengan publishable key (atau anon key lama).

## Deploy Vercel
1. Import repository GitHub `nann12111/adnan` ke Vercel.
2. Pada Project Settings > General, set Root Directory menjadi `singgah-dulu`.
3. Framework: Other. Build command kosong, Output Directory kosong. Deploy.
4. Setelah deploy, halaman admin berada di `/deccc`.

## Keamanan
- Jangan memasukkan `sb_secret_...` atau `service_role` key ke website. Gunakan hanya publishable/anon key.
- Secret key yang pernah terbagikan perlu dirotasi di Supabase.
- Cerita hanya dapat dibaca oleh user yang UUID-nya terdaftar di tabel admins. Jangan gunakan PIN statis sebagai keamanan admin.
- Gunakan password kuat dan MFA untuk akun admin. Data email dan nomor HP adalah data pribadi.
