/* ================================
   EXTENDED FAMILY RELATIONSHIPS
   Multi-Generational Database
   ================================ */


/* ================================
   BASIC FAMILY FACTS - GENERATION 1
   ================================ */

% Generation 1: Great-grandparents
parent(henry, john).
parent(henry, robert).
parent(margaret, john).
parent(margaret, robert).

parent(william, susan).
parent(elizabeth, susan).
parent(thomas, paul).
parent(catherine, paul).

parent(charles, linda).
parent(anne, linda).


/* ================================
   GENERATION 2 - Original Facts
   ================================ */

% Parent relationships - Generation 2 to 3
parent(john, mary).
parent(john, david).
parent(susan, mary).
parent(susan, david).

parent(mary, anna).
parent(mary, tom).
parent(paul, anna).
parent(paul, tom).

parent(david, lisa).
parent(david, james).
parent(linda, lisa).
parent(linda, james).

% Additional couples and children
parent(robert, michael).
parent(robert, patricia).
parent(margaret, michael).
parent(margaret, patricia).

parent(michael, sarah).
parent(michael, christopher).

parent(patricia, kevin).
parent(patricia, jennifer).

parent(christopher, amanda).
parent(christopher, daniel).

parent(anna, william_jr).
parent(anna, elizabeth_jr).

parent(tom, charles_jr).
parent(tom, margaret_jr).

parent(lisa, robert_jr).
parent(lisa, susan_jr).


/* ================================
   GENERATION 4 - Extended Family
   ================================ */

parent(sarah, olivia).
parent(sarah, noah).

parent(kevin, emma).
parent(kevin, ethan).

parent(jennifer, sophie).
parent(jennifer, lucas).

parent(william_jr, alice).
parent(william_jr, benjamin).

parent(charles_jr, grace).
parent(charles_jr, jacob).


/* ================================
   GENDER FACTS - EXTENDED
   ================================ */

% Male - Generation 1
male(henry).
male(william).
male(thomas).
male(charles).

% Male - Generation 2
male(john).
male(robert).
male(paul).
male(david).

% Male - Generation 3
male(tom).
male(james).
male(michael).
male(christopher).
male(william_jr).
male(charles_jr).

% Male - Generation 4
male(noah).
male(ethan).
male(lucas).
male(benjamin).
male(jacob).
male(daniel).

% Female - Generation 1
female(margaret).
female(elizabeth).
female(catherine).
female(anne).

% Female - Generation 2
female(susan).
female(mary).
female(linda).
female(patricia).

% Female - Generation 3
female(anna).
female(lisa).
female(sarah).
female(jennifer).
female(elizabeth_jr).
female(margaret_jr).
female(susan_jr).

% Female - Generation 4
female(olivia).
female(emma).
female(sophie).
female(alice).
female(grace).
female(amanda).


/* ================================
   SPOUSE/MARRIAGE FACTS
   ================================ */

spouse(john, susan).
spouse(susan, john).

spouse(paul, mary).
spouse(mary, paul).

spouse(david, linda).
spouse(linda, david).

spouse(michael, sarah).
spouse(sarah, michael).

spouse(christopher, patricia).
spouse(patricia, christopher).

spouse(william_jr, elizabeth_jr).
spouse(elizabeth_jr, william_jr).

spouse(charles_jr, margaret_jr).
spouse(margaret_jr, charles_jr).

spouse(tom, susan_jr).
spouse(susan_jr, tom).

spouse(robert, michael).
spouse(michael, robert).

spouse(kevin, jennifer).
spouse(jennifer, kevin).


/* ================================
   DERIVED RELATIONSHIPS (RULES)
   ================================ */

% ---- Child Rule (inverse of parent) ----
child(X, Y) :-
    parent(Y, X).


% ---- Grandparent Rule ----
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).


% ---- Great-Grandparent Rule ----
great_grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, W),
    parent(W, Y).


% ---- Great-Great-Grandparent Rule ----
great_great_grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, W),
    parent(W, V),
    parent(V, Y).


% ---- Grandchild Rule ----
grandchild(X, Y) :-
    grandparent(Y, X).


% ---- Great-Grandchild Rule ----
great_grandchild(X, Y) :-
    great_grandparent(Y, X).


% ---- Ancestor Rule (recursive) ----
ancestor(X, Y) :-
    parent(X, Y).
ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).


% ---- Descendant Rule (recursive) ----
descendant(X, Y) :-
    parent(Y, X).
descendant(X, Y) :-
    parent(Y, Z),
    descendant(X, Z).


% ---- Sibling Rule ----
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.


