import SwiftUI

struct DSTable<Data: RandomAccessCollection, ID: Hashable, Header: View, Row: View>: View {
    let data: Data
    let id: KeyPath<Data.Element, ID>
    let axes: Axis.Set
    let alignment: HorizontalAlignment
    let paddingEdges: Edge.Set
    @ViewBuilder let header: () -> Header
    @ViewBuilder let row: (Data.Element) -> Row

    init(
        _ data: Data,
        id: KeyPath<Data.Element, ID>,
        axes: Axis.Set = [.horizontal, .vertical],
        alignment: HorizontalAlignment = .leading,
        paddingEdges: Edge.Set = .horizontal,
        @ViewBuilder header: @escaping () -> Header,
        @ViewBuilder row: @escaping (Data.Element) -> Row
    ) {
        self.data = data
        self.id = id
        self.axes = axes
        self.alignment = alignment
        self.paddingEdges = paddingEdges
        self.header = header
        self.row = row
    }

    var body: some View {
        ScrollView(axes) {
            VStack(alignment: alignment, spacing: 0) {
                header()

                Divider()

                ForEach(data, id: id) { item in
                    row(item)

                    Divider()
                }
            }
            .padding(paddingEdges)
        }
        .scrollBounceBehavior(.basedOnSize)
    }
}

extension DSTable where Data.Element: Identifiable, ID == Data.Element.ID {
    init(
        _ data: Data,
        axes: Axis.Set = [.horizontal, .vertical],
        alignment: HorizontalAlignment = .leading,
        paddingEdges: Edge.Set = .horizontal,
        @ViewBuilder header: @escaping () -> Header,
        @ViewBuilder row: @escaping (Data.Element) -> Row
    ) {
        self.init(
            data,
            id: \.id,
            axes: axes,
            alignment: alignment,
            paddingEdges: paddingEdges,
            header: header,
            row: row
        )
    }
}
