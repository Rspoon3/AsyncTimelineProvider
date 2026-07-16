//
//  AsyncTimelineProvider.swift
//  AsyncTimelineProvider
//
//  An async/await-friendly `TimelineProvider`
//  (https://developer.apple.com/documentation/widgetkit/timelineprovider).
//  WidgetKit's own protocol predates structured concurrency and only offers
//  completion-handler endpoints; conforming to this instead lets a provider
//  use `async` directly and skip re-deriving the same
//  `Task { completion(await ...) }` bridging at every call site.
//

// WidgetKit's `TimelineProviderContext` isn't marked `Sendable` even though
// WidgetKit only ever hands one to a provider from a single call at a time —
// `@preconcurrency` tells the compiler to trust that instead of erroring on
// every capture of it across the `Task { }` boundary below.
@preconcurrency import WidgetKit

/// An async/await-friendly [`TimelineProvider`](https://developer.apple.com/documentation/widgetkit/timelineprovider).
///
/// `Self: Sendable` is required so `getSnapshot`/`getTimeline` can safely
/// capture `self` inside the `Task { }` they bridge into.
public protocol AsyncTimelineProvider: TimelineProvider, Sendable where Entry: TimelineEntry {
    func placeholder(in context: Context) -> Entry
    func snapshot(in context: Context) async -> Entry
    func timeline(in context: Context) async -> Timeline<Entry>
}

public extension AsyncTimelineProvider {
    func getSnapshot(in context: Context, completion: @escaping @Sendable (Entry) -> Void) {
        Task { completion(await snapshot(in: context)) }
    }

    func getTimeline(in context: Context, completion: @escaping @Sendable (Timeline<Entry>) -> Void) {
        Task { completion(await timeline(in: context)) }
    }
}
