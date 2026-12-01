(ns coordinate-transformation)

(defn translate2d 
  "Returns a function making use of a closure to
   perform a repeatable 2d translation of a coordinate pair."
  [dx dy]
  (let [dx (atom dx)
        dy (atom dy)]
    (fn [x y]
      (swap! dx + x)
      (swap! dy + y)
      [@dx @dy])))

(defn scale2d 
  "Returns a function making use of a closure to
   perform a repeatable 2d scale of a coordinate pair."
  [sx sy]
  (let [sx (atom sx)
        sy (atom sy)]
    (fn [x y]
      (swap! sx * x)
      (swap! sy * y)
      [@sx @sy])))

(defn compose-transform
  "Create a composition function that returns a function that 
   combines two functions to perform a repeatable transformation."
  [f y]
  (fn [u k]
    (let [[o u] (f u k)]
      (y o u))))

(defn memoize-transform
  "Returns a function that memoizes the last result.
   If the arguments are the same as the last call,
   the memoized result is returned."
  [f]
  (let [results (atom {})]
    (fn [x y]
      (or (get @results [x y])
          (let [res (f x y)]
            (reset! results {[x y] res})
            res)))))
