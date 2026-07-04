create database reservationsystem;
use reservationsystem;

--1
CREATE TABLE Passenger(
    Passenger_ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Age INT,
    Gender VARCHAR(10),
    Contact VARCHAR(15),
    Address TEXT
);
INSERT INTO Passenger (Passenger_ID, Name, Age, Gender, Contact, Address)
VALUES
(1, 'Rahul shrama', 30, 'Male', '9876543210', 'Mumbai, India'),
(2, 'dhoni', 25, 'Female', '9865432109', 'Delhi, India'),
(3, 'Amit Kumar', 40, 'Male', '9854321098', 'Bangalore, India'),
(4, 'Priya Reddy', 28, 'Female', '9843210987', 'Hyderabad, India'),
(5, 'Vikram Singh', 35, 'Male', '9832109876', 'Chennai, India'),
(6, 'Neha Gupta', 32, 'Female', '9823456789', 'Kolkata, India'),
(7, 'Arjun Mehta', 29, 'Male', '9812345678', 'Pune, India'),
(8, 'Pooja Joshi', 27, 'Female', '9801234567', 'Jaipur, India'),
(9, 'Ravi Patel', 45, 'Male', '9790123456', 'Ahmedabad, India'),
(10, 'Sanya Khan', 23, 'Female', '9789012345', 'Lucknow, India'),
(11, 'Karan Thakur', 36, 'Male', '9778901234', 'Patna, India'),
(12, 'Divya Sharma', 31, 'Female', '9767890123', 'Bhopal, India'),
(13, 'Manoj Yadav', 42, 'Male', '9756789012', 'Nagpur, India'),
(14, 'Swati Mishra', 26, 'Female', '9745678901', 'Indore, India'),
(15, 'Rohit Malhotra', 38, 'Male', '9734567890', 'Gurgaon, India'),
(16, 'Sneha Pillai', 34, 'Female', '9723456789', 'Thiruvananthapuram, India'),
(17, 'Harish Venkatesh', 37, 'Male', '9712345678', 'Coimbatore, India'),
(18, 'Meera Iyer', 24, 'Female', '9701234567', 'Visakhapatnam, India'),
(19, 'Rajesh Kumar', 39, 'Male', '9690123456', 'Vijayawada, India'),
(20, 'sowmya', 28, 'Female', '9689012345', 'Surat, India')

select * from Passenger

--2
CREATE TABLE Train (
    Train_ID INT PRIMARY KEY,
    Train_Name VARCHAR(100),
    Source VARCHAR(100),
    Destination VARCHAR(100),
    Total_Seats INT,
    Train_Type VARCHAR(50)
);
INSERT INTO Train (Train_ID, Train_Name, Source, Destination, Total_Seats, Train_Type)
VALUES
(101, 'Rajdhani Express', 'Delhi', 'Mumbai', 800, 'Express'),
(102, 'Shatabdi Express', 'Chennai', 'Bangalore', 500, 'Superfast'),
(103, 'Duronto Express', 'Kolkata', 'Delhi', 700, 'Express'),
(104, 'Garib Rath', 'Hyderabad', 'Pune', 600, 'Economy'),
(105, 'Intercity Express', 'Ahmedabad', 'Jaipur', 550, 'Passenger'),
(106, 'Jan Shatabdi Express', 'Lucknow', 'Varanasi', 450, 'Superfast'),
(107, 'Mysore Express', 'Bangalore', 'Mysore', 350, 'Passenger'),
(108, 'Deccan Queen', 'Pune', 'Mumbai', 700, 'Express'),
(109, 'Goa Express', 'Delhi', 'Goa', 650, 'Express'),
(110, 'Chennai Mail', 'Chennai', 'Mumbai', 800, 'Mail'),
(111, 'Jammu Tawi Express', 'Jammu', 'Delhi', 750, 'Passenger'),
(112, 'Kochuveli Express', 'Trivandrum', 'Bangalore', 600, 'Superfast'),
(113, 'Sundarban Express', 'Kolkata', 'Canning', 500, 'Passenger'),
(114, 'Punjab Mail', 'Delhi', 'Amritsar', 550, 'Mail'),
(115, 'Mangala Lakshadweep Express', 'Delhi', 'Ernakulam', 750, 'Express'),
(116, 'Konark Express', 'Bhubaneswar', 'Mumbai', 800, 'Express'),
(117, 'Bhopal Express', 'Delhi', 'Bhopal', 700, 'Superfast'),
(118, 'Vivek Express', 'Dibrugarh', 'Kanyakumari', 850, 'Express'),
(119, 'Gatimaan Express', 'Delhi', 'Jhansi', 450, 'Superfast'),
(120, 'Netravati Express', 'Mumbai', 'Thiruvananthapuram', 650, 'Express');

select * from Train;

--3
CREATE TABLE Ticket (
    Ticket_ID INT PRIMARY KEY,
    Passenger_ID INT,
    Train_ID INT,
    Seat_Number VARCHAR(10),
    Class VARCHAR(50),
    Fare DECIMAL(10,2),
    Booking_Date DATE,
    Status VARCHAR(20),
   
);
INSERT INTO Ticket (Ticket_ID, Passenger_ID, Train_ID, Seat_Number, Class, Fare, Booking_Date, Status)
VALUES
(1001, 1, 101, 'A1-21', 'AC First Class', 2500.00, '2025-03-04', 'Confirmed'),
(1002, 2, 102, 'B2-12', 'AC Second Class', 1800.00, '2025-03-05', 'Confirmed'),
(1003, 3, 103, 'C3-30', 'Sleeper', 850.00, '2025-03-06', 'Waitlisted'),
(1004, 4, 104, 'D4-45', 'Economy', 700.00, '2025-03-07', 'Confirmed'),
(1005, 5, 105, 'E5-50', 'General', 400.00, '2025-03-08', 'Cancelled'),
(1006, 6, 106, 'A2-15', 'AC First Class', 2600.00, '2025-03-09', 'Confirmed'),
(1007, 7, 107, 'B3-10', 'AC Second Class', 1850.00, '2025-03-10', 'Confirmed'),
(1008, 8, 108, 'C4-28', 'Sleeper', 900.00, '2025-03-11', 'Waitlisted'),
(1009, 9, 109, 'D5-33', 'Economy', 750.00, '2025-03-12', 'Confirmed'),
(1010, 10, 110, 'E6-41', 'General', 420.00, '2025-03-13', 'Cancelled'),
(1011, 11, 111, 'A1-18', 'AC First Class', 2550.00, '2025-03-14', 'Confirmed'),
(1012, 12, 112, 'B2-20', 'AC Second Class', 1750.00, '2025-03-15', 'Confirmed'),
(1013, 13, 113, 'C3-25', 'Sleeper', 870.00, '2025-03-16', 'Waitlisted'),
(1014, 14, 114, 'D4-37', 'Economy', 720.00, '2025-03-17', 'Confirmed'),
(1015, 15, 115, 'E5-45', 'General', 390.00, '2025-03-18', 'Cancelled'),
(1016, 16, 116, 'A2-22', 'AC First Class', 2700.00, '2025-03-19', 'Confirmed'),
(1017, 17, 117, 'B3-29', 'AC Second Class', 1900.00, '2025-03-20', 'Confirmed'),
(1018, 18, 118, 'C4-31', 'Sleeper', 890.00, '2025-03-21', 'Waitlisted'),
(1019, 19, 119, 'D5-49', 'Economy', 740.00, '2025-03-22', 'Confirmed'),
(1020, 20, 120, 'E6-55', 'General', 430.00, '2025-03-23', 'Cancelled');

