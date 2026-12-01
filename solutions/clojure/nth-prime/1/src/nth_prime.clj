(ns nth-prime)

(defn nth-prime 
  "Returns the prime number in the nth position."
  [n]
  (when (= n 0) (throw (ex-info "IllegalArgumentException")))
  (last (loop [i 3, x [2]]
    (if (< (count x) n)
      (recur (+ i 2)
             (if (not-any? zero? (map #(rem i %) x)) (conj x i) x))
      x))))