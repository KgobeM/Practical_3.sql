----Find all records where Size is missing and the purchase_amount is greater than 50---

SELECT customer_id,
        size,
        purchase_amount,
        item_purchased,
FROM shopping_trends_1.shopping_trends_2.shopping_trends_3,
WHERE purchase_amount >'50';

---List the total number of purchases grouped by Season, treating NULL values as unknown season---

SELECT
COALESCE (Season, 'Unknown Season') AS Season,
COUNT (*) AS total_purchase,
FROM shopping_trends_1.shopping_trends_2.shopping_trends_3,
GROUP BY 
COALESCE (Season, 'Unknown Season');

---Count how many customers used each Payment Method, treating NULLs as not provided.---

SELECT 
COALESCE ( Payment_Method, 'Not Provided') AS Payment_Method,
COUNT (*) AS customers
FROM shopping_trends_1.shopping_trends_2.shopping_trends_3,
GROUP BY
COALESCE (Payment_Method, 'Not Provided');

----Show customers where Promo Code Used is NULL and Review Rating is below 3.0.
SELECT *
FROM shopping_trends_1.shopping_trends_2.shopping_trends_3,
WHERE PROMO_CODE_USED IS NUll 
AND review_rating  <3.0;

------Group customers by Shipping Type, and return the average purchase_amount, treating missing values as 0---

   SELECT
        Shipping_Type,
        AVG(COALESCE(Purchase_Amount, 0)) AS Average_Purchase_Amount
        FROM shopping_trends_1.shopping_trends_2.shopping_trends_3,
        GROUP BY Shipping_Type;

----Display the number of purchases per Location only for those with more than 5 purchases and no NULL Payment Method--


SELECT 
      Location,
      COUNT(*) AS NumberOfPurchases
      FROM shopping_trends_1.shopping_trends_2.shopping_trends_3,
      WHERE 
      PAYMENT_METHOD IS NOT NULL
      GROUP BY 
      Location
      HAVING 
      COUNT(*) > 5;

      ---- Create a column Spender Category that classifies customers using CASE 'High' if amount > 80, 'Medium' if BETWEEN 50 AND 80,---

 SELECT 
    customer_id,
    COALESCE(purchase_amount, 0) AS purchase_amount,
    CASE
    WHEN COALESCE(purchase_amount, 0) > 80 THEN 'High'
    WHEN COALESCE(purchase_amount, 0) BETWEEN 50 AND 80 THEN 'Medium'
    ELSE 'Low'
    END AS spender_category
    FROM shopping_trends_1.shopping_trends_2.shopping_trends_3;

----Find customers who have no Previous Purchases value but whose Color is not NULL.---

SELECT 
    customer_id,
    color,
    previous_purchases
    FROM shopping_trends_1.shopping_trends_2.shopping_trends_3
    WHERE previous_purchases IS NULL
    AND color IS NOT NULL;

    ----Group records by Frequency of Purchases and show the total amount spent per group, treating NULL frequencies as 'Unknown'.---

SELECT 
    COALESCE(frequency_of_purchases, 'Unknown') AS frequency_of_purchases,
    SUM(purchase_amount) AS total_purchase_amount
    FROM shopping_trends_1.shopping_trends_2.shopping_trends_3
    GROUP BY COALESCE(frequency_of_purchases, 'Unknown');

    ---Display a list of all Category values with the number of times each was purchased, excluding rows where Categoryis NULL. Expected Columns: Category, Total Purchases---

    SELECT 
         category,
         COUNT(*) AS total_purchases
         FROM shopping_trends_1.shopping_trends_2.shopping_trends_3
         WHERE category IS NOT NULL
         GROUP BY category;
    
   ---- Return the top 5 Locations with the highest total purchase_amount, replacing NULLs in amount with 0. Expected Columns: Location, Total purchase_amount---
   SELECT 
         location,
        SUM(COALESCE(purchase_amount, 0)) AS total_purchase_amount
        FROM shopping_trends_1.shopping_trends_2.shopping_trends_3
        GROUP BY location
        ORDER BY total_purchase_amount DESC
        LIMIT 5;

        ----- Group customers by Gender and Size, and count how many entries have a NULL Color----

        SELECT 
            Gender,
            Size,
            COUNT(*) AS Null_Color_Count
            FROM shopping_trends_1.shopping_trends_2.shopping_trends_3
            WHERE 
            Color IS NULL
            GROUP BY 
            Gender, Size;

