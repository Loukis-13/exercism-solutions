(ns collatz-conjecture)

(defn collatz [num]
  (when (< num 1) (throw (IllegalArgumentException.)))
  (->> num
       (iterate #(if (even? %) (quot % 2) (inc (* % 3))))
       (take-while #(> % 1))
       count))
