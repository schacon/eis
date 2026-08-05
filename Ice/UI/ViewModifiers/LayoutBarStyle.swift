//
//  LayoutBarStyle.swift
//  Ice
//

import SwiftUI

extension Color {
    /// The backdrop of the layout bar in the Menu Bar Layout settings pane.
    ///
    /// Menu bar item images are captured as template glyphs, which are usually
    /// white, so a backdrop that matches the menu bar renders them invisible
    /// against a light menu bar. This blue is dark enough for white glyphs and
    /// light enough for the dark and colored images that some apps use.
    static let layoutBarEditorBackground = Color(red: 0.22, green: 0.31, blue: 0.55)
}

extension View {
    /// Returns a view that is drawn in the style of the layout bar in the
    /// Menu Bar Layout settings pane.
    ///
    /// Unlike ``layoutBarStyle(appState:averageColorInfo:)``, this style does not
    /// follow the color of the menu bar. The pane is an editor rather than an
    /// overlay, so a stable backdrop that always shows the item images matters
    /// more than resembling the menu bar.
    ///
    /// - Note: The view this modifier is applied to must be transparent, or the
    ///   style will be drawn incorrectly.
    func layoutBarEditorStyle() -> some View {
        background(Color.layoutBarEditorBackground)
    }
}

extension View {
    /// Returns a view that is drawn in the style of a layout bar.
    ///
    /// - Note: The view this modifier is applied to must be transparent, or the style
    ///   will be drawn incorrectly.
    @ViewBuilder
    func layoutBarStyle(appState: AppState, averageColorInfo: MenuBarAverageColorInfo?) -> some View {
        background {
            if appState.isActiveSpaceFullscreen {
                Color.black
            } else if let averageColorInfo {
                switch averageColorInfo.source {
                case .menuBarWindow:
                    Color(cgColor: averageColorInfo.color)
                        .overlay(
                            Material.bar
                                .opacity(0.2)
                                .blendMode(.softLight)
                        )
                case .desktopWallpaper:
                    Color(cgColor: averageColorInfo.color)
                        .overlay(
                            Material.bar
                                .opacity(0.5)
                                .blendMode(.softLight)
                        )
                }
            } else {
                Color.defaultLayoutBar
            }
        }
        .overlay {
            if !appState.isActiveSpaceFullscreen {
                switch appState.appearanceManager.configuration.current.tintKind {
                case .none:
                    EmptyView()
                case .solid:
                    Color(cgColor: appState.appearanceManager.configuration.current.tintColor)
                        .opacity(0.2)
                        .allowsHitTesting(false)
                case .gradient:
                    appState.appearanceManager.configuration.current.tintGradient
                        .opacity(0.2)
                        .allowsHitTesting(false)
                }
            }
        }
    }
}
