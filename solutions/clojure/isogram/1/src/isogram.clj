(ns isogram)

(defn isogram? [word]
  (->> word
    clojure.string/lower-case
    (re-seq #"[^- ]")
    frequencies
    vals
    (every? #(= 1 %)))
)
