/* Customer_Count — runs the customer-counting queries from this repo on
 * Jenner.  The original Customer_Count.sql reads a `customers` table and a
 * `sakila.customer` table; here a small in-line `customers` table stands in
 * for that external source so the queries run anywhere.  The query logic
 * (COUNT(*) and COUNT(gender)) is unchanged.
 */

/* Sample customers table (stands in for the external / sakila source) */
data customers;
  infile datalines dsd;
  input customer_id gender $ first_name $ last_name $;
  datalines;
1,M,MARY,SMITH
2,F,PATRICIA,JOHNSON
3,M,LINDA,WILLIAMS
4,F,BARBARA,JONES
5,M,ELIZABETH,BROWN
6,F,JENNIFER,DAVIS
7,M,MARIA,MILLER
8,F,SUSAN,WILSON
9,M,MARGARET,MOORE
10,F,DOROTHY,TAYLOR
11,M,LISA,ANDERSON
12,F,NANCY,THOMAS
;
run;

proc sql;
  /* Count the number of customers */
  select count(*) as customer_count from customers;
  /* Count the number of customers with a recorded gender */
  select count(gender) as gender_count from customers;
quit;
