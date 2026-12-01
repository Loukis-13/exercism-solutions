(ns isbn-verifier)

(defn isbn? [isbn]
  (if (re-matches #"\d-?\d{3}-?\d{5}-?[\dX]" isbn)
    (->> isbn
         (re-seq #"\d|X$")
         (map #(if (= % "X") "10" %))
         reverse
         (map-indexed #(* (Integer/parseInt %2 10) (inc %1)))
         (reduce +)
         (#(mod % 11))
         (= 0))
    false))
