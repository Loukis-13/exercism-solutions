(ns binary-search)

(defn search-for [x coll]
  (when (or (< x (first coll)) (> x (last coll))) (throw (Exception. "not found")))

  (let [coll (vec coll)]
    (loop [a 0, b (count coll), y (quot (+ a b) 2)]
      (when (> a b) (throw (Exception. "not found")))

      (if (= (get coll y) x)
        y
        (if (< (get coll y) x)
          (recur (inc y) b (quot (+ (inc y) b) 2))
          (recur a (dec y) (quot (+ a (dec y)) 2)))))))

(defn middle [coll]
  (quot (count coll) 2)
)
