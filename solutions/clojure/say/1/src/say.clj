(ns say)

(def number_name
  (let [ones ["one" "two" "three" "four" "five" "six" "seven" "eight" "nine"]
        ten ["ten" "eleven" "twelve" "thirteen" "fourteen" "fifteen" "sixteen" "seventeen" "eighteen" "nineteen"]
        tens ["twenty" "thirty" "forty" "fifty" "sixty" "seventy" "eighty" "ninty"]
        tents (for [i tens, j (cons nil ones)] (str i (when (some? j) "-") j))
        hundreds (for [i ones, j (concat [nil] ones ten tents)] (str i " hundred" (when (some? j) " ") j))]
    (vec (flatten
          (concat [nil]
                  ones
                  ten
                  tents
                  hundreds)))))

(defn number [num]
  (when (or (< num 0) (> num 999999999999))
    (throw (ex-info "IllegalArgumentException")))
  (get number_name num)
  (if (= num 0) "zero"
      (clojure.string/trim
       (str (when (>= num 1e9)
              (str (get number_name (int (mod (/ num 1e9) 1e3))) " billion "))
            (when (>= (mod num 1e9) 1e6)
              (str (get number_name (int (mod (/ num 1e6) 1e3))) " million "))
            (when (>= (mod num 1e6) 1e3)
              (str (get number_name (int (mod (/ num 1e3) 1e3))) " thousand "))
            (case (> (mod num 1e3) 0)
              (get number_name (int (mod num 1e3))))))))

(defn number [num]
  (when (or (< num 0) (> num 999999999999)) 
    (throw (ex-info "IllegalArgumentException")))
  (get number_name num)
  (if (= num 0) "zero"
  (clojure.string/trim (str (when (>= num 1e9)
         (str (get number_name (int (mod (/ num 1e9) 1e3))) " billion "))
       (when (>= (mod num 1e9) 1e6)
         (str (get number_name (int (mod (/ num 1e6) 1e3))) " million "))
       (when (>= (mod num 1e6) 1e3)
         (str (get number_name (int (mod (/ num 1e3) 1e3))) " thousand "))
       (case (> (mod num 1e3) 0)
         (get number_name (int (mod num 1e3))))
       ))))