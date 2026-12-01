(ns bird-watcher)

(def last-week [0 2 5 3 7 8 4])

(def today last)

(defn inc-bird [birds]
  (assoc birds (dec (count birds)) (inc (last birds)))
)

(defn day-without-birds? [birds]
  (not-every? pos? birds)
)

(defn n-days-count [birds n]
  (reduce + (subvec birds 0 n))
)

(defn busy-days [birds]
  (count (filter #(>= % 5) birds))
)

(defn odd-week? [birds]
  (every? true? (for [[i x] (map-indexed vector birds)] (= (even? i) (odd? x))))
)
