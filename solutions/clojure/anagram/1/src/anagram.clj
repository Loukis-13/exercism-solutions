(ns anagram)

(require '[clojure.string :refer [lower-case]])

(defn anagrams-for [word prospect-list]
  (let [w (sort (lower-case word)), lcw (lower-case word)]
    (for [i prospect-list 
          :let [j (lower-case i)]
          :when (and (= w (sort j)) (not= j lcw))] 
      i)))
