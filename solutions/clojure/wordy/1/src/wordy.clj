(ns wordy
  (:require [clojure.string :as s]))

(def regex #"(-?\d+) (plus|minus|multiplied by|divided by) (-?\d+)")

(defn calc [[_ a b c]]
  (apply
    (case b
      "plus" +
      "minus" -
      "multiplied by" *
      "divided by" quot)
    [(Integer/parseInt a) (Integer/parseInt c)]))

(defn evaluate [expr]
  (when (not (re-find regex expr))
    (throw (IllegalArgumentException.)))

  (loop [e (s/replace expr #"^What is |\?$" ""), x nil]
    (if (re-find regex e)
      (let [y (calc (re-find regex e))]
        (recur (s/replace e regex (str y)) y))
      x)))
