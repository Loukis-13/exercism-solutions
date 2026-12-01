# Globals for the directions
# Change the values as you see fit
EAST = 0
NORTH = 1
WEST = 2
SOUTH = 3


class Robot:
    def __init__(self, direction=NORTH, x_pos=0, y_pos=0):
        self.direction = direction
        self.x_pos = x_pos
        self.y_pos = y_pos

    @property
    def coordinates(self):
        return (self.x_pos, self.y_pos)
        
    def move(self, instructions):
        for instruction in instructions:
            match instruction:
                case "R":
                    self.direction = (self.direction - 1) % 4
                case "L":
                    self.direction = (self.direction + 1) % 4
                case "A":
                    match self.direction:
                        case 0:
                            self.x_pos += 1
                        case 1:
                            self.y_pos += 1
                        case 2:
                            self.x_pos -= 1
                        case 3:
                            self.y_pos -= 1
