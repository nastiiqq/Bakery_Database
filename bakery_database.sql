-- Bakery Database - CSCI 300 Database Management, Fall 2026 - Group 4
-- Anastasiia Vasylieva, Andrii Vasyliev, Christian Pineda
-- Creates the Bakery schema, loads the data, runs the queries and creates the views.
-- Safe to run more than once: it starts by dropping the Bakery database.

DROP DATABASE IF EXISTS Bakery;

CREATE DATABASE IF NOT EXISTS Bakery;
USE Bakery;
CREATE TABLE IF NOT EXISTS Locations(
    Branch_Number INT PRIMARY KEY AUTO_INCREMENT,
    Address VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL,
    State CHAR(2) NOT NULL,
    Opening_Hours VARCHAR(100),
    Phone_Number VARCHAR(25)
);

CREATE TABLE IF NOT EXISTS Categories(
    Category_Name VARCHAR(50) PRIMARY KEY,
    Number_of_Products INT NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS Employees(
    Employee_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Phone_Number VARCHAR(25),
    Address VARCHAR(150),
    Salary DECIMAL(10, 2) NOT NULL,
    Branch_Number INT NOT NULL,
    CONSTRAINT employees_fk_branch_num FOREIGN KEY (Branch_Number) REFERENCES Locations(Branch_Number)
);

CREATE TABLE IF NOT EXISTS Products(
    Product_Name VARCHAR(100) PRIMARY KEY,
    Category_Name VARCHAR(50) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    CONSTRAINT products_fk_category FOREIGN KEY (Category_Name) REFERENCES Categories(Category_Name)
);

CREATE TABLE IF NOT EXISTS Ingredients(
    Product_Name VARCHAR(100) PRIMARY KEY,
    Ingredients TEXT NOT NULL,
    Equipment VARCHAR(150),
    CONSTRAINT ingedients_fk_product FOREIGN KEY (Product_Name) REFERENCES Products(Product_Name)
);

CREATE TABLE IF NOT EXISTS Orders(
    Order_ID INT PRIMARY KEY AUTO_INCREMENT,
    Customer_Name VARCHAR(100) NOT NULL,
    Customer_Phone_Number VARCHAR(25),
    Order_Total DECIMAL(10, 2) NOT NULL,
    Date DATE NOT NULL,
    Branch_Number INT NOT NULL,
    CONSTRAINT orders_fk_branch_num FOREIGN KEY (Branch_Number) REFERENCES Locations(Branch_Number)
);

CREATE TABLE IF NOT EXISTS Order_Items(
    Order_ID INT NOT NULL,
    Product_Name VARCHAR(100) NOT NULL,
    Quantity INT NOT NULL DEFAULT 1,
    CONSTRAINT order_items_pk PRIMARY KEY (Order_ID, Product_Name),
    CONSTRAINT order_items_fk_odrder_id FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID),
    CONSTRAINT odrer_items_fk_products FOREIGN KEY (Product_Name) REFERENCES Products(Product_Name)
);

