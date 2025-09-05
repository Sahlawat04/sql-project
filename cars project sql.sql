-- Read car data--
SELECT * FROM cars.`car dekho`;

-- Total cars: To get a count of total records --
SELECT count(*) FROM cars.`car dekho`;

-- Manager asked the employee How many cas will be availaible in 2023?--
SELECT count(*) FROM cars.`car dekho`
where year=2023;

-- Manager asked the employee How many cas will be availaible in 2020,2021,2022?--
SELECT count(*) FROM cars.`car dekho`
where year IN (2020,2021,2022) group by year;

-- Client asked me to print total ofall cars by year. I dont want ot see all the details --
SELECT year, count(*) FROM cars.`car dekho`
group by year;

-- Client asked to car delear agent How many diesel cars will be there in 2020 --
SELECT count(*) FROM cars.`car dekho`
WHERE year = 2020 AND fuel = 'diesel';

-- Client asked to car delear agent How many petrol cars will be there in 2020 --
SELECT count(*) FROM cars.`car dekho`
WHERE year = 2020 AND fuel = 'petrol';

-- The manager told the employeeto give a print of all the cars(petrol,diesel and CNG) come by all years --
SELECT count(*) FROM cars.`car dekho` WHERE fuel = 'petrol' group by year;
SELECT count(*) FROM cars.`car dekho` WHERE fuel = 'diesel' group by year;
SELECT count(*) FROM cars.`car dekho` WHERE fuel = 'cng' group by year;

-- Manager said there were more than 100 carsin a given year, which year had more than 100 cars?--
SELECT year, count(*) FROM cars.`car dekho`
group by year having count(*)>100;

-- The manager said to the employee all cars count details between 2015 and 2023; we need a coplete list--
SELECT year, count(*) FROM cars.`car dekho`
group by year;

-- The manager said to the employee all car details between 2015 and 2023 we need complete list--
SELECT * FROM cars.`car dekho`Where year between 2015 and 2023;