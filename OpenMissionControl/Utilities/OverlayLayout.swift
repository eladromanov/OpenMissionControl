import Foundation
#if canImport(CoreGraphics)
    import CoreGraphics
#endif

/// Mouse events, window bounds and hit tests use global Core Graphics coordinates.
/// Only the AppKit window frame needs the opposite vertical axis.
struct OverlayLayout: Equatable {
    let screenFrame: CGRect
    let primaryTop: CGFloat

    private func flip(_ frame: CGRect) -> CGRect {
        CGRect(x: frame.minX, y: primaryTop - frame.maxY, width: frame.width, height: frame.height)
    }

    var cgBounds: CGRect { flip(screenFrame) }

    func placement(for window: CGRect, sizing: OverlaySizing, buttonCount: Int) -> (
        appKitFrame: CGRect, cgOrigin: CGPoint, hitRect: CGRect
    ) {
        let width = sizing.width(buttonCount: buttonCount) + 2 * sizing.margin
        let height = sizing.height + 2 * sizing.margin

        // A thumbnail can straddle a display boundary. Keep its controls on the
        // display under the pointer, including when the thumbnail is very small.
        let bounds = cgBounds
        let frame = CGRect(
            x: max(bounds.minX, min(window.minX, bounds.maxX - width)),
            y: max(bounds.minY, min(window.minY, bounds.maxY - height)), width: width,
            height: height)
        return (flip(frame), frame.origin, frame.insetBy(dx: sizing.margin, dy: sizing.margin))
    }
}
