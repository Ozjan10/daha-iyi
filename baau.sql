SELECT *
FROM birinci_cədvəl
JOIN ikinci_cədvəl
ON əlaqə_şərti;








SELECT s.name, d.department_name
FROM students
JOIN departments
ON s.department_id = d.id;







SELECT students.name, departments.department_name
FROM students
LEFT JOIN departments
ON students.department_id = departments.id;





SELECT students.id, students.name
FROM students
LEFT JOIN departments
ON students.department_id = departments.id
WHERE departments.id IS NULL;





SELECT 
    s.name AS telebe_adi,
    d.department_name AS ixtisas
FROM students s
LEFT JOIN departments d
ON s.department_id = d.id;





SELECT colors.color, sizes.size
FROM colors
CROSS JOIN sizes;






SELECT employers_name 
FROM employers
WHERE salary = (SELECT salary FROM employers WHERE employers_name = 'Leyla')
  AND employers_name <> 'Leyla';

CREATE VIEW employee_view AS
SELECT first_name, last_name
FROM employees
WHERE department_id = 1 






SELECT 
    t.ad, 
    t.soyad, 
    i.ixtisas_adi, 
    ROUND(AVG(q.qiymet), 1) AS orta_bal
FROM telebeler AS t
JOIN ixtisaslar AS i ON t.ixtisas_id = i.ixtisas_id
JOIN qiymetler AS q ON t.telebe_id = q.telebe_id
GROUP BY t.telebe_id, t.ad, t.soyad, i.ixtisas_adi
HAVING AVG(q.qiymet) >= 80
ORDER BY orta_bal DESC;








SELECT t.ad, t.soyad, q.qiymet
FROM telebeler AS t
LEFT JOIN qiymetler AS q 
       ON t.telebe_id = q.telebe_id
WHERE q.qiymet >= 70;







SELECT t.ad, t.soyad, q.qiymet
FROM telebeler AS t
LEFT JOIN qiymetler AS q 
       ON t.telebe_id = q.telebe_id AND q.qiymet >= 70;







SELECT 
    t.ad, 
    t.soyad, 
    i.ixtisas_adi, 
    f.fenn_adi, 
    q.qiymet
FROM telebeler AS t
JOIN ixtisaslar AS i ON t.ixtisas_id = i.ixtisas_id
JOIN qiymetler AS q ON t.telebe_id = q.telebe_id
JOIN fennler AS f ON q.fenn_id = f.fenn_id;















SELECT s.id, s.name
FROM students s
LEFT JOIN departments d
ON s.department_id = d.id
WHERE d.id IS NULL;














SELECT s.name AS telebe_adi, d.department_name AS ixtisas
FROM students AS s
INNER JOIN departments AS d
ON s.department_id = d.id;













-- Tələbələrin adını və oxuduqları ixtisasın adını birgə göstərək
SELECT students.name, departments.department_name
FROM students
INNER JOIN departments
ON students.department_id = departments.id;














-- Bütün tələbələr görunəcək, ixtisası olmayanların qarşısında NULL olacaq
SELECT students.name, departments.department_name
FROM students
LEFT JOIN departments
ON students.department_id = departments.id;
















SELECT students.name, departments.department_name
FROM students
RIGHT JOIN departments
ON students.department_id = departments.id;













-- Balı 70-dən aşağı olanlar siyahıdan TAMAMİLƏ silinir
SELECT t.ad, t.soyad, q.qiymet
FROM telebeler AS t
LEFT JOIN qiymetler AS q 
       ON t.telebe_id = q.telebe_id
WHERE q.qiymet >= 70;











-- Tələbə, ixtisas, fənn və qiymət cədvəllərini birləşdirən tam hesabat
SELECT 
    t.ad, 
    t.soyad, 
    i.ixtisas_adi, 
    f.fenn_adi, 
    q.qiymet
FROM telebeler AS t
JOIN ixtisaslar AS i ON t.ixtisas_id = i.ixtisas_id
JOIN qiymetler AS q ON t.telebe_id = q.telebe_id
JOIN fennler AS f ON q.fenn_id = f.fenn_id;







-- Hər bir tələbənin orta balını hesablayıb, yalnız orta balı 80 və yuxarı olanları göstərək
SELECT 
    t.ad, 
    t.soyad, 
    ROUND(AVG(q.qiymet), 1) AS orta_bal
FROM telebeler AS t
JOIN qiymetler AS q ON t.telebe_id = q.telebe_id
GROUP BY t.telebe_id, t.ad, t.soyad
HAVING AVG(q.qiymet) >= 80;








-- Bütün tələbələrin ümumi orta balından daha yüksək bal toplamış qiymətləri seçək
SELECT telebe_id, fenn_id, bal
FROM qiymet
WHERE bal > (
    SELECT AVG(bal)
    FROM qiymet
);






SELECT  --laz;mi sütunlar
FROM    --laz;mi cədvəl1  ozee o
JOIN  --laz;mi cədvəl2
ON      --laz;mi əlaqə şərti
WHERE   --laz;mi şərt  + - > < != == <= >= like between in is null not null
GROUP BY  --laz;mi sütunlar
HAVING   --laz;mi şərt sum()  avg() count() min() max() + - > < != == <= >= like between in is null not null
ORDER BY --laz;mi sütunlar  desc asc ajbdvqwdvu 57854656  dwqwd ;





SELECT COUNT(*)
FROM empoyes 
GROUP BY
HAVING COUNT(


























