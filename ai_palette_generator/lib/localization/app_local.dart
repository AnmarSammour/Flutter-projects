import 'package:flutter/material.dart';

class AppLocal {
  final Locale locale;

  AppLocal(this.locale);

  static AppLocal of(BuildContext context) =>
      Localizations.of(context, AppLocal)!;

  static const supportedLocales = [Locale('ar'), Locale('en')];

  static const LocalizationsDelegate delegate = _AppLocalDelegate();

  // --- ARABIC ---
  static final Map<String, String> _ar = {
    // Navigation
    'navHome': 'الرئيسية',
    'navGenerate': 'إنشاء',
    'navFavorites': 'المفضلة',
    'navSettings': 'الإعدادات',

    // Home Screen
    'homeGeneratePaletteTitle': 'إنشاء لوحة',
    'homeGeneratePaletteSubtitle': 'من الصفر، لون، أو وصف',
    'homeFavoritesTitle': 'المفضلة',
    'homeFavoritesSubtitle': 'لوحاتك المحفوظة',
    'homeAiGeneratorTitle': 'إنشاء بوصف (AI)',
    'homeAiGeneratorSubtitle': 'صف تصميمك والذكاء الاصطناعي يُنشئ',
    'homeRandomGeneratorTitle': 'إنشاء عشوائي',
    'homeRandomGeneratorSubtitle': 'لوحات ألوان سريعة وغير متوقعة',
    'homeBaseColorGeneratorTitle': 'إنشاء من لون أساسي',
    'homeBaseColorGeneratorSubtitle': 'اختر لونًا وابنِ لوحة حوله',
    'homeIndustryGeneratorTitle': 'ألوان حسب المجال',
    'homeIndustryGeneratorSubtitle': 'لوحات جاهزة لمجالات مختلفة',
    'homeUploadImageTitle': 'تحليل صورة',
    'homeUploadImageSubtitle': 'استخراج وتحليل الألوان',
    'homeGradientGeneratorTitle': 'إنشاء تدرج',
    'homeGradientGeneratorSubtitle': 'تدرجات خطية وشعاعية',

    // Generate Screen
    'generateScreenTitle': 'إنشاء لوحة ألوان',
    'colorCountLabel': 'عدد الألوان',
    'refreshButton': 'تحديث',
    'generateButton': 'إنشاء',
    'copiedToClipboard': 'تم نسخ الكود: ',
    'copiedMessage': 'تم نسخ: ',

    // Settings Screen
    'settingsScreenTitle': 'الإعدادات',
    'languageLabel': 'اللغة',
    'arabic': 'العربية',
    'english': 'الإنجليزية',
    'aboutApp': 'عن التطبيق',
    'version': 'الإصدار 1.0.0',
    'helpAndSupport': 'المساعدة والدعم',
    'faqAndSupport': 'الأسئلة الشائعة والدعم',

    // Palette
    'baseColorLabel': 'اللون الأساسي',
    'pickColorButton': 'اختر لون أساسي',
    'savePaletteButton': 'حفظ اللوحة',
    'paletteSaved': 'تم حفظ اللوحة في المفضلة!',
    'removeFavoriteTooltip': 'إزالة من المفضلة',

    // Favorites
    'favoritesEmptyTitle': 'المفضلة فارغة',
    'favoritesEmptySubtitle': 'ابدأ بحفظ لوحات الألوان التي تعجبك لتجدها هنا.',

    // Industry
    'industryContextTitle': 'ألوان حسب الصناعة',
    'industryHintText': 'اختر نوع التطبيق...',
    'industryIslamic': 'إسلامي / روحاني',
    'industryEducational': 'تعليمي / أطفال',
    'industryBanking': 'بنكي / مالي',
    'industryTech': 'تقني / شركات',
    'industryHealth': 'صحي / طبي',
    'industryFood': 'طعام / مطاعم',

    // AI
    'aiDescriptionLabel': 'صف تصميمك أو فكرتك',
    'aiDescriptionHint': 'مثال: تطبيق تأمل هادئ بألوان الطبيعة...',
    'aiScreenInitialText': 'اكتب وصفًا لتصميمك لتبدأ',
    'designContextLabel': 'ما هو سياق التصميم؟',
    'contextApp': 'واجهة تطبيق',
    'contextLogo': 'تصميم شعار',
    'contextPainting': 'لوحة فنية',
    'contextOther': 'أخرى',
    'generateFromDescription': 'ولّد من الوصف',

    // Upload
    'uploadScreenTitle': 'استخراج الألوان من صورة',
    'uploadSelectImage': 'اختر صورة من المعرض',
    'uploadTakePhoto': 'التقط صورة بالكاميرا',
    'uploadInstructions': 'اختر صورة لتحليلها واستخراج لوحة ألوان مميزة منها.',
    'uploadAnalyzing': 'جاري تحليل الصورة...',
    'uploadError': 'حدث خطأ أثناء معالجة الصورة.',
    'imageTypeTitle': 'ما هو نوع الصورة؟',
    'imageTypePhoto': 'صورة فوتوغرافية',
    'imageTypePhotoDesc': 'لتحليل الألوان السائدة في مشهد أو كائن.',
    'imageTypeLogo': 'شعار (Logo)',
    'imageTypeLogoDesc': 'لتحليل دقيق لألوان الهوية البصرية.',
    'logoContextLabel': 'صف استخدام الشعار (اختياري)',
    'logoContextHint': 'مثال: تطبيق بنكي، متجر إلكتروني...',
    'dominantColor': 'اللون الأساسي المقترح',
    'extractedColors': 'لوحة الألوان المستخرجة',
    'suggestedPalette': 'تحليل الذكاء الاصطناعي',
    'logoCritiqueTitle': 'تقييم الشعار',
    'colorAnalysisTitle': 'تحليل الألوان',
    'startOver': 'البدء من جديد',

    // Gradient
    'gradientScreenTitle': 'مولد التدرجات اللونية',
    'gradientColors': 'الألوان',
    'gradientType': 'نوع التدرج',
    'gradientLinear': 'خطي',
    'gradientRadial': 'شعاعي',
    'gradientAddColor': 'إضافة لون',
    'gradientRemoveColor': 'إزالة اللون',
    'gradientPreview': 'معاينة',
    'gradientAlignment': 'اتجاه التدرج',
    'gradientSave': 'حفظ التدرج',
    'gradientCopyCode': 'نسخ كود CSS',
    'gradientCodeCopied': 'تم نسخ كود CSS للتدرج!',
    'gradientSaved': 'تم حفظ التدرج في المفضلة!',
    'gradientRemovedFromFavorites': 'تم الحذف من المفضلة',
    'alignLinear': 'خطي',
    'alignRadial': 'شعاعي',
    'alignLinearLeftRight': 'خطي (من اليسار لليمين)',
    'alignLinearTopBottom': 'خطي (من الأعلى للأسفل)',
    'alignLinearTopLeftBottomRight': 'خطي (مائل من الأعلى يسار)',
    'alignLinearBottomLeftTopRight': 'خطي (مائل من الأسفل يسار)',

    // Color Names
    'primary': 'اللون الأساسي (للعناصر الهامة)',
    'secondary': 'اللون الثانوي (للعناصر الداعمة)',
    'background': 'لون الخلفية (للمساحات الفارغة)',
    'accent': 'لون مميز (للفت الانتباه)',

    // Error & Success
    'errorFailedToLoad': 'حدث خطأ في جلب اللوحة',
    'error': 'خطأ',
    'success': 'نجح',
    'loading': 'جاري التحميل...',
    'tryAgain': 'حاول مرة أخرى',
    'noData': 'لا توجد بيانات',

    // General
    'appTitle': 'مولد لوحات الألوان',
    'ok': 'حسناً',
    'cancel': 'إلغاء',
    'deleteConfirm': 'هل أنت متأكد من الحذف؟',
    'delete': 'حذف',
    'update': 'تحديث',
    'share': 'مشاركة',
    'copy': 'نسخ',
    'edit': 'تعديل',
    'save': 'حفظ',
    'back': 'رجوع',
    'appDescription': 'مولد لوحات ألوان قوي وسهل الاستخدام مع ميزات AI متقدمة',
    'faqTitle': 'الأسئلة الشائعة',
    'faqQuestion1': 'كيف أنشئ لوحة ألوان؟',
    'faqAnswer1':
        'انقر على أحد خيارات الإنشاء وحدد طريقتك المفضلة (عشوائي، من وصف، من صورة، إلخ)',
    'faqQuestion2': 'هل يمكنني حفظ لوحاتي المفضلة؟',
    'faqAnswer2': 'نعم، انقر على أيقونة القلب لحفظ أي لوحة في قسم المفضلة',
    'faqQuestion3': 'كيف أغير اللغة؟',
    'faqAnswer3':
        'انتقل إلى الإعدادات واختر اللغة المفضلة (العربية أو الإنجليزية)',

    // Share & Copy Features
    'shareColor': 'مشاركة اللون',
    'shareGradient': 'مشاركة التدرج',
    'sharePalette': 'مشاركة اللوحة',
    'copyHex': 'نسخ Hex',
    'copyRgb': 'نسخ RGB',
    'copyHsl': 'نسخ HSL',
    'copyFlutterCode': 'نسخ كود Flutter',
    'copyCss': 'نسخ CSS',
    'colorCopiedFormat': 'تم نسخ اللون: ',

    // Export Features
    'export': 'تصدير',
    'exportAsJson': 'تصدير JSON',
    'exportAsCsv': 'تصدير CSV',
    'exportAsFlutter': 'تصدير كود Flutter',
    'exportedSuccessfully': 'تم التصدير بنجاح',

    // History & Collections
    'history': 'السجل',
    'clearHistory': 'مسح السجل',
    'noHistory': 'لا يوجد سجل',
    'collections': 'المجموعات',
    'createCollection': 'إنشاء مجموعة',
    'collectionName': 'اسم المجموعة',
    'addToCollection': 'إضافة إلى مجموعة',
    'removeFromCollection': 'إزالة من المجموعة',

    // Search & Filter
    'searchColors': 'البحث عن الألوان',
    'searchFavorites': 'البحث في المفضلة',
    'noResultsFound': 'لم يتم العثور على نتائج',
    'filter': 'تصفية',

    // Color Analytics
    'colorInfo': 'معلومات اللون',
    'hexColor': 'Hex',
    'rgbColor': 'RGB',
    'hslColor': 'HSL',
    'brightness': 'السطوع',
    'saturation': 'التشبع',
    'lightness': 'الخفة',
  };

