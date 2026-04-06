; 6.1 Why is (NTH 4 '(A B C)) equal to NIL?
; Answer: The second parameter to NTH is a proper list of 3 CONS cells ending with a NIL, and both CAR and CDR of NIL are also NIL.

; 6.2 What is the value of (NTH 3 '(A B C . D)), and why?
; Answer: It produces an error because third CDR returns a symbol D, rather than a cons cell, for which then CAR returns an error.

; 6.3 What is the value of (LAST '(ROSEBUD))?
; Answer: The value is (ROSEBUD), because the last cons cell of a one element list is the whole list.

; 6.4 What is the value of (LAST '((A B C))), and why?
; Answer: The value is ((A B C)), because the parameter was a list of a list of 3 elements and thus it returned the last cell of the top level list.

; 6.5 Write an expression to set the global variable LINE to the list (ROSES ARE RED). Then write down what each of the following expressions evaluates to:
; Answer:
(setf LINE '(ROSES ARE RED))
(reverse line) ; -> (RED ARE ROSES)
(first (last line)) ; -> RED
(nth 1 line) ; -> ARE
(reverse (reverse line)) ; -> (ROSES ARE RED)
(append LINE (list (first line))) ; -> (ROSES ARE RED ROSES)
(append (last line) line) ; -> (RED ROSES ARE RED)
(list (first line) (last line)) ; -> (ROSES (RED))
(cons (last line) line) ; -> ((RED) ROSES ARE RED)
(remove 'ARE line) ; -> (ROSES RED)
(append LINE '(VIOLETS ARE BLUE)) ; -> (ROSES ARE RED VIOLETS ARE BLUE)

; 6.6 Use the LAST function to write a function called LAST-ELEMENT that returns the last element of a list instead of the last cons cell. Write another version of LAST-ELEMENT using REVERSE instead of LAST. Write another version using NTH and LENGTH.
; Answer:
(defun LAST-ELEMENT-A (x)
  (first (last x)))

(defun LAST-ELEMENT-B (x)
  (first (reverse x)))

(defun LAST-ELEMENT-C (x)
  (nth (- (length x) 1) x))

; 6.7 Use REVERSE to write a NEXT-TO-LAST function that returns the next-to-last element of a list. Write another version using NTH.
; Answer:
(defun NEXT-TO-LAST-A (x)
  (cadr (reverse x)))

(defun NEXT-TO-LAST-B (x)
  (nth (- (length x) 2) x))

; 6.8 Write a function MY-BUTLAST that returns a list with the last element removed. (MY-BUTLAST '(ROSES ARE RED)) should return the list (ROSES ARE). (MY-BUTLAST '(G A G A)) should return (G A G).
; Answer:
(defun MY-BUTLAST (x)
  (reverse (cdr (reverse x))))

; 6.9  What primitive function does the following reduce to? (defun mystery (x) (first (last (reverse x))))
; Answer: CAR

; 6.10 A palindrome is a sequence that reads the same forwards and backwards. The list (A B C D C B A) is a palindrome; (A B C A B C) is not. Write a function PALINDROMEP that returns T if its input is a palindrome.
; Answer:
(defun PALINDROMEP (x)
  (equal x (reverse x)))

; 6.11 Write a function MAKE-PALINDROME that makes a palindrome out of a list, for example, given (YOU AND ME) as input it should return (YOU AND ME ME AND YOU).
; Answer:
(defun MAKE-PALINDROME (x)
  (append x (reverse x)))

; 6.12 Does MEMBER have to copy its input to produce its results? Explain your reasoning.
; Answer: No, it does not have to copy its input because all it needs to do is to iterate over the input list until one element matches what is being searched for, and return that element's cons cell, which doubles as a sublist of input list with starting element being the searched element. Or NIL if the element is not found.

; 6.13 What is the result of intersecting a set with NIL?
; Answer: NIL, because there is nothing to match to.

; 6.14 What is the result of intersecting a set with itself?
; Answer: A shallow copy of the input set.

; 6.15 We can use MEMBER to write a predicate that returns a true value if a sentence contains the word "the".
; (defun contains-the-p (sent) (member 'the sent))
; Suppose we instead want a predicate CONTAINS-ARTICLE-P that returns a true value if a sentence contains any article, such as "the", "a", or "an". Write a version of this predicate using INTERSECTION. Write another version using MEMBER and OR. Could you solve this problem with AND instead of OR?
; Answer:
(defun CONTAINS-ARTICLE-P-A (x)
  (intersection '(the a an) x))

(defun CONTAINS-ARTICLE-P-B (x)
  (or (member 'the x)
      (member 'a x)
      (member 'an x)))

(defun CONTAINS-ARTICLE-P-C (x)
  (not (and (not (member 'the x))
            (not (member 'a x))
            (not (member 'an x)))))

; 6.16 What is the union of a set with NIL?
; Answer: The input set, because we take the input set and then add nothing to it (NIL).

; 6.17 What is the union of a set with itself?
; Answer: The input set, because a set cannot contain duplicated elements.

; 6.18 Write a function ADD-VOWELS that takes a set of letters as input and adds the vowels (A E I O U) to the set. For example, calling ADD-VOWELS on the set (X A E Z) should produce the set (X A E Z I O U), except that the exact order of the elements in the result is unimportant.
; Answer:
(defun ADD-VOWELS (x)
  (union x '(A E I O U)))

; 6.19 What are the results of using NIL as an input to SET-DIFFERENCE?
; Answer: The result is the other input because depending on whether NIL is passed as the first or second parameter, we either remove from nothing or we remove nothing. In either way, the result is the other set, or NIL if both inputs were NIL.

; 6.20 Which of its two inputs does SET-DIFFERENCE need to copy? Which input never needs to be copied? Explain your reasoning.
; Answer: It needs to partially copy only the first input, since the second input contains elements we want to remove from the first one so none of the elements from the second input must be in the result set.

; 6.21 If set x is a subset of set y, then subtracting y from x should leave the empty set. Write MY-SUBSETP, a version of the SUBSETP predicate that returrns T if its first input is a subset of its second input.
; Answer:
(defun MY-SUBSETP (x y)
  (not (set-difference x y)))

; 6.22 Suppose the global variable A is bound to the list (SOAP WATER). What will be the result of each of the following expressions?
(setf A '(SOAP WATER))
(union a '(no soap radio)) ; -> (RADIO NO SOAP WATER)
(intersection a (reverse a)) ; -> (WATER SOAP)
(set-difference a '(stop for water)) ; -> (SOAP)
(set-difference a a) ; -> NIL
(member 'soap a) ; -> (SOAP WATER)
(member 'water a) ; -> (WATER)
(member 'washcloth a) ; -> NIL

; 6.23 The cardinality of a set is the number of elements it contains. What Lisp primitive determines the cardinality of a set?
; Answer: (LENGTH)

; 6.24 Sets are said to be equal if they contain exactly the same elements. Order does not matter in a set, so the sets (RED BLUE GREEN) and (GREEN BLUE RED) are considered equal. However, the EQUAL predicate does not consider them equal, because it treats them as lists, not as sets. Write a SET-EQUAL predicate that returns T if two things are equal as sets. (Hint: If two sets are equal, then each is a subset of the other.)
(defun SET-EQUAL (x y)
  (AND (SUBSETP x y)
       (SUBSETP y x)))

; 6.25 A set X is a proper subset of a set Y if X is a subset of Y but not equal to Y. Thus, (A C) is a proper subset of (C A B). (A B C) is a subset of (C A B), but not a proper subset of it. Write the PROPER-SUBSETP predicate, which returns T if its first input is a proper subset of its second input.

(defun PROPER-SUBSETP (x y)
  (and (subsetp x y)
       (not (subsetp y x))))

; 6.26 We are going to write a program that compares the descriptions of two objects and tells how many features they have in common. The descriptions will be represented as a list of features, with the symbol -VS- separating the first object from the second. Thus, when given a list like (large red shiny cube -vs- small shiny red four-sided pyramid) the program will respond with (2 COMMON FEATURES). We will compose this program from several small functions that you will write and test one at a time.
; a. Write a function RIGHT-SIDE that returns all the features to the right of the -VS- symbol. RIGHT-SIDE of the list shown above should return (SMALL SHINY RED FOUR-SIDED PYRAMID). Hint: remember that the MEMBER function returns the entire sublist starting with the item for which you are searching. Test your function to make sure it works correctly.
; b. Write a function LEFT-SIDE that returns all the features to the left of the -VS-. You can’t use the MEMBER trick directly for this one, but you can use it if you do something to the list first.
; c. Write a function COUNT-COMMON that returns the number of features the left and right sides of the input have in common.
; d. Write the main function, COMPARE, that takes a list of features describing two objects, with a -VS- between them, and reports the number of features they have in common. COMPARE should return a list of form (n COMMON FEATURES).
; e. Try the expression (compare ’(small red metal cube -vs- red plastic small cube)). You should get (3 COMMON FEATURES) as the result
(defun RIGHT-SIDE (x)
  (cdr (member '-VS- x)))
(defun LEFT-SIDE (x)
  (reverse (cdr (member '-VS- (reverse x)))))
(defun COUNT-COMMON (x y)
  (length (intersection x y)))
(defun COMPARE (x)
  (list (count-common (left-side x) (right-side x)) 'COMMON 'FEATURES))

; 6.27 Should ASSOC be considered a predicate even though it never returns T?
; Answer: It can be considered a predicate, because it returns NIL if the key does not exists, or a true value if a key holds a value. This is similar to the MEMBER function, but for association lists.

; 6.28 Set the global variable PRODUCE to this list: ((apple . fruit) (celery . veggie) (banana . fruit) (lettuce . veggie)). Now write down the results of the following expressions:
; Answer:
(setf produce '((apple . fruit)
                (celery . veggie)
                (banana . fruit)
                (lettuce . veggie)))
(assoc 'banana produce) ; -> (BANANA . FRUIT)
(rassoc 'fruit produce) ; -> (APPLE . FRUIT)
(assoc 'lettuce produce) ; -> (LETTUCE . VEGGIE)
(rassoc 'veggie produce) ; -> (CELERY . VEGGIE)

; 6.29 What Lisp primitive returns the number of entries in a table?
; Answer: LENGTH.

; 6.30 Make a table called BOOKS of five books and their authors. The first entry might be (WAR-AND-PEACE LEO-TOLSTOY).
; Answer:
(setf BOOKS '((WAR-AND-PEACE . LEO-TOLSTOY)
              (THE-ART-OF-WAR . SUN-TZU)
              (THE-PRAGMATIC-PROGRAMMER . ANDREW-HUNT)
              (COMMON-LISP . DAVID-TOURETZKY)
              (RAISE-A-GENIUS . LASZLO-POLGAR)))

; 6.31 Write a function WHO-WROTE that takes the name of a book as input and returns the book's author.
; Answer:
(defun WHO-WROTE (book)
  (cdr (assoc book books)))

; 6.32 Suppose we do  (SETF BOOKS (REVERSE BOOKS)), which reverses the order in which the five books appear in the table. What will the WHO-WROTE function do now?
; Answer: It will continue to work the exact same way (providede there were no duplicate keys in the table), because REVERSE changed the order of entries in the table, but the entries are still the same (BOOK-TITLE BOOK-AUTHOR)

; 6.33 Suppose we wanted a WHAT-WROTE function that took an author's name as input and returned the title of one of his or her books. Could we create such a function using ASSOC and the current table? If not, how would the table have to be different?
; Answer: No, to write that function for the current table we would need to use RASSOC instead. For that function to use ASSOC the table entries would need to be reversed internally, i.e. ((TITLE . AUTHOR)) to become ((AUTHOR . TITLE)).

; 6.34 Here is a table of states and some of their cities, stored in the global variable ATLAS: ((pennsylvania pittsburgh) (new-jersey newark) (pennsylvania johnstown) (ohio columbus) (new-jersey princeton) (new-jersey trenton)). Suppose we wanted to find al the cities a given state contains. ASSOC returns only the first entry with a matching key, not all such entries, so for this table ASSOC cannot solve our problem. Redesign the table so that ASSOC can be used successfully.
; Answer: Instead of having entries in the form of (STATE CITY) we could make (STATE (LIST OF CITIES)), then we could use ASSOC to find all the cities in a given state, i.e.:
(setf ATLAS '((pennsylvania (pittsburgh johnstown))
              (new-jersey (newark princeton trenton))
              (ohio (columbus))))

; 6.35 In this problem we will simulate the behavior of a very simple-minded creature, Nerdus Americanis (also known as Computerus Hackerus). This creature has only five states: Sleeping, Eating, Waiting-for-a-Computer, Programming, and Debugging. Its behavior is cyclic: After it sleeps it always eats, after it eats it always waits for a computer, and so on, until after debugging it goes back to sleep for a while.
; a. What type of data structure would be useful for representing the connection between a state and its successor? Write such a data structure for the five-state cycle given above, and store it in a global variable called NERD-STATES.
; b. Write a function NERDUS that takes the name of a state as input and uses the data structure you designed to determine the next state the creature will be in. (NERDUS 'SLEEPING) should return EATING, for example. (NERDUS 'DEBUGGING) should return SLEEPING.
; c. What is the result of (NERDUS 'PLAYING-GUITAR)?
; d. When Nerdus Americanis ingests too many stimulants (caffeine overdose), it stops sleeping. After finishing Debugging, it immediately goes on to state Eating. Write a function SLEEPLESS-NERD that works just like NERDUS except it never sleeps. Your function should refer to the global variable NERD-STATES, as NERDUS does.
; e. Exposing Nerdus Americanis to extreme amounts of chemical stimulants produces pathological behavior. Instead of an orderly advance to its next state, the creature advances two states. For example, it goes from Eating directly to Programming, and from there to Sleeping. Write a function NERD-ON-CAFFEINE that exhibits this unusual pathology. Your function should use the same table as NERDUS.
; f. If a Nerd on caffeine is currently programming, how many states will it have to go through before it is debugging?
; Answer:
(setf NERD-STATES '((sleeping . eating)
                    (eating . waiting-for-a-computer)
                    (waiting-for-a-computer . programming)
                    (programming . debugging)
                    (debugging . sleeping)))
(defun NERDUS (state)
  (cdr (assoc state NERD-STATES)))
(NERDUS 'PLAYING-GUITAR) ; -> NIL
(defun SLEEPLESS-NERD (state)
  (let ((new-state (NERDUS state)))
       (cond ((equal 'sleeping new-state) (SLEEPLESS-NERD new-state))
             (t new-state))))
(defun NERD-ON-CAFFEINE (state)
  (NERDUS (NERDUS state)))
; NERD-ON-CAFFEINE will go through three cycles: PROGRAMMING -> SLEEPING -> WAITING-FOR-A-COMPUTER -> DEBUGGING

; 6.36 Write a function to swap the first and last elements of any list. (SWAP-FIRST-LAST '(YOU CANT BUY LOVE)) should return (LOVE CANT BUY YOU).
; Answer:
(defun SWAP-FIRST-LAST (x)
  (let* ((first-element (first x))
         (last-element (last x))
         (middle (cdr (reverse (cdr (reverse x))))))
    (append last-element middle (list first-element))))

; 6.37 ROTATE-LEFT and ROTATE-RIGHT are functions that rotate the elements of a list. (ROTATE-LEFT '(A B C D E)) returns (B C D E A), whereas ROTATE-RIGHT returns (E A B C D). Write these functions.
; Answer:
(defun ROTATE-LEFT (x)
  (append (rest x) (list (first x))))
(defun ROTATE-RIGHT (x)
  (append (last x) (reverse (rest (reverse x)))))

; 6.38 Give an example of two sets X and Y such that (SET-DIFFERENCE X Y) equals (SET-DIFFERENCE Y X). Also give an example in which the set differences are not equal.
; Answer: Any two identical sets will yield same results of SET-DIFFERENCE regardless of input order. ANy two non-identical sets will yield different results depending on order of inputs.

; 6.39 Recall the unary arithmetic system developed in the advanced topics section of Chapter 2. What list function performas unary addition?
; Answer: APPEND.

; 6.40 Show how to transform the list (A B C D) into a table so that the ASSOC function using the table gives the same result as MEMBER using the list.
; Answer: The list would need to be turned into a table with every next element being a result of CDR on the previous element, where the first element is the list, i.e. ((A B C D) (B C D) (C D) (D))

; 6.41 If the table of rooms is already stored on the computer for you, load the file containing it. If not, you will have to type the table in as it appears in Figure 6-3. If you like, try (SDRAW ROOMS) or (SCRAWL ROOMS) to view the table as a cons cell structure.
; a. Write a function CHOICES that takes the name of a room as input and returns the table of permissible directions Robbie may take from that room. For example, (CHOICES 'PANTRY) should return the list ((NORTH KITCHEN) (WEST DINING-ROOM)). Test your function to make sure it returns the correct result.
; b. Write a function LOOK that takes two inputs, a direction and a room, and tells where Robbie would end up if he moved in that direction from that room. For example, (LOOK ’NORTH 'PANTRY) should return KITCHEN. (LOOK 'WEST 'PANTRY) should return DINING-ROOM. (LOOK 'SOUTH 'PANTRY) should return NIL. Hint: The CHOICES function will be a useful building block.
; c. We will use the global variable LOC to hold Robbie's location. Type in an expression to set his location to be the pantry. The following function should be used whenever you want to change his location. (defun set-robbie-location (place) "Moves Robbie to PLACE by setting the variable LOC." (setf loc place))
; d. Write a function HOW-MANY-CHOICES that tells how many choices Robbie has for where to move to next. Your function should refer to the global variable LOC to find his current location. If he is in the pantry, (HOW-MANY-CHOICES) should return 2.
; e. Write a predicate UPSTAIRSP that returns T if its input is an upstairs location. (The library and the upstairs bedroom are the only two locations upstairs.) Write a predicate ONSTAIRSP that returns T if its input is either FRONT-STAIRS or BACK-STAIRS.
; f. Where's Robbie? Write a function of no inputs called WHERE that tells where Robbie is. If he is in the library, (WHERE) should say (ROBBIE IS UPSTAIRS IN THE LIBRARY). If he is in the kitchen, it should say (ROBBIE IS DOWNSTAIRS IN THE KITCHEN). If he is on the front stairs, it should say (ROBBIE IS ON THE FRONT-STAIRS).
; g. Write a function MOVE that takes one input, a direction, and moves Robbie in that direction. MOVE should make use of the LOOK function you wrote previously, and should call SET-ROBBIE-LOCATION to move him. If Robbie can't move in the specified direction an appropriate message should be returned. For example, if Robbie is in the pantry, (MOVE 'SOUTH) should return something like (OUCH! ROBBIE HIT A WALL). (MOVE 'NORTH) should change Robbie's location and return (ROBBIE IS DOWNSTAIRS IN THE KITCHEN).
; h. Starting from the pantry, take Robbie to the library via the back stairs. Then take him to the kitchen, but do not lead him through the downstairs bedroom on the way.
; Answer:
(setf ROOMS
      '((living-room (north front-stairs) (south dining-room) (east kitchen))
        (upstairs-bedroom (west library) (south front-stairs))
        (dining-room (north living-room) (east pantry) (west downstairs-bedroom))
        (kitchen (west living-room) (south pantry))
        (pantry (north kitchen) (west dining-room))
        (downstairs-bedroom (north back-stairs) (east dining-room))
        (back-stairs (south downstairs-bedroom) (north library))
        (front-stairs (north upstairs-bedroom) (south living-room))
        (library (east upstairs-bedroom) (south back-stairs))))
(defun CHOICES (room)
  (cdr (assoc room rooms)))
(defun LOOK (direction room)
  (cdr (assoc direction (choices room))))
(defun set-robbie-location (place)
  "Moves Robbie to PLACE by setting the variable LOC."
  (setf loc place))
(set-robbie-location 'pantry)
(defun HOW-MANY-CHOICES ()
  (length (choices loc)))
(defun UPSTAIRSP (location)
  (or (equal location 'library)
      (equal location 'upstair-bedroom)))
(defun ONSTAIRSP (location)
  (or (equal location 'front-stairs)
      (equal location 'back-stairs location)))
(defun WHERE ()
  (append '(ROBBIE IS)
         (cond ((ONSTAIRSP loc) '(ON THE))
               ((UPSTAIRSP loc) '(UPSTAIRS IN THE))
               (t               '(DOWNSTAIRS IN THE)))
         (list loc)))
(defun MOVE (direction)
  (let ((next-location (look direction loc)))
        (if next-location
            (set-robbie-location next-location)
            '(OUCH! ROBBIE HIT A WALL))))

; 6.42 Write a function called ROYAL-WE that changes every occurence of the symbol I in a list to the symbol WE. Calling this function on the list (IF I LEARN LISP I WILL BE PLEASED) should return the list (IF WE LEARN LISP WE WILL BE PLEASED).
; Answer:
(defun ROYAL-WE (x)
  (subst 'we 'i x))
