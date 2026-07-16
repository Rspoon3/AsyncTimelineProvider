# AsyncTimelineProvider

An incredibly lightweight, async/await-friendly [`TimelineProvider`](https://developer.apple.com/documentation/widgetkit/timelineprovider).

WidgetKit's `TimelineProvider` predates structured concurrency, so every conforming type ends up re-deriving the same bridge:

```swift
struct MyProvider: TimelineProvider {
    func getSnapshot(in context: Context, completion: @escaping (MyEntry) -> Void) {
        Task { completion(await makeEntry()) }
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<MyEntry>) -> Void) {
        Task { completion(await makeTimeline()) }
    }
}
```

`AsyncTimelineProvider` does that bridging once, so a conforming provider only implements the `async` endpoints directly:

```swift
import AsyncTimelineProvider
import WidgetKit

struct MyProvider: AsyncTimelineProvider {
    func placeholder(in context: Context) -> MyEntry {
        MyEntry(date: .now)
    }

    func snapshot(in context: Context) async -> MyEntry {
        await makeEntry()
    }

    func timeline(in context: Context) async -> Timeline<MyEntry> {
        Timeline(entries: [await makeEntry()], policy: .after(.now.addingTimeInterval(3600)))
    }
}
```

## Installation

Local package dependency, from a sibling directory:

```swift
.package(path: "../AsyncTimelineProvider")
```

## Requirements

Matches [`TimelineProvider`](https://developer.apple.com/documentation/widgetkit/timelineprovider)'s own availability: iOS 14+, Mac Catalyst 14+, macOS 11+, visionOS 26+, watchOS 9+. No dependencies.