  // --- ENGLISH ---
  static final Map<String, String> _en = {
    // Navigation
    'navHome': 'Home',
    'navGenerate': 'Generate',
    'navFavorites': 'Favorites',
    'navSettings': 'Settings',

    // Home Screen
    'homeGeneratePaletteTitle': 'Generate Palette',
    'homeGeneratePaletteSubtitle': 'From scratch, color, or text',
    'homeFavoritesTitle': 'Favorites',
    'homeFavoritesSubtitle': 'Your saved palettes',
    'homeAiGeneratorTitle': 'Generate with AI',
    'homeAiGeneratorSubtitle': 'Describe your design for an AI palette',
    'homeRandomGeneratorTitle': 'Random Generator',
    'homeRandomGeneratorSubtitle': 'Quick and unexpected color palettes',
    'homeBaseColorGeneratorTitle': 'Generate from Base Color',
    'homeBaseColorGeneratorSubtitle':
        'Pick a color and build a palette around it',
    'homeIndustryGeneratorTitle': 'Palettes by Industry',
    'homeIndustryGeneratorSubtitle': 'Ready-made palettes for different fields',
    'homeUploadImageTitle': 'Analyze Image',
    'homeUploadImageSubtitle': 'Extract & analyze colors',
    'homeGradientGeneratorTitle': 'Create Gradient',
    'homeGradientGeneratorSubtitle': 'Linear & radial gradients',

    // Generate Screen
    'generateScreenTitle': 'Generate Color Palette',
    'colorCountLabel': 'Number of Colors',
    'refreshButton': 'Refresh',
    'generateButton': 'Generate',
    'copiedToClipboard': 'Copied to clipboard: ',
    'copiedMessage': 'Copied: ',

    // Settings Screen
    'settingsScreenTitle': 'Settings',
    'languageLabel': 'Language',
    'arabic': 'Arabic',
    'english': 'English',
    'aboutApp': 'About App',
    'version': 'Version 1.0.0',
    'helpAndSupport': 'Help & Support',
    'faqAndSupport': 'Frequently Asked Questions & Support',

    // Palette
    'baseColorLabel': 'Base Color',
    'pickColorButton': 'Pick a Base Color',
    'savePaletteButton': 'Save Palette',
    'paletteSaved': 'Palette saved to favorites!',
    'removeFavoriteTooltip': 'Remove from favorites',

    // Favorites
    'favoritesEmptyTitle': 'Favorites is Empty',
    'favoritesEmptySubtitle':
        'Start saving palettes you like to find them here.',

    // Industry
    'industryContextTitle': 'Palettes by Industry',
    'industryHintText': 'Select app type...',
    'industryIslamic': 'Islamic / Spiritual',
    'industryEducational': 'Educational / Kids',
    'industryBanking': 'Banking / Finance',
    'industryTech': 'Tech / Corporate',
    'industryHealth': 'Health / Medical',
    'industryFood': 'Food / Restaurant',

    // AI
    'aiDescriptionLabel': 'Describe your design or idea',
    'aiDescriptionHint': 'e.g., a calm meditation app with nature colors...',
    'aiScreenInitialText': 'Write a description of your design to start',
    'designContextLabel': 'What is the design context?',
    'contextApp': 'App UI',
    'contextLogo': 'Logo Design',
    'contextPainting': 'Artistic Painting',
    'contextOther': 'Other',
    'generateFromDescription': 'Generate from Description',

    // Upload
    'uploadScreenTitle': 'Analyze Colors from Image',
    'uploadSelectImage': 'Select from Gallery',
    'uploadTakePhoto': 'Take a Photo',
    'uploadInstructions':
        'Choose an image to analyze and extract a unique color palette.',
    'uploadAnalyzing': 'Analyzing image...',
    'uploadError': 'An error occurred while processing the image.',
    'imageTypeTitle': 'What is the image type?',
    'imageTypePhoto': 'Photograph',
    'imageTypePhotoDesc': 'To analyze dominant colors in a scene or object.',
    'imageTypeLogo': 'Logo',
    'imageTypeLogoDesc': 'For precise analysis of brand identity colors.',
    'logoContextLabel': 'Describe the logo\'s use (optional)',
    'logoContextHint': 'e.g., banking app, e-commerce store...',
    'dominantColor': 'Dominant Color',
    'extractedColors': 'Extracted Colors',
    'suggestedPalette': 'Suggested App Palette',
    'logoCritiqueTitle': 'Logo Critique',
    'colorAnalysisTitle': 'Color Analysis',
    'startOver': 'Start Over',

    // Gradient
    'gradientScreenTitle': 'Gradient Generator',
    'gradientColors': 'Colors',
    'gradientType': 'Gradient Type',
    'gradientLinear': 'Linear',
    'gradientRadial': 'Radial',
    'gradientAddColor': 'Add Color',
    'gradientRemoveColor': 'Remove Color',
    'gradientPreview': 'Preview',
    'gradientAlignment': 'Gradient Alignment',
    'gradientSave': 'Save Gradient',
    'gradientCopyCode': 'Copy CSS Code',
    'gradientCodeCopied': 'CSS Gradient code copied!',
    'gradientSaved': 'Gradient saved to favorites!',
    'gradientRemovedFromFavorites': 'Removed from favorites',
    'alignLinear': 'Linear',
    'alignRadial': 'Radial',
    'alignLinearLeftRight': 'Linear (Left to Right)',
    'alignLinearTopBottom': 'Linear (Top to Bottom)',
    'alignLinearTopLeftBottomRight': 'Linear (Top-Left to Bottom-Right)',
    'alignLinearBottomLeftTopRight': 'Linear (Bottom-Left to Top-Right)',

    // Color Names
    'primary': 'Primary',
    'secondary': 'Secondary',
    'background': 'Background',
    'accent': 'Accent',

    // Error & Success
    'errorFailedToLoad': 'Failed to load palette',
    'error': 'Error',
    'success': 'Success',
    'loading': 'Loading...',
    'tryAgain': 'Try Again',
    'noData': 'No Data',

    // General
    'appTitle': 'Palette Generator',
    'ok': 'OK',
    'cancel': 'Cancel',
    'deleteConfirm': 'Are you sure you want to delete?',
    'delete': 'Delete',
    'update': 'Update',
    'share': 'Share',
    'copy': 'Copy',
    'edit': 'Edit',
    'save': 'Save',
    'back': 'Back',
    'appDescription':
        'A powerful and easy-to-use color palette generator with advanced AI features',
    'faqTitle': 'Frequently Asked Questions',
    'faqQuestion1': 'How do I create a color palette?',
    'faqAnswer1':
        'Click on one of the generation options and choose your preferred method (random, from description, from image, etc)',
    'faqQuestion2': 'Can I save my favorite palettes?',
    'faqAnswer2':
        'Yes, click the heart icon to save any palette to your favorites section',
    'faqQuestion3': 'How do I change the language?',
    'faqAnswer3':
        'Go to Settings and choose your preferred language (Arabic or English)',

    // Share & Copy Features
    'shareColor': 'Share Color',
    'shareGradient': 'Share Gradient',
    'sharePalette': 'Share Palette',
    'copyHex': 'Copy Hex',
    'copyRgb': 'Copy RGB',
    'copyHsl': 'Copy HSL',
    'copyFlutterCode': 'Copy Flutter Code',
    'copyCss': 'Copy CSS',
    'colorCopiedFormat': 'Color copied: ',

    // Export Features
    'export': 'Export',
    'exportAsJson': 'Export as JSON',
    'exportAsCsv': 'Export as CSV',
    'exportAsFlutter': 'Export as Flutter Code',
    'exportedSuccessfully': 'Exported successfully',

    // History & Collections
    'history': 'History',
    'clearHistory': 'Clear History',
    'noHistory': 'No History',
    'collections': 'Collections',
    'createCollection': 'Create Collection',
    'collectionName': 'Collection Name',
    'addToCollection': 'Add to Collection',
    'removeFromCollection': 'Remove from Collection',

    // Search & Filter
    'searchColors': 'Search Colors',
    'searchFavorites': 'Search Favorites',
    'noResultsFound': 'No results found',
    'filter': 'Filter',

    // Color Analytics
    'colorInfo': 'Color Information',
    'hexColor': 'Hex',
    'rgbColor': 'RGB',
    'hslColor': 'HSL',
    'brightness': 'Brightness',
    'saturation': 'Saturation',
    'lightness': 'Lightness',
  };

