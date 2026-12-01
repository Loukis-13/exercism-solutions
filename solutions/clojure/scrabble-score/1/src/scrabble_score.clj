(ns scrabble-score)

(def score (merge
             (zipmap ["A" "E" "I" "O" "U" "L" "N" "R" "S" "T"] (repeat 10 1))
             (zipmap ["D" "G"] (repeat 2 2))
             (zipmap ["B" "C" "M" "P"] (repeat 4 3))
             (zipmap ["F" "H" "V" "W" "Y"] (repeat 5 4))
             {"K" 5}
             (zipmap ["J" "X"] (repeat 2 8))
             (zipmap ["Q" "Z"] (repeat 2 10))))

(defn score-letter [letter]
  (score (clojure.string/upper-case (str letter))))

(defn score-word [word]
  (reduce + (map score-letter word)))
