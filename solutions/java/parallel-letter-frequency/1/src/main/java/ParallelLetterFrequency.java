import java.util.Map;
import java.util.*;
import java.util.stream.*;
import java.util.function.Function;
import java.util.concurrent.ConcurrentHashMap;

class ParallelLetterFrequency {
    private String text;

    ParallelLetterFrequency(String[] texts) {
        this.text = Arrays
                .stream(texts)
                .collect(Collectors.joining());
    }

    Map<Character, Integer> countLetters() {
        return text
                .codePoints()
                .parallel()
                .map(Character::toLowerCase)
                .filter(Character::isLetter)
                .mapToObj(c -> (char) c)
                .collect(Collectors.toMap(
                        Function.identity(),
                        v -> 1,
                        Integer::sum,
                        ConcurrentHashMap::new));
    }
}