select * from Ticket

--4
CREATE TABLE Payment1 (
    Payment_ID INT PRIMARY KEY,
    Ticket_ID INT UNIQUE,
    Amount DECIMAL(10,2),
    Payment_Mode VARCHAR(50),
    Payment_Status VARCHAR(20),
    Transaction_Date DATE,
    FOREIGN KEY (Ticket_ID) REFERENCES Ticket(Ticket_ID)
);
INSERT INTO Payment1 (Payment_ID, Ticket_ID, Amount, Payment_Mode, Payment_Status, Transaction_Date)
VALUES
(5001, 1001, 2500.00, 'Credit Card', 'Successful', '2025-03-04'),
(5002, 1002, 1800.00, 'UPI', 'Successful', '2025-03-05'),
(5003, 1003, 850.00, 'Debit Card', 'Pending', '2025-03-06'),
(5004, 1004, 700.00, 'Net Banking', 'Successful', '2025-03-07'),
(5005, 1005, 400.00, 'Cash', 'Refunded', '2025-03-08'),
(5006, 1006, 2600.00, 'Credit Card', 'Successful', '2025-03-09'),
(5007, 1007, 1850.00, 'UPI', 'Successful', '2025-03-10'),
(5008, 1008, 900.00, 'Debit Card', 'Pending', '2025-03-11'),
(5009, 1009, 750.00, 'Net Banking', 'Successful', '2025-03-12'),
(5010, 1010, 420.00, 'Cash', 'Refunded', '2025-03-13'),
(5011, 1011, 2550.00, 'Credit Card', 'Successful', '2025-03-14'),
(5012, 1012, 1750.00, 'UPI', 'Successful', '2025-03-15'),
(5013, 1013, 870.00, 'Debit Card', 'Pending', '2025-03-16'),
(5014, 1014, 720.00, 'Net Banking', 'Successful', '2025-03-17'),
(5015, 1015, 390.00, 'Cash', 'Refunded', '2025-03-18'),
(5016, 1016, 2700.00, 'Credit Card', 'Successful', '2025-03-19'),
(5017, 1017, 1900.00, 'UPI', 'Successful', '2025-03-20'),
(5018, 1018, 890.00, 'Debit Card', 'Pending', '2025-03-21'),
(5019, 1019, 740.00, 'Net Banking', 'Successful', '2025-03-22'),
(5020, 1020, 430.00, 'Cash', 'Refunded', '2025-03-23');

select * from payment1

--5
CREATE TABLE Station (
    Station_ID INT PRIMARY KEY,
    Station_Name VARCHAR(100),
    Location VARCHAR(100)
);
INSERT INTO Station (Station_ID, Station_Name, Location) VALUES
(201, 'New Delhi', 'Delhi'),
(202, 'Mumbai Central', 'Mumbai'),
(203, 'Chennai Central', 'Chennai'),
(204, 'Bangalore City', 'Bangalore'),
(205, 'Howrah Junction', 'Kolkata'),
(206, 'Secunderabad Junction', 'Hyderabad'),
(207, 'Pune Junction', 'Pune'),
(208, 'Lucknow Charbagh', 'Lucknow'),
(209, 'Patna Junction', 'Patna'),
(210, 'Ahmedabad Junction', 'Ahmedabad'),
(211, 'Jaipur Junction', 'Jaipur'),
(212, 'Bhopal Junction', 'Bhopal'),
(213, 'Kanpur Central', 'Kanpur'),
(214, 'Visakhapatnam Junction', 'Visakhapatnam'),
(215, 'Coimbatore Junction', 'Coimbatore'),
(216, 'Thiruvananthapuram Central', 'Thiruvananthapuram'),
(217, 'Guwahati Junction', 'Guwahati'),
(218, 'Mangalore Central', 'Mangalore'),
(219, 'Vijayawada Junction', 'Vijayawada'),
(220, 'Nagpur Junction', 'Nagpur')

select * from station

--6
CREATE TABLE Route (
    Route_ID INT PRIMARY KEY,
    Train_ID INT,
    Station_ID INT,
    Arrival_Time TIME,
    Departure_Time TIME,
    Distance DECIMAL(10,2)  
);
INSERT INTO Route (Route_ID, Train_ID, Station_ID, Arrival_Time, Departure_Time, Distance) VALUES
(301, 101, 201, '08:00:00', '08:30:00', 0.00),
(302, 101, 202, '20:00:00', '20:30:00', 1400.00),
(303, 102, 203, '07:00:00', '07:15:00', 0.00),
(304, 102, 204, '12:00:00', '12:15:00', 350.00),
(305, 103, 205, '10:00:00', '10:30:00', 0.00),
(306, 103, 201, '14:00:00', '14:15:00', 1460.00),
(307, 104, 206, '09:00:00', '09:20:00', 0.00),
(308, 104, 207, '18:30:00', '18:45:00', 600.00),
(309, 105, 208, '06:00:00', '06:25:00', 0.00),
(310, 105, 209, '16:45:00', '17:00:00', 520.00),
(311, 106, 210, '11:00:00', '11:20:00', 0.00),
(312, 106, 211, '19:30:00', '19:50:00', 430.00),
(313, 107, 212, '08:30:00', '08:45:00', 0.00),
(314, 107, 213, '14:15:00', '14:30:00', 450.00),
(315, 108, 214, '05:45:00', '06:10:00', 0.00),
(316, 108, 215, '13:45:00', '14:00:00', 400.00),
(317, 109, 216, '07:10:00', '07:35:00', 0.00),
(318, 109, 217, '15:30:00', '15:45:00', 1250.00),
(319, 110, 218, '09:00:00', '09:20:00', 0.00),
(320, 110, 219, '18:00:00', '18:20:00', 980.00)

select * from Route

