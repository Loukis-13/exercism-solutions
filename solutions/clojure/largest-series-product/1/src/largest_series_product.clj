(ns largest-series-product)

(defn largest-product [len number]
  (when (or (< (count number) len) (< len 0) (re-find #"[^0-9]" number))
    (throw (IllegalArgumentException.)))

  (if (seq number)
   (apply max (conj (map (fn [n] (apply * (map #(Character/digit % 10) n))) (partition len 1 number)) 0))
   1))
