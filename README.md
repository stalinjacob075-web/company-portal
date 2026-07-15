# Daily Register — Company Portal

Owner login se team ki attendance, work updates aur meetings manage karne ka portal.

Neeche diye steps follow karke ise **bilkul free mein internet par live** kar sakte hain. Koi coding knowledge nahi chahiye — sab kuch copy-paste aur click karke hoga.

---

## Step 1 — Supabase par free database banayein

1. https://supabase.com par jaayein → **Start your project** → GitHub ya email se sign up karein.
2. **New project** banayein — koi bhi naam de dein (e.g. `company-portal`), ek strong database password set karein (isse yaad rakhein), aur region select karein (India ke liye Singapore theek rahega). Create dabayein — 1-2 minute lagega.
3. Project ready hone ke baad, left sidebar mein **SQL Editor** par click karein → **New query**.
4. Is project folder mein di gayi `supabase-schema.sql` file open karein, poora content copy karein, SQL editor mein paste karein, aur **Run** dabayein.
   - Isse 4 tables ban jayenge (users, attendance, updates, meetings) aur ek default owner account (`owner` / `owner123`) create ho jayega.
5. Left sidebar mein **Project Settings → API** par jaayein. Yahan do cheezein copy kar lein:
   - **Project URL**
   - **anon public** key

---

## Step 2 — Code ko apne computer/GitHub par le jaayein

1. https://github.com par free account banayein (agar nahi hai).
2. Github par **New repository** banayein — naam de dein (e.g. `company-portal`), Public/Private koi bhi rakh sakte hain.
3. Is poore folder (jo aapko diya gaya hai) ke saare files us repository mein upload kar dein:
   - GitHub website par repository khol kar **"uploading an existing file"** link se seedha drag-drop kar sakte hain (sabse aasan tarika, terminal ki zaroorat nahi).

---

## Step 3 — Vercel par deploy karein (yahan se live link milega)

1. https://vercel.com par jaayein → **Sign up** → GitHub account se sign in karein.
2. **Add New → Project** par click karein → apni GitHub repository (`company-portal`) select karein → **Import**.
3. Deploy hone se pehle, **Environment Variables** section mein ye do variables add karein (Step 1 se copy kiye hue):
   - `VITE_SUPABASE_URL` → apna Project URL
   - `VITE_SUPABASE_ANON_KEY` → apna anon public key
4. **Deploy** dabayein. 1-2 minute mein aapki website live ho jayegi, jaise:
   `https://company-portal-yourname.vercel.app`
5. Ye link koi bhi browser mein khol sakta hai — owner aur sab staff members isi link ko use karenge.

---

## Login kaise karein

- **Owner:** username `owner`, password `owner123` (pehle login ke baad Supabase ke Table Editor mein `users` table se password change kar lein).
- Owner login karke **Team** tab se naye staff members add kar sakta hai (unko username/password de dein).

## Zaroori baat (security)

Ye ek simple internal team tool hai — passwords plain text mein store hote hain aur database publicly readable hai (anon key ke through). Chhoti team ke internal use ke liye theek hai, lekin sensitive/confidential data isme mat daalein. Agar aage jaake proper security (encrypted passwords, private access) chahiye ho toh bata dein, main upgrade kar dunga.

## Local par test karna (optional, agar developer help kar raha ho)

```
npm install
cp .env.example .env   # phir .env mein apne Supabase URL/key daal dein
npm run dev
```
