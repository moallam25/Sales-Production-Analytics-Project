------------------------------------ INSERT VALUES ----------------------------
USE SERA;
-----------------------------SERA.Categories
------------------------- Categories -------------------------
INSERT INTO SERA.Categories (Category_name, Description)
VALUES
('Modern', 'Modern style carpets with contemporary patterns and colors suitable for modern homes'),
('Classic', 'Traditional carpets featuring antique designs and rich details'),
('HandMade', 'High-quality handmade carpets crafted with premium materials'),
('Turkish', 'Turkish-style carpets known for their soft texture and unique oriental patterns'),
('Regular', 'Standard everyday carpets suitable for general home use'),
('Carpet Cover', 'Protective carpet covers designed to preserve and enhance carpet durability');

------------------------- Products -------------------------
DECLARE @i INT = 1;

DECLARE @Names TABLE (Name VARCHAR(60));
INSERT INTO @Names VALUES
('Rezona'),('Moderna'),('Classic'),('Keliem'),('Shag'),('New_Rezona'),
('Life'),('Hatrik'),('Asila'),('El-kashash'),('Magro'),('Orgway'),
('Maxima'),('Maxim'),('Aseil'),('Kady'),('Dema'),('Luxary'),('Panorama'),
('Shidwan'),('Nardin'),('Kalma'),('Raad'),('Badia'),('Silver'),('Gold'),
('Argentina'),('Rawaa'),('Sedra'); 


DECLARE @SizeSalary TABLE(Size VARCHAR(60), Salary DECIMAL(10,2));
INSERT INTO @SizeSalary VALUES
('1.6*2.2', 1750), ('2*3', 2800), ('2.4*3.4', 4100), ('3*4', 6000),
('1.6*2.35', 1750), ('1*2', 1000), ('1.2*2', 1250), ('0.5*0.8', 210),
('2*2.85', 2500), ('1.95*2.85', 2000);


DECLARE @Colors TABLE(Color VARCHAR(20));
INSERT INTO @Colors VALUES
('Beige & White'),('Beige & Brown'),('Navy & Black'),
('Brown & Cream'),('Beige & Grey'),('Navy & Grey');


DECLARE @Name VARCHAR(60), @Size VARCHAR(60), @Salary DECIMAL(10,2);
DECLARE @CategoryID INT, @ProductCost DECIMAL(10,2), @Color VARCHAR(20);


WHILE @i <= 1000
BEGIN

SET @Name = (SELECT TOP 1 Name FROM @Names ORDER BY NEWID());


SELECT TOP 1 @Size = Size, @Salary = Salary
FROM @SizeSalary
ORDER BY NEWID();


SET @CategoryID = (SELECT TOP 1 Category_id FROM SERA.Categories ORDER BY NEWID());

-- 30% discount on the Regular category (CategoryID=1004)
IF @CategoryID = 1004
SET @Salary = @Salary * 0.7;


SET @Color = (SELECT TOP 1 Color FROM @Colors ORDER BY NEWID());

 INSERT INTO SERA.Products (Product_name, Size, Color, Salary, Category_id)
 VALUES (@Name, @Size, @Color, CAST(@Salary AS DECIMAL(10,2)), @CategoryID);

    SET @i = @i + 1;
END
------
SELECT * FROM SERA.Products
------------------------------------------------------------

----------------------------------------Traders-------------------------------
INSERT INTO SERA.Traders (Trader_Name,Segment,Phone,Email,City,Join_Date)
VALUES
('Allam Group', 'VIP', '+201207003896', 'allam@example.com', 'Alexandria', '2022-01-15'),
('Menesi Group', 'Class A', '+201002345678', 'menesi@example.com', 'Cairo', '2022-03-20'),
('ELmotheda Group', 'Class B', '+201003456789', 'elmotheda@example.com', 'Giza', '2022-05-10'),
('Shehab Group', 'Class C', '+201004567890', 'shehab@example.com', 'Cairo', '2022-07-05'),
('Carpet Home Group', 'VIP', '+201005678901', 'carpethome@example.com', 'Alexandria', '2022-02-12'),
('ELkafas Group', 'Class A', '+201006789012', 'elkafas@example.com', 'Giza', '2022-06-18'),
('Gamal Habib Group', 'Class B', '+201007890123', 'gamalhabib@example.com', 'Cairo', '2022-04-25'),
('BrotherHood Group', 'Class C', '+201008901234', 'brotherhood@example.com', 'Alexandria', '2022-08-30'),
('Eagles Group', 'VIP', '+201009012345', 'eagles@example.com', 'Giza', '2022-09-15');

SELECT * FROM SERA.Traders;

---------------------------------------Customers-------------------------
DECLARE @u INT = 1;