  static final Map<String, Map<String, String>> _localizedValues = {
    'ar': _ar,
    'en': _en,
  };

  // --- Getters ---
  String get appTitle => _localizedValues[locale.languageCode]!['appTitle']!;
  String get navHome => _localizedValues[locale.languageCode]!['navHome']!;
  String get navGenerate =>
      _localizedValues[locale.languageCode]!['navGenerate']!;
  String get navFavorites =>
      _localizedValues[locale.languageCode]!['navFavorites']!;
  String get navSettings =>
      _localizedValues[locale.languageCode]!['navSettings']!;

  // Home
  String get homeGeneratePaletteTitle =>
      _localizedValues[locale.languageCode]!['homeGeneratePaletteTitle']!;
  String get homeGeneratePaletteSubtitle =>
      _localizedValues[locale.languageCode]!['homeGeneratePaletteSubtitle']!;
  String get homeUploadImageTitle =>
      _localizedValues[locale.languageCode]!['homeUploadImageTitle']!;
  String get homeUploadImageSubtitle =>
      _localizedValues[locale.languageCode]!['homeUploadImageSubtitle']!;
  String get homeFavoritesTitle =>
      _localizedValues[locale.languageCode]!['homeFavoritesTitle']!;
  String get homeFavoritesSubtitle =>
      _localizedValues[locale.languageCode]!['homeFavoritesSubtitle']!;
  String get homeAiGeneratorTitle =>
      _localizedValues[locale.languageCode]!['homeAiGeneratorTitle']!;
  String get homeAiGeneratorSubtitle =>
      _localizedValues[locale.languageCode]!['homeAiGeneratorSubtitle']!;
  String get homeRandomGeneratorTitle =>
      _localizedValues[locale.languageCode]!['homeRandomGeneratorTitle']!;
  String get homeRandomGeneratorSubtitle =>
      _localizedValues[locale.languageCode]!['homeRandomGeneratorSubtitle']!;
  String get homeBaseColorGeneratorTitle =>
      _localizedValues[locale.languageCode]!['homeBaseColorGeneratorTitle']!;
  String get homeBaseColorGeneratorSubtitle =>
      _localizedValues[locale.languageCode]!['homeBaseColorGeneratorSubtitle']!;
  String get homeIndustryGeneratorTitle =>
      _localizedValues[locale.languageCode]!['homeIndustryGeneratorTitle']!;
  String get homeIndustryGeneratorSubtitle =>
      _localizedValues[locale.languageCode]!['homeIndustryGeneratorSubtitle']!;
  String get homeGradientGeneratorTitle =>
      _localizedValues[locale.languageCode]!['homeGradientGeneratorTitle']!;
  String get homeGradientGeneratorSubtitle =>
      _localizedValues[locale.languageCode]!['homeGradientGeneratorSubtitle']!;

