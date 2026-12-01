use std::collections::HashSet;

pub fn anagrams_for<'a>(word: &str, possible_anagrams: &[&'a str]) -> HashSet<&'a str> {
    possible_anagrams
        .iter()
        .filter(|&&w| w.to_lowercase() != word.to_lowercase())
        .filter(|&&w| {
            let mut w = w.to_lowercase().chars().collect::<Vec<char>>();
            let mut word = word.to_lowercase().chars().collect::<Vec<char>>();
            
            w.sort();
            word.sort();

            w == word
        })
        .map(|&x| x)
        .collect()
}
