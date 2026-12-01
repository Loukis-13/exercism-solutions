(ns leap)

(defn leap-year? [year]
  (zero? (rem year (if (zero? (rem year 100)) 400 4)))
)
