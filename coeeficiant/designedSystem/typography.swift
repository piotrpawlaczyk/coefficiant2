
import SwiftUI

enum AppTypography {


    static let largeTitle = Font.system(
        size: 28,
        weight: .bold
    )

    static let title = Font.system(
        size: 20,
        weight: .bold
    )

    static let sectionTitle = Font.system(
        size: 16,
        weight: .semibold
    )

    // MARK: - Tables

    static let tableHeader = Font.system(
        size: 12,
        weight: .bold
    )

    static let tableCell = Font.system(
        size: 12,
        weight: .regular
    )

    static let tableHighlighted = Font.system(
        size: 12,
        weight: .bold
    )

    // MARK: - Controls

    static let pickerLabel = Font.system(
        size: 16,
        weight: .semibold
    )

    static let pickerOption = Font.system(
        size: 14,
        weight: .regular
    )

    // MARK: - Supporting text

    static let caption = Font.system(
        size: 11,
        weight: .regular
    )
}