  // Generate
  String get generateScreenTitle =>
      _localizedValues[locale.languageCode]!['generateScreenTitle']!;
  String get colorCountLabel =>
      _localizedValues[locale.languageCode]!['colorCountLabel']!;
  String get refreshButton =>
      _localizedValues[locale.languageCode]!['refreshButton']!;
  String get generateButton =>
      _localizedValues[locale.languageCode]!['generateButton']!;
  String get copiedToClipboard =>
      _localizedValues[locale.languageCode]!['copiedToClipboard']!;
  String get copiedMessage =>
      _localizedValues[locale.languageCode]!['copiedMessage']!;

  // Settings
  String get settingsScreenTitle =>
      _localizedValues[locale.languageCode]!['settingsScreenTitle']!;
  String get languageLabel =>
      _localizedValues[locale.languageCode]!['languageLabel']!;
  String get arabic => _localizedValues[locale.languageCode]!['arabic']!;
  String get english => _localizedValues[locale.languageCode]!['english']!;
  String get aboutApp => _localizedValues[locale.languageCode]!['aboutApp']!;
  String get version => _localizedValues[locale.languageCode]!['version']!;
  String get helpAndSupport =>
      _localizedValues[locale.languageCode]!['helpAndSupport']!;
  String get faqAndSupport =>
      _localizedValues[locale.languageCode]!['faqAndSupport']!;

