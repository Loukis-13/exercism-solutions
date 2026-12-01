import gleam/list
import gleam/string

pub type Robot {
  Robot(direction: Direction, position: Position)
}

pub type Direction {
  North
  East
  South
  West
}

pub type Position {
  Position(x: Int, y: Int)
}

pub fn create(direction: Direction, position: Position) -> Robot {
  Robot(direction, position)
}

pub fn move(
  direction: Direction,
  position: Position,
  instructions: String,
) -> Robot {
  instructions
  |> string.to_graphemes()
  |> list.fold(
    Robot(direction, position),
    fn(robot, instruction) -> Robot {
      case instruction {
        "L" -> {
          let direction = case robot.direction {
            North -> West
            East -> North
            South -> East
            West -> South
          }
          Robot(..robot, direction: direction)
        }
        "R" -> {
          let direction = case robot.direction {
            North -> East
            East -> South
            South -> West
            West -> North
          }
          Robot(..robot, direction: direction)
        }
        "A" -> {
          let Position(x, y) = robot.position
          let position = case robot.direction {
            North -> Position(x, y + 1)
            East -> Position(x + 1, y)
            South -> Position(x, y - 1)
            West -> Position(x - 1, y)
          }
          Robot(..robot, position: position)
        }
        instruction -> panic("Instruction not supported: " <> instruction)
      }
    }
  )
}