WHILE @u <= 450
BEGIN
    DECLARE 
 @CNAME VARCHAR(70),
 @SEGMENT VARCHAR(20),
 @Phone VARCHAR(14),
 @Email VARCHAR(60),
 @City VARCHAR(60),
 @Prefix VARCHAR(3);

    SET @CNAME = CONCAT('Customer', CAST(@u AS VARCHAR(20)));

    SELECT TOP 1 @SEGMENT = SegmentVal
    FROM (VALUES ('VIP'), ('CLASS A'), ('CLASS B'), ('CLASS C')) AS SEG(SegmentVal)
    ORDER BY NEWID();

	SELECT TOP 1 @Prefix = Prefix
    FROM (VALUES ('010'), ('011'), ('012'), ('015')) AS Prefixes(Prefix)
    ORDER BY NEWID();

    SET @Phone = CONCAT(@Prefix , RIGHT(CONVERT(VARCHAR(8), ABS(CHECKSUM(NEWID())) % 100000000), 8));

    SET @Email = LOWER(CONCAT('customer', @u, '@example.com'));

    SELECT TOP 1 @City = CityName
    FROM (VALUES ('Cairo'), ('Alex'), ('Giza'), ('Aswan'), ('Luxor')) AS Cities(CityName)
    ORDER BY NEWID();

    INSERT INTO SERA.Customers ( Customer_name, Customer_Segment, Phone, Email, City )
    VALUES (@CNAME, @SEGMENT, @Phone, @Email,@City);

    SET @u = @u + 1;
END;
SELECT * FROM SERA.Customers 

-------------------------------------- Factory------------------------
INSERT INTO SERA.Factory(Factory_name,Location,Capacity_perday,Capacity_perMonth,Status) 
VALUES 
('Alexandrai Factory ','Alexandrai' , 1000 , 22000 ,'Active'),
('Cairo Factory ' ,'Cairo' , 1200, 26400, 'Active'),
('Mansoura Factory', 'Mansoura', 1100, 24200, 'Active'),
('Delta Factory', 'Tanta', 900, 19800, 'Active');

SELECT * FROM SERA.Factory ;

------------------------------------ Branches -------------------------------
INSERT INTO SERA.Branches
(Branch_name, Location, Manager, Phone, Branch_Type, Active_Flag)
VALUES
('Cairo Central', 'Cairo', 'Ahmed El-Sayed', '01012345678', 'Retail', 1),
('Alexandria Down Town', 'Alexandria', 'Mona Hossam', '01234567890', 'Retail', 1),
('Giza Mall', 'Giza', 'Khaled Samir', '01123456789', 'Wholesale', 1),
('Tanta Plaza', 'Tanta', 'Sara Mahmoud', '01098765432', 'Retail', 1),
('Mansoura Branch', 'Mansoura', 'Omar Fathi', '01209876543', 'Wholesale', 1),
('Alexandria Plaza', 'Alexandria', 'Hassan Youssef', '01211223344', 'Retail', 1),
('Beheira Branch', 'Beheira', 'Nadia Adel', '01022334455', 'Wholesale', 1),
('Upper Egypt Branch', 'Assiut', 'Mohamed Kamal', '01133445566', 'Retail', 1),
('Kafr El-Sheikh Branch', 'Kafr El-Sheikh', 'Salma Fathy', '01244556677', 'Wholesale', 1);

SELECT * FROM SERA.Branches ;

--------------------------------------------PAYMENT METHOD ----------------
INSERT INTO SERA.Payment_Methods (PaymentMethod_Name)
VALUES
('Cash'),('Credit Card'),('Debit Card'),('Mobile Payment'),('Bank Transfer');
 
SELECT * FROM SERA.Payment_Methods ; 
------------------------------------------------Slaes_Date -------------------
DECLARE @StartDate DATE = '2025-01-01';
DECLARE @EndDate DATE = '2025-12-31';
DECLARE @CurrentDate DATE = @StartDate;

WHILE @CurrentDate <= @EndDate
BEGIN
INSERT INTO SERA.Sales_Date (Full_Date, Year, Month, Quarter)
VALUES (@CurrentDate,YEAR(@CurrentDate), MONTH(@CurrentDate), DATEPART(QUARTER, @CurrentDate));

SET @CurrentDate = DATEADD(DAY, 1, @CurrentDate);
END;

SELECT * FROM SERA.Sales_Date; 
------------------------------------------- Orders -----------------
DECLARE @x INT = 1;


WHILE @x <= 450
BEGIN
    DECLARE 
    @OrderDate_id INT,
    @PaymentMethod_id INT,
    @Order_Status VARCHAR(60),
    @Shipping_Date DATE;
    SELECT TOP 1 @OrderDate_id = Date_id FROM SERA.Sales_Date ORDER BY NEWID();
    SELECT TOP 1 @PaymentMethod_id = PaymentMethod_id FROM SERA.Payment_Methods ORDER BY NEWID();

    SELECT TOP 1  @Order_Status = StatusVal
    FROM (VALUES ('Completed'), ('Shipped') ,('Pending')) AS Status(StatusVal)
    ORDER BY NEWID();

    SELECT @Shipping_Date = DATEADD(DAY, (ABS(CHECKSUM(NEWID())) % 7) + 1, Full_Date)
    FROM SERA.Sales_Date
    WHERE Date_id = @OrderDate_id;

    INSERT INTO SERA.Orders (Date_id,PaymentMethod_id,Order_Status,Shipping_Date)
    VALUES (@OrderDate_id,@PaymentMethod_id,@Order_Status,@Shipping_Date);
    SET @x = @x + 1;