  // Palette
  String get baseColorLabel =>
      _localizedValues[locale.languageCode]!['baseColorLabel']!;
  String get pickColorButton =>
      _localizedValues[locale.languageCode]!['pickColorButton']!;
  String get savePaletteButton =>
      _localizedValues[locale.languageCode]!['savePaletteButton']!;
  String get paletteSaved =>
      _localizedValues[locale.languageCode]!['paletteSaved']!;
  String get removeFavoriteTooltip =>
      _localizedValues[locale.languageCode]!['removeFavoriteTooltip']!;

  // Favorites
  String get favoritesEmptyTitle =>
      _localizedValues[locale.languageCode]!['favoritesEmptyTitle']!;
  String get favoritesEmptySubtitle =>
      _localizedValues[locale.languageCode]!['favoritesEmptySubtitle']!;

  // Industry
  String get industryContextTitle =>
      _localizedValues[locale.languageCode]!['industryContextTitle']!;
  String get industryHintText =>
      _localizedValues[locale.languageCode]!['industryHintText']!;
  String get industryIslamic =>
      _localizedValues[locale.languageCode]!['industryIslamic']!;
  String get industryEducational =>
      _localizedValues[locale.languageCode]!['industryEducational']!;
  String get industryBanking =>
      _localizedValues[locale.languageCode]!['industryBanking']!;
  String get industryTech =>
      _localizedValues[locale.languageCode]!['industryTech']!;
  String get industryHealth =>
      _localizedValues[locale.languageCode]!['industryHealth']!;
  String get industryFood =>
      _localizedValues[locale.languageCode]!['industryFood']!;

