(ns squeaky-clean
  (:require [clojure.string :as str]))

(defn clean
  "Replace any spaces with underscores. This also applies to leading and trailing spaces."
  [s]
  (-> s
    (clojure.string/replace " " "_")
    (clojure.string/replace #"[\u0000-\u001F\u007F-\u009F]" "CTRL")
    (clojure.string/replace #"-(.)" #(clojure.string/upper-case (second %)))
    (clojure.string/replace #"[\d😀]" "")
    (clojure.string/replace #"[α-ω]" "")))
