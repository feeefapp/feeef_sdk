import 'package:feeef/core/models_catalog.dart';

/// Mirrors backend `STANDARD_IMAGE_ASPECT_RATIOS` / OpenRouter defaults.
const List<String> kStandardImageAspectRatios = [
  '1:1',
  '16:9',
  '9:16',
  '4:3',
  '3:4',
  '4:5',
  '9:32',
  '1:8',
  '8:1',
  '1:4',
  '4:1',
];

const List<String> kOpenRouterImageDefaultAspectRatios = [
  '1:1',
  '16:9',
  '9:16',
  '4:3',
  '3:4',
  '4:5',
];

/// Normalized image-generation caps (matches backend `ImageGenCaps`).
class ImageGenCaps {
  const ImageGenCaps({
    required this.allowedAspectRatios,
    required this.outputSizeTiers,
    required this.inputResolutionTiers,
    required this.googleSearch,
    required this.imageSearch,
    required this.backgroundOptions,
    required this.transparentBackgroundAddonDzd,
  });

  final List<String> allowedAspectRatios;
  final List<String> outputSizeTiers;
  final List<String> inputResolutionTiers;
  final bool googleSearch;
  final bool imageSearch;
  final List<String>? backgroundOptions;
  final double transparentBackgroundAddonDzd;
}

/// Catalog-driven check: a model supports `1K/2K/4K` output tiers iff its
/// `capabilities.image_generation.output_size_tiers` is non-empty.
///
/// Prefer [imageOutputTiersForCatalogRow] (which inspects the row directly) so
/// callers don't have to round-trip through full [resolveImageGenCaps] just to
/// know whether to render the size picker.
///
/// Returns an empty list when the model has no row OR has no `output_size_tiers`
/// declared. Callers should treat empty as "hide the picker / send `imageSize: null`".
List<String> imageOutputTiersForCatalogRow(ModelCatalogRow? row) {
  final raw = row?.capabilities?['image_generation'];
  if (raw is! Map) return const [];
  final tiers = _stringList(raw['output_size_tiers']);
  if (tiers == null) return const [];
  // Nano Banana 3 adds 512 and 8K to the usual 1K/2K/4K.
  const known = {'512', '1K', '2K', '4K', '8K'};
  return tiers.where(known.contains).toList();
}

/// Catalog-driven preferred over id heuristics. When [row] is provided, the
/// catalog is the single source of truth (matches backend behavior). When the
/// caller has no catalog access, falls back to the legacy id-substring check —
/// kept for back-compat with older clients, but **prefer passing the row**.
///
/// Bug guard: the old id-only check hardcoded `gemini-3.1-flash-image-preview`
/// etc. When the catalog was migrated to direct provider ids (e.g.
/// `gemini-2.5-flash-image`), this returned `false` for valid models — which
/// silently dropped the user's `imageSize` choice and caused the backend to
/// default to `"2K"`, producing `imageSize "2K" is not supported for this model`
/// for any model whose `output_size_tiers` was `["1K"]`.
bool modelIdSupportsImageOutputTiers(String modelId, {ModelCatalogRow? row}) {
  if (row != null) {
    return imageOutputTiersForCatalogRow(row).isNotEmpty;
  }
  final id = modelId.toLowerCase().trim();
  if (id == 'gemini-3.1-flash-image-preview' ||
      id == 'gemini-3-pro-image-preview') {
    return true;
  }
  if (id.contains('gemini-3.1-flash-image') ||
      id.contains('gemini-3-pro-image')) {
    return true;
  }
  if (id.contains('gemini-2.5-flash-image') ||
      id.contains('gemini-2.5-pro-image')) {
    return true;
  }
  if (id.contains('gpt-5.4-image') || id.endsWith('gpt-5.4-image-2')) {
    return true;
  }
  if (id.contains('openai/gpt-5.4-image')) {
    return true;
  }
  if (id.contains('gpt-image-') || id.startsWith('gpt-image')) {
    return true;
  }
  return false;
}

bool _isFreeSizeImageModel(String id) =>
    RegExp(r'(?:^|[/:])gpt-image-2(?:[-_.]|$)').hasMatch(id);

