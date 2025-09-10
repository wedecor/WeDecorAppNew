# Production Seeding Setup Guide

## Prerequisites

To seed the admin user in production Firebase, you need:

1. **Firebase Project**: `wedecor-enquiries` (already configured)
2. **Service Account**: JSON file with proper permissions
3. **Environment Variable**: `GOOGLE_APPLICATION_CREDENTIALS` pointing to the service account file

## Step 1: Create Service Account

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project: `wedecor-enquiries`
3. Go to **Project Settings** → **Service Accounts**
4. Click **"Generate new private key"**
5. Download the JSON file (e.g., `wedecor-enquiries-service-account.json`)
6. Place it in a secure location (e.g., `./credentials/`)

## Step 2: Set Environment Variable

### Option A: Temporary (for this session)
```bash
export GOOGLE_APPLICATION_CREDENTIALS="./credentials/wedecor-enquiries-service-account.json"
```

### Option B: Permanent (add to your shell profile)
```bash
echo 'export GOOGLE_APPLICATION_CREDENTIALS="./credentials/wedecor-enquiries-service-account.json"' >> ~/.zshrc
source ~/.zshrc
```

## Step 3: Run Production Seeding

```bash
npm run seed:prod
```

## Expected Output

```
🌱 Starting admin user seeding for production...
🔑 Using service account: ./credentials/wedecor-enquiries-service-account.json
👤 Creating new user: admin@wedecor.com
🔐 Setting admin custom claims...
📝 Creating/updating Firestore user document...
✅ Admin seeded in production: admin@wedecor.com
📊 User UID: [generated-uid]
🔑 Custom claims set: { role: "admin" }
📄 Firestore document: users/[generated-uid]
```

## Security Notes

- ⚠️ **NEVER** commit service account JSON files to version control
- 🔒 Store credentials in a secure location
- 🗑️ Delete the service account file after use if not needed for ongoing operations
- 🔄 Rotate service account keys regularly

## Troubleshooting

### Error: "Permission denied"
- Ensure the service account has the following roles:
  - `Firebase Authentication Admin`
  - `Cloud Firestore User`

### Error: "Project not found"
- Verify the project ID in the service account JSON matches `wedecor-enquiries`
- Check that the Firebase project exists and is active

### Error: "Invalid credentials"
- Verify the JSON file is valid and not corrupted
- Check that the service account key hasn't expired
- Ensure the environment variable path is correct