% ---- Full Sibling (same both parents) ----
full_sibling(X, Y) :-
    parent(P1, X),
    parent(P2, X),
    parent(P1, Y),
    parent(P2, Y),
    P1 \= P2,
    X \= Y.


% ---- Half Sibling (shared one parent) ----
half_sibling(X, Y) :-
    sibling(X, Y),
    \+ full_sibling(X, Y).


% ---- Aunt/Uncle Rule ----
aunt(X, Y) :-
    female(X),
    parent(Z, Y),
    sibling(X, Z).

uncle(X, Y) :-
    male(X),
    parent(Z, Y),
    sibling(X, Z).


% ---- Niece/Nephew Rule ----
niece(X, Y) :-
    female(X),
    parent(Z, X),
    sibling(Y, Z).

nephew(X, Y) :-
    male(X),
    parent(Z, X),
    sibling(Y, Z).


% ---- Cousin Rule ----
cousin(X, Y) :-
    parent(A, X),
    parent(B, Y),
    sibling(A, B).


% ---- First Cousin Once Removed (parent's cousin) ----
first_cousin_once_removed(X, Y) :-
    parent(Z, X),
    cousin(Z, Y).


% ---- First Cousin Twice Removed ----
first_cousin_twice_removed(X, Y) :-
    parent(Z, X),
    first_cousin_once_removed(Z, Y).


% ---- Brother/Sister Rule ----
brother(X, Y) :-
    male(X),
    sibling(X, Y).

sister(X, Y) :-
    female(X),
    sibling(X, Y).


% ---- Son/Daughter Rule ----
son(X, Y) :-
    male(X),
    parent(Y, X).

daughter(X, Y) :-
    female(X),
    parent(Y, X).


% ---- Mother/Father Rule ----
mother(X, Y) :-
    female(X),
    parent(X, Y).

father(X, Y) :-
    male(X),
    parent(X, Y).


% ---- Grandfather/Grandmother Rule ----
grandfather(X, Y) :-
    male(X),
    grandparent(X, Y).

grandmother(X, Y) :-
    female(X),
    grandparent(X, Y).


% ---- In-Laws ----
brother_in_law(X, Y) :-
    male(X),
    (spouse(Y, Z), sibling(X, Z)) ;
    (spouse(X, Z), sibling(Y, Z)).

sister_in_law(X, Y) :-
    female(X),
    (spouse(Y, Z), sibling(X, Z)) ;
    (spouse(X, Z), sibling(Y, Z)).

father_in_law(X, Y) :-
    male(X),
    parent(X, Z),
    spouse(Y, Z).

mother_in_law(X, Y) :-
    female(X),
    parent(X, Z),
    spouse(Y, Z).

son_in_law(X, Y) :-
    male(X),
    spouse(X, Z),
    parent(Y, Z).

daughter_in_law(X, Y) :-
    female(X),
    spouse(X, Z),
    parent(Y, Z).


% ---- Generational Distance ----
generation_distance(X, Y, 1) :-
    parent(X, Y).

generation_distance(X, Y, D) :-
    parent(X, Z),
    generation_distance(Z, Y, D1),
    D is D1 + 1.


% ---- Count Children ----
count_children(X, Count) :-
    findall(Child, parent(X, Child), Children),
    length(Children, Count).


% ---- Count Siblings ----
count_siblings(X, Count) :-
    findall(Sib, sibling(X, Sib), Siblings),
    length(Siblings, Count).


% ---- List all descendants ----
list_descendants(X, [X|Descendants]) :-
    findall(Desc, descendant(Desc, X), Descendants).


% ---- List all ancestors ----
list_ancestors(X, Ancestors) :-
    findall(Anc, ancestor(Anc, X), Ancestors).


% ---- Check if two people are related ----
related(X, Y) :-
    ancestor(X, Y) ; ancestor(Y, X) ; sibling(X, Y).


% ---- Relationship Degree (closest relation) ----
relationship_type(X, Y, parent) :- parent(X, Y).
relationship_type(X, Y, child) :- child(X, Y).
relationship_type(X, Y, sibling) :- sibling(X, Y).
relationship_type(X, Y, grandparent) :- grandparent(X, Y), \+ parent(X, Y).
relationship_type(X, Y, grandchild) :- grandchild(X, Y), \+ child(X, Y).
relationship_type(X, Y, aunt) :- aunt(X, Y).
relationship_type(X, Y, uncle) :- uncle(X, Y).
relationship_type(X, Y, niece) :- niece(X, Y).
relationship_type(X, Y, nephew) :- nephew(X, Y).
relationship_type(X, Y, cousin) :- cousin(X, Y).
relationship_type(X, Y, spouse) :- spouse(X, Y).
relationship_type(X, Y, ancestor) :- ancestor(X, Y), \+ parent(X, Y), \+ grandparent(X, Y).
relationship_type(X, Y, descendant) :- descendant(X, Y), \+ child(X, Y), \+ grandchild(X, Y).


% ---- Age-related rule (if we had age facts) ----
% age(john, 65).
% older_than(X, Y) :- age(X, AgeX), age(Y, AgeY), AgeX > AgeY.


% ---- Find Common Ancestors ----
common_ancestor(A, X, Y) :-
    ancestor(A, X),
    ancestor(A, Y),
    X \= Y.


% ---- Immediate Family (direct relatives) ----
immediate_family(X, Y) :-
    parent(X, Y) ;
    parent(Y, X) ;
    sibling(X, Y) ;
    spouse(X, Y).


% ---- Extended Family ----
extended_family(X, Y) :-
    aunt(X, Y) ;
    uncle(X, Y) ;
    niece(X, Y) ;
    nephew(X, Y) ;
    cousin(X, Y) ;
    grandparent(X, Y) ;
    grandchild(X, Y).


% ---- Lineage (direct descent line) ----
same_lineage(X, Y) :-
    ancestor(X, Y) ; ancestor(Y, X).


% ---- Count Total Family Members ----
total_family_members(Count) :-
    setof(Person, Gender^(male(Person) ; female(Person)), Members),
    length(Members, Count).


% ---- Find all members of same generation ----
same_generation(X, Y) :-
    generation_distance(A, X, D),
    generation_distance(A, Y, D),
    X \= Y.


% ---- Marital Status Queries ----
is_married(X) :- spouse(X, _).

is_single(X) :-
    (male(X) ; female(X)),
    \+ is_married(X).


% ---- Complex Family Queries ----

% Find siblings with children
sibling_with_children(X, Y) :-
    sibling(X, Y),
    parent(Y, _).


% Find childless members
childless(X) :-
    (male(X) ; female(X)),
    \+ parent(X, _).


% Find couples with no children
couple_no_children(X, Y) :-
    spouse(X, Y),
    \+ parent(X, _),
    \+ parent(Y, _).


% Find married couples
married_couple(X, Y) :-
    spouse(X, Y),
    X @< Y.  % To avoid duplicates


% List all siblings of a person
all_siblings(X, Siblings) :-
    findall(Sib, sibling(X, Sib), Siblings).


% List all children of a person
all_children(X, Children) :-
    findall(Child, parent(X, Child), Children).


% List all parents of a person
all_parents(X, Parents) :-
    findall(Parent, parent(Parent, X), Parents).


% Find the depth of family tree from root ancestor
tree_depth(X, Depth) :-
    findall(D, generation_distance(_, X, D), Distances),
    (Distances = [] -> Depth = 0 ; max_list(Distances, Depth)).


% ---- Family Statistics ----

% Count total marriages
total_marriages(Count) :-
    setof(X-Y, spouse(X, Y), Marriages),
    length(Marriages, Count).


% Find most productive parents (most children)
most_children(Person) :-
    count_children(Person, Count),
    \+ (count_children(Other, Count2), Count2 > Count).


% Find generations level of a person
generation_level(Person, Level) :-
    findall(D, (ancestor(A, Person), generation_distance(A, Person, D)), Distances),
    (Distances = [] -> Level = 1 ; max_list(Distances, L), Level is L + 1).


/* ================================
   QUERY EXAMPLES
   ================================ */

/*
% Sample queries to test:

?- parent(john, X).
% Returns: X = mary ; X = david.

?- sibling(mary, X).
% Returns: X = david.

?- grandparent(john, X).
% Returns: X = anna ; X = tom.

?- ancestor(henry, X).
% Returns all descendants of henry.

?- cousin(X, Y).
% Returns all cousin pairs.

?- uncle(X, anna).
% Returns uncles of anna.

?- relationship_type(john, mary, R).
% Returns: R = parent.

?- married_couple(X, Y).
% Returns all married couples.

?- extended_family(X, anna).
% Returns all extended family of anna.

?- list_descendants(john, L).
% Returns list of all descendants.

?- count_children(john, C).
% Returns number of children john has.

?- all_siblings(mary, S).
% Returns list of mary's siblings.

?- same_generation(X, Y).
% Returns all people in same generation.

?- related(X, Y).
% Returns all related people.

?- is_married(X).
% Returns all married people.

?- married_couple(X, Y).
% Returns all married couples.

?- common_ancestor(A, X, Y).
% Returns common ancestors of X and Y.

?- generational_distance(henry, X, D).
% Returns descendants of henry at distance D.
*/
