import 'package:flutter/material.dart';

class AppColors {
  // ── Core backgrounds ────────────────────────────────────────────────────────
  // Warm-shifted noir: near-black with a faint brown/olive undertone so the
  // tungsten key light reads as "lamp on a wooden desk," not "blue OLED panel."
  static const bgPrimary    = Color(0xFF07060A);
  static const bgSecondary  = Color(0xFF100D14);
  static const bgSurface    = Color(0xFF16121C);
  static const bgCard       = Color(0xFF1D1822);
  static const bgElevated   = Color(0xFF262030);
  static const bgHighlight  = Color(0xFF322A3C);

  // ── Accent palette ──────────────────────────────────────────────────────────
  // Cooler, less saturated investigative blue (evidence tags) + a richer,
  // slightly amber gold (the warm secrets / lamp glow). Reads cinematic, not SaaS.
  static const accentBlue   = Color(0xFF5B9BE0);
  static const accentBlueDim = Color(0xFF2E5A94);
  static const accentGold   = Color(0xFFE0A24B);
  static const accentGoldDim = Color(0xFF9A6A24);
  static const accentRed    = Color(0xFFE03E3E);
  static const accentRedDim = Color(0xFF7A1F1F);
  static const accentGreen  = Color(0xFF38B582);
  static const accentGreenDim = Color(0xFF1D6648);
  static const accentPurple = Color(0xFF8B5CF6);

  // ── Typography ──────────────────────────────────────────────────────────────
  static const textPrimary  = Color(0xFFF0F0F8);
  static const textSecondary = Color(0xFF9090B8);
  static const textMuted    = Color(0xFF5A5A80);
  static const textDisabled = Color(0xFF3A3A58);

  // ── Borders & dividers ──────────────────────────────────────────────────────
  static const border       = Color(0xFF2C2636);
  static const borderLight  = Color(0xFF413752);
  static const borderGlow   = Color(0xFF5B9BE0);

  // ── Evidence board ──────────────────────────────────────────────────────────
  static const cork         = Color(0xFF2A1F10);
  static const corkLight    = Color(0xFF3A2A18);
  static const pinRed       = Color(0xFFE03E3E);
  static const stringRed    = Color(0xFFCC2222);
  static const pinShadow    = Color(0x66000000);

  // ── Phone OS ────────────────────────────────────────────────────────────────
  static const phoneBg      = Color(0xFF000000);
  static const phoneCard    = Color(0xFF1C1C1E);
  static const phoneAccent  = Color(0xFF007AFF);
  static const phoneBubbleMe = Color(0xFF007AFF);
  static const phoneBubbleThem = Color(0xFF2A2A2E);
  static const phoneGreen   = Color(0xFF30D158);
  static const phoneRed     = Color(0xFFFF3B30);

  // ── Laptop OS ───────────────────────────────────────────────────────────────
  static const laptopBg     = Color(0xFF1E1E2A);
  static const laptopDock   = Color(0xFF2A2A3A);
  static const laptopMenuBar = Color(0xFF242434);
  static const laptopIcon   = Color(0xFF3A3A52);

  // ── Glows & overlays ────────────────────────────────────────────────────────
  static const glowBlue     = Color(0x334C8EF5);
  static const glowGold     = Color(0x33E8A020);
  static const glowRed      = Color(0x33E03E3E);
  static const overlayDark  = Color(0xCC000000);
  static const overlayMid   = Color(0x99000000);
  static const overlayLight = Color(0x55000000);

  // ── Smartwatch ───────────────────────────────────────────────────────────────
  static const watchBg      = Color(0xFF080810);
  static const watchAccent  = Color(0xFF00D4FF);
  static const routeTrail   = Color(0xFF4C8EF5);
  static const pinNormal    = Color(0xFF4C8EF5);
  static const pinFlagged   = Color(0xFFE8A020);
  static const pinFinale    = Color(0xFFE03E3E);

  // ── Dashcam ──────────────────────────────────────────────────────────────────
  static const dashcamBg    = Color(0xFF0A0A0A);
  static const dashcamHud   = Color(0xFF00FF41);

  // ── Notebook ─────────────────────────────────────────────────────────────────
  static const paperWarm    = Color(0xFF1A150A);
  static const paperLine    = Color(0xFF2A2018);
  static const inkColor     = Color(0xFFD4C8A8);
  static const inkDecoded   = Color(0xFF8BC4F4);
}
