enum Cup: String {
    case LM, LE, LKE
}

enum Round: String {
    case Q1, Q2, Q3, Q4, LF
}

struct Start {
    let cup: Cup
    let round: Round
}

struct StartPositionGroup {
    let positions: [Int]
    let starts: [Start]
}


struct StartPositionTable {
    let positions: [[StartPosition]]
}
struct StartPosition {
    let position: Int
    let starts: [Start]
}


let positions: [StartPositionGroup] = [
    StartPositionGroup(positions: [1, 2, 3, 4], starts: [
        Start(cup: .LM, round: .LF),
        Start(cup: .LM, round: .LF),
        Start(cup: .LM, round: .LF),
        Start(cup: .LM, round: .LF),
        Start(cup: .LE, round: .LF),
        Start(cup: .LE, round: .LF),
        Start(cup: .LKE, round: .Q4)
    ]),

    StartPositionGroup(positions: [5], starts: [
        Start(cup: .LM, round: .LF),
        Start(cup: .LM, round: .LF),
        Start(cup: .LM, round: .LF),
        Start(cup: .LM, round: .Q3),
        Start(cup: .LE, round: .LF),
        Start(cup: .LE, round: .LF),
        Start(cup: .LKE, round: .Q4)
    ]),
    StartPositionGroup(positions: [6], starts: [
        Start(cup: .LM, round: .LF),
        Start(cup: .LM, round: .LF),
        Start(cup: .LM, round: .Q3),
        Start(cup: .LE, round: .LF),
        Start(cup: .LE, round: .Q2),
        Start(cup: .LKE, round: .Q2)
    ]),
    StartPositionGroup(positions: [7], starts: [
        Start(cup: .LM, round: .LF),
        Start(cup: .LM, round: .Q3),
        Start(cup: .LE, round: .LF),
        Start(cup: .LE, round: .Q2),
        Start(cup: .LKE, round: .Q2)
    ]),
    StartPositionGroup(positions: [8, 9], starts: [
        Start(cup: .LM, round: .LF),
        Start(cup: .LM, round: .Q3),
        Start(cup: .LE, round: .Q4),
        Start(cup: .LE, round: .Q2),
        Start(cup: .LKE, round: .Q2)
    ]),
    StartPositionGroup(positions: [10], starts: [
        Start(cup: .LM, round: .LF),
        Start(cup: .LM, round: .Q2),
        Start(cup: .LE, round: .Q4),
        Start(cup: .LE, round: .Q2),
        Start(cup: .LKE, round: .Q2)
    ]),
    StartPositionGroup(positions: [11, 12], starts: [
        Start(cup: .LM, round: .Q4),
        Start(cup: .LM, round: .Q2),
        Start(cup: .LE, round: .Q4),
        Start(cup: .LE, round: .Q2),
        Start(cup: .LKE, round: .Q2)
    ]),
    StartPositionGroup(positions: [13, 14], starts: [
        Start(cup: .LM, round: .Q4),
        Start(cup: .LM, round: .Q2),
        Start(cup: .LE, round: .Q3),
        Start(cup: .LKE, round: .Q2),
        Start(cup: .LKE, round: .Q2)
    ]),
    StartPositionGroup(positions: [15], starts: [
        Start(cup: .LM, round: .Q2),
        Start(cup: .LM, round: .Q2),
        Start(cup: .LE, round: .Q3),
        Start(cup: .LKE, round: .Q2),
        Start(cup: .LKE, round: .Q2)
    ]),
    StartPositionGroup(positions: Array(16..<23), starts: [
        Start(cup: .LM, round: .Q2),
        Start(cup: .LE, round: .Q1),
        Start(cup: .LKE, round: .Q2),
        Start(cup: .LKE, round: .Q2)
    ]),
    StartPositionGroup(positions: Array(23..<30), starts: [
        Start(cup: .LM, round: .Q1),
        Start(cup: .LE, round: .Q1),
        Start(cup: .LKE, round: .Q2),
        Start(cup: .LKE, round: .Q2)
    ]),
]