  // AI
  String get aiDescriptionLabel =>
      _localizedValues[locale.languageCode]!['aiDescriptionLabel']!;
  String get aiDescriptionHint =>
      _localizedValues[locale.languageCode]!['aiDescriptionHint']!;
  String get aiScreenInitialText =>
      _localizedValues[locale.languageCode]!['aiScreenInitialText']!;
  String get designContextLabel =>
      _localizedValues[locale.languageCode]!['designContextLabel']!;
  String get contextApp =>
      _localizedValues[locale.languageCode]!['contextApp']!;
  String get contextLogo =>
      _localizedValues[locale.languageCode]!['contextLogo']!;
  String get contextPainting =>
      _localizedValues[locale.languageCode]!['contextPainting']!;
  String get contextOther =>
      _localizedValues[locale.languageCode]!['contextOther']!;
  String get generateFromDescription =>
      _localizedValues[locale.languageCode]!['generateFromDescription']!;

  // Upload
  String get uploadScreenTitle =>
      _localizedValues[locale.languageCode]!['uploadScreenTitle']!;
  String get uploadSelectImage =>
      _localizedValues[locale.languageCode]!['uploadSelectImage']!;
  String get uploadTakePhoto =>
      _localizedValues[locale.languageCode]!['uploadTakePhoto']!;
  String get uploadInstructions =>
      _localizedValues[locale.languageCode]!['uploadInstructions']!;
  String get uploadAnalyzing =>
      _localizedValues[locale.languageCode]!['uploadAnalyzing']!;
  String get uploadError =>
      _localizedValues[locale.languageCode]!['uploadError']!;
  String get imageTypeTitle =>
      _localizedValues[locale.languageCode]!['imageTypeTitle']!;
  String get imageTypePhoto =>
      _localizedValues[locale.languageCode]!['imageTypePhoto']!;
  String get imageTypePhotoDesc =>
      _localizedValues[locale.languageCode]!['imageTypePhotoDesc']!;
  String get imageTypeLogo =>
      _localizedValues[locale.languageCode]!['imageTypeLogo']!;
  String get imageTypeLogoDesc =>
      _localizedValues[locale.languageCode]!['imageTypeLogoDesc']!;
  String get logoContextLabel =>
      _localizedValues[locale.languageCode]!['logoContextLabel']!;
  String get logoContextHint =>
      _localizedValues[locale.languageCode]!['logoContextHint']!;
  String get dominantColor =>
      _localizedValues[locale.languageCode]!['dominantColor']!;
  String get extractedColors =>
      _localizedValues[locale.languageCode]!['extractedColors']!;
  String get suggestedPalette =>
      _localizedValues[locale.languageCode]!['suggestedPalette']!;
  String get logoCritiqueTitle =>
      _localizedValues[locale.languageCode]!['logoCritiqueTitle']!;
  String get colorAnalysisTitle =>
      _localizedValues[locale.languageCode]!['colorAnalysisTitle']!;
  String get startOver => _localizedValues[locale.languageCode]!['startOver']!;

