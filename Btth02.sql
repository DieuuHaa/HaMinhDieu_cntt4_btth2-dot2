use edu_pro;
-- 1
select c.course_name, t.full_name as teacher_name
from courses c
left join teachers t on c.teacher_id = t.id;
-- 2
select *
from students
where year(date_of_birth) = 2005; 
-- 3
select s.full_name, s.id as student_id, e.score
from enrollments e
join students s on e.student_id = s.id
join courses c on e.course_id = c.id
where c.course_name like '%html-css%' 
order by e.score desc;
-- 4
select s.full_name as student_name, c.course_name, t.full_name as teacher_name
from enrollments e
join students s on e.student_id = s.id
join courses c on e.course_id = c.id
left join teachers t on c.teacher_id = t.id;