END;

SELECT * FROM SERA.orders ;


----------------------------------------------- Fact_Sales ------------------------------
DECLARE @o INT = 1;


WHILE @o <= 800
BEGIN
    DECLARE 
@product_id INT, @trader_id INT, @customer_id INT, @branch_id INT,
@order_id INT, @date_id INT, @quantity INT, @price DECIMAL(10,2),
@discount DECIMAL(10,2),@discountRate DECIMAL(5,2),@Total_Amount DECIMAL(10,2) , @return_flag BIT, @isCancelled BIT, @isPromotion BIT;

SELECT TOP 1 @order_id = Order_id FROM SERA.Orders ORDER BY NEWID();
SELECT TOP 1 @trader_id = Trader_id FROM SERA.Traders ORDER BY NEWID();
SELECT TOP 1 @customer_id = Customer_id FROM SERA.Customers ORDER BY NEWID();
SELECT TOP 1 @branch_id = Branch_id FROM SERA.Branches ORDER BY NEWID();
SELECT TOP 1 @date_id = Date_id FROM SERA.Sales_Date ORDER BY NEWID();

SELECT TOP 1
 @product_id = Product_id, @price = Salary
 FROM SERA.Products
 ORDER BY NEWID();

IF @trader_id IS NOT NULL
BEGIN
    SET @quantity = (ABS(CHECKSUM(NEWID())) % 81) + 20;
END
ELSE
BEGIN
    SET @quantity = (ABS(CHECKSUM(NEWID())) % 6) + 1;
END;

SET @discountRate = (ABS(CHECKSUM(NEWID())) % 16 + 5);

SET @discount = ROUND((@quantity * @price) * (@discountRate / 100.0), 2);

SET @Total_Amount = ROUND(@quantity * @price ,2);

SET @return_flag = CASE WHEN ABS(CHECKSUM(NEWID())) % 100 < 5 THEN 1 ELSE 0 END;
SET @isCancelled = CASE WHEN ABS(CHECKSUM(NEWID())) % 100 < 3 THEN 1 ELSE 0 END;
SET @isPromotion = CASE WHEN ABS(CHECKSUM(NEWID())) % 100 < 20 THEN 1 ELSE 0 END;

    INSERT INTO SERA.Fact_Sales ( Product_id, Trader_id,Customer_id,Branch_id,Order_id,Date_id,
        Quantity, Unit_Price, Discount_amount,Total_Amount, Return_Flag, IsCancelled, IsPromotion)
    VALUES ( @product_id, @trader_id, @customer_id, @branch_id, @order_id, @date_id,
        @quantity,@price, @discount,@Total_Amount , @return_flag, @isCancelled, @isPromotion);
    SET @o = @o + 1;
END;

--------------------------------------------------- FACT PRODUCED -----------------
DECLARE @o INT = 1;

WHILE @o <= 500
BEGIN
    DECLARE
        @product_id INT,
        @factory_id INT,
        @date_id INT,
        @QuantityProduced INT,
        @Unit_Production_Cost DECIMAL(10,2),
        @Operating_Cost DECIMAL(10,2),
        @Labor_Cost DECIMAL(10,2),
        @Electricity_Cost DECIMAL(10,2),
		@Salary DECIMAL(10,2),
        @Maintenance_Cost DECIMAL(10,2);

    
    SELECT TOP 1 @product_id = Product_id ,@Salary=Salary  FROM SERA.Products ORDER BY NEWID();
    SELECT TOP 1 @factory_id = Factory_id FROM SERA.Factory ORDER BY NEWID();
    SELECT TOP 1 @date_id = Date_id FROM SERA.Sales_Date ORDER BY NEWID();

    
    SET @QuantityProduced = (ABS(CHECKSUM(NEWID())) % 100) + 10; 

    SET  @Unit_Production_Cost = ROUND(@Salary * 0.7, 2) 


    SET @Operating_Cost = ROUND(@QuantityProduced * @Unit_Production_Cost, 2);
    SET @Labor_Cost = ROUND(@Operating_Cost * 0.4, 2);
    SET @Electricity_Cost = ROUND(@Operating_Cost * 0.3, 2);
    SET @Maintenance_Cost = ROUND(@Operating_Cost * 0.1, 2);

    
    INSERT INTO SERA.Fact_Production
    (Product_id, Factory_id, Date_id, QuantityProduced, Unit_Production_Cost,
     Operating_Cost, Labor_Cost, Electricity_Cost, Maintenance_Cost)
    VALUES
    (@product_id, @factory_id, @date_id, @QuantityProduced, @Unit_Production_Cost,
     @Operating_Cost, @Labor_Cost, @Electricity_Cost, @Maintenance_Cost);

    SET @o = @o + 1;
END;


