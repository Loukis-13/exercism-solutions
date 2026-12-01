(ns binary-search)

(defn middle [coll]
  (quot (count coll) 2))

(defn search-for [x coll]
  (when (empty? coll) (throw (Exception. "not found")))
  (let [index (middle coll)]
    (condp apply [(nth coll index) x]
      = index
      < (+ (search-for x (subvec coll (inc index))) (inc index))
      > (search-for x (subvec coll 0 index)))))
