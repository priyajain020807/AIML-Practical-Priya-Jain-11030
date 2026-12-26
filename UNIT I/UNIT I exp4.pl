domains
    day = symbol
    time = symbol
    subject = symbol
    faculty = symbol
    room = symbol

predicates
    timetable(day, time, subject, faculty, room)
    faculty_subject(faculty, subject)
    subject_room(subject, room)
    faculty_class(faculty, day, time, subject, room)

clauses
    % Timetable Facts
    timetable(monday, nine, python, sharma, lab1).
    timetable(monday, ten, mathematics, verma, room101).
    timetable(tuesday, nine, java, khan, lab2).
    timetable(tuesday, eleven, ai, sharma, room202).
    timetable(wednesday, ten, python, sharma, lab1).
    timetable(thursday, nine, mathematics, verma, room101).
    timetable(friday, twelve, java, khan, lab2).

    % Find Faculty Teaching a Subject
    faculty_subject(F, S) :-
        timetable(_, _, S, F, _).

    % Find Classroom of a Subject
    subject_room(S, R) :-
        timetable(_, _, S, _, R).

    % Find Faculty Timetable
    faculty_class(F, D, T, S, R) :-
        timetable(D, T, S, F, R).

goal
    faculty_subject(sharma, Subject).