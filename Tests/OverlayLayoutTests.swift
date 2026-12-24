// From the repository root:
// swiftc OpenMissionControl/Utilities/Overlay{Sizing,Layout}.swift Tests/OverlayLayoutTests.swift -o /tmp/overlay-tests && /tmp/overlay-tests
import Foundation
#if canImport(CoreGraphics)
    import CoreGraphics
#endif

@main struct OverlayLayoutTests {
    static func main() {
        // AppKit frames and expected Core Graphics origins on a 1440 x 900 primary.
        let displays: [(CGRect, CGPoint)] = [
            (CGRect(x: 0, y: 0, width: 1440, height: 900), CGPoint.zero),
            (CGRect(x: -1920, y: -180, width: 1920, height: 1080), CGPoint(x: -1920, y: 0)),
            (CGRect(x: 1440, y: 100, width: 1200, height: 1920), CGPoint(x: 1440, y: -1120)),
            (CGRect(x: 0, y: 900, width: 1280, height: 720), CGPoint(x: 0, y: -720)),
            (CGRect(x: 0, y: -1080, width: 1920, height: 1080), CGPoint(x: 0, y: 900))
        ]
        let layouts = displays.map { OverlayLayout(screenFrame: $0.0, primaryTop: 900) }
        for (screen, origin) in displays {
            let mouse = CGPoint(x: origin.x + 120, y: origin.y + 90)
            let matches = layouts.filter { $0.cgBounds.contains(mouse) }
            precondition(matches.count == 1 && matches[0].screenFrame == screen)
            let layout = matches[0]
            precondition(layout.cgBounds == CGRect(origin: origin, size: screen.size))

            let thumbnail = CGRect(x: origin.x + 40, y: origin.y + 60, width: 400, height: 300)
            for scale in [0.5, 1.0, 1.5] {
                let sizing = OverlaySizing(scale: scale)
                for count in 1...4 {
                    let result = layout.placement(
                        for: thumbnail, sizing: sizing, buttonCount: count)
                    precondition(result.cgOrigin == thumbnail.origin)
                    precondition(result.appKitFrame.minX == screen.minX + 40)
                    precondition(result.appKitFrame.maxY == screen.maxY - 60)
                    precondition(result.hitRect.minX == thumbnail.minX + sizing.margin)
                    precondition(result.hitRect.minY == thumbnail.minY + sizing.margin)
                    precondition(result.hitRect.width == sizing.width(buttonCount: count))
                    precondition(result.hitRect.height == sizing.height)
                }
            }
        }

        // On the seam, the same thumbnail gets different anchors on the two screens.
        let spanning = CGRect(x: -20, y: 100, width: 400, height: 200)
        let sizing = OverlaySizing(scale: 1)
        let left = layouts[1].placement(for: spanning, sizing: sizing, buttonCount: 3)
        let right = layouts[0].placement(for: spanning, sizing: sizing, buttonCount: 3)
        precondition(left.appKitFrame.maxX == 0 && left.hitRect.maxX == -sizing.margin)
        precondition(right.cgOrigin.x == 0 && right.hitRect.minX == sizing.margin)
        precondition(layouts.filter { $0.cgBounds.contains(CGPoint(x: 0, y: 100)) } == [layouts[0]])
        precondition(!layouts.contains { $0.cgBounds.contains(CGPoint(x: -100, y: -100)) })
        print("Overlay layout tests passed")
    }
}
