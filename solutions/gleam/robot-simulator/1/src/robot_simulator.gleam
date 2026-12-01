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
          let position = case robot.direction {
            North -> Position(robot.position.x, robot.position.y + 1)
            East -> Position(robot.position.x + 1, robot.position.y)
            South -> Position(robot.position.x, robot.position.y - 1)
            West -> Position(robot.position.x - 1, robot.position.y)
          }
          Robot(..robot, position: position)
        }
        instruction -> panic("Instruction not supported: " <> instruction)
      }
    }
  )
}
