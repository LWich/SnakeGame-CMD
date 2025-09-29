import Darwin

let reset = "\u{001B}[0m"

let colours: [String] = ["\u{001B}[31m", "\u{001B}[32m", "\u{001B}[33m", "\u{001B}[34m", "\u{001B}[35m", "\u{001B}[36m"]

func isPerfectSquare(number: Double) -> Bool {
    guard number >= 0 else {
        return false 
    }

    let squareRoot = sqrt(number)
    let roundedSquareRoot = round(squareRoot)

    return roundedSquareRoot * roundedSquareRoot == number
}

func drawMap(board: [Int], edge: Int, currentPosition: Int, playerId: Int) {
    let len: Int = board.count;
    var s: String = ""
    
    for _ in 0..<edge {
        s += "+---"
    }
    s += "+\n"

    for i in stride(from: len-1, to: -1, by: -1) {
        if i == currentPosition {
            s += "| \(colours[playerId-1])^ \(reset)"
        } else {
            s += "| \(board[i]) "
        }
        if (i % edge == 0) {
            s += "|\n"
            for _ in 0..<edge {
                s += "+---"
            }
            s += "+"
            print(s)
            s = ""
        }
    }
}

var finalSquare: Int = 3
while true {
    print("Введите размер игрового поля (он должен быть квадратом): ")
    finalSquare = Int(readLine()!) ?? 3
    if isPerfectSquare(number: Double(finalSquare)) {
        break
    }
}
finalSquare -= 1
print()

let edge = Int(sqrt(Double(finalSquare+1)))
var board = [Int](repeating: 0, count: finalSquare+1)

var countStairs: Int = 0
while true {
    print("Введите количество лестниц: ")
    countStairs = Int(readLine()!) ?? 0
    if countStairs != 0 {
        break
    }
}
print()

while (countStairs > 0) {
    let stairsPosition = Int.random(in: 1..<finalSquare-edge)
    if (board[stairsPosition] == 0) {
        board[stairsPosition] = Int.random(in: edge..<max(edge+1, finalSquare-stairsPosition))
        countStairs -= 1
    }
}

var countSnakes: Int = 0
while true {
    print("Введите количество змей: ")
    countSnakes = Int(readLine()!) ?? 0
    if countSnakes != 0 {
        break
    }
}
print()

while (countSnakes > 0) {
    let snakePosition = Int.random(in: edge..<finalSquare)
    if (board[snakePosition] == 0 && edge != snakePosition) {
        board[snakePosition] = -Int.random(in: edge..<snakePosition)
        countSnakes -= 1
    }
}

var countPlayers: Int = 0
while true {
    print("Введите количество игроков (от 2 до 6): ")
    countPlayers = Int(readLine()!) ?? 0
    if countPlayers != 0 && countPlayers >= 2 && countPlayers <= 6 {
        break
    }
}
print()

var players: [Int: Int] = [:]
for i in 0..<countPlayers {
    players[i] = 0
}

var playerId: Int = 1;

while true {
    print("Ход игрока \(playerId). Нажмите любую кнопку: ")
    let _ = readLine()

    let step: Int = Int.random(in: 1..<7)
    players[playerId-1]! += step

    print("На кубике выпало: \(step)\n")

    if (players[playerId-1]! == finalSquare) {
        drawMap(board: board, edge: edge, currentPosition: players[playerId-1]!, playerId: playerId)
        break
    } else if (players[playerId-1]! > finalSquare) {
        players[playerId-1]! -= step
    }

    players[playerId-1]! += board[players[playerId-1]!]
    
    playerId += 1
    if playerId > countPlayers {
        playerId = 1
    }
    
    drawMap(board: board, edge: edge, currentPosition: players[playerId-1]!, playerId: playerId)
    print()
}

print("Победил игрок \(playerId)")
