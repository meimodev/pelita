import 'package:flutter/material.dart';

class PColors {
  static const flame = Color(0xFFE8A53D);
  static const flameDeep = Color(0xFFC9851F);
  static const flameSoft = Color(0xFFF5D499);
  static const flameWash = Color(0xFFFBEFD6);

  static const night = Color(0xFF1A2238);
  static const nightSoft = Color(0xFF2E3855);
  static const liveBg = Color(0xFF0E1426);

  static const cream = Color(0xFFFBF7F0);
  static const creamWarm = Color(0xFFF4EDDF);
  static const creamDeep = Color(0xFFEAE2D0);

  static const ink = Color(0xFF1A1A1A);
  static const ink2 = Color(0xFF3D3A35);
  static const mute = Color(0xFF6F6A60);
  static const mute2 = Color(0xFF9A9388);
  static const border = Color(0xFFE5E0D7);
  static const borderStrong = Color(0xFFD6CFC0);

  static const sage = Color(0xFF7A9E7E);
  static const sageDeep = Color(0xFF3F5C42);
  static const sageWash = Color(0xFFE6EDE2);
  static const ochre = Color(0xFFD4923A);
  static const brick = Color(0xFFB8554B);
  static const brickWash = Color(0xFFF1DCD8);

  static const white = Color(0xFFFFFFFF);
}

class PRadii {
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 18.0;
  static const xl = 24.0;
  static const pill = 999.0;
}

// Spacing scale. 4-based with semantic stops; screen `gutter` is 18 to match
// existing chrome. Use these instead of magic numbers in screens.
class PSpace {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;
  static const gutter = 18.0;
  // Bottom pad for scrolling content above the tab bar (consumer should still
  // honor MediaQuery.viewPadding.bottom).
  static const tabClear = 96.0;
}

class PShadows {
  static const sm = <BoxShadow>[
    BoxShadow(color: Color(0x0A1A2238), blurRadius: 2, offset: Offset(0, 1)),
  ];
  static const md = <BoxShadow>[
    BoxShadow(color: Color(0x0F1A2238), blurRadius: 14, offset: Offset(0, 4)),
  ];
  static const lg = <BoxShadow>[
    BoxShadow(color: Color(0x1A1A2238), blurRadius: 32, offset: Offset(0, 12)),
  ];
  static const flame = <BoxShadow>[
    BoxShadow(color: Color(0x4DE8A53D), blurRadius: 22, offset: Offset(0, 8)),
  ];
}
