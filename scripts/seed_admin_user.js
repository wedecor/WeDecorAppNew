#!/usr/bin/env node

const admin = require('firebase-admin');
const path = require('path');

// Constants
const ADMIN_EMAIL = 'admin@wedecor.com';
const ADMIN_PASSWORD = 'admin123';
const DISPLAY_NAME = 'WeDecor Admin';
const PROJECT_ID = 'wedecor-enquiries';

async function seedAdminUser() {
  try {
    console.log('🌱 Starting admin user seeding for production...');
    
    // Check for service account credentials
    const serviceAccountPath = process.env.GOOGLE_APPLICATION_CREDENTIALS;
    if (!serviceAccountPath) {
      throw new Error('GOOGLE_APPLICATION_CREDENTIALS environment variable not set. Please set it to the path of your service account JSON file.');
    }

    console.log('🔑 Using service account:', serviceAccountPath);

    // Initialize Firebase Admin with service account
    const serviceAccount = require(path.resolve(serviceAccountPath));
    admin.initializeApp({
      credential: admin.credential.cert(serviceAccount),
      projectId: PROJECT_ID,
    });

    const auth = admin.auth();
    const firestore = admin.firestore();

    // Check if user already exists
    let user;
    try {
      user = await auth.getUserByEmail(ADMIN_EMAIL);
      console.log(`👤 User ${ADMIN_EMAIL} already exists, updating...`);
    } catch (error) {
      if (error.code === 'auth/user-not-found') {
        console.log(`👤 Creating new user: ${ADMIN_EMAIL}`);
        user = await auth.createUser({
          email: ADMIN_EMAIL,
          password: ADMIN_PASSWORD,
          displayName: DISPLAY_NAME,
          emailVerified: true,
        });
      } else {
        throw error;
      }
    }

    // Set custom claims for admin role
    console.log('🔐 Setting admin custom claims...');
    await auth.setCustomUserClaims(user.uid, {
      role: 'admin'
    });

    // Create/update user document in Firestore
    console.log('📝 Creating/updating Firestore user document...');
    const userDoc = {
      displayName: DISPLAY_NAME,
      email: ADMIN_EMAIL,
      role: 'admin',
      isActive: true,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    };

    await firestore.collection('users').doc(user.uid).set(userDoc, { merge: true });

    console.log('✅ Admin seeding complete for', ADMIN_EMAIL);
    console.log('📊 User UID:', user.uid);
    console.log('🔑 Custom claims set: { role: "admin" }');
    console.log('📄 Firestore document: users/' + user.uid);
    console.log('⚠️  Remember to change the password in production!');
    
    process.exit(0);
  } catch (error) {
    console.error('❌ Error seeding admin user:', error.message);
    console.error('Stack trace:', error.stack);
    process.exit(1);
  }
}

// Run the seeding
seedAdminUser();