  // Gradient
  String get gradientScreenTitle =>
      _localizedValues[locale.languageCode]!['gradientScreenTitle']!;
  String get gradientColors =>
      _localizedValues[locale.languageCode]!['gradientColors']!;
  String get gradientType =>
      _localizedValues[locale.languageCode]!['gradientType']!;
  String get gradientLinear =>
      _localizedValues[locale.languageCode]!['gradientLinear']!;
  String get gradientRadial =>
      _localizedValues[locale.languageCode]!['gradientRadial']!;
  String get gradientAddColor =>
      _localizedValues[locale.languageCode]!['gradientAddColor']!;
  String get gradientRemoveColor =>
      _localizedValues[locale.languageCode]!['gradientRemoveColor']!;
  String get gradientPreview =>
      _localizedValues[locale.languageCode]!['gradientPreview']!;
  String get gradientAlignment =>
      _localizedValues[locale.languageCode]!['gradientAlignment']!;
  String get gradientSave =>
      _localizedValues[locale.languageCode]!['gradientSave']!;
  String get gradientCopyCode =>
      _localizedValues[locale.languageCode]!['gradientCopyCode']!;
  String get gradientCodeCopied =>
      _localizedValues[locale.languageCode]!['gradientCodeCopied']!;
  String get gradientSaved =>
      _localizedValues[locale.languageCode]!['gradientSaved']!;
  String get gradientRemovedFromFavorites =>
      _localizedValues[locale.languageCode]!['gradientRemovedFromFavorites']!;
  String get alignLinear =>
      _localizedValues[locale.languageCode]!['alignLinear']!;
  String get alignRadial =>
      _localizedValues[locale.languageCode]!['alignRadial']!;
  String get alignLinearLeftRight =>
      _localizedValues[locale.languageCode]!['alignLinearLeftRight']!;
  String get alignLinearTopBottom =>
      _localizedValues[locale.languageCode]!['alignLinearTopBottom']!;
  String get alignLinearTopLeftBottomRight =>
      _localizedValues[locale.languageCode]!['alignLinearTopLeftBottomRight']!;
  String get alignLinearBottomLeftTopRight =>
      _localizedValues[locale.languageCode]!['alignLinearBottomLeftTopRight']!;

  // Color Names
  String get primary => _localizedValues[locale.languageCode]!['primary']!;
  String get secondary => _localizedValues[locale.languageCode]!['secondary']!;
  String get background =>
      _localizedValues[locale.languageCode]!['background']!;
  String get accent => _localizedValues[locale.languageCode]!['accent']!;

  // General
  String get errorFailedToLoad =>
      _localizedValues[locale.languageCode]!['errorFailedToLoad']!;
  String get error => _localizedValues[locale.languageCode]!['error']!;
  String get success => _localizedValues[locale.languageCode]!['success']!;
  String get loading => _localizedValues[locale.languageCode]!['loading']!;
  String get tryAgain => _localizedValues[locale.languageCode]!['tryAgain']!;
  String get noData => _localizedValues[locale.languageCode]!['noData']!;
  String get ok => _localizedValues[locale.languageCode]!['ok']!;
  String get cancel => _localizedValues[locale.languageCode]!['cancel']!;
  String get deleteConfirm =>
      _localizedValues[locale.languageCode]!['deleteConfirm']!;
  String get delete => _localizedValues[locale.languageCode]!['delete']!;
  String get update => _localizedValues[locale.languageCode]!['update']!;
  String get share => _localizedValues[locale.languageCode]!['share']!;
  String get copy => _localizedValues[locale.languageCode]!['copy']!;
  String get edit => _localizedValues[locale.languageCode]!['edit']!;
  String get save => _localizedValues[locale.languageCode]!['save']!;
  String get back => _localizedValues[locale.languageCode]!['back']!;
  String get appDescription =>
      _localizedValues[locale.languageCode]!['appDescription']!;
  String get faqTitle => _localizedValues[locale.languageCode]!['faqTitle']!;
  String get faqQuestion1 =>
      _localizedValues[locale.languageCode]!['faqQuestion1']!;
  String get faqAnswer1 =>
      _localizedValues[locale.languageCode]!['faqAnswer1']!;
  String get faqQuestion2 =>
      _localizedValues[locale.languageCode]!['faqQuestion2']!;
  String get faqAnswer2 =>
      _localizedValues[locale.languageCode]!['faqAnswer2']!;
  String get faqQuestion3 =>
      _localizedValues[locale.languageCode]!['faqQuestion3']!;
  String get faqAnswer3 =>
      _localizedValues[locale.languageCode]!['faqAnswer3']!;

