import '../../data/models/crop_disease_model.dart';

class CropDatabase {
  static const List<CropInfo> supportedCrops = [
    CropInfo(
      id: 'rice',
      nameBn: 'ধান (Rice)',
      nameEn: 'Rice / Paddy',
      icon: '🌾',
      season: 'আউশ, আমন, বোরো',
      commonDiseases: ['ব্লাস্ট রোগ (Blast)', 'বাদামী দাগ (Brown Spot)', 'ব্যাকটেরিয়াল ব্লাইট (BLB)', 'খোল পচা (Sheath Blight)'],
    ),
    CropInfo(
      id: 'potato',
      nameBn: 'আলু (Potato)',
      nameEn: 'Potato',
      icon: '🥔',
      season: 'রবি মৌসুম (শীতকাল)',
      commonDiseases: ['নাবি ধসা (Late Blight)', 'আগাম ধসা (Early Blight)', 'দাদ রোগ (Scab)', 'পাতা কোঁকড়ানো (Leaf Curl)'],
    ),
    CropInfo(
      id: 'jute',
      nameBn: 'পাট (Jute)',
      nameEn: 'Jute',
      icon: '🌿',
      season: 'খরিফ-১',
      commonDiseases: ['কান্ড পচা (Stem Rot)', 'হলুদ মাকড় (Yellow Mite)', 'কালো পট্টি (Black Band)'],
    ),
    CropInfo(
      id: 'tomato',
      nameBn: 'টমেটো (Tomato)',
      nameEn: 'Tomato',
      icon: '🍅',
      season: 'শীত ও গ্রীষ্মকাল',
      commonDiseases: ['পাতা কোঁকড়ানো ভাইরাস (Leaf Curl)', 'আর্লি ব্লাইট (Early Blight)', 'ঢলে পড়া (Bacterial Wilt)'],
    ),
    CropInfo(
      id: 'eggplant',
      nameBn: 'বেগুন (Brinjal)',
      nameEn: 'Brinjal / Eggplant',
      icon: '🍆',
      season: 'সারা বছর',
      commonDiseases: ['ডগা ও ফল ছিদ্রকারী পোকা (Shoot & Fruit Borer)', 'ছোট পাতা রোগ (Little Leaf)', 'গোড়া পচা (Foot Rot)'],
    ),
    CropInfo(
      id: 'mango',
      nameBn: 'আম (Mango)',
      nameEn: 'Mango',
      icon: '🥭',
      season: 'গ্রীষ্মকাল',
      commonDiseases: ['অ্যানথ্রাকনোজ (Anthracnose)', 'পাউডারি মিলডিউ (Powdery Mildew)', 'হপার পোকা (Mango Hopper)'],
    ),
    CropInfo(
      id: 'mustard',
      nameBn: 'সরিষা (Mustard)',
      nameEn: 'Mustard',
      icon: '🌻',
      season: 'রবি মৌসুম',
      commonDiseases: ['অল্টারনারিয়া ব্লাইট (Alternaria Blight)', 'জাব পোকা (Aphid Attack)'],
    ),
  ];

