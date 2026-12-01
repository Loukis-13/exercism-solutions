(ns difference-of-squares)

(defn sum-of-squares [n]
  (reduce + (map #(* % %) (range (inc n)))))

(defn square-of-sum [n]
  (int (Math/pow (reduce + (range (inc n))) 2)))

(defn difference [n]
  (abs (- (sum-of-squares n) (square-of-sum n))))
