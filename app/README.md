# Mystic App UI Mock

This Flutter UI demonstrates the astrology and numerology experience shown in the provided reference designs. The layout mirrors the warm textured background, golden accents, banner placements, and navigation used across the three sample screens.

## Screens
- **Home**: Greeting header, search bar with mic, featured Numerology and Astrology tiles, horizontal lists for "Most Popular", "Continue Watching", ad banner placeholders, and "Recommended" cards with durations.
- **Astrology**: Hero image header with title overlay, stacked list options (Zodiac Signs, Forecasts, Birth Chart, Remedies, Moon Phases), and an ad banner spacer.
- **Numerology**: Shares the same structure as Astrology with tailored list items such as Wealth & Money and Career Numbers.

## Getting Started
1. Install Flutter (3.x recommended).
2. From the `app` directory, run:
   ```bash
   flutter pub get
   flutter run
   ```

All imagery is loaded from remote placeholders so no additional assets are required. Adjust palette or imagery as needed to align with production branding.

## Flutter vs. FlutterFlow: which should you use?
- **Choose Flutter** when you want full code control, unlimited customization, easier source-code reviews, and maximum flexibility for performance tuning or integrating custom native plugins. Flutter is best if you have engineering capacity and expect frequent, nuanced UI/logic changes.
- **Choose FlutterFlow** when you prefer a low-code builder with visual layout tools, rapid prototyping, and built-in backend integrations. FlutterFlow can speed up initial delivery for simple CRUD-style flows, especially with smaller teams. You can still export code, but complex custom logic may be slower to implement than writing Flutter directly.
- **Hybrid approach**: Prototype flows and validate layouts in FlutterFlow, then export and continue in pure Flutter once requirements stabilize—this combines fast iteration with long-term code maintainability.
