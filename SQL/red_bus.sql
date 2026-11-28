--Total Bookings--

SELECT COUNT(*) AS Total_Bookings
FROM [Red Bus];

--Total revenue--

SELECT SUM(Booking_Amount_INR) AS Total_Revenue
FROM [Red Bus];


--Average ticket price--

SELECT AVG(Ticket_Price_INR) AS Average_Ticket_Price
FROM [Red Bus];


--Total passengers--

SELECT SUM(Total_Passengers) AS Total_Passengers
FROM [Red Bus]
WHERE Booking_Status IN ('Confirmed', 'Completed');


--Top 10 popular routes--

SELECT TOP 10
    Route,
    COUNT(*) AS Total_Bookings
FROM [Red Bus]
WHERE Booking_Status IN ('Confirmed', 'Completed')
GROUP BY Route
ORDER BY Total_Bookings DESC;


--Revenue by bus type--

SELECT
    Bus_Type,
    SUM(Booking_Amount_INR) AS Total_Revenue
FROM [Red Bus]
GROUP BY Bus_Type
ORDER BY Total_Revenue DESC;


--Monthly booking trends--

SELECT
    YEAR(Travel_Date) AS Travel_Year,
    MONTH(Travel_Date) AS Travel_Month,
    COUNT(*) AS Total_Bookings
FROM  [Red Bus]
WHERE Booking_Status IN ('Confirmed', 'Completed')
GROUP BY
    YEAR(Travel_Date),
    MONTH(Travel_Date)
ORDER BY
    Travel_Year,
    Travel_Month;


--Bus operator performance--

SELECT
    Bus_Operator,
    COUNT(*) AS Total_Bookings,
    SUM(Booking_Amount_INR) AS Total_Revenue,
    AVG(CAST(Customer_Rating AS FLOAT)) AS Average_Rating
FROM [Red Bus]
GROUP BY Bus_Operator
ORDER BY Total_Revenue DESC;


--Booking status analysis--

SELECT
    Booking_Status,
    COUNT(*) AS Total_Bookings
FROM [Red Bus]
GROUP BY Booking_Status;


--Customer rating analysis--

SELECT
    Customer_Rating,
    COUNT(*) AS Total_Ratings
FROM [Red Bus]
GROUP BY Customer_Rating
ORDER BY Customer_Rating;