--7
CREATE TABLE Admin (
    Admin_ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Username VARCHAR(50) UNIQUE,
    Password VARCHAR(100),
    Role VARCHAR(50)
);
INSERT INTO Admin (Admin_ID, Name, Username, Password, Role) VALUES
(1, 'Rajesh Kumar', 'rajesh_admin', 'Admin@123', 'Super Admin'),
(2, 'Anita Sharma', 'anita_admin', 'SecurePass456', 'Operations Manager'),
(3, 'Vikram Singh', 'vikram_admin', 'StrongPass789', 'Ticketing Manager'),
(4, 'Priya Verma', 'priya_admin', 'PriyaPass321', 'Finance Manager'),
(5, 'Amit Das', 'amit_admin', 'AmitPass987', 'Customer Support'),
(6, 'Neha Gupta', 'neha_admin', 'NehaPass543', 'Operations Manager'),
(7, 'Arjun Mehta', 'arjun_admin', 'ArjunPass123', 'Ticketing Manager'),
(8, 'Pooja Joshi', 'pooja_admin', 'PoojaPass890', 'Finance Manager'),
(9, 'Ravi Patel', 'ravi_admin', 'RaviPass456', 'Customer Support'),
(10, 'Sanya Khan', 'sanya_admin', 'SanyaPass789', 'Super Admin'),
(11, 'Karan Thakur', 'karan_admin', 'KaranPass654', 'Operations Manager'),
(12, 'Divya Sharma', 'divya_admin', 'DivyaPass321', 'Ticketing Manager'),
(13, 'Manoj Yadav', 'manoj_admin', 'ManojPass678', 'Finance Manager'),
(14, 'Swati Mishra', 'swati_admin', 'SwatiPass876', 'Customer Support'),
(15, 'Rohit Malhotra', 'rohit_admin', 'RohitPass234', 'Super Admin'),
(16, 'Sneha Pillai', 'sneha_admin', 'SnehaPass456', 'Operations Manager'),
(17, 'Harish Venkatesh', 'harish_admin', 'HarishPass890', 'Ticketing Manager'),
(18, 'Meera Iyer', 'meera_admin', 'MeeraPass654', 'Finance Manager'),
(19, 'Rajesh Kumar', 'rajeshk_admin', 'RajeshPass321', 'Customer Support'),
(20, 'Ankita Roy', 'ankita_admin', 'AnkitaPass987', 'Super Admin');

select * from Admin

--8
CREATE TABLE Coach (
    Coach_ID INT PRIMARY KEY,
    Train_ID INT,
    Coach_Type VARCHAR(50),
    Total_Seats INT
);
INSERT INTO Coach (Coach_ID, Train_ID, Coach_Type, Total_Seats)VALUES
(401, 101, 'AC First Class', 50),
(402, 101, 'AC Second Class', 100),
(403, 102, 'Sleeper', 200),
(404, 103, 'Economy', 150),
(405, 104, 'General', 250),
(406, 105, 'AC First Class', 60),
(407, 105, 'AC Second Class', 120),
(408, 106, 'Sleeper', 180),
(409, 107, 'Economy', 140),
(410, 108, 'General', 240),
(411, 109, 'AC First Class', 55),
(412, 109, 'AC Second Class', 110),
(413, 110, 'Sleeper', 190),
(414, 111, 'Economy', 160),
(415, 112, 'General', 230),
(416, 113, 'AC First Class', 65),
(417, 113, 'AC Second Class', 105),
(418, 114, 'Sleeper', 170),
(419, 115, 'Economy', 130),
(420, 116, 'General', 220);

select * from Coach

--9
CREATE TABLE Schedule (
    Schedule_ID INT PRIMARY KEY,
    Train_ID INT UNIQUE,
    Departure_Date DATE,
    Arrival_Date DATE
);
INSERT INTO Schedule (Schedule_ID, Train_ID, Departure_Date, Arrival_Date)VALUES
(601, 101, '2025-03-10', '2025-03-11'),
(602, 102, '2025-03-12', '2025-03-12'),
(603, 103, '2025-03-14', '2025-03-15'),
(604, 104, '2025-03-16', '2025-03-17'),
(605, 105, '2025-03-18', '2025-03-18'),
(606, 106, '2025-03-20', '2025-03-21'),
(607, 107, '2025-03-22', '2025-03-22'),
(608, 108, '2025-03-24', '2025-03-25'),
(609, 109, '2025-03-26', '2025-03-27'),
(610, 110, '2025-03-28', '2025-03-28'),
(611, 111, '2025-03-30', '2025-03-31'),
(612, 112, '2025-04-01', '2025-04-01'),
(613, 113, '2025-04-03', '2025-04-04'),
(614, 114, '2025-04-05', '2025-04-06'),
(615, 115, '2025-04-07', '2025-04-08'),
(616, 116, '2025-04-09', '2025-04-09'),
(617, 117, '2025-04-11', '2025-04-12'),
(618, 118, '2025-04-13', '2025-04-14'),
(619, 119, '2025-04-15', '2025-04-15'),
(620, 120, '2025-04-17', '2025-04-18');

select * from Schedule

--10
CREATE TABLE Booking_Agent (
    Agent_ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Agency_Name VARCHAR(100),
    Contact VARCHAR(15)
);
INSERT INTO Booking_Agent (Agent_ID, Name, Agency_Name, Contact)VALUES
(701, 'Rahul Mehta', 'Quick Travels', '9876543210'),
(702, 'Ananya Kapoor', 'Swift Bookings', '9865432109'),
(703, 'Amit Desai', 'Speedy Tickets', '9854321098'),
(704, 'Priya Reddy', 'Easy Trip Agency', '9843210987'),
(705, 'Vikram Singh', 'Fast Track Travels', '9832109876'),
(706, 'Neha Sharma', 'Happy Travels', '9823456789'),
(707, 'Arjun Verma', 'Super Saver Tickets', '9812345678'),
(708, 'Pooja Joshi', 'Smart Booking Solutions', '9801234567'),
(709, 'Ravi Patel', 'NextGen Travel Services', '9790123456'),
(710, 'Sanya Khan', 'Instant Bookings', '9789012345'),
(711, 'Karan Thakur', 'Go Easy Travels', '9778901234'),
(712, 'Divya Sharma', 'Express Ticketing', '9767890123'),
(713, 'Manoj Yadav', 'Fly High Agency', '9756789012'),
(714, 'Swati Mishra', 'Elite Travels', '9745678901'),
(715, 'Rohit Malhotra', 'Quick Journey Agency', '9734567890'),
(716, 'Sneha Pillai', '24x7 Booking Hub', '9723456789'),
(717, 'Harish Venkatesh', 'Turbo Travel Agency', '9712345678'),
(718, 'Meera Iyer', 'Ultra Fast Tickets', '9701234567'),
(719, 'Rajesh Kumar', 'Star Booking Agency', '9690123456'),
(720, 'Ankita Roy', 'Prime Travel Solutions', '9689012345');

select * from Booking_Agent

--11
CREATE TABLE Discount (
    Discount_ID INT PRIMARY KEY,
    Discount_Code VARCHAR(50) UNIQUE,
    Discount_Percentage DECIMAL(5,2)
);
INSERT INTO Discount (Discount_ID, Discount_Code, Discount_Percentage) VALUES
(801, 'NEWUSER10', 10.00),
(802, 'FESTIVE20', 20.00),
(803, 'SUMMER15', 15.00),
(804, 'WINTER5', 5.00),
(805, 'STUDENT25', 25.00),
(806, 'SENIOR30', 30.00),
(807, 'WEEKEND10', 10.00),
(808, 'LOYALTY15', 15.00),
(809, 'FLASH50', 50.00),
(810, 'DIWALI30', 30.00),
(811, 'CHRISTMAS20', 20.00),
(812, 'MONSOON10', 10.00),
(813, 'YEAR-END40', 40.00),
(814, 'SUPER25', 25.00),
(815, 'MEGA35', 35.00),
(816, 'TRAVEL50', 50.00),
(817, 'FAMILY10', 10.00),
(818, 'SPRING20', 20.00),
(819, 'WELCOME15', 15.00),
(820, 'SPECIAL5', 5.00);

