import QtQuick
import QtQuick.Shapes
import qs

// Bobaland's mark: a bubble-tea cup, its straw, and pearls.
// progress 0..1 for each part lets the mark draw itself in
Item {
    id: mark

    property color ringColor: Theme.accent
    property color starColor: Theme.tertiary
    property real strokeWidth: 3
    // intro progress, 0..1 each; the resting mark is all three at 1
    property real ringT: 1
    property real starT: 1
    property real dotT: 1

    function play() {
        mark.ringT = 0;
        mark.starT = 0;
        mark.dotT = 0;
        intro.restart();
    }

    function circlePath(cx, cy, r) {
        return "M" + (cx - r) + "," + cy + " A" + r + "," + r + " 0 1 0 " + (cx + r) + "," + cy + " A" + r + "," + r + " 0 1 0 " + (cx - r) + "," + cy + " Z";
    }

    implicitWidth: Theme.dp(24)
    implicitHeight: Theme.dp(24)

    ParallelAnimation {
        id: intro

        NumberAnimation {
            target: mark
            property: "ringT"
            from: 0
            to: 1
            duration: Theme.ms(720)
            easing.type: Easing.OutCubic
        }

        SequentialAnimation {
            PauseAnimation {
                duration: Theme.ms(150)
            }

            NumberAnimation {
                target: mark
                property: "starT"
                from: 0
                to: 1
                duration: Theme.durSlowSpatial
                easing.type: Easing.Bezier
                easing.bezierCurve: Theme.curveFastSpatial
            }

        }

        SequentialAnimation {
            PauseAnimation {
                duration: Theme.ms(420)
            }

            NumberAnimation {
                target: mark
                property: "dotT"
                from: 0
                to: 1
                duration: Theme.durDefaultSpatial
                easing.type: Easing.Bezier
                easing.bezierCurve: Theme.curveDefaultSpatial
            }

        }

    }

    // cup body
    Shape {
        width: 24
        height: 24
        anchors.centerIn: parent
        scale: mark.width / 24 * (0.82 + 0.18 * mark.ringT)
        transformOrigin: Item.Center
        opacity: mark.ringT
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
            strokeColor: mark.ringColor
            strokeWidth: mark.strokeWidth
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap
            joinStyle: ShapePath.RoundJoin

            PathSvg {
                path: "M7,10.2 L17,10.2 L15.8,20.1 Q15.6,21.4 14.3,21.4 L9.7,21.4 Q8.4,21.4 8.2,20.1 Z"
            }

        }

    }

    // lid and straw
    Shape {
        width: 24
        height: 24
        anchors.centerIn: parent
        scale: mark.width / 24 * (0.86 + 0.14 * mark.starT)
        transformOrigin: Item.Center
        opacity: mark.starT
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
            strokeColor: mark.starColor
            strokeWidth: mark.strokeWidth * 0.78
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            PathSvg {
                path: "M15.2,2.6 L12.6,9"
            }

        }

        ShapePath {
            strokeWidth: 0
            fillColor: mark.ringColor

            PathSvg {
                path: "M6.6,6.4 L17.4,6.4 Q18.8,6.4 18.8,7.8 Q18.8,9.2 17.4,9.2 L6.6,9.2 Q5.2,9.2 5.2,7.8 Q5.2,6.4 6.6,6.4 Z"
            }

        }

    }

    // pearls and the little sparkle beside the cup
    Shape {
        width: 24
        height: 24
        anchors.centerIn: parent
        scale: mark.width / 24 * (0.7 + 0.3 * mark.dotT)
        transformOrigin: Item.Center
        opacity: mark.dotT
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
            strokeWidth: 0
            fillColor: mark.starColor

            PathSvg {
                path: mark.circlePath(10.2, 18.1, 1.1) + " " + mark.circlePath(12, 19, 1.1) + " " + mark.circlePath(13.8, 18.1, 1.1) + " M19.2,2.6 C19.45,3.8 19.8,4.15 21,4.4 C19.8,4.65 19.45,5 19.2,6.2 C18.95,5 18.6,4.65 17.4,4.4 C18.6,4.15 18.95,3.8 19.2,2.6 Z"
            }

        }

    }

}
