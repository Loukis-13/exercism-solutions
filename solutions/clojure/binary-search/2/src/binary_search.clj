(ns binary-search)

(defn search-for [x coll]
  (loop [a 0, b (dec (count coll))]
    (let [index (quot (+ a b) 2)]
      (when (> a b) (throw (Exception. "not found")))

      (condp apply [(nth coll index) x]
        = index
        < (recur (inc index) b)
        > (recur a (dec index))))))

(defn middle [coll]
  (quot (count coll) 2))
