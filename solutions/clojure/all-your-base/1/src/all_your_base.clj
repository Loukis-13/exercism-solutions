(ns all-your-base)

(defn convert [base number to]
  (when (and (> base 1) (> to 1) (every? #(< -1 % base) number))
    (->> number
         reverse
         (map-indexed #(int (* %2 (Math/pow base %1))))
         (apply +)
         (iterate #(quot % to))
         (take-while #(> % 0))
         (map #(rem % to))
         reverse
         (#(if (and (not-empty number) (empty? %)) '(0) %)))))
