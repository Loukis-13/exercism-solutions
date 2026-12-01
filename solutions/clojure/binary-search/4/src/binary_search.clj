(ns binary-search)

(defn middle [coll]
  (quot (count coll) 2))

(defn search-for [x coll]
  (loop [a 0, b (dec (count coll))]
    (when (> a b) (throw (Exception. "not found")))
    (let [index (quot (+ a b) 2)]
      (condp apply [(nth coll index) x]
        = index
        < (recur (inc index) b)
        > (recur a (dec index))))))
