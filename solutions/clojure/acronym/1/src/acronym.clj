(ns acronym)

(require '[clojure.string :refer [upper-case split replace]])

(defn acronym
  "Converts phrase to its acronym."
  [phrase]
  (apply str 
         (map first 
              (split (upper-case (replace 
                                  phrase 
                                  #"[a-z]([A-Z])" " $1")) 
                     #" |-"))))
