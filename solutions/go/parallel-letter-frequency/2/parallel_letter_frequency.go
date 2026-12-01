package letter

import "sync"

// FreqMap records the frequency of each rune in a given text.
type FreqMap map[rune]int

// Frequency counts the frequency of each rune in a given text and returns this
// data as a FreqMap.
func Frequency(text string) FreqMap {
	frequencies := FreqMap{}
	for _, r := range text {
		frequencies[r]++
	}
	return frequencies
}

// ConcurrentFrequency counts the frequency of each rune in the given strings,
// by making use of concurrency.
func ConcurrentFrequency(texts []string) (frequencies FreqMap) {
    frequencies = FreqMap{}
    c := make(chan FreqMap)
    
    var wg sync.WaitGroup
    wg.Add(len(texts))

    for _, text := range texts {
        go func(text string, wg *sync.WaitGroup) {
            freqs := FreqMap{}
        	for _, r := range text {
        		freqs[r]++
        	}
        	c <- freqs
            wg.Done()
        }(text, &wg)
    }

    go func() {
        defer close(c)
        wg.Wait()
    }()

    for i := range c {
        for k, v := range i {
            frequencies[k] += v
        }
    }
    
    return
}
