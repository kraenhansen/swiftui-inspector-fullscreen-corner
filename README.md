# SwiftUI inspector: rounded corner below the toolbar in full screen

A minimal sample of a drawing problem with SwiftUI's `.inspector` on macOS 26. Reported to Apple as FB25758153.

In a full-screen window, the inspector's panel starts below the toolbar strip, with a rounded top-trailing corner, a light rim and a separator line above it. There is no rounded window corner at that position in full screen, so the corner looks detached.

In a normal window the same view looks right: the panel runs to the top of the window and its corner sits on the window's corner.

| Normal window | Full screen |
| --- | --- |
| ![Top-right corner in a normal window](screenshots/window-corner.png) | ![Top-right corner in full screen](screenshots/full-screen-corner.png) |

Whole-window captures: [normal window](screenshots/window.png), [full screen](screenshots/full-screen.png).

## The sample

[`InspectorReproApp.swift`](Sources/InspectorRepro/InspectorReproApp.swift) is a `NavigationSplitView` with `.inspector(isPresented: .constant(true))` applied to it. It adds no toolbar items of its own.

## Steps to reproduce

1. Run the sample: `swift run`, or open `Package.swift` in Xcode and run.
2. Look at the inspector in the normal window.
3. Choose View > Enter Full Screen.

## Result

- A toolbar strip appears above the inspector, with a separator line under it across the inspector's width.
- Below the line, the inspector's panel has a rounded top-trailing corner and a rim.

## Expected

The inspector looks as it does in a normal window: its panel continues to the top of the screen under the toolbar, or its top corner is square where it does not meet a rounded window corner.

## Tried, without effect on the corner

The first was tried in a copy of this sample, the others in a larger app with the same structure.

- Wrapping the split view in a `VStack` and attaching `.inspector` to the stack.
- Attaching `.inspector` to the detail column instead of the split view.
- `toolbarBackgroundVisibility(.hidden, for: .windowToolbar)`.
- `scrollEdgeEffectHidden(true, for: .top)` on the inspector's content.
- `windowToolbarFullScreenVisibility(.onHover)` removes the strip and the line, but the rounded corner and the rim remain.

## Workaround

Skip `.inspector` and place a plain view beside the split view: `HStack(spacing: 0) { NavigationSplitView { … }; Divider(); panel }`. The panel then sits under the toolbar in both a normal window and full screen, with square corners, and it loses the system inspector's look.

## Environment

- macOS 26.7.3 (25G342)
- Xcode 26.2 (17C52), Swift 6.2.3
- MacBook Pro with a notched built-in display, dark appearance

## Related

- [FB20291636](https://developer.apple.com/forums/thread/801087): in AppKit, a sidebar split view item stops at the toolbar's height in full screen on macOS 26.