select * from Discount

--12
CREATE TABLE Cancellation2(
    Cancellation2_ID INT PRIMARY KEY,
    Ticket2_ID INT UNIQUE,
    Cancel_Date DATE,
    Refund_Amount DECIMAL(10,2),
    Reason TEXT
);
INSERT INTO Cancellation2 (Cancellation2_ID, Ticket2_ID, Cancel_Date, Refund_Amount, Reason)VALUES
(901, 1005, '2025-03-08', 350.00, 'Change of travel plans'),
(902, 1003, '2025-03-06', 800.00, 'Medical emergency'),
(903, 1002, '2025-03-05', 1700.00, 'Train delay'),
(904, 1004, '2025-03-07', 650.00, 'Personal reasons'),
(905, 1001, '2025-03-04', 2400.00, 'Duplicate booking'),
(906, 1006, '2025-03-09', 2500.00, 'Schedule conflict'),
(907, 1007, '2025-03-10', 1800.00, 'Change of destination'),
(908, 1008, '2025-03-11', 850.00, 'Family emergency'),
(909, 1009, '2025-03-12', 750.00, 'Work commitments'),
(910, 1010, '2025-03-13', 400.00, 'Missed train'),
(911, 1011, '2025-03-14', 2550.00, 'Health issues'),
(912, 1012, '2025-03-15', 1750.00, 'Cancelled event'),
(913, 1013, '2025-03-16', 870.00, 'Trip postponed'),
(914, 1014, '2025-03-17', 720.00, 'Bad weather'),
(915, 1015, '2025-03-18', 390.00, 'Incorrect booking'),
(916, 1016, '2025-03-19', 2700.00, 'Unexpected work'),
(917, 1017, '2025-03-20', 1900.00, 'Change in schedule'),
(918, 1018, '2025-03-21', 890.00, 'Personal reasons'),
(919, 1019, '2025-03-22', 740.00, 'Medical reasons'),
(920, 1020, '2025-03-23', 430.00, 'Rescheduled travel');

select * from Cancellation2

--13
CREATE TABLE RefundRule (
    Rule_ID INT PRIMARY KEY,
    Rule_Description VARCHAR(255),
    Refund_Percentage DECIMAL(5,2),
    Validity_Period INT,
    Conditions VARCHAR(255)
);
INSERT INTO RefundRule (Rule_ID, Rule_Description, Refund_Percentage, Validity_Period, Conditions) VALUES
(1, 'Full refund within 24 hours of booking', 100.00, 24, 'Applies only for non-cancelled tickets'),
(2, '75% refund within 48 hours before departure', 75.00, 48, 'No refund for cancelled trains'),
(3, '50% refund within 12 hours before departure', 50.00, 12, 'Applicable only for AC class tickets'),
(4, '25% refund within 2 hours before departure', 25.00, 2, 'Applicable for all classes'),
(5, 'No refund after train departure', 0.00, 0, 'Non-refundable after departure'),
(6, '90% refund for medical emergencies', 90.00, 72, 'Valid medical documents required'),
(7, '100% refund for technical failures', 100.00, 0, 'Applicable if train is cancelled due to technical issues'),
(8, '80% refund for senior citizens', 80.00, 48, 'Valid only for passengers above 60 years'),
(9, '60% refund for students', 60.00, 24, 'Student ID proof required'),
(10, '50% refund for round-trip bookings', 50.00, 24, 'Applies only if both onward and return journeys are cancelled'),
(11, 'No refund for last-minute bookings', 0.00, 1, 'Tickets booked within 1 hour before departure are non-refundable'),
(12, '40% refund for bad weather conditions', 40.00, 6, 'Refund only applicable if train is delayed by 6+ hours'),
(13, '30% refund for missed train cases', 30.00, 3, 'Passenger must report within 3 hours of scheduled departure'),
(14, '95% refund for government employees', 95.00, 48, 'Valid government ID proof required'),
(15, '85% refund for frequent travelers', 85.00, 36, 'Applicable only for users with 10+ bookings in last 6 months'),
(16, '70% refund for off-peak season tickets', 70.00, 48, 'Valid only for journeys between Monday-Thursday'),
(17, '55% refund for weekend travel cancellations', 55.00, 24, 'Applies only for tickets booked for Friday-Sunday'),
(18, '100% refund for train accidents or disruptions', 100.00, 0, 'Applies in case of accidents or railway disruptions'),
(19, '45% refund for business class travelers', 45.00, 12, 'Only valid for business ticket holders'),
(20, '20% refund for partially used tickets', 20.00, 0, 'Refund applies if ticket is used for part of the journey only');

select * from Refundrule

--14
CREATE TABLE Waitlist (
    Waitlist_ID INT PRIMARY KEY,
    Passenger_ID INT,
    Train_ID INT,
    Priority INT,
    Status VARCHAR(20)
);
INSERT INTO Waitlist (Waitlist_ID, Passenger_ID, Train_ID, Priority, Status) VALUES
(1001, 3, 103, 1, 'Waiting'),
(1002, 2, 101, 2, 'Confirmed'),
(1003, 5, 104, 3, 'Waiting'),
(1004, 1, 102, 4, 'Cancelled'),
(1005, 4, 105, 5, 'Waiting'),
(1006, 6, 103, 6, 'Confirmed'),
(1007, 7, 101, 7, 'Waiting'),
(1008, 8, 104, 8, 'Cancelled'),
(1009, 9, 102, 9, 'Waiting'),
(1010, 10, 105, 10, 'Waiting'),
(1011, 11, 103, 1, 'Confirmed'),
(1012, 12, 101, 2, 'Waiting'),
(1013, 13, 104, 3, 'Waiting'),
(1014, 14, 102, 4, 'Cancelled'),
(1015, 15, 105, 5, 'Confirmed'),
(1016, 16, 103, 6, 'Waiting'),
(1017, 17, 101, 7, 'Waiting'),
(1018, 18, 104, 8, 'Cancelled'),
(1019, 19, 102, 9, 'Waiting'),
(1020, 20, 105, 10, 'Confirmed');

select * from Waitlist

