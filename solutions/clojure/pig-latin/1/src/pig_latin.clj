(ns pig-latin
  (:require [clojure.string :refer [split join replace]]))

(defn translate [phrase]
  (join " " (for [w (split phrase #" ")]
              (cond
                (re-matches #"^([aeiou]|xr|yt)\w*$" w) (str w "ay")
                (re-matches #"^[^aeiou]*qu\w*$" w) (replace w #"^([^aeiou]*qu)(\w*)$" "$2$1ay")
                (re-matches #"^[^aeiou]+y\w*$" w) (replace w #"^([^aeiou]+)(y\w*)$" "$2$1ay")
                (re-matches #"^[^aeiou]+\w*$" w) (replace w #"^([^aeiou]+)(\w*)$" "$2$1ay")))))
