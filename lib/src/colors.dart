// Semantic colour roles, derived from the active palette.

import 'package:flutter/material.dart';

import 'palettes.dart';

/// Semantic colour roles for the active palette, available as
/// `context.nuvioColors`.
@immutable
class NuvioColors extends ThemeExtension<NuvioColors> {
  /// Creates colour roles for [palette].
  const NuvioColors(
    this.palette, {
    this.amoled = false,
    this.brightness = Brightness.dark,
  });

  /// The palette these roles derive from.
  final NuvioPalette palette;

  /// Pure-black backgrounds for OLED screens. Ignored in light mode.
  final bool amoled;

  /// Whether the roles resolve to the dark (default) or the light variant.
  final Brightness brightness;

  /// Whether these are the light-mode roles.
  bool get isLight => brightness == Brightness.light;

  Color _pick(Color dark, Color light) => isLight ? light : dark;

  // An accent this pale (the White palette) would vanish on light surfaces,
  // so light mode swaps it for ink.
  bool get _inkAccent => isLight && palette.secondary.computeLuminance() > 0.7;

  static const _ink = Color(0xFF111315);

  static const _black = Color(0xFF000000);
  static const _white = Color(0xFFFFFFFF);

  /// Page background (pure black when `amoled`).
  Color get background => isLight
      ? palette.lightBackground
      : amoled
      ? _black
      : palette.background;

  /// Default surface for cards and groups.
  Color get surface =>
      _pick(palette.backgroundElevated, palette.lightBackgroundElevated);

  /// Raised surfaces such as app bars and banners.
  Color get surfaceElevated =>
      _pick(palette.backgroundElevated, palette.lightBackgroundElevated);

  /// Card and input fill.
  Color get surfaceCard =>
      _pick(palette.backgroundCard, palette.lightBackgroundCard);

  /// Bottom-sheet background.
  Color get surfaceSheet =>
      _pick(palette.backgroundElevated, palette.lightBackgroundElevated);

  /// Dialog background.
  Color get surfaceDialog =>
      _pick(palette.backgroundElevated, palette.lightBackgroundElevated);

  /// Menus, toasts and tooltips.
  Color get surfacePopover =>
      _pick(palette.backgroundCard, palette.lightBackgroundCard);

  /// Window / system chrome colour.
  Color get nativeChrome => _pick(_black, palette.lightBackground);

  /// Primary text and icons.
  Color get textPrimary => _pick(const Color(0xFFF5F7F8), _ink);

  /// Secondary text.
  Color get textSecondary =>
      _pick(const Color(0xFFB8BEC5), const Color(0xFF474D55));

  /// Muted text, hints and inactive icons.
  Color get textMuted =>
      _pick(const Color(0xFF969CA3), const Color(0xFF6A7079));

  /// Disabled text.
  Color get textDisabled => textMuted.withValues(alpha: 0.38);

  /// Text on fills of the opposite brightness (light fills in dark mode).
  Color get textInverse =>
      _pick(const Color(0xFF111111), const Color(0xFFF5F7F8));

  /// Palette accent: primary actions, selection, progress.
  Color get accent => _inkAccent ? _ink : palette.secondary;

  /// Stronger accent variant.
  Color get accentStrong =>
      _inkAccent ? const Color(0xFF2A2D31) : palette.secondaryVariant;

  /// Content drawn on [accent].
  Color get onAccent => _inkAccent ? _white : palette.onSecondary;

  /// Keyboard focus ring.
  Color get focusRing => _inkAccent ? _ink : palette.focusRing;

  /// Focused / selected item background.
  Color get focusBackground => isLight
      ? Color.alphaBlend(accent.withValues(alpha: 0.14), _white)
      : palette.focusBackground;

  /// Accent as a gradient (multi-stop for gradient palettes).
  LinearGradient get accentGradient => _inkAccent
      ? const LinearGradient(colors: [_ink, _ink])
      : palette.accentBrush;

  /// Subtle dividers and outlines.
  Color get borderSubtle => borderDefault.withValues(alpha: 0.55);

  /// Default outlines.
  Color get borderDefault =>
      _pick(const Color(0xFF252A2A), const Color(0xFFDADDE2));

  /// Emphasised outlines and drag handles.
  Color get borderStrong =>
      _pick(const Color(0xFF3A4040), const Color(0xFFB7BCC4));

  /// Focused input outline.
  Color get borderFocus => focusRing;

  /// Selected chip outline.
  Color get borderSelected => accent.withValues(alpha: 0.75);