ImageGenCaps _defaultsForModel(ModelCatalogRow? row, String modelId) {
  final id = modelId.toLowerCase().trim();
  final slug = row?.providerSlug.toLowerCase() ?? '';
  final isGoogle = slug == 'google' && id.contains('gemini');
  // gpt-image-2 accepts arbitrary sizes, so tall landing ratios stay allowed.
  if (_isFreeSizeImageModel(id)) {
    return ImageGenCaps(
      allowedAspectRatios: List<String>.from(kStandardImageAspectRatios),
      outputSizeTiers: const ['1K', '2K', '4K'],
      inputResolutionTiers: const [
        'MEDIA_RESOLUTION_LOW',
        'MEDIA_RESOLUTION_MEDIUM',
        'MEDIA_RESOLUTION_HIGH',
      ],
      googleSearch: false,
      imageSearch: false,
      backgroundOptions: const ['auto', 'opaque', 'transparent'],
      transparentBackgroundAddonDzd: 0,
    );
  }

  if (isGoogle && (id.contains('flash-image') || id.contains('pro-image'))) {
    final flashImage =
        id.contains('gemini-3.1-flash-image') ||
        id.contains('flash-image-preview');
    return ImageGenCaps(
      allowedAspectRatios: List<String>.from(kStandardImageAspectRatios),
      outputSizeTiers: const ['1K', '2K', '4K'],
      inputResolutionTiers: const [
        'MEDIA_RESOLUTION_LOW',
        'MEDIA_RESOLUTION_MEDIUM',
        'MEDIA_RESOLUTION_HIGH',
      ],
      googleSearch: true,
      imageSearch: flashImage,
      backgroundOptions: const ['auto', 'opaque'],
      transparentBackgroundAddonDzd: 0,
    );
  }

  return ImageGenCaps(
    allowedAspectRatios: List<String>.from(kOpenRouterImageDefaultAspectRatios),
    outputSizeTiers: const ['1K', '2K', '4K'],
    inputResolutionTiers: const [
      'MEDIA_RESOLUTION_LOW',
      'MEDIA_RESOLUTION_MEDIUM',
      'MEDIA_RESOLUTION_HIGH',
    ],
    googleSearch: false,
    imageSearch: false,
    backgroundOptions: const ['auto', 'opaque', 'transparent'],
    transparentBackgroundAddonDzd: 0,
  );
}

List<String>? _aspectRatioList(dynamic v) {
  if (v is! List) return null;
  // The API drops `auto` (no colon) and, when nothing remains, uses the model
  // default. Keep the same rule so the UI cannot offer a ratio the request rejects.
  final ratios = v
      .map((e) => e.toString().trim())
      .where((s) => s.contains(':'))
      .toList();
  if (ratios.isEmpty) return null;
  return ratios;
}

List<String>? _stringList(dynamic v) {
  if (v is! List) return null;
  return v.map((e) => e.toString()).where((s) => s.isNotEmpty).toList();
}

/// Resolve caps for [modelId] using optional catalog [row] (`capabilities.image_generation`).
ImageGenCaps resolveImageGenCaps(ModelCatalogRow? row, String modelId) {
  final base = _defaultsForModel(row, modelId);
  final raw = row?.capabilities?['image_generation'];
  if (raw is! Map) return base;

  final aspects = _aspectRatioList(raw['allowed_aspect_ratios']);
  final outTiers = _stringList(raw['output_size_tiers']);
  final inTiers = _stringList(raw['input_resolution_tiers']);
  final toggles = raw['toggles'];
  final params = raw['params'];
  final pricing = raw['pricing_addons_dzd'];

  bool? gSearch;
  bool? iSearch;
  if (toggles is Map) {
    gSearch = toggles['google_search'] == true;
    iSearch = toggles['image_search'] == true;
  }

  List<String>? bgOpts;
  if (params is Map && params['background'] is List) {
    bgOpts = (params['background'] as List).map((e) => e.toString()).toList();
  }

  double addon = base.transparentBackgroundAddonDzd;
  if (pricing is Map && pricing['transparent_background'] != null) {
    addon = (pricing['transparent_background'] as num).toDouble();
  }

  return ImageGenCaps(
    allowedAspectRatios: aspects ?? base.allowedAspectRatios,
    outputSizeTiers: outTiers ?? base.outputSizeTiers,
    inputResolutionTiers: inTiers ?? base.inputResolutionTiers,
    googleSearch: gSearch ?? base.googleSearch,
    imageSearch: iSearch ?? base.imageSearch,
    backgroundOptions: bgOpts ?? base.backgroundOptions,
    transparentBackgroundAddonDzd: addon,
  );
}

/// Find catalog row by model id (matches backend `getCatalogModelId`).
ModelCatalogRow? catalogRowForModelId(
  ModelsCatalogConfig? catalog,
  String modelId,
) {
  final id = modelId.trim();
  if (id.isEmpty || catalog == null) return null;
  for (final r in catalog.data) {
    if (r.id == id) return r;
  }
  return null;
}

double featureAddonsDzd(ImageGenCaps caps, {String? background}) {
  if ((background ?? '').toLowerCase() == 'transparent' &&
      caps.transparentBackgroundAddonDzd > 0) {
    return caps.transparentBackgroundAddonDzd;
  }
  return 0;
}
