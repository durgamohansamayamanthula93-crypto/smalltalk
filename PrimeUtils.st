"Define a class PrimeUtils"
Object subclass: #PrimeUtils
    instanceVariableNames: ''
    classVariableNames: ''
    package: 'Math-Primes'.

PrimeUtils class >> isPrime: n
    "Return true if n is prime, false otherwise"
    n < 2 ifTrue: [ ^ false ].
    2 to: (n sqrt floor) do: [:i |
        (n \\ i = 0) ifTrue: [ ^ false ] ].
    ^ true

PrimeUtils class >> primesUpTo: limit
    "Return a collection of primes up to limit"
    | primes |
    primes := OrderedCollection new.
    2 to: limit do: [:n |
        (self isPrime: n) ifTrue: [ primes add: n ] ].
    ^ primes

PrimeUtils class >> printPrimesUpTo: limit
    "Print primes up to limit on Transcript"
    Transcript show: 'Prime numbers up to ', limit printString; cr.
    (self primesUpTo: limit) do: [:p |
        Transcript show: p printString; cr ].