---- Identify all Item Purchased where more than 3 purchases had NULL Shipping type---

            SELECT
                item_purchased,
                COUNT(*) AS Null_Shipping_Count
                FROM  shopping_trends_1.shopping_trends_2.shopping_trends_3
                WHERE shipping_type IS NULL
                GROUP BY item_purchased
                HAVING 
                COUNT(*) > 3;

----Show a count of how many customers per Payment Method have NULL Review rating----

SELECT 
    payment_method,
    COUNT(*) AS Missing_Review_Rating_Count
    FROM shopping_trends_1.shopping_trends_2.shopping_trends_3
    WHERE review_rating IS NULL
    GROUP BY payment_method;

    ---Group by Category and return the average Review Rating, replacing NULLs with 0, and filter only where average is greater than 3.5.----
    
SELECT 
    category,
    AVG(COALESCE(review_rating, 0)) AS Avg_Review_Rating
    FROM shopping_trends_1.shopping_trends_2.shopping_trends_3
    GROUP BY Category
    HAVING AVG(COALESCE(review_rating, 0)) > 3.5;

    ---- List all Colors that are missing (NULL) in at least 2 rows and the average Age of customers for those rows.---

    SELECT 
    Color,
    AVG(Age) AS Average_Age
    FROM shopping_trends_1.shopping_trends_2.shopping_trends_3
    WHERE 
    Color IS NULL
    GROUP BY 
    Color
    HAVING 
    COUNT(*) >= 2;

----Use CASE to create a column Delivery Speed: 'Fast' if Shipping Type is 'Express' or 'Next Day Air', 'Slow' if 'Standard', 'Other' for all else including NULL. Then count how many customers fall into each category.---

SELECT
    CASE
    WHEN shipping_type IN ('Express', 'Next Day Air') THEN 'Fast'
    WHEN shipping_type = 'Standard' THEN 'Slow'
    ELSE 'Other'
    END AS delivery_spend,
    COUNT(*) AS Customer_Count
    FROM shopping_trends_1.shopping_trends_2.shopping_trends_3
    GROUP BY 
    CASE
    WHEN shipping_type IN ('Express', 'Next Day Air') THEN 'Fast'
    WHEN shipping_type= 'Standard' THEN 'Slow'
    ELSE 'Other'
    END;

----Find customers whose purchase_amount is NULL and whose Promo Code Used is 'Yes'.--- 

SELECT 
    customer_id,
    purchase_amount,
    promo_code_used
    FROM shopping_trends_1.shopping_trends_2.shopping_trends_3
    WHERE 
    purchase_amount IS NULL
    AND promo_code_used = 'Yes';

---- Group by Location and show the maximum Previous Purchases, replacing NULLs with 0, only where the average rating is above 4.0.---

SELECT
    Location,
    MAX(COALESCE(previous_purchases, 0)) AS max_previous_purchases,
    AVG(review_rating) AS average_review_rating
    FROM shopping_trends_1.shopping_trends_2.shopping_trends_3
    GROUP BY Location
    HAVING AVG(review_rating) > 4.0;

----. Show customers who have a NULL Shipping Type but made a purchase in the range of 30 to 70 USD.----

SELECT 
    customer_id,
    shipping_type,
    purchase_amount,
    item_purchased
    FROM shopping_trends_1.shopping_trends_2.shopping_trends_3
    WHERE shipping_type IS NULL
    AND purchase_amount BETWEEN 30 AND 70;






                



    

