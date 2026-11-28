# RedBus Travel & Booking Analysis

An interactive Tableau project exploring bus bookings, revenue, routes, operators, and passenger trends using a synthetic dataset of Indian travel bookings.

## Dashboard

[Open the interactive RedBus dashboard on Tableau Public](https://public.tableau.com:9443/views/RedBus/Dashboard?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)

![RedBus Travel & Booking Analysis dashboard preview](Dashboard/dashboard-screenshot.png)

The dashboard includes filters for travel month, source and destination cities, bus operator, bus type, booking status, and payment method. Its views cover booking trends, popular routes, revenue by bus type and operator, payment methods, and headline performance metrics.

## Project Goals

- Track booking volume, revenue, passengers, ticket prices, and customer ratings.
- Compare booking activity across routes, operators, and bus types.
- Explore monthly travel and booking patterns.
- Review booking statuses, cancellations, and payment methods.
- Present the analysis in an interactive dashboard for exploration.

## Dataset

The project dataset is [`Dataset/RedBus_Travel_Booking_Analytics.csv`](Dataset/RedBus_Travel_Booking_Analytics.csv).

- **Records:** 6,500 bookings
- **Fields:** 19
- **Travel date coverage:** 2023–2025
- **Currency:** Indian rupees (INR)
- **Data type:** Synthetic, for educational and portfolio use

The fields include:

| Category | Fields |
| --- | --- |
| Booking and dates | `Booking_ID`, `Booking_Date`, `Travel_Date` |
| Route | `Source_City`, `Destination_City`, `Route`, `Distance_KM` |
| Service and timing | `Bus_Operator`, `Bus_Type`, `Departure_Time`, `Arrival_Time`, `Journey_Duration_Hours` |
| Fare and passengers | `Ticket_Price_INR`, `Seats_Booked`, `Total_Passengers`, `Booking_Amount_INR` |
| Booking and feedback | `Payment_Mode`, `Customer_Rating`, `Booking_Status` |

## Dashboard Metrics and Analysis

The dashboard highlights total bookings, total revenue, total passengers, average ticket price, average customer rating, cancellation rate, total ticket price, and revenue growth.

The accompanying SQL script also includes queries for:

- Total bookings and revenue
- Average ticket price and passengers on confirmed or completed bookings
- Top 10 popular routes
- Revenue by bus type and bus operator
- Monthly booking trends
- Booking status distribution and customer rating counts

## Tools

- **Tableau** — interactive dashboard and visualization
- **Microsoft SQL Server** — analytical queries in T-SQL
- **CSV** — source dataset

## Repository Contents

```text
.
├── Dashboard/
│   └── dashboard-screenshot.png
├── Dataset/
│   └── RedBus_Travel_Booking_Analytics.csv
├── SQL/
│   └── red_bus.sql
├── Tableau/
│   └── Red Bus.twbx
└── README.md
```

## Run the Project

1. Clone or download this repository.
2. **Explore the dashboard:** open [`Tableau/Red Bus.twbx`](Tableau/Red%20Bus.twbx) with Tableau Desktop or Tableau Public, or use the live Tableau link above.
3. **Run the SQL analysis:** load the CSV into Microsoft SQL Server as a table named `Red Bus`, then run [`SQL/red_bus.sql`](SQL/red_bus.sql). The script uses SQL Server syntax and expects the column names from the CSV.
4. **Inspect the source data:** open the CSV in a spreadsheet application or data analysis tool.

## Disclaimer

This project uses synthetic data for educational and portfolio purposes. It is not affiliated with RedBus and does not represent actual RedBus customer transactions.

## Author

Created as a data analytics portfolio project.
