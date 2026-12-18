# Bedmond Premier Store — Parcel Desk

A mobile-friendly parcel register for multiple staff devices. Records are shared through Supabase. The app is a static website and can be hosted on GitHub Pages.

## 1. Prepare Supabase
1. Open your Supabase project.
2. Open **SQL Editor → New query**.
3. Open `supabase-setup.sql`, copy all its contents, paste into SQL Editor and click **Run**.
4. A successful run may say **Success. No rows returned**. That is normal.
5. In **Project Settings → API**, copy the **Project URL** and **Publishable key** (or legacy anon public key).

The SQL upgrades the previous `parcels` table if you already created it. It does not delete your parcel records. It adds an automatic store reference such as `BPS-000001`.

## 2. Configure the app
1. Open `app-config.js` in a text editor.
2. Replace `YOUR_SUPABASE_PROJECT_URL` with your Project URL.
3. Replace `YOUR_SUPABASE_PUBLISHABLE_OR_ANON_KEY` with the Publishable/anon public key.
4. Save the file as exactly `app-config.js` (not `app-config.js.txt`).
5. Do not share or put a Supabase service-role/secret key in this file.

## 3. Publish on GitHub Pages
1. Create a new repository, for example `bedmond-parcel-desk`.
2. Upload every file from this folder into the repository root (not the containing folder).
3. Commit to the `main` branch.
4. Go to **Settings → Pages**.
5. Choose **Deploy from a branch**, branch **main**, folder **/(root)**, then Save.
6. Open the Pages URL GitHub provides. Use the URL on HTTPS.

## 4. Create staff accounts
1. In Supabase, open **Authentication → Users → Add user → Create new user**.
2. Enter the staff member's email and a strong temporary password. Confirm the user if Supabase offers that option.
3. Give each staff member their own login. Do not share the store owner's Supabase dashboard login.
4. Staff sign in on the published Parcel Desk website. Public registration is not enabled in this app.

## Features
- Rear-camera scanning for common QR and 1D barcode formats. Camera access requires HTTPS, a supported browser and camera permission. The scanner reads the code into the tracking-number field; staff should check it before saving.
- Couriers: Evri, UPS, Parcelforce, Royal Mail, DPD, Relay, Amazon, DHL and Other.
- Unique store reference generated automatically for every parcel (BPS-000001 format).
- Search by store reference, tracking number, customer, phone or courier.
- Mark collected and undo collection; CSV export for backup.
- Expiry is calculated automatically: uncollected parcels become **Expired** on the date they reach 7 days from the received date. Expired parcels remain in the records and can still be marked collected.

## Important
This app does not connect to courier tracking systems or automatically retrieve a customer's name from a barcode. Barcode/QR scanning reads the encoded value only. Staff must enter and verify the customer's name and service provider. Back up records regularly using Export CSV. Restrict staff accounts to trusted employees and follow your store's data-protection procedures.
