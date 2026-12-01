(ns gigasecond)

(defn from [year month day]
  (let [t (.plusSeconds
           (java.time.LocalDateTime/of year month day 0 0)
           1000000000)]
    [(.getYear t) (.getMonthValue t) (.getDayOfMonth t)]))