INSERT INTO Locations
VALUES (1, '1633 Broadway', 'New York', 'NY', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(212) 555-0101'),
(2,	'1928 Broadway', 'New York', 'NY', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(212) 555-0102'), 
(3,	'120 W 42nd St', 'New York', 'NY', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(212) 555-0103'),
(4, '824 S Miami Ave', 'Miami', 'FL', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(305) 555-0104'), 
(5, '1666 Collins Ave', 'Miami Beach', 'FL', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(305) 555-0105');

INSERT INTO Locations
VALUES (6, '245 Bedford Ave', 'Brooklyn', 'NY', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(718) 555-0106'),
(7, '89 Montague St', 'Brooklyn', 'NY', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(718) 555-0107'),
(8, '37-12 Ditmars Blvd', 'Astoria', 'NY', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(718) 555-0108'),
(9, '2470 Arthur Ave', 'Bronx', 'NY', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(718) 555-0109'),
(10, '150 Main St', 'White Plains', 'NY', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(914) 555-0110'),
(11, '412 Jericho Tpke', 'Mineola', 'NY', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(516) 555-0111'),
(12, '60 W Park Ave', 'Long Beach', 'NY', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(516) 555-0112'),
(13, '1101 Lincoln Rd', 'Miami Beach', 'FL', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(305) 555-0113'),
(14, '3300 Grand Ave', 'Miami', 'FL', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(305) 555-0114'),
(15, '255 Miracle Mile', 'Coral Gables', 'FL', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(305) 555-0115'),
(16, '401 E Las Olas Blvd', 'Fort Lauderdale', 'FL', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(954) 555-0116'),
(17, '330 Clematis St', 'West Palm Beach', 'FL', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(561) 555-0117'),
(18, '120 N Orange Ave', 'Orlando', 'FL', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(407) 555-0118'),
(19, '1600 E 7th Ave', 'Tampa', 'FL', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(813) 555-0119'),
(20, '200 Central Ave', 'St. Petersburg', 'FL', 'Mon–Thu 07:00–21:00; Fri–Sun 07:00–22:00', '(727) 555-0120');

INSERT INTO Employees
VALUES (1, 'Olivia Bennett', '(212) 555-0121', '412 West 49th, New York, NY', 62000, 1),
(2, 'Lucas Moretti', '(212) 555-0122', '536 West 52nd St, New York, NY', 54000, 1),
(3, 'Sofia Rivera', '(212) 555-0123', '328 West 47th St, New York, NY', 44000, 1),
(4, 'Ethan Brooks', '(212) 555-0124', '457 West 54th St, New York, NY', 42000, 1),
(5, 'Isabella Romano', '(212) 555-0125', '219 West 58th St, New York, NY', 48000, 1),
(6, 'Daniel Park', '(212) 555-0126', '364 West 50th St, New York, NY', 41000, 1),
(7, 'Mia Sullivan', '(212) 555-0127', '125 West 72nd St, New York, NY', 62000, 2),
(8, 'Gabriel Costa', '(212) 555-0128', '208 West 83rd St, New York, NY', 54000, 2),
(9, 'Chloe Martin', '(212) 555-0129', '314 West 95th St, New York, NY', 44000, 2),
(10, 'Noah Patel', '(212) 555-0130', '156 West 76th St, New York, NY', 42000, 2),
(11, 'Emma Collins', '(212) 555-0131', '227 West 80th, New York, NY', 48000, 2),
(12, 'Matteo Ricci', '(212) 555-0132', '263 West 90th St, New York, NY', 41000, 2),
(13, 'Ava Thompson', '(212) 555-0133', '305 East 39th, New York, NY', 63000, 3),
(14, 'Liam Hernandez', '(212) 555-0134', '218 East 35th, New York, NY', 55000, 3),
(15, 'Giulia Conti', '(212) 555-0135', '147 East 37th, New York, NY', 44000, 3),
(16, 'Benjamin Lee', '(212) 555-0136', '426 West 38th, New York, NY', 42000, 3),
(17, 'Amelia Foster', '(212) 555-0137', '263 East 32nd, New York, NY', 48000, 3),
(18, 'Sebastian Cruz', '(212) 555-0138', '352 West 36th, New York, NY', 41000, 3),
(19, 'Harper Wilson', '(305) 555-0139', '245 SW 11th St, Miami, FL', 56000, 4),
(20, 'Leo Anderson', '(305) 555-0140', '318 SW 9th St, Miami, FL', 48000, 4),
(21, 'Charlotte Evans', '(305) 555-0141', '156 SW 15th Rd, Miami, FL', 38000, 4),
(22, 'Alessandro Rossi', '(305) 555-0142', '427 SW 10th St, Miami, FL', 36000, 4),
(23, 'Grace Nguyen', '(305) 555-0143', '283 SW 12th St, Miami, FL', 42000, 4),
(24, 'James Mitchell', '(305) 555-0144', '364 SW 14th St, Miami, FL', 35000, 4),
(25, 'Valentina Marino', '(305) 555-0145', '1425 Meridian Ave, Miami Beach, FL', 58000, 5),
(26, 'Henry Kim', '(305) 555-0146', '1538 Pennsylvania Ave, Miami Beach, FL', 50000, 5),
(27, 'Evelyn Scott', '(305) 555-0147', '1346 Drexel Ave, Miami Beach, FL', 40000, 5),
(28, 'Adrian Morales', '(305) 555-0148', '1624 Euclid Ave, Miami Beach, FL', 38000, 5),
(29, 'Lily Adams', '(305) 555-0149', 'James Ave, Miami Beach, FL', 44000, 5),
(30, 'Oliver Reed', '(305) 555-0150', '1742 Michigan Ave, Miami Beach, FL', 36000, 5);

INSERT INTO Categories
VALUES ('Drinks', 10),
('Pastries', 19),
('Salad', 3),
('Pizza', 5),
('Cakes', 5),
('Sandwiches', 7);

INSERT INTO Categories
VALUES ('Bagels', 1),
('Muffins', 1),
('Cupcakes', 1),
('Macarons', 1),
('Pies', 1),
('Gelato', 1),
('Smoothies', 1),
('Juices', 1),
('Soups', 1),
('Quiche', 1),
('Panini', 1),
('Breakfast', 1),
('Gluten-Free', 1),
('Vegan', 1);

INSERT INTO Products
VALUES ('Espresso',	'Drinks', 3.80),
('Macchiato', 'Drinks', 4.00),
('Cappucino', 'Drinks', 5.50),
('Latte', 'Drinks', 5.90),
('Brewed', 'Drinks', 4.20),
('Americano', 'Drinks', 4.50),
('Hot Tea', 'Drinks', 4.60),
('Hot Chocolate', 'Drinks', 5.80),
('Chai Latte', 'Drinks', 6.20),
('Matcha Latte', 'Drinks', 6.20),
('Mignon Pastry', 'Pastries', 3.50),
('Croissant Plain', 'Pastries', 5.50),
('Pistachio Croissant', 'Pastries', 6.50),
('Chocolate Croissant', 'Pastries', 6.50),
('Vanilla Croissant', 'Pastries', 6.50),
('Jam Croissant', 'Pastries', 6.50),
('Mini Almond Cake', 'Pastries', 7.00),
('Cookie', 'Pastries', 6.50),
('Bombolone Plain', 'Pastries', 6.50),
('Pistachio Bombolone', 'Pastries', 7.50),
('Chocolate Bombolone', 'Pastries', 7.50),
('Vanilla Bombolone', 'Pastries', 7.50),
('Jam Bombolone', 'Pastries', 7.50),
('Cannolo', 'Pastries', 7.50),
('Lava Cake', 'Pastries', 8.50),
('Fruit Tart', 'Pastries', 8.50),
('Strudel', 'Pastries', 8.50),
('Tiramisu', 'Pastries', 9.50),
('Eclair', 'Pastries', 9.50),
('Margherita Pizza', 'Pizza', 8.60),
('Ham and Cheese Pizza', 'Pizza', 9.20),
('Spicy Salami Pizza', 'Pizza', 9.20),
('Veggie Mix Pizza', 'Pizza', 9.20),
('Speck and Potato Pizza', 'Pizza', 9.60),
('Prosciutto Salad', 'Salad', 17.00),
('Tuna Salad', 'Salad', 15.00),
('Ceaser Salad', 'Salad', 15.00),
('Soft Bread', 'Sandwiches', 4.20),
('Grain Bread', 'Sandwiches', 6.80),
('Croissant', 'Sandwiches', 7.20),
('Round Focaccia', 'Sandwiches', 9.00),
('Baguette', 'Sandwiches', 13.50),
('Olive Bread', 'Sandwiches', 9.00),
('Nut Bread', 'Sandwiches', 9.00),
('Fruit Crosata', 'Cakes', 56.00),
('Classic Crosata', 'Cakes', 48.00),
('Chocolate Millefoglie', 'Cakes', 64.00),
('Classic Millefoglie', 'Cakes', 64.00),
('Tiramisu Cake', 'Cakes', 64.00);

INSERT INTO Products
VALUES ('Everything Bagel', 'Bagels', 3.20),
('Blueberry Muffin', 'Muffins', 4.20),
('Red Velvet Cupcake', 'Cupcakes', 4.80),
('Pistachio Macaron', 'Macarons', 2.90),
('Apple Pie', 'Pies', 36.00),
('Stracciatella Gelato', 'Gelato', 6.00),
('Berry Smoothie', 'Smoothies', 7.50),
('Fresh Orange Juice', 'Juices', 5.50),
('Tomato Basil Soup', 'Soups', 8.00),
('Spinach Quiche', 'Quiche', 9.50),
('Caprese Panini', 'Panini', 11.00),
('Avocado Toast', 'Breakfast', 10.50),
('Gluten-Free Brownie', 'Gluten-Free', 5.00),
('Vegan Banana Bread', 'Vegan', 4.80);

INSERT INTO Ingredients
VALUES ('Espresso',	'Coffee beans, water', 'Coffee grinder, espresso machine'),
('Macchiato', 'Coffee beans, water, milk', 'Coffee grinder, espresso machine, milk pitcher'),
('Cappucino', 'Coffee beans, water, milk', 'Coffee grinder, espresso machine, milk pitcher'),
('Latte', 'Coffee beans, water, milk', 'Coffee grinder, espresso machine, milk pitcher'),
('Brewed', 'Coffee beans, water', 'Coffee grinder, drip coffee maker, coffee filter'),
('Americano', 'Coffee beans, water', 'Coffee grinder, espresso machine, hot water dispenser'),
('Hot Tea', 'Tea leaves, water', 'Kettle, tea infuser'),
('Hot Chocolate', 'Milk, cocoa powder, sugar', 'Saucepan, stove, whisk'),
('Chai Latte', 'Black tea, water, milk, sugar, cinnamon, ginger, cardamom', 'Saucepan, stove, strainer, milk frother'),
('Matcha Latte', 'Matcha powder, water, milk, sugar', 'Kettle, bowl, matcha whisk, milk frother'),
('Mignon Pastry', 'Flour, sugar, eggs, butter, milk, baking powder, vanilla, whipping cream', 'Mixer, mini cake molds, oven, piping bag'),
('Croissant Plain', 'Flour, butter, milk, water, yeast, sugar, salt, eggs', 'Mixer, rolling pin, baking tray, oven'),
('Pistachio Croissant', 'Flour, butter, milk, water, yeast, sugar, salt, eggs, pistachio cream, pistachios', 'Mixer, rolling pin, baking tray, oven, piping bag'),
('Chocolate Croissant', 'Flour, butter, milk, water, yeast, sugar, salt, eggs, chocolate', 'Mixer, rolling pin, baking tray, oven'),
('Vanilla Croissant', 'Flour, butter, milk, water, yeast, sugar, salt, eggs, vanilla custard', 'Mixer, rolling pin, baking tray, oven, piping bag'),
('Jam Croissant', 'Flour, butter, milk, water, yeast, sugar, salt, eggs, strawberry jam', 'Mixer, rolling pin, baking tray, oven, piping bag'),
('Mini Almond Cake', 'Almond flour, flour, butter, sugar, eggs, baking powder, sliced almonds', 'Mixer, mini cake molds, oven'),
('Cookie', 'Flour, butter, sugar, brown sugar, eggs, chocolate chips, baking soda, salt', 'Mixer, mixing bowl, baking tray, oven'),
('Bombolone Plain', 'Flour, milk, eggs, butter, yeast, sugar, salt, frying oil', 'Mixer, dough cutter, deep fryer, thermometer'),
('Pistachio Bombolone', 'Flour, milk, eggs, butter, yeast, sugar, salt, frying oil, pistachio cream', 'Mixer, dough cutter, deep fryer, thermometer, piping bag'),
('Chocolate Bombolone', 'Flour, milk, eggs, butter, yeast, sugar, salt, frying oil, chocolate cream', 'Mixer, dough cutter, deep fryer, thermometer, piping bag'),
('Vanilla Bombolone', 'Flour, milk, eggs, butter, yeast, sugar, salt, frying oil, vanilla custard', 'Mixer, dough cutter, deep fryer, thermometer, piping bag'),
('Jam Bombolone', 'Flour, milk, eggs, butter, yeast, sugar, salt, frying oil, strawberry jam', 'Mixer, dough cutter, deep fryer, thermometer, piping bag'),
('Cannolo', 'Flour, butter, sugar, eggs, white wine, ricotta, chocolate chips, frying oil', 'Mixer, rolling pin, cannoli molds, deep fryer, piping bag, refrigerator'),
('Lava Cake', 'Dark chocolate, butter, eggs, sugar, flour', 'Mixing bowl, whisk, ramekins, oven'),
('Fruit Tart', 'Flour, butter, sugar, eggs, milk, cornstarch, vanilla, strawberries, blueberries, kiwi', 'Mixer, tart pan, saucepan, stove, oven, refrigerator'),
('Strudel', 'Flour, water, butter, salt, apples, sugar, cinnamon, raisins, breadcrumbs', 'Mixing bowl, rolling pin, baking tray, oven'),
('Tiramisu', 'Ladyfingers, mascarpone, espresso, whipping cream, sugar, cocoa powder', 'Espresso machine, mixer, serving dish, refrigerator'),
('Eclair', 'Flour, water, butter, eggs, milk, sugar, cornstarch, vanilla, chocolate', 'Saucepan, stove, mixer, piping bag, baking tray, oven, refrigerator'),
('Margherita Pizza', 'Flour, water, yeast, salt, olive oil, tomato sauce, mozzarella, basil', 'Mixer, proofing container, pizza tray, pizza oven, pizza cutter'),
('Ham and Cheese Pizza', 'Flour, water, yeast, salt, olive oil, tomato sauce, mozzarella, cooked ham', 'Mixer, proofing container, pizza tray, pizza oven, pizza cutter'),
('Spicy Salami Pizza', 'Flour, water, yeast, salt, olive oil, tomato sauce, mozzarella, spicy salami', 'Mixer, proofing container, pizza tray, pizza oven, pizza cutter'),
('Veggie Mix Pizza', 'Flour, water, yeast, salt, olive oil, tomato sauce, mozzarella, bell peppers, zucchini, mushrooms', 'Mixer, proofing container, knife, cutting board, pizza tray, pizza oven'),
('Speck and Potato Pizza', 'Flour, water, yeast, salt, olive oil, mozzarella, speck, potatoes, rosemary', 'Mixer, proofing container, mandoline slicer, pizza tray, pizza oven'),
('Prosciutto Salad', 'Mixed greens, prosciutto, cherry tomatoes, mozzarella, olive oil, balsamic vinegar', 'Knife, cutting board, salad spinner, mixing bowl'),
('Tuna Salad', 'Romaine lettuce, canned tuna, cherry tomatoes, cucumber, red onion, olives, olive oil, lemon juice', 'Can opener, knife, cutting board, salad spinner, mixing bowl'),
('Ceaser Salad', 'Romaine lettuce, Parmesan, croutons, mayonnaise, anchovies, lemon juice, garlic, Dijon mustard', 'Knife, cutting board, salad spinner, mixing bowl, whisk'),
('Soft Bread', 'Soft bread, cooked ham, mozzarella, lettuce, tomato, mayonnaise', 'Bread knife, cutting board, refrigerator'),
('Grain Bread', 'Multigrain bread, turkey breast, provolone, lettuce, tomato, mustard', 'Bread knife, cutting board, refrigerator'),
('Croissant', 'Flour, butter, milk, water, yeast, sugar, salt, eggs, cooked ham, Swiss cheese, lettuce', 'Bread knife, cutting board, refrigerator'),
('Round Focaccia', 'Flour, water, yeast, sugar, salt, olive oil, mortadella, burrata, arugula, pistachios', 'Bread knife, cutting board, refrigerator'),
('Baguette', 'Baguette, prosciutto, mozzarella, tomato, basil, olive oil', 'Bread knife, cutting board, refrigerator'),
('Olive Bread', 'Olive bread, salami, provolone, arugula, tomato', 'Bread knife, cutting board, refrigerator'),
('Nut Bread', 'Walnut bread, goat cheese, pear, arugula, honey', 'Bread knife, cutting board, refrigerator'),
('Fruit Crosata', 'Flour, butter, sugar, eggs, milk, cornstarch, vanilla, strawberries, blueberries, kiwi', 'Mixer, tart pan, saucepan, stove, oven, refrigerator'),
('Classic Crosata', 'Flour, butter, sugar, eggs, lemon zest, apricot jam', 'Mixer, rolling pin, tart pan, oven'),
('Chocolate Millefoglie', 'Puff pastry, milk, sugar, egg yolks, cornstarch, dark chocolate, powdered sugar', 'Baking tray, oven, saucepan, stove, whisk, piping bag, refrigerator'),
('Classic Millefoglie', 'Puff pastry, milk, sugar, egg yolks, cornstarch, vanilla, powdered sugar', 'Baking tray, oven, saucepan, stove, whisk, piping bag, refrigerator'),
('Tiramisu Cake', 'Flour, eggs, sugar, mascarpone, whipping cream, espresso, cocoa powder', 'Mixer, cake pan, oven, espresso machine, refrigerator');

INSERT INTO Ingredients
VALUES ('Everything Bagel', 'Flour, water, yeast, salt, malt syrup, sesame seeds, poppy seeds, dried garlic, dried onion', 'Mixer, stockpot, baking tray, oven'),
('Blueberry Muffin', 'Flour, sugar, eggs, butter, milk, baking powder, blueberries', 'Mixing bowl, whisk, muffin tin, oven'),
('Red Velvet Cupcake', 'Flour, sugar, eggs, buttermilk, cocoa powder, red food coloring, cream cheese, butter', 'Mixer, cupcake tin, piping bag, oven'),
('Pistachio Macaron', 'Almond flour, powdered sugar, egg whites, sugar, pistachio cream', 'Mixer, sieve, piping bag, baking tray, oven'),
('Apple Pie', 'Flour, butter, sugar, apples, cinnamon, lemon juice, eggs', 'Rolling pin, pie dish, mixing bowl, oven'),
('Stracciatella Gelato', 'Milk, cream, sugar, dark chocolate', 'Gelato machine, saucepan, freezer'),
('Berry Smoothie', 'Strawberries, blueberries, banana, yogurt, honey', 'Blender'),
('Fresh Orange Juice', 'Oranges', 'Citrus juicer, refrigerator'),
('Tomato Basil Soup', 'Tomatoes, onion, garlic, basil, olive oil, vegetable broth, cream', 'Stockpot, stove, immersion blender'),
('Spinach Quiche', 'Flour, butter, eggs, cream, spinach, Gruyere cheese, salt', 'Rolling pin, tart pan, whisk, oven'),
('Caprese Panini', 'Ciabatta, mozzarella, tomato, basil, olive oil', 'Bread knife, panini press'),
('Avocado Toast', 'Sourdough bread, avocado, lemon juice, chili flakes, olive oil, salt', 'Toaster, knife, cutting board'),
('Gluten-Free Brownie', 'Almond flour, dark chocolate, butter, sugar, eggs, cocoa powder', 'Mixing bowl, whisk, baking pan, oven'),
('Vegan Banana Bread', 'Flour, bananas, sugar, coconut oil, oat milk, baking soda, walnuts', 'Mixing bowl, loaf pan, oven');

INSERT INTO Orders
VALUES (10002, 'Sophia Bennett', '(123) 456-0102', 15.10, DATE '2026-01-14', 2),
(10003, 'Nora Ramirez', '(123) 456-0121', 18.00, DATE '2026-01-14', 5),
(10004, 'Ava Mitchell', '(123) 456-0104', 11.00, DATE '2026-02-05', 3),
(10005, 'Isabella Reed', '(123) 456-0105', 21.20, DATE '2026-02-05', 4),
(10006, 'Liam Carter', '(123) 456-0106', 14.30, DATE '2026-02-05', 1),
(10007, 'Noah Reynolds', '(123) 456-0107', 22.20, DATE '2026-03-16', 1),
(10008, 'Emma Whitaker', '(123) 456-0101', 12.00, DATE '2026-03-28', 2),
(10009, 'Ethan Wallace', '(123) 456-0109', 27.80, DATE '2026-04-09', 5),
(10010, 'James Harrison', '(123) 456-0110', 12.70, DATE '2026-04-09', 5),
(10011, 'Mia Sullivan', '(123) 456-0111', 60.60, DATE '2026-05-06', 3),
(10012, 'Noah Reynolds', '(123) 456-0107', 12.70, DATE '2026-05-17', 2),
(10013, 'Amelia Foster', '(123) 456-0113', 17.50, DATE '2026-05-29', 2),
(10014, 'Amelia Foster', '(123) 456-0113', 13.00, DATE '2026-06-11', 2),
(10015, 'Evelyn Parker', '(123) 456-0115', 30.10, DATE '2026-06-24', 4),
(10016, 'Lucas Rivera', '(123) 456-0116', 10.70, DATE '2026-07-08', 1),
(10017, 'Mason Clarke', '(123) 456-0117', 23.80, DATE '2026-07-09', 4),
(10018, 'Amelia Foster', '(123) 456-0113', 13.30, DATE '2026-08-02', 5),
(10019, 'Elijah Turner', '(123) 456-0119', 25.70, DATE '2026-08-02', 3),
(10020, 'Mason Clarke', '(123) 456-0117', 77.10, DATE '2026-08-27', 3),
(10021, 'Nora Ramirez', '(123) 456-0121', 16.50, DATE '2026-09-04', 2),
(10022, 'Layla Morgan', '(123) 456-0122', 69.90, DATE '2026-09-05', 5),
(10023, 'Chloe Anderson', '(123) 456-0123', 13.40, DATE '2026-09-16', 1),
(10024, 'Zoe Patel', '(123) 456-0124', 16.30, DATE '2026-09-16', 1),
(10025, 'Grace Nguyen', '(123) 456-0125', 15.20, DATE '2026-10-25', 1),
(10026, 'Daniel Kim', '(123) 456-0126', 12.30, DATE '2026-10-25', 3),
(10027, 'Alexander Hughes', '(123) 456-0127', 28.10, DATE '2026-11-21', 4),
(10028, 'Samuel Ortiz', '(123) 456-0128', 24.70, DATE '2026-11-23', 4),
(10029, 'Liam Carter', '(123) 456-0106', 18.20, DATE '2026-11-23', 2),
(10030, 'Mason Clarke', '(123) 456-0117', 21.30, DATE '2026-11-30', 5);

INSERT INTO Orders
VALUES (10001, 'Emma Whitaker', '(123) 456-0101', 13.40, DATE '2026-01-01', 2);

INSERT INTO Order_Items
VALUES (10001, 'Latte', 1),
(10001, 'Pistachio Bombolone', 1),
(10002, 'Hot Tea', 1),
(10002, 'Mini Almond Cake', 1),
(10002, 'Mignon Pastry', 1),
(10003, 'Americano', 1),
(10003, 'Baguette', 1),
(10004, 'Macchiato', 1),
(10004, 'Mignon Pastry', 2),
(10005, 'Matcha Latte', 1),
(10005, 'Ceaser Salad', 1),
(10006, 'Hot Chocolate', 1),
(10006, 'Lava Cake', 1),
(10007, 'Brewed', 1),
(10007, 'Olive Bread', 1),
(10007, 'Nut Bread', 1),
(10008, 'Cappucino', 1),
(10008, 'Pistachio Croissant', 1),
(10009, 'Espresso', 1),
(10009, 'Latte', 1),
(10009, 'Speck and Potato Pizza', 1),
(10009, 'Fruit Tart', 3),
(10010, 'Chai Latte', 1),
(10010, 'Bombolone Plain', 1),
(10011, 'Hot Tea', 1),
(10011, 'Fruit Crosata', 1),
(10012, 'Latte', 1),
(10012, 'Grain Bread', 1),
(10013, 'Americano', 1),
(10013, 'Jam Croissant', 1),
(10013, 'Cookie', 1),
(10014, 'Cappucino', 1),
(10014, 'Cannolo', 1),
(10015, 'Hot Tea', 1),
(10015, 'Prosciutto Salad', 1),
(10015, 'Strudel', 1),
(10016, 'Brewed', 1),
(10016, 'Vanilla Croissant', 1),
(10017, 'Hot Chocolate', 1),
(10017, 'Eclair', 1),
(10017, 'Lava Cake', 1),
(10018, 'Espresso', 1),
(10018, 'Tiramisu', 1),
(10019, 'Matcha Latte', 1),
(10019, 'Pistachio Bombolone', 1),
(10019, 'Americano', 1),
(10019, 'Cannolo', 1),
(10020, 'Americano', 1),
(10020, 'Margherita Pizza', 1),
(10020, 'Chocolate Millefoglie', 1),
(10021, 'Macchiato', 2),
(10021, 'Nut Bread', 1),
(10021, 'Mignon Pastry', 1),
(10022, 'Latte', 1),
(10022, 'Tiramisu Cake', 1),
(10023, 'Brewed', 1),
(10023, 'Spicy Salami Pizza', 1),
(10024, 'Espresso', 1),
(10024, 'Croissant Plain', 1),
(10024, 'Mini Almond Cake', 1),
(10025, 'Chai Latte', 1),
(10025, 'Round Focaccia', 1),
(10026, 'Hot Chocolate', 1),
(10026, 'Cookie', 2),
(10027, 'Americano', 1),
(10027, 'Tuna Salad', 1),
(10027, 'Margherita Pizza', 1),
(10028, 'Latte', 1),
(10028, 'Chocolate Croissant', 1),
(10028, 'Hot Chocolate', 1),
(10028, 'Pistachio Croissant', 1),
(10029, 'Cappucino', 1),
(10029, 'Soft Bread', 1),
(10029, 'Strudel', 1),
(10030, 'Hot Tea', 1),
(10030, 'Veggie Mix Pizza', 1),
(10030, 'Jam Bombolone', 1);


UPDATE Orders SET Order_Total = 44.80 WHERE Order_ID = 10009;
UPDATE Orders SET Order_Total = 20.50 WHERE Order_ID = 10021;
UPDATE Orders SET Order_Total = 18.80 WHERE Order_ID = 10026;

SELECT *
FROM Employees
WHERE Branch_Number = 2;

UPDATE Employees
SET Salary = 45000
WHERE Salary < 45000;

SELECT COUNT(*) AS Number_of_Branches
FROM Locations
WHERE State = 'FL';

SELECT COUNT(*) AS Number_of_Pizzas
FROM Products
WHERE Category_Name = 'Pizza'
AND Price = 9.20;

SELECT Product_Name
FROM Ingredients
WHERE Ingredients LIKE '%milk%';

SELECT Products.Product_Name, Products.Price
FROM Products
JOIN Ingredients
ON Products.Product_Name = Ingredients.Product_Name
WHERE Ingredients.Ingredients LIKE '%pistachio%';

SELECT *
FROM Orders
WHERE Branch_Number = 1;

SELECT Orders.*
FROM Orders
JOIN Order_Items
ON Orders.Order_ID = Order_Items.Order_ID
WHERE Orders.Order_Total > 17
AND Order_Items.Product_Name = 'Latte';

SELECT *
FROM Orders
WHERE Customer_Name = 'Amelia Foster';



USE Bakery;

DROP VIEW IF EXISTS Branch3_Staff;
CREATE VIEW Branch3_Staff
AS SELECT *
   FROM Employees
   WHERE Branch_Number = 3;

DROP VIEW IF EXISTS Staff_Directory;
CREATE VIEW Staff_Directory
AS SELECT Employee_ID, Name, Phone_Number, Branch_Number
   FROM Employees;

DROP VIEW IF EXISTS Branch_Sales;
CREATE VIEW Branch_Sales (Branch_Number, City, Number_of_Orders, Total_Sales, Average_Order)
AS SELECT Locations.Branch_Number, Locations.City, COUNT(Orders.Order_ID),
          SUM(Orders.Order_Total), ROUND(AVG(Orders.Order_Total), 2)
   FROM Locations
   JOIN Orders
   ON Locations.Branch_Number = Orders.Branch_Number
   GROUP BY Locations.Branch_Number, Locations.City;

DROP VIEW IF EXISTS Order_Details;
CREATE VIEW Order_Details (Order_ID, Order_Date, Customer_Name, Branch_City,
                           Product_Name, Category_Name, Price, Quantity, Line_Total)
AS SELECT Orders.Order_ID, Orders.Date, Orders.Customer_Name, Locations.City,
          Order_Items.Product_Name, Products.Category_Name, Products.Price,
          Order_Items.Quantity, Products.Price * Order_Items.Quantity
   FROM Orders
   JOIN Order_Items
   ON Orders.Order_ID = Order_Items.Order_ID
   JOIN Products
   ON Order_Items.Product_Name = Products.Product_Name
   JOIN Locations
   ON Orders.Branch_Number = Locations.Branch_Number;


SELECT * FROM Branch3_Staff;

SELECT * FROM Staff_Directory;

SELECT * FROM Branch_Sales ORDER BY Total_Sales DESC;

SELECT * FROM Order_Details WHERE Customer_Name = 'Amelia Foster';
