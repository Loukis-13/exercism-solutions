import java.util.List;
import java.util.ArrayList;

class Knapsack {
    int maximumValue(int maximumWeight, List<Item> items) {
        ArrayList<Item> combinations = new ArrayList<Item>();
        combinations.add(new Item(0, 0));

        int maxValue = 0;

        for (Item i : items) {
            ArrayList<Item> newCombinations = new ArrayList<Item>();
            
            for (Item c : combinations) {
                int weight = i.weight + c.weight;
                if (weight <= maximumWeight) {
                    int value = i.value + c.value;
                    if (value > maxValue) maxValue = value;
                    newCombinations.add(new Item(weight, value));
                }
            }

            combinations.addAll(newCombinations);
        }

        return maxValue;
    }
}
