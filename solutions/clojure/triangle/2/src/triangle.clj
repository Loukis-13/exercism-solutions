(ns triangle)

(defn is-valid? [a b c]
  (and (every? pos? [a b c]) 
       (> (+ a b) c) 
       (> (+ a c) b) 
       (> (+ c b) a)))

(defn equilateral? [a b c]
  (and (is-valid? a b c) (= (count #{a b c}) 1)))

(defn isosceles? [a b c]
  (and (is-valid? a b c) (< (count #{a b c}) 3)))

(defn scalene? [a b c]
  (and (is-valid? a b c) (= (count #{a b c}) 3)))
