package spiralmatrix

// based on https://exercism.org/tracks/python/exercises/spiral-matrix/solutions/glennj
func SpiralMatrix(size int) [][]int {
	matrix := make([][]int, size)
	for i := range matrix {
        matrix[i] = make([]int, size)
    }
    y, x := 0, 0

    deltas := [4][2]int{{0,1}, {1,0}, {0,-1}, {-1,0}}
    deltas_i := 0
    dy, dx := 0, 1

    _size := size*size
    for i := 1; i <= _size; i++ {
        matrix[y][x] = i

        if ! (0 <= y+dy && y+dy < size) || ! (0 <= x+dx && x+dx < size) || matrix[y+dy][x+dx] != 0 {
            deltas_i = (deltas_i+1) % 4
            dy = deltas[deltas_i][0] 
            dx = deltas[deltas_i][1]
        }
        
        y += dy
        x += dx
    }

    return matrix
}
