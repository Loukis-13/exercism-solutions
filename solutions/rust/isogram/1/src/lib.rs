pub fn check(candidate: &str) -> bool {
    let mut letters_count = [0; 26];

    for i in candidate.replace("-", "").replace(" ", "").to_lowercase().chars() {
        if letters_count[i as usize - 97] == 1 {
            return false;
        }
        letters_count[i as usize - 97] = 1;
    }
    
    true
}
