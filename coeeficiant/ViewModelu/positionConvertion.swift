func convertPositions(
    _ groups: [StartPositionGroup]
) -> StartPositionTable {
    let positions = groups.map { group in
        group.positions.map { position in
            StartPosition(
                position: position,
                starts: group.starts
            )
        }
    }

    return StartPositionTable(positions: positions)
}