  /// Success state.
  Color get success => _pick(const Color(0xFF66BB6A), const Color(0xFF2E7D32));

  /// Warning state.
  Color get warning => _pick(const Color(0xFFFFC857), const Color(0xFFA86400));

  /// Errors and destructive actions.
  Color get danger => _pick(const Color(0xFFE36A8A), const Color(0xFFC6335C));

  /// Content drawn on [danger].
  Color get onDanger => _pick(const Color(0xFFFCE5EC), _white);

  /// Informational state.
  Color get info => _pick(const Color(0xFF42A5F5), const Color(0xFF1769C2));

  /// Neutral state.
  Color get neutral => textMuted;

  /// Scrim behind dialogs and sheets.
  Color get overlayScrim => _black.withValues(alpha: isLight ? 0.36 : 0.56);

  /// Hover overlay.
  Color get overlayHover =>
      _pick(_white, _black).withValues(alpha: isLight ? 0.05 : 0.08);

  /// Pressed overlay.
  Color get overlayPressed =>
      _pick(_white, _black).withValues(alpha: isLight ? 0.09 : 0.12);

  /// Selected overlay.
  Color get overlaySelected =>
      _pick(_white, _black).withValues(alpha: isLight ? 0.08 : 0.15);

  /// Overlay for disabled areas.
  Color get overlayDisabled => _pick(_black, _white).withValues(alpha: 0.38);

  /// Skeleton shimmer highlight.
  Color get shimmer => _white.withValues(alpha: isLight ? 0.70 : 0.10);

  /// Skeleton placeholder fill.
  Color get skeleton =>
      _pick(_white, _black).withValues(alpha: isLight ? 0.07 : 0.06);

  /// Fill of translucent list cards over artwork.
  Color get glassFill =>
      _pick(_white, _black).withValues(alpha: isLight ? 0.04 : 0.05);

  /// Fill of the translucent side panel over artwork (StreamsScreen).
  Color get glassPanel =>
      isLight ? _white.withValues(alpha: 0.62) : _black.withValues(alpha: 0.42);

  // Player controls sit on video, so they stay dark in both modes.

  /// Video-player control bar background.
  Color get playerControlsBackground => _black.withValues(alpha: 0.72);

  /// Video-player control icons and text.
  Color get playerControlsForeground => _white;

  /// Unplayed part of timelines and sliders.
  Color get playerTimelineTrack =>
      isLight ? _black.withValues(alpha: 0.14) : _white.withValues(alpha: 0.30);

  /// Played part of timelines.
  Color get playerTimelineFill => accent;

  /// Subtitle preview backdrop.
  Color get playerSubtitlePreview => _black.withValues(alpha: 0.55);

  /// Buffering indicator.
  Color get playerBuffering => accent;

  /// Parental-guidance badge background.
  Color get parentalGuide => const Color(0xFF5D1F1F);

  /// Top highlight on glassy surfaces (dialogs, sheets, menus); a soft
  /// outline in light mode.
  LinearGradient get surfaceEdge => LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: isLight
        ? [_black.withValues(alpha: 0.06), _black.withValues(alpha: 0.12)]
        : [_white.withValues(alpha: 0.16), _white.withValues(alpha: 0.04)],
  );

  /// Deep violet-to-black page wash (lavender-to-white in light mode).
  /// Nuvio draws it from (0,0) to (1000,1600) px; this approximates the angle.
  LinearGradient get overlayGradient =>
      isLight ? _lightOverlayGradient : _darkOverlayGradient;

  static const _lightOverlayGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFE9E1F7), Color(0xFFF1ECF9), Color(0xFFF8F7FB), _white],
    stops: [0, 0.24, 0.58, 1],
  );

  static const _darkOverlayGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF21113B),
      Color(0xFF21113B),
      Color(0xFF1A0E2F),
      Color(0xFF130A23),
      Color(0xFF0A060F),
      Color(0xFF050408),
      _black,
      _black,
    ],
    stops: [0, 0.12, 0.24, 0.34, 0.44, 0.58, 0.64, 1],
  );

  @override
  NuvioColors copyWith({
    NuvioPalette? palette,
    bool? amoled,
    Brightness? brightness,
  }) => NuvioColors(
    palette ?? this.palette,
    amoled: amoled ?? this.amoled,
    brightness: brightness ?? this.brightness,
  );

  // Palettes are discrete choices, so snap rather than interpolate.
  @override
  NuvioColors lerp(NuvioColors? other, double t) =>
      other == null || t < 0.5 ? this : other;
}