--15
CREATE TABLE Feedback (
    Feedback_ID INT PRIMARY KEY,
    Passenger_ID INT,
    Train_ID INT,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    Comments TEXT
);
INSERT INTO Feedback (Feedback_ID, Passenger_ID, Train_ID, Rating, Comments) VALUES
(1101, 1, 101, 5, 'Excellent service and on-time journey'),
(1102, 2, 102, 4, 'Comfortable journey but food quality can be better'),
(1103, 3, 103, 3, 'Train was delayed, but staff were helpful'),
(1104, 4, 104, 4, 'Clean compartments and friendly staff'),
(1105, 5, 105, 2, 'Seats were uncomfortable and train delayed'),
(1106, 6, 101, 5, 'Very smooth and pleasant journey'),
(1107, 7, 102, 3, 'Air conditioning was not working properly'),
(1108, 8, 103, 4, 'Good experience, but could improve seat cleanliness'),
(1109, 9, 104, 2, 'Train was late and food was average'),
(1110, 10, 105, 4, 'Nice service but bedding quality was poor'),
(1111, 11, 101, 5, 'Staff were courteous and helpful'),
(1112, 12, 102, 4, 'Journey was comfortable, but washrooms need cleaning'),
(1113, 13, 103, 3, 'Seats were average, overall okay journey'),
(1114, 14, 104, 2, 'Train was overcrowded and noisy'),
(1115, 15, 105, 5, 'Very satisfied with the overall experience'),
(1116, 16, 101, 4, 'Good journey but faced slight delay'),
(1117, 17, 102, 3, 'Average service, but punctual'),
(1118, 18, 103, 2, 'Unhygienic toilets and poor food service'),
(1119, 19, 104, 4, 'Decent experience but improvement needed in ticketing'),
(1120, 20, 105, 5, 'Exceptional service and smooth journey');

select * from Feedback


---QUERIES
--1
SELECT * FROM Passenger;

--2 Get Passenger Names and Contact Numbers

SELECT Name, Contact FROM Passenger;

--3 Find Passengers from a Specific City
SELECT * FROM Passenger
WHERE Address LIKE '%Mumbai%';

--4 Count Total Male and Female Passengers
SELECT Gender, COUNT(*) AS Total_Passengers
FROM Passenger
GROUP BY Gender;
--5 List Passengers Aged Between 25 and 40
SELECT * FROM Passenger
WHERE Age BETWEEN 25 AND 40;

--6 Find the Oldest and Youngest Passenger
SELECT 
    MAX(Age) AS Oldest_Passenger,
    MIN(Age) AS Youngest_Passenger
FROM Passenger;

--7 Retrieve Passengers Whose Name Starts with 'A'
SELECT * FROM Passenger
WHERE Name LIKE 'A%';

--8 Display Passengers with Duplicate Contact Numbers
SELECT Contact, COUNT(*) AS Duplicate_Count
FROM Passenger
GROUP BY Contact
HAVING COUNT(*) > 1;

--9 Get Passenger Count Grouped by City
SELECT Address, COUNT(*) AS Total_Passengers
FROM Passenger
GROUP BY Address;

--10 Retrieve Passengers Whose Age is Greater Than Average Age
  SELECT * FROM Passenger
WHERE Age > (SELECT AVG(Age) FROM Passenger);

-- 11. Retrieve All Train Details
SELECT * FROM Train;

-- 12. Get Train Names and Their Types
SELECT Train_Name, Train_Type FROM Train;

-- 13. Find Trains Starting from 'Delhi'
SELECT * FROM Train
WHERE Source = 'Delhi';

-- 14. Count Total Trains by Type
SELECT Train_Type, COUNT(*) AS Total_Trains
FROM Train
GROUP BY Train_Type;

-- 15. Retrieve Trains with More Than 600 Seats
SELECT * FROM Train
WHERE Total_Seats > 600;

-- 16. Get Trains Running Between 'Chennai' and 'Bangalore'
SELECT * FROM Train
WHERE Source = 'Chennai' AND Destination = 'Bangalore';

-- 17. List Train Names with Destination 'Mumbai'
SELECT Train_Name FROM Train
WHERE Destination = 'Mumbai';

-- 18. Find Maximum and Minimum Seat Capacity Among Trains
SELECT 
    MAX(Total_Seats) AS Max_Seats,
    MIN(Total_Seats) AS Min_Seats
FROM Train;

-- 19. Count Trains Starting from Each Source City
SELECT Source, COUNT(*) AS Total_Trains
FROM Train
GROUP BY Source;

-- 20. Retrieve Trains Whose Name Starts with 'S'
SELECT * FROM Train
WHERE Train_Name LIKE 'S%';
-- 21. Retrieve All Ticket Details
SELECT * FROM Ticket;

-- 22. Get Ticket IDs and Status
SELECT Ticket_ID, Status FROM Ticket;

-- 23. Find Confirmed Tickets
SELECT * FROM Ticket
WHERE Status = 'Confirmed';

-- 24. Count Tickets by Class
SELECT Class, COUNT(*) AS Total_Tickets
FROM Ticket
GROUP BY Class;

-- 25. Retrieve Tickets with Fare Greater Than 1000
SELECT * FROM Ticket
WHERE Fare > 1000;

-- 26. Get Total Revenue from All Confirmed Tickets
SELECT SUM(Fare) AS Total_Revenue
FROM Ticket
WHERE Status = 'Confirmed';

-- 27. List Tickets Booked Between Two Dates
SELECT * FROM Ticket
WHERE Booking_Date BETWEEN '2025-03-01' AND '2025-03-15';

-- 28. Count Tickets by Status
SELECT Status, COUNT(*) AS Total_Tickets
FROM Ticket
GROUP BY Status;

-- 29. Retrieve Passengers with Waitlisted Tickets
SELECT Passenger_ID, Seat_Number, Status
FROM Ticket
WHERE Status = 'Waitlisted';

-- 30. Get Highest and Lowest Fare Among All Tickets
SELECT 
    MAX(Fare) AS Highest_Fare,
    MIN(Fare) AS Lowest_Fare
FROM Ticket;
-- 31. Retrieve All Payment Details
SELECT * FROM Payment1;

-- 32. Get Payment IDs and Payment Modes
SELECT Payment_ID, Payment_Mode FROM Payment1;

-- 33. Find Successful Payments
SELECT * FROM Payment1
WHERE Payment_Status = 'Successful';

-- 34. Count Payments by Status
SELECT Payment_Status, COUNT(*) AS Total_Payments
FROM Payment1
GROUP BY Payment_Status

-- 35. Get Total Revenue from Successful Payments
SELECT SUM(Amount) AS Total_Revenue
FROM Payment1
WHERE Payment_Status = 'Successful';

-- 36. List Payments Made Through UPI
SELECT * FROM Payment1
WHERE Payment_Mode = 'UPI';

-- 37. Count Payments by Mode
SELECT Payment_Mode, COUNT(*) AS Total_Payments
FROM Payment1
GROUP BY Payment_Mode;

-- 38. Retrieve Payments Made Between Two Dates
SELECT * FROM Payment1
WHERE Transaction_Date BETWEEN '2025-03-01' AND '2025-03-15';

-- 39. Get Maximum and Minimum Payment Amounts
SELECT 
    MAX(Amount) AS Max_Payment,
    MIN(Amount) AS Min_Payment
FROM Payment1;

-- 40. Find Pending or Refunded Payments
SELECT * FROM Payment1
WHERE Payment_Status IN ('Pending', 'Refunded');
-- 41. Retrieve All Station Details
SELECT * FROM Station;

-- 42. Get Station Names and Their Locations
SELECT Station_Name, Location FROM Station;

-- 43. Find Stations Located in 'Delhi'
SELECT * FROM Station
WHERE Location = 'Delhi';

