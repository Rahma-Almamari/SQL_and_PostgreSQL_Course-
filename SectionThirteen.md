# Database-Side Validation and Constraints

**THis section contain the following lessons:**

## 1. Creating and Viewing Tables

![validation](./images/14.1.1.png)

![validation](./images/14.1.2.png)

![validation](./images/14.1.3.png)

## 2. Applying a Constraint

![validation](./images/14.2.1.png)

Becuase we do not have validation we was able to insert a product with no price which is wrong so we need now to add some validation and we can do that by following ways:

1. adding `NOT NULL` in the create table query.

![validation](./images/14.2.2.png)

![validation](./images/14.2.3.png)

2. adding `default` for the column value.

![validation](./images/14.2.4.png)

![validation](./images/14.2.5.png)

Also we can set some column to have a unique value by using `UNIQUE`

![validation](./images/14.2.6.png)

![validation](./images/14.2.7.png)

~~NOTE:~~
To remove constraini -> `ALTER TABLE table_name DROP CONSTRAINI constraini_name;`

![validation](./images/14.2.8.png)

![validation](./images/14.2.9.png)

![validation](./images/14.2.10.png)

## 3. Check Validation

![validation](./images/14.3.1.png)

![validation](./images/14.3.2.png)

![validation](./images/14.3.3.png)

![validation](./images/14.3.4.png)

## 4. So Where Are We Applying Validation?

![validation](./images/14.4.1.png)

![validation](./images/14.4.2.png)

