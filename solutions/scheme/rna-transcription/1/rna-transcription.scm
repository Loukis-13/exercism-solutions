(import (rnrs))

(define (dna->rna dna)
  (list->string
    (map (lambda (c)
           (case c
                 ((#\G) #\C)
                 ((#\C) #\G)
                 ((#\T) #\A)
                 ((#\A) #\U)
                 (else c)))
         (string->list dna))))