-- 44. Count Total Stations by City
SELECT Location, COUNT(*) AS Total_Stations
FROM Station
GROUP BY Location;

-- 45. Retrieve Station Names Starting with 'M'
SELECT Station_Name FROM Station
WHERE Station_Name LIKE 'M%';

-- 46. Get Station Details Based on Station ID
SELECT * FROM Station
WHERE Station_ID = 202;

-- 47. List Distinct Station Locations
SELECT DISTINCT Location FROM Station;

-- 48. Count Total Number of Stations
SELECT COUNT(*) AS Total_Stations
FROM Station;

-- 49. Find Stations with 'Central' in Their Name
SELECT * FROM Station
WHERE Station_Name LIKE '%Central%';

-- 50. Retrieve Station Names in Ascending Order
SELECT Station_Name FROM Station
ORDER BY Station_Name ASC;
-- 51. Retrieve All Route Details
SELECT * FROM Route;

-- 52. Get Train IDs and Distance Covered in Each Route
SELECT Train_ID, Distance FROM Route;

-- 53. Find Routes for a Specific Train (e.g., Train_ID = 101)
SELECT * FROM Route
WHERE Train_ID = 101;

-- 54. Count Total Routes for Each Train
SELECT Train_ID, COUNT(*) AS Total_Routes
FROM Route
GROUP BY Train_ID;

-- 55. Retrieve Routes Where Distance is Greater Than 500 km
SELECT * FROM Route
WHERE Distance > 500.00;

-- 56. Get Earliest and Latest Arrival Time for a Specific Train
SELECT 
    MIN(Arrival_Time) AS Earliest_Arrival,
    MAX(Arrival_Time) AS Latest_Arrival
FROM Route
WHERE Train_ID = 102;

-- 57. List Routes Between Two Specific Stations (e.g., 201 and 202)
SELECT * FROM Route
WHERE Station_ID IN (201, 202);

-- 58. Count Routes Grouped by Station ID
SELECT Station_ID, COUNT(*) AS Total_Routes
FROM Route
GROUP BY Station_ID;

-- 59. Retrieve Routes with Departure After 10:00 AM
SELECT * FROM Route
WHERE Departure_Time > '10:00:00';

-- 60. Get Route Details Ordered by Distance in Descending Order
SELECT * FROM Route
ORDER BY Distance DESC;
-- 61. Retrieve All Admin Details
SELECT * FROM Admin;

-- 62. Get Admin Names and Their Roles
SELECT Name, Role FROM Admin;

-- 63. Find Admins with the Role of 'Ticketing Manager'
SELECT * FROM Admin
WHERE Role = 'Ticketing Manager';

-- 64. Count Total Admins by Role
SELECT Role, COUNT(*) AS Total_Admins
FROM Admin
GROUP BY Role;

-- 65. Retrieve Admins Whose Username Starts with 'a'
SELECT * FROM Admin
WHERE Username LIKE 'a%';

-- 66. Get Admin Details Based on Admin ID
SELECT * FROM Admin
WHERE Admin_ID = 3;

-- 67. List Distinct Roles Available in the Admin Table
SELECT DISTINCT Role FROM Admin;

-- 68. Count Total Number of Admins
SELECT COUNT(*) AS Total_Admins
FROM Admin;

-- 69. Retrieve Admins with 'Manager' in Their Role
SELECT * FROM Admin
WHERE Role LIKE '%Manager%';

-- 70. Get Admin Names Ordered by Name in Ascending Order
SELECT Name FROM Admin
ORDER BY Name ASC;
-- 71. Retrieve All Coach Details
SELECT * FROM Coach;

-- 72. Get Coach Types and Their Seat Capacities
SELECT Coach_Type, Total_Seats FROM Coach;

-- 73. Find Coaches Belonging to a Specific Train (e.g., Train_ID = 101)
SELECT * FROM Coach
WHERE Train_ID = 101;

-- 74. Count Total Coaches by Type
SELECT Coach_Type, COUNT(*) AS Total_Coaches
FROM Coach
GROUP BY Coach_Type;

-- 75. Retrieve Coaches with More Than 100 Seats
SELECT * FROM Coach
WHERE Total_Seats > 100;

-- 76. Get Coach Details for a Specific Coach ID
SELECT * FROM Coach
WHERE Coach_ID = 403;

-- 77. List Distinct Coach Types Available
SELECT DISTINCT Coach_Type FROM Coach;

-- 78. Count Total Number of Coaches
SELECT COUNT(*) AS Total_Coaches
FROM Coach;

-- 79. Find Coaches with 'AC' in Their Type
SELECT * FROM Coach
WHERE Coach_Type LIKE '%AC%';

-- 80. Retrieve Coach Details Ordered by Total Seats in Descending Order
SELECT * FROM Coach
ORDER BY Total_Seats DESC;
-- 81. Retrieve All Schedule Details
SELECT * FROM Schedule;

-- 82. Get Train IDs and Their Departure Dates
SELECT Train_ID, Departure_Date FROM Schedule;

-- 83. Find Schedules for a Specific Train (e.g., Train_ID = 101)
SELECT * FROM Schedule
WHERE Train_ID = 101;

-- 84. Count Total Schedules by Train
SELECT Train_ID, COUNT(*) AS Total_Schedules
FROM Schedule
GROUP BY Train_ID;

-- 85. Retrieve Schedules Where Departure Date is After '2025-03-15'
SELECT * FROM Schedule
WHERE Departure_Date > '2025-03-15';

-- 86. Get Earliest and Latest Departure Dates
SELECT 
    MIN(Departure_Date) AS Earliest_Departure,
    MAX(Departure_Date) AS Latest_Departure
FROM Schedule;

-- 87. Find Trains with the Same Departure and Arrival Date
SELECT * FROM Schedule
WHERE Departure_Date = Arrival_Date;

-- 88. Count Schedules Grouped by Arrival Date
SELECT Arrival_Date, COUNT(*) AS Total_Schedules
FROM Schedule
GROUP BY Arrival_Date;

-- 89. Retrieve Schedules Ordered by Departure Date in Ascending Order
SELECT * FROM Schedule
ORDER BY Departure_Date ASC;

-- 90. Get Schedule Details for a Specific Date (e.g., '2025-03-12')
SELECT * FROM Schedule
WHERE Departure_Date = '2025-03-12';
-- 91. Retrieve All Booking Agent Details
SELECT * FROM Booking_Agent;

-- 92. Get Agent Names and Their Agencies
SELECT Name, Agency_Name FROM Booking_Agent;

-- 93. Find Agents Belonging to a Specific Agency (e.g., 'Quick Travels')
SELECT * FROM Booking_Agent
WHERE Agency_Name = 'Quick Travels';

-- 94. Count Total Booking Agents by Agency
SELECT Agency_Name, COUNT(*) AS Total_Agents
FROM Booking_Agent
GROUP BY Agency_Name;

-- 95. Retrieve Booking Agents with a Specific Contact Number
SELECT * FROM Booking_Agent
WHERE Contact = '9876543210';

-- 96. List Distinct Travel Agencies
SELECT DISTINCT Agency_Name FROM Booking_Agent;

