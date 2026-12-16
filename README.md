# DOt’s Fragrance

DOt’s Fragrance is an SSW3401 Lab 3 Flutter prototype built on the Lab 2 app. It adapts the ticket-booking tutorial into a fragrance catalogue. Fragrance passes demonstrate the ticket layout, and fragrance collections demonstrate the hotel browsing and detail flow.

## Run and verify

Use a Flutter SDK that includes Dart 3.13.5 or later in the 3.x series. From the project folder, run:

```powershell
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

For an Android demonstration, start your emulator, use `flutter devices` to find its ID, then run `flutter run -d <device-id>`.

## How the app works

1. **Lab 2 foundation.** Home retains the DOt’s logo, colours, fragrance photos, and bottom navigation.
2. **Shared data.** A `Fragrance` holds the name, notes, description, image path and demo code. A `FragranceCollection` groups references to the same fragrance records. Home, Search and the grids use those records, and `AppMedia` holds the asset paths.
3. **Reusable layout.** Home renders horizontal fragrance passes and collection previews. `LayoutBuilder` measures the available width and fits the dashed ticket divider. `Stack` and `Positioned` layer the banner image, overlay and text.
4. **Search and routing.** Search filters fragrance names and notes and shows matching collections in a second tab. `GridView.builder` builds the catalogue. Named routes carry the selected fragrance or collection, so a detail page uses the data for the card that was tapped.
5. **Scrolling details.** Both detail screens use a `CustomScrollView` with a shared `SliverAppBar`. `SliverList` displays detail content, and `SliverGrid` displays the fragrances inside a collection without creating a separate scroll area.
6. **Bag and profile.** The bag groups repeat additions into a quantity. Its `ChangeNotifier` tells the Bag screen when to refresh. Profile is a guest view.

## Demo limits

The catalogue is bundled with the app and the bag resets when the app restarts. The sample barcode illustrates the tutorial’s ticket detail UI. The prototype has no checkout, payments, or real user accounts.

## Screencast checklist

1. Show Home, swipe through its passes and collections, and open **View all**.
2. Use the Search tab to look up `vanilla`. Show the Fragrances and Collections tabs, then try a query with no matches.
3. Open **Warm Woods**, select **Amber Night**, and show its own image, description, notes, and demo barcode. Scroll the detail screen and use Back to return to the collection.
4. Add the fragrance twice, open Bag, change its quantity, then remove it and show the empty state. Briefly show the guest Profile.

Tutorial reference: [Flutter ticket-booking tutorial, starting at 03:03:00](https://www.youtube.com/watch?v=DsTMhjaRQws&t=10980s).
