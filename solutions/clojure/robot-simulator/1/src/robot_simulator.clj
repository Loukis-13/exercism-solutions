(ns robot-simulator)

(def right {:north :east, :east :south, :south :west, :west :north})

(def left  {:north :west, :east :north, :south :east, :west :south})

(defn robot [coordinates bearing]
  {:coordinates coordinates, :bearing bearing})

(defn move [coord bearing]
  (condp = bearing
    :north (assoc-in coord [:y] (inc (:y coord)))
    :east  (assoc-in coord [:x] (inc (:x coord)))
    :south (assoc-in coord [:y] (dec (:y coord)))
    :west  (assoc-in coord [:x] (dec (:x coord)))))

(defn turn-right [bearing] (bearing right))

(defn turn-left [bearing] (bearing left))

(defn simulate [commands robot]
  (loop [cmd commands 
         coord (:coordinates robot)
         bearing (:bearing robot)]
     (condp = (first cmd)
       \A (recur (rest cmd), (move coord bearing), bearing)
       \R (recur (rest cmd), coord, (turn-right bearing))
       \L (recur (rest cmd), coord, (turn-left bearing))
       {:coordinates coord, :bearing bearing})))
