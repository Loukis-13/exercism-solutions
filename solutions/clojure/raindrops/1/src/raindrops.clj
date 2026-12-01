(ns raindrops)

(defn convert [n]
  (let [x (str (if (zero? (mod n 3)) "Pling" "")
               (if (zero? (mod n 5)) "Plang" "")
               (if (zero? (mod n 7)) "Plong" ""))]
    (if (clojure.string/blank? x) (str n) x))
)
