pub fn spiral_matrix(size: usize) -> Vec<Vec<u32>> {
    let mut matrix = vec![vec![0; size as usize]; size as usize];
    let (mut row, mut col) = (0i32, 0i32);
	let (mut dr, mut dc) = (0i32, 1i32);
    
	for i in 1..=size*size {
		matrix[row as usize][col as usize] = i as u32;
		if row+dr < 0 || size as i32 <= row+dr ||
            col+dc < 0 || size as i32 <= col+dc ||
            matrix[(row+dr) as usize][(col+dc) as usize] != 0 {
			(dr, dc) = (dc, -dr);
		}
		(row, col) = (row+dr, col+dc);
	}

    matrix
}
