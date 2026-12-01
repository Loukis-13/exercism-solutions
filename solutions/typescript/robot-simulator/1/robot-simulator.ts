export class InvalidInputError extends Error {
  constructor(message = 'Invalid Input') {
    super()
    this.message = message
  }
}

const directions = ['north', 'east', 'south', 'west'] as const
type Direction = 'north' | 'east' | 'south' | 'west'
type Coordinates = [number, number]

export class Robot {
  _direction: Direction;
  _coordinates: Coordinates;
  
  constructor() {
    this._direction = 'north';
    this._coordinates = [0, 0];
  }
  
  get bearing(): Direction {
    return this._direction;
  }

  get coordinates(): Coordinates {
    return this._coordinates;
  }

  place(loc: { x: number; y: number; direction: string }) {
    if (!directions.includes(loc.direction as Direction))
      throw new InvalidInputError();
    
    this._direction = loc.direction as Direction;
    this._coordinates = [loc.x, loc.y];
  }

  evaluate(instructions: string) {
    for (let instruction of instructions) {
      switch (instruction) {
        case "R":
          this._direction = directions[(directions.indexOf(this._direction) + 1) % 4];
          break;
        case "L":
          this._direction = directions[(directions.indexOf(this._direction) + 3) % 4];
          break;
        case "A":
          switch (this._direction) {
            case 'north':
              this._coordinates[1] += 1;
              break;
            case 'west':
              this._coordinates[0] -= 1;
              break;
            case 'south':
              this._coordinates[1] -= 1;
              break;
            case 'east':
              this._coordinates[0] += 1;
              break;
          }
          break;
      }
    }
  }
}
