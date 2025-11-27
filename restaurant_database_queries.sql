IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Jomato]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Jomato](
        [OrderId] [int] NOT NULL PRIMARY KEY,
        [RestaurantName] [varchar](255) NOT NULL,
        [RestaurantType] [varchar](255) NOT NULL,
        [Rating] [float] NULL,
        [NumberOfRatings] [int] NULL,
        [AverageCost] [int] NULL,
        [OnlineOrder] [varchar](50) NULL,
        [TableBooking] [varchar](50) NULL,
        [CuisinesType] [varchar](500) NULL,
        [Area] [varchar](255) NULL,
        [LocalAddress] [varchar](255) NULL,
        [DeliveryTime] [int] NULL
    )
END
GO

-- Task 1: Create a user-defined functions to stuff the Chicken into 'Quick Bites'. Eg: 'Quick Chicken Bites'.
IF OBJECT_ID('dbo.StuffChicken', 'FN') IS NOT NULL
    DROP FUNCTION dbo.StuffChicken;
GO

CREATE FUNCTION dbo.StuffChicken (@RestaurantType VARCHAR(255))
RETURNS VARCHAR(255)
AS
BEGIN
    DECLARE @Result VARCHAR(255);
    
    IF @RestaurantType = 'Quick Bites'
    BEGIN
        SET @Result = STUFF(@RestaurantType, 7, 0, 'Chicken ');
    END
    ELSE
    BEGIN
        SET @Result = @RestaurantType;
    END

    RETURN @Result;
END;
GO

-- Task 2: Use the function to display the restaurant name and cuisine type which has the maximum number of rating.
SELECT TOP 1 
    RestaurantName, 
    CuisinesType,
    dbo.StuffChicken(RestaurantType) AS ModifiedRestaurantType
FROM Jomato
ORDER BY No_of_Rating DESC;
GO

-- Task 3: Create a Rating Status column to display the rating as 'Excellent' if it has more the 4 start rating, 'Good' if it has above 3.5 and below 4 star rating, 'Average' if it is above 3 and below 3.5 and 'Bad' if it is below 3 star rating
SELECT 
    RestaurantName,
    Rating,
    CASE 
        WHEN Rating > 4 THEN 'Excellent'
        WHEN Rating > 3.5 AND Rating <= 4 THEN 'Good'
        WHEN Rating > 3 AND Rating <= 3.5 THEN 'Average'
        ELSE 'Bad'
    END AS RatingStatus
FROM Jomato;
GO

-- Task 4: Find the Ceil, floor and absolute values of the rating column and display the current date and separately display the year, month_name and day.
SELECT 
    Rating,
    CEILING(Rating) AS RatingCeil,
    FLOOR(Rating) AS RatingFloor,
    ABS(Rating) AS RatingAbs,
    GETDATE() AS CurrentDate,
    YEAR(GETDATE()) AS CurrentYear,
    DATENAME(MONTH, GETDATE()) AS CurrentMonthName,
    DAY(GETDATE()) AS CurrentDay
FROM Jomato;
GO

-- Task 5: Display the restaurant type and total average cost using rollup.
SELECT 
    RestaurantType, 
    SUM(AverageCost) AS TotalAverageCost
FROM Jomato
GROUP BY RestaurantType WITH ROLLUP;
GO
