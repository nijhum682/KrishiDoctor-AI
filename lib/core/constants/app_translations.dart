enum AppLanguage {
  bangla,
  english,
}

class AppTranslations {
  static const Map<String, Map<String, String>> _strings = {
    // General / App Info
    'appName': {
      'bn': 'কৃষি ডাক্তার',
      'en': 'Krishi Doctor',
    },
    'appTagline': {
      'bn': 'আপনার ফসলের ডিজিটাল ডাক্তার ও স্মার্ট সহকারী',
      'en': 'Your Digital Crop Doctor & Smart Assistant',
    },
    
    // Bottom Navigation
    'navHome': {
      'bn': 'হোম',
      'en': 'Home',
    },
    'navScanner': {
      'bn': 'স্ক্যানার',
      'en': 'Scanner',
    },
    'navChat': {
      'bn': 'কৃষি বন্ধু',
      'en': 'AI Doctor',
    },
    'navMarket': {
      'bn': 'বাজার দর',
      'en': 'Market',
    },
    'navProfile': {
      'bn': 'প্রোফাইল',
      'en': 'Profile',
    },

    // Floating Action Button
    'fabScan': {
      'bn': 'রোগ স্ক্যান',
      'en': 'Scan Leaf',
    },

    // Home Screen Sections
    'premiumBannerTitle': {
      'bn': 'bdapps প্রিমিয়াম সাবস্ক্রিপশন (মাত্র ৳২/দিন)',
      'en': 'bdapps Premium Subscription (Only ৳2/day)',
    },
    'premiumBannerSub': {
      'bn': 'সীমাহীন এআই রোগ নির্ণয় ও সার্বক্ষণিক কৃষি বন্ধু পেতে ট্যাপ করুন',
      'en': 'Tap to unlock unlimited AI scans & 24/7 AI Agri Specialist',
    },
    'heroScanTitle': {
      'bn': 'এআই পাতার রোগ স্ক্যানার',
      'en': 'AI Leaf Disease Scanner',
    },
    'heroScanSub': {
      'bn': 'ধান, আলু, পাট, টমেটোর পাতার ছবি তুলে সঠিক বালাইনাশক ও মাত্রা জানুন',
      'en': 'Capture crop leaf photos to get instant chemical prescriptions & remedies',
    },
    'mainServicesTitle': {
      'bn': 'প্রধান সেবাসমূহ',
      'en': 'Core Services',
    },
    'serviceAiDoctor': {
      'bn': 'কৃষি বন্ধু এআই',
      'en': 'Krishi AI Doctor',
    },
    'serviceFertilizerCalc': {
      'bn': 'সার পরিমাপক',
      'en': 'Fertilizer Calc',
    },
    'serviceMarketPrice': {
      'bn': 'কৃষি বাজার দর',
      'en': 'Market Prices',
    },
    'serviceCropLibrary': {
      'bn': 'ফসল তথ্যকোষ',
      'en': 'Crop Library',
    },
    'servicePrescriptions': {
      'bn': 'ব্যবস্থাপত্র হিস্ট্রি',
      'en': 'Prescriptions',
    },
    'serviceBdappsPackages': {
      'bn': 'bdapps প্যাকেজ',
      'en': 'bdapps Packs',
    },
    'todaysMarketTitle': {
      'bn': 'আজকের বাজার দর (DAML)',
      'en': 'Today\'s Market Prices (DAML)',
    },
    'viewAll': {
      'bn': 'সব দেখুন',
      'en': 'View All',
    },
    'retailPerKg': {
      'bn': '/কেজি',
      'en': '/kg',
    },
    'wholesalePerMaund': {
      'bn': 'পাইকারি: ৳',
      'en': 'Wholesale: ৳',
    },
    'perMaund': {
      'bn': '/মণ',
      'en': '/maund',
    },

    // Weather Widget
    'weatherCardTitle': {
      'bn': 'আজকের কৃষি আবহাওয়া বার্তা',
      'en': 'Today\'s Agro-Weather Advisory',
    },
    'humidity': {
      'bn': 'আর্দ্রতা',
      'en': 'Humidity',
    },
    'rainProb': {
      'bn': 'বৃষ্টির সম্ভাবনা',
      'en': 'Rain Chance',
    },
    'condition': {
      'bn': 'অবস্থা',
      'en': 'Condition',
    },

    // Chatbot Screen
    'chatTitle': {
      'bn': 'কৃষি বন্ধু এআই (Krishi AI)',
      'en': 'Krishi Bondhu AI Doctor',
    },
    'chatSubtitle': {
      'bn': 'যেকোনো ভাষায় প্রশ্ন করুন (বাংলা / English)',
      'en': 'Ask in any language (English / বাংলা)',
    },
    'chatInputHint': {
      'bn': 'বাংলা, English বা বাংলিশে প্রশ্ন লিখুন...',
      'en': 'Ask in English, বাংলা, or Banglish...',
    },
    'quickTopics': {
      'bn': 'দ্রুত প্রয়োজনীয় বিষয়সমূহ:',
      'en': 'Quick Topics:',
    },
    'clearChatTooltip': {
      'bn': 'চ্যাট মুছুন',
      'en': 'Clear Chat',
    },
    'listenVoice': {
      'bn': '🔊 ভয়েস শুনুন',
      'en': '🔊 Listen Voice',
    },
    'playingVoice': {
      'bn': 'প্লে হচ্ছে...',
      'en': 'Playing audio...',
    },

    // Scanner Screen
    'scannerTitle': {
      'bn': 'এআই পাতার রোগ স্ক্যানার',
      'en': 'AI Leaf Disease Scanner',
    },
    'scanSubtitle': {
      'bn': 'সঠিক ফলাফলের জন্য পাতার আক্রান্ত অংশ ফ্রেমের ভেতরে পরিষ্কার রাখুন',
      'en': 'Keep the diseased leaf clear and centered inside the frame',
    },
    'cameraScan': {
      'bn': 'ক্যামেরা স্ক্যান',
      'en': 'Camera Scan',
    },
    'galleryPick': {
      'bn': 'গ্যালারি আপলোড',
      'en': 'Gallery Upload',
    },
    'testSamplePrompt': {
      'bn': 'অথবা নমুনা পাতা দিয়ে এআই পরীক্ষা করুন:',
      'en': 'Or test AI with sample crop leaves:',
    },
    'analyzingText': {
      'bn': 'এআই দ্বারা রোগ বিশ্লেষণ চলছে...',
      'en': 'Analyzing leaf disease with AI...',
    },

    // Diagnosis Result Screen
    'reportTitle': {
      'bn': 'রোগ নির্ণয় রিপোর্ট',
      'en': 'Diagnosis Report',
    },
    'cropLabel': {
      'bn': 'ফসল:',
      'en': 'Crop:',
    },
    'scientificNameLabel': {
      'bn': 'বৈজ্ঞানিক নাম:',
      'en': 'Scientific Name:',
    },
    'accuracyLabel': {
      'bn': 'নির্ভুলতা:',
      'en': 'Accuracy:',
    },
    'diseaseDescTitle': {
      'bn': 'রোগের বিবরণ:',
      'en': 'Disease Description:',
    },
    'symptomsTitle': {
      'bn': 'রোগের প্রধান লক্ষণসমূহ:',
      'en': 'Key Symptoms:',
    },
    'causesTitle': {
      'bn': 'আক্রমণের কারণ:',
      'en': 'Causes & Risk Factors:',
    },
    'chemicalRxTitle': {
      'bn': 'অনুমোদিত রাসায়নিক বালাইনাশক ও সেবনমাত্রা',
      'en': 'Approved Chemical Pesticides & Dosages',
    },
    'genericNameLabel': {
      'bn': 'জেনেরিক:',
      'en': 'Generic:',
    },
    'dosageLabel': {
      'bn': 'মাত্রা:',
      'en': 'Dosage:',
    },
    'withholdingLabel': {
      'bn': 'অপেক্ষমান কাল:',
      'en': 'Withholding Period:',
    },
    'methodLabel': {
      'bn': 'পদ্ধতি:',
      'en': 'Application:',
    },
    'organicRxTitle': {
      'bn': 'জৈব ও প্রাকৃতিক প্রতিকার',
      'en': 'Organic & Bio-Remedies',
    },
    'preventiveTitle': {
      'bn': 'ভবিষ্যতের জন্য প্রতিরোধমূলক টিপস',
      'en': 'Preventive & Cultural Tips',
    },
    'saveRxBtn': {
      'bn': 'ডিজিটাল প্রেসক্রিপশন সংরক্ষণ করুন',
      'en': 'Save Digital Prescription',
    },
    'rxSavedBtn': {
      'bn': 'ব্যবস্থাপত্র সংরক্ষিত',
      'en': 'Prescription Saved',
    },

    // Fertilizer Calculator Screen
    'calcScreenTitle': {
      'bn': 'স্মার্ট সুষম সার পরিমাপক',
      'en': 'Smart Fertilizer Calculator',
    },
    'calcCropSelect': {
      'bn': 'ফসল নির্বাচন করুন',
      'en': 'Select Crop',
    },
    'calcLandAmount': {
      'bn': 'জমির পরিমাণ লিখুন',
      'en': 'Enter Land Area',
    },
    'calcLandUnit': {
      'bn': 'জমির একক',
      'en': 'Land Unit',
    },
    'calcBtn': {
      'bn': 'সারের হিসাব দেখুন',
      'en': 'Calculate Fertilizer',
    },
    'calcResultHeader': {
      'bn': 'প্রয়োজনীয় সারের তালিকা (মোট কেজি):',
      'en': 'Recommended Fertilizer Quantities (kg):',
    },
    'calcSplitsHeader': {
      'bn': 'সার প্রয়োগের সঠিক নিয়ম ও কিস্তি (Splits):',
      'en': 'Application Schedule & Split Rules:',
    },

    // Market Prices Screen
    'marketScreenTitle': {
      'bn': 'কৃষি বাজার দর (DAML লাইভ)',
      'en': 'Agri Market Prices (DAML Live)',
    },
    'marketSearchHint': {
      'bn': 'পণ্যের নাম দিয়ে খুঁজুন...',
      'en': 'Search by commodity name...',
    },
    'marketAllFilter': {
      'bn': 'সব পণ্য',
      'en': 'All Crops',
    },

    // Crop Library
    'cropLibraryTitle': {
      'bn': 'ফসল তথ্যকোষ ও রোগ গাইড',
      'en': 'Crop Library & Disease Guide',
    },
    'seasonLabel': {
      'bn': 'মৌসুম:',
      'en': 'Season:',
    },

    // Prescriptions History
    'historyScreenTitle': {
      'bn': 'সংরক্ষিত ব্যবস্থাপত্র হিস্ট্রি',
      'en': 'Saved Prescription History',
    },
    'noPrescriptions': {
      'bn': 'কোনো সংরক্ষিত ব্যবস্থাপত্র পাওয়া যায়নি',
      'en': 'No saved prescriptions found yet',
    },

    // bdapps Paywall & Subscription
    'paywallTitle': {
      'bn': 'bdapps প্রিমিয়াম সাবস্ক্রিপশন',
      'en': 'bdapps Premium Subscription',
    },
    'paywallSub': {
      'bn': 'রবি ও এয়ারটেল গ্রাহকদের জন্য বিশেষ কৃষি প্যাকেজ',
      'en': 'Special Agri Packages for Robi & Airtel Users',
    },
    'dailyPlan': {
      'bn': 'দৈনিক প্যাকেজ (Daily)',
      'en': 'Daily Package',
    },
    'dailyPrice': {
      'bn': '৳২.০০ + ভ্যাট / দিন',
      'en': '৳2.00 + VAT / Day',
    },
    'weeklyPlan': {
      'bn': 'সাপ্তাহিক প্যাকেজ (Weekly)',
      'en': 'Weekly Package',
    },
    'weeklyPrice': {
      'bn': '৳৭.০০ + ভ্যাট / সপ্তাহ',
      'en': '৳7.00 + VAT / Week',
    },
    'carrierBillingBtn': {
      'bn': 'মোবাইল ব্যালেন্স দিয়ে সাবস্ক্রাইব করুন',
      'en': 'Subscribe via Mobile Balance (DCB)',
    },
    'unsubBtn': {
      'bn': 'আনসাবস্ক্রাইব করুন (Unsubscribe)',
      'en': '1-Click Unsubscribe',
    },
  };

  static String get(String key, AppLanguage lang) {
    final langCode = lang == AppLanguage.bangla ? 'bn' : 'en';
    if (_strings.containsKey(key)) {
      return _strings[key]![langCode] ?? _strings[key]!['bn'] ?? key;
    }
    return key;
  }

  static String translateCategory(String category, bool isBn) {
    if (isBn) return category;
    const map = {
      'খাদ্যশস্য': 'Grains',
      'সবজি': 'Vegetables',
      'মসলা': 'Spices',
      'অর্থকরী ফসল': 'Cash Crops',
      'তেলবীজ': 'Oilseeds',
      'ফল': 'Fruits',
      'ডাল': 'Pulses',
    };
    return map[category] ?? category;
  }
}
