--общий обзор данных
SELECT * 
FROM public.parcing_table 
LIMIT 10; 

--средние значения, минимумы и максимумы нижних и верхних порогов зарплаты.
SELECT MIN(salary_from) AS min_salaryfrom, MIN(salary_to) AS min_salaryto, MAX(salary_from) AS max_salaryfrom, MAX(salary_to) AS max_salaryto, ROUND(AVG(salary_from),2) AS avg_salaryfrom, ROUND(AVG(salary_to),2) AS avg_salaryto
FROM public.parcing_table;

--регионы и компании, в которых сосредоточено наибольшее количество вакансий
SELECT area, employer, COUNT(id) AS vacancy_count
FROM public.parcing_table
GROUP BY area, employer
ORDER BY vacancy_count DESC
LIMIT 5;

--отдельно регионы
SELECT area,
       COUNT(*) AS num_vacancies
FROM public.parcing_table
GROUP BY area
ORDER BY num_vacancies DESC;

--отдельно компании
SELECT employer,
       COUNT(*) AS num_vacancies 
FROM public.parcing_table 
GROUP BY employer 
ORDER BY num_vacancies DESC;

--какие преобладают типы занятости
SELECT employment, COUNT(id) AS employment_typecount
FROM public.parcing_table
GROUP BY employment
ORDER BY employment_typecount DESC;

--анализ графиков
SELECT schedule, COUNT(id) AS schedule_typecount
FROM public.parcing_table
GROUP BY schedule
ORDER BY schedule_typecount DESC;

--распределение грейдов (Junior, Middle, Senior) среди аналитиков данных и системных аналитиков
SELECT experience,
       COUNT(*) AS num_vacancies,
       ROUND(COUNT(*) * 100.0 / 1326, 2) AS percent_vacancies
FROM public.parcing_table
WHERE name LIKE '%Аналитик данных%' 
   OR name LIKE '%аналитик данных%'
   OR name LIKE '%Системный аналитик%'
   OR name LIKE '%системный аналитик%'
GROUP BY experience
ORDER BY percent_vacancies DESC;

--общее количество вакансий
SELECT COUNT(*) 
FROM public.parcing_table 
WHERE name LIKE '%Аналитик данных%' 
   OR name LIKE '%аналитик данных%'
   OR name LIKE '%Системный аналитик%'
   OR name LIKE '%системный аналитик%';

--основные работодатели, предлагаемые зарплаты и условия труда для аналитиков
SELECT employer,
       COUNT(*) AS num_vacancies,
       ROUND(AVG(salary_from), 2) AS avg_salary_from,
       ROUND(AVG(salary_to), 2) AS avg_salary_to,
       employment,
       schedule
FROM public.parcing_table 
WHERE name LIKE '%Аналитик данных%' OR name LIKE '%аналитик данных%' OR name LIKE '%Системный аналитик%' OR name LIKE '%системный аналитик%'
GROUP BY employer, employment, schedule 
ORDER BY num_vacancies DESC;

--наиболее востребованные навыки
SELECT key_skills_1,
       COUNT(*) AS num_mention
FROM public.parcing_table 
GROUP BY key_skills_1 
ORDER BY num_mention DESC;

--наиболее востребованные навыки
SELECT key_skills_2,
       COUNT(*) AS num_mention
FROM public.parcing_table 
GROUP BY key_skills_2 
ORDER BY num_mention DESC;

ч--наиболее востребованные навыки
SELECT key_skills_3,
       COUNT(*) AS num_mention
FROM public.parcing_table 
GROUP BY key_skills_3 
ORDER BY num_mention DESC;

--наиболее востребованные навыки
SELECT key_skills_4,
       COUNT(*) AS num_mention
FROM public.parcing_table 
GROUP BY key_skills_4
ORDER BY num_mention DESC;

--наиболее востребованные навыки
SELECT soft_skills_1,
       COUNT(*) AS num_mention
FROM public.parcing_table 
GROUP BY soft_skills_1 
ORDER BY num_mention DESC;

--наиболее востребованные навыки
SELECT soft_skills_2,
       COUNT(*) AS num_mention
FROM public.parcing_table 
GROUP BY soft_skills_2
ORDER BY num_mention DESC;

--наиболее востребованные навыки
SELECT soft_skills_3,
       COUNT(*) AS num_mention
FROM public.parcing_table 
GROUP BY soft_skills_3
ORDER BY num_mention DESC;

--наиболее востребованные навыки
SELECT soft_skills_4,
       COUNT(*) AS num_mention
FROM public.parcing_table 
GROUP BY soft_skills_4
ORDER BY num_mention DESC;
