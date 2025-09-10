#!/usr/bin/env node

const admin = require('firebase-admin');

// Constants
const PROJECT_ID = 'wedecor-enquiries';

// Set emulator environment variables
process.env.FIREBASE_AUTH_EMULATOR_HOST = '127.0.0.1:9099';
process.env.FIRESTORE_EMULATOR_HOST = '127.0.0.1:8080';

async function seedDropdowns() {
  try {
    console.log('🌱 Starting dropdown data seeding for emulator...');
    
    // Initialize Firebase Admin with emulator settings
    admin.initializeApp({
      projectId: PROJECT_ID,
    });

    const firestore = admin.firestore();

    // Define dropdown data
    const dropdownData = {
      eventTypes: {
        items: [
          { value: 'wedding', label: 'Wedding', order: 1, isActive: true },
          { value: 'corporate', label: 'Corporate Event', order: 2, isActive: true },
          { value: 'birthday', label: 'Birthday Party', order: 3, isActive: true },
          { value: 'anniversary', label: 'Anniversary', order: 4, isActive: true },
          { value: 'other', label: 'Other', order: 5, isActive: true },
        ]
      },
      statuses: {
        items: [
          { value: 'pending', label: 'Pending', order: 1, isActive: true },
          { value: 'in_progress', label: 'In Progress', order: 2, isActive: true },
          { value: 'completed', label: 'Completed', order: 3, isActive: true },
          { value: 'cancelled', label: 'Cancelled', order: 4, isActive: true },
        ]
      },
      paymentStatuses: {
        items: [
          { value: 'pending', label: 'Pending', order: 1, isActive: true },
          { value: 'partial', label: 'Partial Payment', order: 2, isActive: true },
          { value: 'paid', label: 'Paid', order: 3, isActive: true },
          { value: 'overdue', label: 'Overdue', order: 4, isActive: true },
        ]
      },
      sources: {
        items: [
          { value: 'website', label: 'Website', order: 1, isActive: true },
          { value: 'social_media', label: 'Social Media', order: 2, isActive: true },
          { value: 'referral', label: 'Referral', order: 3, isActive: true },
          { value: 'walk_in', label: 'Walk-in', order: 4, isActive: true },
          { value: 'phone', label: 'Phone Call', order: 5, isActive: true },
        ]
      },
      locations: {
        items: [
          { value: 'mumbai', label: 'Mumbai', order: 1, isActive: true },
          { value: 'delhi', label: 'Delhi', order: 2, isActive: true },
          { value: 'bangalore', label: 'Bangalore', order: 3, isActive: true },
          { value: 'pune', label: 'Pune', order: 4, isActive: true },
          { value: 'other', label: 'Other', order: 5, isActive: true },
        ]
      }
    };

    // Seed each dropdown collection
    for (const [collectionName, data] of Object.entries(dropdownData)) {
      console.log(`📝 Seeding ${collectionName}...`);
      await firestore.collection('dropdowns').doc(collectionName).set(data);
      console.log(`✅ ${collectionName} seeded successfully`);
    }

    console.log('🎉 All dropdown data seeded successfully!');
    console.log('📊 Dropdown collections created:');
    Object.keys(dropdownData).forEach(name => {
      console.log(`   - ${name}: ${dropdownData[name].items.length} items`);
    });

    process.exit(0);
  } catch (error) {
    console.error('❌ Error seeding dropdown data:', error);
    process.exit(1);
  }
}

seedDropdowns();
