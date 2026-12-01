(ns minesweeper
  (:require [clojure.string :as str]))

(defn draw [minefield]
  (let [minefield (str/split-lines minefield)
        size_y (count minefield)
        size_x (count (first minefield))]
    (->>
     (for [y (range size_y)]
       (for [x (range size_x)]
        (if (= (get-in minefield [y x]) \ )
           (let [c (->> 
                     (subvec minefield (max (dec y) 0) (min (+ y 2) size_y))
                     (mapcat #(subs % (max (dec x) 0) (min (+ x 2) size_x)))
                     (reduce #(if (= %2 \*) (inc %1) %1) 0))]
             (if (zero? c) " " c))
           (get-in minefield [y x]))))
      (map str/join)
      (str/join "\n"))))
