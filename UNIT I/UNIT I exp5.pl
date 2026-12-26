domains
    student = symbol
    marks = integer

predicates
    student_marks(student, marks)
    topper(student)
    average_performer(student)
    failed_student(student)

clauses
    % Student Marks
    student_marks(priya, 92).
    student_marks(aman, 76).
    student_marks(neha, 35).
    student_marks(rahul, 58).
    student_marks(sneha, 88).

    % Rule for Toppers (85 or above)
    topper(Name) :-
        student_marks(Name, Marks),
        Marks >= 85.

    % Rule for Average Performers (40 to 84)
    average_performer(Name) :-
        student_marks(Name, Marks),
        Marks >= 40,
        Marks < 85.

    % Rule for Failed Students (below 40)
    failed_student(Name) :-
        student_marks(Name, Marks),
        Marks < 40.

goal
    topper(Name).