-- 97. Count Total Number of Booking Agents
SELECT COUNT(*) AS Total_Agents
FROM Booking_Agent;

-- 98. Retrieve Agents Whose Name Starts with 'A'
SELECT * FROM Booking_Agent
WHERE Name LIKE 'A%';

-- 99. Get Booking Agents Ordered by Name in Ascending Order
SELECT * FROM Booking_Agent
ORDER BY Name ASC;

-- 100. Find Agents Belonging to Agencies with 'Travel' in Their Name
SELECT * FROM Booking_Agent
WHERE Agency_Name LIKE '%Travel%';
-- 101. Retrieve All Discount Details
SELECT * FROM Discount;

-- 102. Get Discount Codes and Their Percentages
SELECT Discount_Code, Discount_Percentage FROM Discount;

-- 103. Find Discounts with a Percentage Greater Than 15%
SELECT * FROM Discount
WHERE Discount_Percentage > 15.00;

-- 104. Count Total Discounts by Percentage Range
SELECT 
    CASE
        WHEN Discount_Percentage <= 10 THEN 'Low Discount (0-10%)'
        WHEN Discount_Percentage <= 20 THEN 'Medium Discount (11-20%)'
        ELSE 'High Discount (21% and above)'
    END AS Discount_Range,
    COUNT(*) AS Total_Discounts
FROM Discount;
-- 105. Retrieve Discounts Applicable for New Users
SELECT * FROM Discount
WHERE Discount_Code LIKE '%NEWUSER%';

-- 106. List Distinct Discount Percentages
SELECT DISTINCT Discount_Percentage FROM Discount;

-- 107. Count Total Number of Discounts
SELECT COUNT(*) AS Total_Discounts
FROM Discount;

-- 108. Find Discount Codes Ending with '5'
SELECT * FROM Discount
WHERE Discount_Code LIKE '%5';

-- 109. Get Discount Codes Ordered by Discount Percentage in Descending Order
SELECT * FROM Discount
ORDER BY Discount_Percentage DESC;

-- 110. Retrieve Discount Details Where Discount Percentage is Between 10% and 20%
SELECT * FROM Discount
WHERE Discount_Percentage BETWEEN 10.00 AND 20.00;
-- 111. Retrieve All Cancellation Details
SELECT * FROM Cancellation2;

-- 112. Get Ticket IDs and Refund Amounts for Cancellations
SELECT Ticket2_ID, Refund_Amount FROM Cancellation2;

-- 113. Find Cancellations Due to 'Medical Emergency'
SELECT * FROM Cancellation2
WHERE Reason = 'Medical emergency';

-- 114. Count Total Cancellations by Reason
SELECT Reason, COUNT(*) AS Total_Cancellations
FROM Cancellation2
GROUP BY Reason;

-- 115. Retrieve Cancellations Where Refund Amount is Greater Than 1000
SELECT * FROM Cancellation2
WHERE Refund_Amount > 1000.00;

-- 116. Get Earliest and Latest Cancellation Dates
SELECT 
    MIN(Cancel_Date) AS Earliest_Cancellation,
    MAX(Cancel_Date) AS Latest_Cancellation
FROM Cancellation2;

-- 117. List Distinct Cancellation Reasons
SELECT DISTINCT Reason FROM Cancellation2;

-- 118. Count Total Number of Cancellations
SELECT COUNT(*) AS Total_Cancellations
FROM Cancellation2;

-- 119. Retrieve Cancellations Made After '2025-03-05'
SELECT * FROM Cancellation2
WHERE Cancel_Date > '2025-03-05';

-- 120. Get Cancellation Details Ordered by Refund Amount in Descending Order
SELECT * FROM Cancellation2
ORDER BY Refund_Amount DESC;
-- 121. Retrieve All Refund Rule Details
SELECT * FROM RefundRule;

-- 122. Get Rule Descriptions and Their Refund Percentages
SELECT Rule_Description, Refund_Percentage FROM RefundRule;

-- 123. Find Rules with a Refund Percentage Greater Than 50%
SELECT * FROM RefundRule
WHERE Refund_Percentage > 50.00;

-- 124. Count Total Rules by Validity Period
SELECT Validity_Period, COUNT(*) AS Total_Rules
FROM RefundRule
GROUP BY Validity_Period;

-- 125. Retrieve Rules Applicable Within 24 Hours
SELECT * FROM RefundRule
WHERE Validity_Period <= 24;

-- 126. Get Highest and Lowest Refund Percentages
SELECT 
    MAX(Refund_Percentage) AS Max_Refund,
    MIN(Refund_Percentage) AS Min_Refund
FROM RefundRule;

-- 127. List Distinct Validity Periods in Hours
SELECT DISTINCT Validity_Period FROM RefundRule;

-- 128. Count Total Number of Refund Rules
SELECT COUNT(*) AS Total_Rules
FROM RefundRule;

-- 129. Retrieve Refund Rules Where No Refund is Applicable
SELECT * FROM RefundRule
WHERE Refund_Percentage = 0.00;

-- 130. Get Refund Rules Ordered by Refund Percentage in Descending Order
SELECT * FROM RefundRule
ORDER BY Refund_Percentage DESC;
-- 131. Retrieve All Waitlist Details
SELECT * FROM Waitlist;

-- 132. Get Passenger IDs and Their Waitlist Status
SELECT Passenger_ID, Status FROM Waitlist;

-- 133. Find Passengers Who Are Still on the Waitlist
SELECT * FROM Waitlist
WHERE Status = 'Waiting';

-- 134. Count Total Passengers by Waitlist Status
SELECT Status, COUNT(*) AS Total_Passengers
FROM Waitlist
GROUP BY Status;

-- 135. Retrieve High-Priority Waitlist Passengers (Priority <= 3)
SELECT * FROM Waitlist
WHERE Priority <= 3;

-- 136. Get Highest and Lowest Priorities in the Waitlist
SELECT 
    MAX(Priority) AS Highest_Priority,
    MIN(Priority) AS Lowest_Priority
FROM Waitlist;

-- 137. List Distinct Waitlist Statuses
SELECT DISTINCT Status FROM Waitlist;

-- 138. Count Total Number of Passengers in the Waitlist
SELECT COUNT(*) AS Total_Passengers
FROM Waitlist;

-- 139. Retrieve Waitlist Details Ordered by Priority in Ascending Order
SELECT * FROM Waitlist
ORDER BY Priority ASC;

-- 140. Get Waitlist Records for a Specific Train (e.g., Train_ID = 104)
SELECT * FROM Waitlist
WHERE Train_ID = 104;
-- 141. Retrieve All Feedback Details
SELECT * FROM Feedback;

-- 142. Get Passenger IDs and Their Ratings
SELECT Passenger_ID, Rating FROM Feedback;

-- 143. Find Feedback with Ratings Greater Than 4
SELECT * FROM Feedback
WHERE Rating > 4;

-- 144. Count Total Feedbacks by Rating
SELECT Rating, COUNT(*) AS Total_Feedbacks
FROM Feedback
GROUP BY Rating;

