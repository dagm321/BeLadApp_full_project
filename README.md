# nLadApp — Flutter + Node.js + MongoDB

This is the first complete project foundation based on the 11 supplied prototype images.

## Included
- Flutter passenger app: 3-slide onboarding, phone OTP, profile setup, map-style home screen, destination search sheet, saved places, side menu, and ride actions.
- Node.js + Express API with MongoDB models for users, trips, and bookings.
- Original prototype screenshots copied into `assets/prototypes/` for reference.

## Requirements
- Flutter SDK (stable)
- Node.js 20+
- MongoDB local instance or MongoDB Atlas connection string

## Run the Flutter app
```bash
cd mobile
flutter pub get
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:5000/api
```
For a physical Android phone, replace `10.0.2.2` with your computer's LAN IP address.
For iOS simulator use `http://localhost:5000/api`.

## Run the backend
```bash
cd backend
cp .env.example .env
npm install
npm run dev
```
Set `MONGODB_URI` in `.env`.

### Development OTP
When `NODE_ENV=development`, the API returns the development OTP `123456` in its response. This is for local testing only. A real SMS provider must be connected before production.

## Important next integrations
- Replace the map illustration with Google Maps / Mapbox and configure API keys.
- Connect an SMS OTP provider.
- Implement real payment providers and driver/admin roles.
- Add production-grade authorization, validation, rate limits, logging, and tests.
- The current UI uses local demo interactions; ride actions are UI flows, not live dispatch.

## Project structure
```text
nladapp_full_project/
  mobile/                 Flutter app
  backend/                Express API + MongoDB
  assets/prototypes/      Supplied reference screenshots
```
