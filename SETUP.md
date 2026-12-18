# Store Parcel Manager — setup guide

This is a free, installable web app for multiple staff devices. Parcel records are stored in one Supabase cloud database so staff can use the same list from different phones. The app itself can be hosted free on GitHub Pages.

## 1) Create the free database
1. Go to https://supabase.com and create a free account.
2. Create a new project, choose a strong database password, and select a nearby region.
3. In the project, open **SQL Editor** → **New query**.
4. Open `supabase-setup.sql`, copy all its contents into the SQL Editor and press **Run**.
5. Open **Project Settings → API** (sometimes shown as **Data API / API Keys**).
6. Copy the **Project URL** and the **anon / publishable public key**. Never use or share the `service_role` or secret key.

## 2) Add the database details
1. Open `app-config.js` in a text editor.
2. Replace `YOUR_SUPABASE_PROJECT_URL` with your Project URL.
3. Replace `YOUR_SUPABASE_ANON_PUBLIC_KEY` with your anon/publishable key.
4. Save the file.

The anon/publishable key is designed to be used in a browser. Database access is protected by the SQL row-level security policies, which require staff to sign in.

## 3) Create staff logins
For a private store app, do not enable public sign-ups.
1. In Supabase, open **Authentication → Users**.
2. Choose **Add user** / **Create new user**.
3. Create an email and password for each staff member.
4. Share each staff member's own login securely. They all sign in to the same project and see the same parcel list.

## 4) Publish free with GitHub Pages
1. Create/sign in to https://github.com.
2. Create a new **private** repository if your GitHub plan allows Pages for it, otherwise a public repository (the app contains no customer data itself; data lives in Supabase).
3. Upload `index.html`, `app-config.js`, `manifest.webmanifest`, `sw.js`, and `icon.svg` to the repository's main branch.
4. In repository **Settings → Pages**, choose **Deploy from a branch**, select `main` and `/ (root)`, then Save.
5. Wait for the Pages URL to appear. Open that URL on each staff phone. Camera scanning requires HTTPS; GitHub Pages provides HTTPS.
6. On iPhone Safari: Share → **Add to Home Screen**. On Android Chrome: menu → **Install app** / **Add to Home screen**.

## 5) Daily use
- Sign in, tap **Scan barcode / QR**, allow camera access, and scan the parcel label.
- Enter the customer's name and any optional details, then Save parcel.
- Find parcels by customer name, phone or tracking number.
- Tap **Mark collected** only after handing the parcel to the customer.
- Use **Export CSV** regularly as a backup.

## Important privacy and operational notes
- This first version does not store customer photos, addresses, or signatures.
- Customer names, phone numbers and tracking numbers are personal data. Limit staff access, use individual logins, secure devices, and follow your store's data-retention/privacy obligations.
- Staff accounts currently have shared access to all records in this project. Anyone with a staff login can view and update all parcels.
- There is no automatic delete function. This helps preserve collection history, but you should establish a retention policy and manage old records securely.
- The scanner uses the phone's rear camera and an internet-loaded open-source library. A working internet connection is needed to load the scanner library.
- This app is not affiliated with Evri, Royal Mail, DPD, Amazon, DHL or UPS, and scanning a label does not query courier tracking systems.
- Free-tier service limits and terms can change. Keep CSV backups; free hosting/database services are not a contractual backup service.
