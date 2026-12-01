(ns pangram)

(def ^:private alphabet (set "abcdefghijklmnopqrstuvwxyz"))

(defn pangram? [phrase]
  (clojure.set/superset? (set (clojure.string/lower-case phrase)) alphabet))