  static final List<DiseaseDiagnosis> sampleDiagnoses = [
    // RICE DISEASES
    DiseaseDiagnosis(
      id: 'diag_rice_blast',
      cropId: 'rice',
      cropNameBn: 'ধান',
      diseaseNameBn: 'ধানের ব্লাস্ট রোগ (Rice Blast)',
      diseaseNameEn: 'Rice Blast',
      scientificName: 'Magnaporthe oryzae',
      confidence: 0.96,
      severity: DiseaseSeverity.severe,
      descriptionBn: 'ধানের অন্যতম ক্ষতিকর ছত্রাকজনিত রোগ। এটি পাতা, গিট ও শীষে আক্রমণ করে সম্পূর্ণ ফসল বিনষ্ট করতে পারে।',
      symptomsBn: [
        'পাতায় ছোট ছোট ডিম্বাকৃতি বা চোখের মতো দাগ সৃষ্টি হয়।',
        'দাগের কেন্দ্রস্থল ছাই রঙের এবং চারপাশ বাদামী বর্ডার থাকে।',
        'শীষের গোড়া পচে কালো হয়ে যায় এবং শীষ শুকিয়ে সাদা হয়ে যায় (শীষ ব্লাস্ট)।',
      ],
      causesBn: [
        'অতিরিক্ত ইউরিয়া সারের ব্যবহার।',
        'টানা কুয়াশাচ্ছন্ন আবহাওয়া ও বাতাসে অতিরিক্ত আর্দ্রতা (৮৫%-এর বেশি)।',
        'জমিতে পর্যাপ্ত পটাশ সারের ঘাটতি।',
      ],
      organicRemediesBn: [
        'জমিতে ইউরিয়া সারের উপরিপ্রয়োগ তাৎক্ষণিকভাবে বন্ধ রাখুন।',
        'জমিতে বিঘাপ্রতি ৫ কেজি অতিরিক্ত পটাশ (MoP) সার প্রয়োগ করুন।',
        'নিম তেলের নির্যাস (৫ মিলি/লিটার পানিতে) মিশিয়ে স্প্রে করুন।',
      ],
      chemicalPesticides: const [
        ChemicalPesticide(
          tradeName: 'ন্যাটিভো ৭৫ ডব্লিউজি (Nativo 75 WG)',
          genericName: 'Tebuconazole + Trifloxystrobin',
          dosage: '০.৬ গ্রাম / লিটার পানি',
          instructions: 'বিকেলে স্প্রে করুন। আক্রমণ বেশি হলে ৭ দিন পর আবার স্প্রে করুন।',
          withholdingPeriod: '১৪ দিন',
        ),
        ChemicalPesticide(
          tradeName: 'ট্রুপার ৭৫ ডব্লিউপি (Trooper 75 WP)',
          genericName: 'Tricyclazole 75%',
          dosage: '১.০ গ্রাম / লিটার পানি',
          instructions: 'লক্ষণ দেখা দেওয়ার সাথে সাথে পুরো জমিতে ভালোভাবে ভিজিয়ে স্প্রে করুন।',
          withholdingPeriod: '২১ দিন',
        ),
        ChemicalPesticide(
          tradeName: 'এমিস্টার টপ (Amistar Top 325 SC)',
          genericName: 'Azoxystrobin + Difenoconazole',
          dosage: '১ মিলি / লিটার পানি',
          instructions: 'রোগের প্রাথমিক অবস্থায় সকালের কুয়াশা কাটার পর স্প্রে করুন।',
          withholdingPeriod: '১৪ দিন',
        ),
      ],
      preventiveTipsBn: [
        'বীজ শোধনের জন্য অটোস্টিন (Carbendazim) দিয়ে ২ গ্রাম/কেজি হারে বীজ শোধন করুন।',
        'সুষম মাত্রায় সার প্রয়োগ করুন, ইউরিয়া সারের কিস্তি মেনে চলুন।',
        'প্রতিরোধী জাত যেমন- ব্রি ধান২৮, ব্রি ধান৮৯ নির্বাচন করুন।',
      ],
    ),

    // POTATO DISEASES
    DiseaseDiagnosis(
      id: 'diag_potato_late_blight',
      cropId: 'potato',
      cropNameBn: 'আলু',
      diseaseNameBn: 'আলুর নাবি ধসা রোগ (Late Blight)',
      diseaseNameEn: 'Late Blight of Potato',
      scientificName: 'Phytophthora infestans',
      confidence: 0.94,
      severity: DiseaseSeverity.severe,
      descriptionBn: 'আলু ফসলের সবচেয়ে মারাত্মক ছত্রাকজাতীয় মহামারী রোগ। কয়েক দিনের মধ্যে সম্পূর্ণ ক্ষেত ঝলসে নষ্ট করে দেয়।',
      symptomsBn: [
        'পাতার কিনারায় ভেজা ভেজা জলছাপ দাগ পড়ে এবং দ্রুত কালো হতে থাকে।',
        'পাতার নিচের পিঠে সাদা তুলোর মতো ছত্রাকের বৃদ্ধি দেখা যায়।',
        'গাছ থেকে পচা গন্ধ বের হয় এবং কয়েকদিনের মধ্যে পুরো ক্ষেত তামাটে হয়ে পুড়ে যাওয়ার মতো দেখায়।',
      ],
      causesBn: [
        'টানা মেঘলা আবহাওয়া, ঘন কুয়াশা এবং ১০-২০° সে. তাপমাত্রা।',
        'বাতাসে আপেক্ষিক আর্দ্রতা ৯০%-এর বেশি থাকা।',
      ],
      organicRemediesBn: [
        'আক্রান্ত গাছ তুলে মাটির নিচে পুঁতে ফেলুন।',
        'কুয়াশাচ্ছন্ন দিনে জমিতে সেচ দেওয়া বন্ধ রাখুন।',
        'বর্দো মিশ্রণ (১:১:১০০) তৈরি করে স্প্রে করুন।',
      ],
      chemicalPesticides: const [
        ChemicalPesticide(
          tradeName: 'ডায়থেন এম-৪৫ (Dithane M-45 / Mancozeb)',
          genericName: 'Mancozeb 80% WP',
          dosage: '২.০ গ্রাম / লিটার পানি',
          instructions: 'কুয়াশা শুরু হলেই প্রতিরোধক হিসেবে ৭ দিন অন্তর স্প্রে করুন।',
          withholdingPeriod: '৭ দিন',
        ),
        ChemicalPesticide(
          tradeName: 'মেলোডি ডুও (Melody Duo 66.8 WP)',
          genericName: 'Iprovalicarb + Propineb',
          dosage: '২.০ গ্রাম / লিটার পানি',
          instructions: 'রোগ দেখা দিলে ৩-৪ দিন পরপর পাতার উপরিভাগে ও নিচে স্প্রে করুন।',
          withholdingPeriod: '১০ দিন',
        ),
        ChemicalPesticide(
          tradeName: 'সিকিউর ৬০০ ডব্লিউজি (Secure 600 WG)',
          genericName: 'Fenamidone + Mancozeb',
          dosage: '১.৫ গ্রাম / লিটার পানি',
          instructions: 'আক্রমণ তীব্র হলে দ্রবণ মিশিয়ে অবিলম্বে গাছ ভিজিয়ে দিন।',
          withholdingPeriod: '১৪ দিন',
        ),
      ],
      preventiveTipsBn: [
        'নিরোগ প্রত্যয়িত বীজ ব্যবহার করুন।',
        'কুয়াশাচ্ছন্ন আবহাওয়ায় আগাম সতর্কতামূলক ছত্রাকনাশক স্প্রে করুন।',
        'আলুর গোড়ায় পর্যাপ্ত মাটি তুলে দিন যাতে কন্দে জীবাণু না পৌঁছায়।',
      ],
    ),

    // TOMATO DISEASES
    DiseaseDiagnosis(
      id: 'diag_tomato_leaf_curl',
      cropId: 'tomato',
      cropNameBn: 'টমেটো',
      diseaseNameBn: 'টমেটোর পাতা কোঁকড়ানো রোগ (Tomato Leaf Curl Virus)',
      diseaseNameEn: 'Tomato Leaf Curl Virus (ToLCV)',
      scientificName: 'Begomovirus',
      confidence: 0.91,
      severity: DiseaseSeverity.moderate,
      descriptionBn: 'সাদা মাছি (Whitefly) দ্বারা পরিবাহিত মারাত্মক ভাইরাস রোগ। এতে ফলন ৭০-৮০% পর্যন্ত কমে যায়।',
      symptomsBn: [
        'পাতাগুলো উপরের বা নিচের দিকে কুঁকড়ে চামচের মতো নৌকাকৃতি রূপ নেয়।',
        'পাতার শিরাগুলো মোটা ও খসখসে হয়ে যায় এবং পাতার আকার ছোট হয়ে যায়।',
        'গাছের বৃদ্ধি থেমে যায় (Stunted growth) এবং নতুন ফুল-ফল ধরে না।',
      ],
      causesBn: [
        'সাদা মাছি (Bemisia tabaci) পোকার আক্রমণ ও জীবাণু ছড়ানো।',
        'অতিরিক্ত গরম ও শুষ্ক আবহাওয়া।',
      ],
      organicRemediesBn: [
        'ক্ষেতে প্রতি শতাংশে ১টি করে হলুদ আঠালো ফাঁদ (Yellow Sticky Trap) স্থাপন করুন।',
        'সাবান পানি (৫ গ্রাম ডিটারজেন্ট প্রতি লিটার পানিতে) দিয়ে সাদা মাছি তাড়ান।',
        'আক্রান্ত গাছগুলো মূলসহ উপড়ে ফেলে নষ্ট করে ফেলুন।',
      ],
      chemicalPesticides: const [
        ChemicalPesticide(
          tradeName: 'অ্যাডমায়ার ২০০ এসএল (Admire 200 SL)',
          genericName: 'Imidacloprid 20%',
          dosage: '০.৫ মিলি / লিটার পানি',
          instructions: 'সাদা মাছি দমনে পাতার নিচে ভালো করে স্প্রে করুন।',
          withholdingPeriod: '৭ দিন',
        ),
        ChemicalPesticide(
          tradeName: 'ভার্টেক্স ১৮ ইসি (Vertex 18 EC / Abamectin)',
          genericName: 'Abamectin 1.8%',
          dosage: '১.২ মিলি / লিটার পানি',
          instructions: 'সপ্তাহে একবার বিকেলে স্প্রে করুন।',
          withholdingPeriod: '৫ দিন',
        ),
      ],
      preventiveTipsBn: [
        'চারা লাগানোর সময় মশারির নেট দিয়ে বীজতলা ঢেকে রাখুন।',
        'সহনশীল জাত (যেমন- বারি টমেটো-৩, বিজলী প্লাস) চাষ করুন।',
      ],
    ),

    // JUTE DISEASES
    DiseaseDiagnosis(
      id: 'diag_jute_stem_rot',
      cropId: 'jute',
      cropNameBn: 'পাট',
      diseaseNameBn: 'পাটের কাণ্ড পচা রোগ (Jute Stem Rot)',
      diseaseNameEn: 'Stem Rot of Jute',
      scientificName: 'Macrophomina phaseolina',
      confidence: 0.89,
      severity: DiseaseSeverity.moderate,
      descriptionBn: 'পাটের আঁশের মান নষ্টকারী অন্যতম প্রধান ছত্রাক রোগ। কাণ্ডের ছালে কালো দাগ হয়ে পচন ধরে।',
      symptomsBn: [
        'কাণ্ডের গোড়ায় বা গিটে ছোট ছোট গাঢ় বাদামী থেকে কালো রঙের দাগ দেখা দেয়।',
        'দাগের ওপর ছোট ছোট সরিষার দানার মতো ছত্রাকের জীবাণু দেখা যায়।',
        'গাছের পাতা ঝরে যায় এবং কাণ্ড ফেটে আঁশ দুর্বল হয়ে পড়ে।',
      ],
      causesBn: [
        'জমিতে জলাবদ্ধতা ও স্যাঁতসেঁতে পরিবেশ।',
        'পর্যাপ্ত জৈব সার ও পটাশের অভাব।',
      ],
      organicRemediesBn: [
        'জমির পানি নিষ্কাশনের সুব্যবস্থা নিশ্চিত করুন।',
        'আক্রান্ত পাট গাছ তুলে জমি থেকে দূরে পুড়িয়ে ফেলুন।',
      ],
      chemicalPesticides: const [
        ChemicalPesticide(
          tradeName: 'অটোস্টিন ৫০ ডব্লিউডিজি (Autostin 50 WDG)',
          genericName: 'Carbendazim 50%',
          dosage: '২.০ গ্রাম / লিটার পানি',
          instructions: 'গাছের গোড়াসহ কাণ্ডে স্প্রে করুন।',
          withholdingPeriod: '১৪ দিন',
        ),
        ChemicalPesticide(
          tradeName: 'টিল্ট ২৫০ ইসি (Tilt 250 EC)',
          genericName: 'Propiconazole 25%',
          dosage: '০.৫ মিলি / লিটার পানি',
          instructions: '১০ দিন অন্তর দুইবার স্প্রে করুন।',
          withholdingPeriod: '২১ দিন',
        ),
      ],
      preventiveTipsBn: [
        'বপনের আগে প্রোভ্যাক্স ২০০ ডব্লিউপি দিয়ে বীজ শোধন করুন।',
        'উন্নত জাত যেমন- বিজেআরআই তোষা পাট-৮ চাষ করুন।',
      ],
    ),

    // EGGPLANT DISEASES
    DiseaseDiagnosis(
      id: 'diag_eggplant_borer',
      cropId: 'eggplant',
      cropNameBn: 'বেগুন',
      diseaseNameBn: 'বেগুনের ডগা ও ফল ছিদ্রকারী পোকা (Brinjal Shoot & Fruit Borer)',
      diseaseNameEn: 'Brinjal Shoot and Fruit Borer',
      scientificName: 'Leucinodes orbonalis',
      confidence: 0.93,
      severity: DiseaseSeverity.severe,
      descriptionBn: 'বেগুনের প্রধান ধ্বংসাত্মক বালাই। পোকার কীড়া ডগা এবং ফলের ভেতরে ঢুকে কুড়ে কুড়ে খায়।',
      symptomsBn: [
        'কচি ডগা শুকিয়ে নেতিয়ে পড়ে এবং ডগায় ছিদ্র দেখা যায়।',
        'বেগুনের গায়ে ছোট ছিদ্র এবং ছিদ্রের মুখে পোকার মল জমে থাকে।',
        'আক্রান্ত ফল খাবার অনুপযোগী ও পচে যায়।',
      ],
      causesBn: [
        'পরপর একই জমিতে বারবার বেগুন চাষ।',
        'উষ্ণ ও আর্দ্র আবহাওয়ায় কীড়ার বংশবৃদ্ধি দ্রুত হওয়া।',
      ],
      organicRemediesBn: [
        'লক্ষণযুক্ত নেতিয়ে পড়া ডগা ও আক্রান্ত বেগুন কেটে নষ্ট করুন।',
        'ক্ষেতে প্রতি শতাংশে ৩-৪টি সেক্স ফেরোমোন ফাঁদ (Sex Pheromone Trap) ঝুলিয়ে দিন।',
        'ট্রাইকোগ্রামা ও ব্রাকন বন্ধু পোকা মাঠে অবমুক্ত করুন।',
      ],
      chemicalPesticides: const [
        ChemicalPesticide(
          tradeName: 'ভলিউম ফ্লেক্সি (Voliam Flexi 300 SC)',
          genericName: 'Chlorantraniliprole + Thiamethoxam',
          dosage: '০.৫ মিলি / লিটার পানি',
          instructions: 'ফুল আসার সময় থেকে ১০-১২ দিন পর পর গাছে স্প্রে করুন।',
          withholdingPeriod: '৩ দিন',
        ),
        ChemicalPesticide(
          tradeName: 'কোরোজেন ১৮.৫ এসসি (Coragen 18.5 SC)',
          genericName: 'Chlorantraniliprole 18.5%',
          dosage: '০.৪ মিলি / লিটার পানি',
          instructions: 'সকাল বা বিকেলে ভালোভাবে স্প্রে করুন।',
          withholdingPeriod: '১ দিন',
        ),
      ],
      preventiveTipsBn: [
        'বিটি বেগুন (Bt Brinjal) জাতের আবাদ করতে পারেন যা এ পোকা প্রতিরোধী।',
        'ফসল তোলার পর পুরোনো গাছের অবশিষ্টাংশ পুড়িয়ে ফেলুন।',
      ],
    ),
  ];
}
