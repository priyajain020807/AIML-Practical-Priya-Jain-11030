domains
    student = symbol
    course = symbol

predicates
    enrolled(student, course)
    likes(student, symbol)

clauses
    enrolled(priya, python).
    enrolled(aman, java).
    enrolled(neha, ai).
    enrolled(priya, ai).

    likes(priya, music).
    likes(aman, cricket).
    likes(neha, reading).

goal
    enrolled(priya, Course).