--145. Retrieve Feedback with Comments Containing the Word 'Service'
SELECT * FROM Feedback
WHERE Comments LIKE '%service%';

-- 146. Get Average Rating for Each Train
SELECT Train_ID, AVG(Rating) AS Average_Rating
FROM Feedback
GROUP BY Train_ID;

-- 147. List Distinct Ratings Given by Passengers
SELECT DISTINCT Rating FROM Feedback;

-- 148. Count Total Number of Feedback Entries
SELECT COUNT(*) AS Total_Feedbacks
FROM Feedback;

-- 149. Retrieve Feedback Where Rating is Less Than or Equal to 3
SELECT * FROM Feedback
WHERE Rating <= 3;

-- 150. Get Feedback Details Ordered by Rating in Descending Order
SELECT * FROM Feedback
ORDER BY Rating DESC;

---151.List all passengers with their booked train details.

SELECT P.Passenger_ID, P.Name AS Passenger_Name, T.Train_Name, T.Source, T.Destination, Ti.Seat_Number, Ti.Class, Ti.Status
FROM Passenger P
JOIN Ticket Ti ON P.Passenger_ID = Ti.Passenger_ID
JOIN Train T ON Ti.Train_ID = T.Train_ID;

--152.Show all ticket details with payment status.

SELECT Ti.Ticket_ID, P.Name AS Passenger_Name, T.Train_Name, Ti.Class, Ti.Fare, Ti.Status, Pay.Payment_Mode, Pay.Payment_Status
FROM Ticket Ti
JOIN Passenger P ON Ti.Passenger_ID = P.Passenger_ID
JOIN Train T ON Ti.Train_ID = T.Train_ID
LEFT JOIN Payment1 Pay ON Ti.Ticket_ID = Pay.Ticket_ID;

--153.List trains along with their routes and respective station details.

SELECT T.Train_ID, T.Train_Name, S.Station_Name, S.Location, R.Arrival_Time, R.Departure_Time, R.Distance
FROM Train T
JOIN Route R ON T.Train_ID = R.Train_ID
JOIN Station S ON R.Station_ID = S.Station_ID
ORDER BY T.Train_ID, R.Arrival_Time;

--154.Get payment details along with passenger and train information.

SELECT Pay.Payment_ID, P.Name AS Passenger_Name, T.Train_Name, Ti.Seat_Number, Ti.Class, Pay.Amount, Pay.Payment_Mode, Pay.Payment_Status
FROM Payment1 Pay
JOIN Ticket Ti ON Pay.Ticket_ID = Ti.Ticket_ID
JOIN Passenger P ON Ti.Passenger_ID = P.Passenger_ID
JOIN Train T ON Ti.Train_ID = T.Train_ID;

--155. Retrieve passengers who booked a specific train and its status.

SELECT P.Passenger_ID, P.Name, T.Train_Name, Ti.Seat_Number, Ti.Class, Ti.Status
FROM Passenger P
JOIN Ticket Ti ON P.Passenger_ID = Ti.Passenger_ID
JOIN Train T ON Ti.Train_ID = T.Train_ID
WHERE T.Train_Name = 'Rajdhani Express';

--156.Show pending or waitlisted tickets with passenger and payment details.
SELECT Ti.Ticket_ID, P.Name AS Passenger_Name, T.Train_Name, Ti.Class, Ti.Status, Pay.Payment_Status
FROM Ticket Ti
JOIN Passenger P ON Ti.Passenger_ID = P.Passenger_ID
JOIN Train T ON Ti.Train_ID = T.Train_ID
LEFT JOIN Payment1 Pay ON Ti.Ticket_ID = Pay.Ticket_ID
WHERE Ti.Status IN ('Waitlisted', 'Pending');

--157. List canceled tickets with passenger and train details.
SELECT Ti.Ticket_ID, P.Name AS Passenger_Name, T.Train_Name, Ti.Class, Ti.Status, Pay.Payment_Status
FROM Ticket Ti
JOIN Passenger P ON Ti.Passenger_ID = P.Passenger_ID
JOIN Train T ON Ti.Train_ID = T.Train_ID
LEFT JOIN Payment1 Pay ON Ti.Ticket_ID = Pay.Ticket_ID
WHERE Ti.Status = 'Cancelled';

--158.Get passengers along with station details of their departure and destination.

SELECT P.Name AS Passenger_Name, T.Train_Name, S1.Station_Name AS Source_Station, S2.Station_Name AS Destination_Station
FROM Passenger P
JOIN Ticket Ti ON P.Passenger_ID = Ti.Passenger_ID
JOIN Train T ON Ti.Train_ID = T.Train_ID
JOIN Route R1 ON T.Train_ID = R1.Train_ID AND R1.Distance = 0.00
JOIN Route R2 ON T.Train_ID = R2.Train_ID AND R2.Distance = 
   (SELECT MAX(Distance) FROM Route WHERE Train_ID = T.Train_ID)
JOIN Station S1 ON R1.Station_ID = S1.Station_ID
JOIN Station S2 ON R2.Station_ID = S2.Station_ID;

--159.Show total revenue collected per train.
SELECT T.Train_ID, T.Train_Name, SUM(Pay.Amount) AS Total_Revenue
FROM Train T
JOIN Ticket Ti ON T.Train_ID = Ti.Train_ID
JOIN Payment1 Pay ON Ti.Ticket_ID = Pay.Ticket_ID
WHERE Pay.Payment_Status = 'Successful'
GROUP BY T.Train_ID, T.Train_Name;

--160.List trains and count of confirmed tickets per train.
SELECT T.Train_ID, T.Train_Name, COUNT(Ti.Ticket_ID) AS Confirmed_Tickets
FROM Train T
JOIN Ticket Ti ON T.Train_ID = Ti.Train_ID
WHERE Ti.Status = 'Confirmed'
GROUP BY T.Train_ID, T.Train_Name;

--161. **Retrieve Passenger Names who booked AC First Class Tickets**
SELECT Name 
FROM Passenger 
WHERE Passenger_ID IN (
    SELECT Passenger_ID 
    FROM Ticket 
    WHERE Class = 'AC First Class'
);


--162. **List Train Names where Booking is Confirmed**

SELECT Train_Name 
FROM Train 
WHERE Train_ID IN (
    SELECT Train_ID 
    FROM Ticket 
    WHERE Status = 'Confirmed'
);


--- 163. **Find Passengers who made Payments via Credit Card**

SELECT Name 
FROM Passenger 
WHERE Passenger_ID IN (
    SELECT Passenger_ID 
    FROM Ticket 
    WHERE Ticket_ID IN (
        SELECT Ticket_ID 
        FROM Payment1 
        WHERE Payment_Mode = 'Credit Card'
    )
);


--- 164. **Retrieve Route Details of Trains having more than 600 Seats**

SELECT * 
FROM Route 
WHERE Train_ID IN (
    SELECT Train_ID 
    FROM Train 
    WHERE Total_Seats > 600
);

---165. **List Admin Names who manage Ticketing**
SELECT Name 
FROM Admin 
WHERE Role = 'Ticketing Manager';