  // Share & Copy Features
  String get shareColor =>
      _localizedValues[locale.languageCode]!['shareColor']!;
  String get shareGradient =>
      _localizedValues[locale.languageCode]!['shareGradient']!;
  String get sharePalette =>
      _localizedValues[locale.languageCode]!['sharePalette']!;
  String get copyHex => _localizedValues[locale.languageCode]!['copyHex']!;
  String get copyRgb => _localizedValues[locale.languageCode]!['copyRgb']!;
  String get copyHsl => _localizedValues[locale.languageCode]!['copyHsl']!;
  String get copyFlutterCode =>
      _localizedValues[locale.languageCode]!['copyFlutterCode']!;
  String get copyCss => _localizedValues[locale.languageCode]!['copyCss']!;
  String get colorCopiedFormat =>
      _localizedValues[locale.languageCode]!['colorCopiedFormat']!;

  // Export Features
  String get export => _localizedValues[locale.languageCode]!['export']!;
  String get exportAsJson =>
      _localizedValues[locale.languageCode]!['exportAsJson']!;
  String get exportAsCsv =>
      _localizedValues[locale.languageCode]!['exportAsCsv']!;
  String get exportAsFlutter =>
      _localizedValues[locale.languageCode]!['exportAsFlutter']!;
  String get exportedSuccessfully =>
      _localizedValues[locale.languageCode]!['exportedSuccessfully']!;

  // History & Collections
  String get history => _localizedValues[locale.languageCode]!['history']!;
  String get clearHistory =>
      _localizedValues[locale.languageCode]!['clearHistory']!;
  String get noHistory => _localizedValues[locale.languageCode]!['noHistory']!;
  String get collections =>
      _localizedValues[locale.languageCode]!['collections']!;
  String get createCollection =>
      _localizedValues[locale.languageCode]!['createCollection']!;
  String get collectionName =>
      _localizedValues[locale.languageCode]!['collectionName']!;
  String get addToCollection =>
      _localizedValues[locale.languageCode]!['addToCollection']!;
  String get removeFromCollection =>
      _localizedValues[locale.languageCode]!['removeFromCollection']!;

  // Search & Filter
  String get searchColors =>
      _localizedValues[locale.languageCode]!['searchColors']!;
  String get searchFavorites =>
      _localizedValues[locale.languageCode]!['searchFavorites']!;
  String get noResultsFound =>
      _localizedValues[locale.languageCode]!['noResultsFound']!;
  String get filter => _localizedValues[locale.languageCode]!['filter']!;

  // Color Analytics
  String get colorInfo => _localizedValues[locale.languageCode]!['colorInfo']!;
  String get hexColor => _localizedValues[locale.languageCode]!['hexColor']!;
  String get rgbColor => _localizedValues[locale.languageCode]!['rgbColor']!;
  String get hslColor => _localizedValues[locale.languageCode]!['hslColor']!;
  String get brightness =>
      _localizedValues[locale.languageCode]!['brightness']!;
  String get saturation =>
      _localizedValues[locale.languageCode]!['saturation']!;
  String get lightness => _localizedValues[locale.languageCode]!['lightness']!;
}

// Delegate class
class _AppLocalDelegate extends LocalizationsDelegate<AppLocal> {
  const _AppLocalDelegate();

  @override
  bool isSupported(Locale locale) => AppLocal.supportedLocales
      .map((e) => e.languageCode)
      .contains(locale.languageCode);

  @override
  Future<AppLocal> load(Locale locale) async => AppLocal(locale);

  @override
  bool shouldReload(_AppLocalDelegate old) => false;
}
