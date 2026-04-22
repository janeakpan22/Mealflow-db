-- ============================================================
-- MEALFLOW - Recipe & Meal Planner
-- CPSC 4345 - Database Systems
-- Team: MealFlow | Team Number: 10 | Student: Jane A
-- Database Setup File - All MySQL Commands Used
-- ============================================================


-- ============================================================
-- STEP 1 - CREATE & SELECT DATABASE
-- ============================================================
CREATE DATABASE mealflow_db;
USE mealflow_db;


-- ============================================================
-- STEP 2 - CREATE TABLES
-- ============================================================

CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50),
    email VARCHAR(100),
    password_hash VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Recipes (
    recipe_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100),
    description VARCHAR(500),
    cuisine_type VARCHAR(50),
    prep_time INT,
    cook_time INT,
    servings INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Ingredients (
    ingredient_id INT AUTO_INCREMENT PRIMARY KEY,
    recipe_id INT,
    name VARCHAR(100),
    quantity VARCHAR(50),
    unit VARCHAR(30),
    FOREIGN KEY (recipe_id) REFERENCES Recipes(recipe_id)
);

CREATE TABLE Favorites (
    favorite_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    recipe_id INT,
    saved_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (recipe_id) REFERENCES Recipes(recipe_id)
);

CREATE TABLE MealPlan (
    plan_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    recipe_id INT,
    day_of_week VARCHAR(20),
    meal_type VARCHAR(20),
    week_start_date DATE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (recipe_id) REFERENCES Recipes(recipe_id)
);


-- ============================================================
-- STEP 3 - ADD INSTRUCTIONS COLUMN TO RECIPES
-- ============================================================
ALTER TABLE Recipes ADD COLUMN instructions TEXT;


-- ============================================================
-- STEP 4 - INSERT RECIPES (11 Recipes)
-- ============================================================
INSERT INTO Recipes (title, description, cuisine_type, prep_time, cook_time, servings) VALUES
('Spaghetti Carbonara', 'Classic Italian pasta dish', 'Italian', 15, 20, 2),
('Chicken Tacos', 'Spicy grilled chicken tacos', 'Mexican', 10, 15, 4),
('Caesar Salad', 'Fresh romaine with caesar dressing', 'American', 10, 0, 2),
('Beef Stir Fry', 'Quick and easy beef stir fry', 'Chinese', 10, 15, 3),
('Pancakes', 'Fluffy breakfast pancakes', 'American', 5, 15, 4),
('French Toast', 'Golden crispy french toast with maple syrup', 'American', 5, 10, 2),
('Mango Smoothie', 'Fresh and creamy mango smoothie', 'American', 5, 0, 1),
('Oatmeal', 'Healthy oatmeal with fruits and honey', 'American', 2, 10, 1),
('Grilled Salmon', 'Perfectly grilled salmon with lemon butter', 'American', 10, 15, 2),
('BBQ Chicken Wings', 'Crispy wings with smoky BBQ sauce', 'American', 10, 40, 4),
('Beef Tacos', 'Seasoned ground beef tacos with toppings', 'Mexican', 10, 15, 4);


-- ============================================================
-- STEP 5 - INSERT USERS
-- ============================================================
INSERT INTO Users (username, email, password_hash) VALUES
('jane_a', 'jane@email.com', 'password123');


-- ============================================================
-- STEP 6 - INSERT INGREDIENTS (All 11 Recipes)
-- ============================================================

-- Recipe 1: Spaghetti Carbonara
INSERT INTO Ingredients (recipe_id, name, quantity, unit) VALUES
(1, 'Spaghetti', '2', 'cups'),
(1, 'Eggs', '2', 'pieces'),
(1, 'Bacon', '4', 'slices'),
(1, 'Parmesan Cheese', '1', 'cups');

-- Recipe 2: Chicken Tacos
INSERT INTO Ingredients (recipe_id, name, quantity, unit) VALUES
(2, 'Chicken Breast', '2', 'cups'),
(2, 'Taco Shells', '4', 'pieces'),
(2, 'Salsa', '1', 'cups');

-- Recipe 3: Caesar Salad
INSERT INTO Ingredients (recipe_id, name, quantity, unit) VALUES
(3, 'Romaine Lettuce', '2', 'cups'),
(3, 'Caesar Dressing', '3', 'tbsp'),
(3, 'Croutons', '1', 'cups'),
(3, 'Parmesan Cheese', '2', 'tbsp');

-- Recipe 4: Beef Stir Fry
INSERT INTO Ingredients (recipe_id, name, quantity, unit) VALUES
(4, 'Beef', '2', 'cups'),
(4, 'Soy Sauce', '2', 'tbsp'),
(4, 'Mixed Vegetables', '2', 'cups'),
(4, 'Garlic', '2', 'pieces');

-- Recipe 5: Pancakes
INSERT INTO Ingredients (recipe_id, name, quantity, unit) VALUES
(5, 'Flour', '2', 'cups'),
(5, 'Eggs', '2', 'pieces'),
(5, 'Milk', '1', 'cups'),
(5, 'Butter', '2', 'tbsp');

-- Recipe 6: French Toast
INSERT INTO Ingredients (recipe_id, name, quantity, unit) VALUES
(6, 'Bread', '2', 'slices'),
(6, 'Eggs', '2', 'pieces'),
(6, 'Milk', '1', 'cups'),
(6, 'Cinnamon', '1', 'tsp');

-- Recipe 7: Mango Smoothie
INSERT INTO Ingredients (recipe_id, name, quantity, unit) VALUES
(7, 'Mango', '2', 'cups'),
(7, 'Milk', '1', 'cups'),
(7, 'Yogurt', '1', 'cups'),
(7, 'Honey', '2', 'tbsp');

-- Recipe 8: Oatmeal
INSERT INTO Ingredients (recipe_id, name, quantity, unit) VALUES
(8, 'Oats', '1', 'cups'),
(8, 'Water', '2', 'cups'),
(8, 'Banana', '1', 'pieces'),
(8, 'Honey', '1', 'tbsp');

-- Recipe 9: Grilled Salmon
INSERT INTO Ingredients (recipe_id, name, quantity, unit) VALUES
(9, 'Salmon Fillet', '2', 'pieces'),
(9, 'Butter', '2', 'tbsp'),
(9, 'Lemon', '1', 'pieces'),
(9, 'Garlic', '2', 'pieces');

-- Recipe 10: BBQ Chicken Wings
INSERT INTO Ingredients (recipe_id, name, quantity, unit) VALUES
(10, 'Chicken Wings', '2', 'lbs'),
(10, 'BBQ Sauce', '1', 'cups'),
(10, 'Garlic Powder', '1', 'tsp'),
(10, 'Paprika', '1', 'tsp');

-- Recipe 11: Beef Tacos
INSERT INTO Ingredients (recipe_id, name, quantity, unit) VALUES
(11, 'Ground Beef', '1', 'lbs'),
(11, 'Taco Shells', '4', 'pieces'),
(11, 'Shredded Cheese', '1', 'cups'),
(11, 'Lettuce', '1', 'cups');


-- ============================================================
-- STEP 7 - INSERT FAVORITES
-- ============================================================
INSERT INTO Favorites (user_id, recipe_id) VALUES
(1, 1),
(1, 3);


-- ============================================================
-- STEP 8 - INSERT MEAL PLAN
-- ============================================================
INSERT INTO MealPlan (user_id, recipe_id, day_of_week, meal_type, week_start_date) VALUES
(1, 1, 'Monday', 'Dinner', '2026-04-20'),
(1, 3, 'Tuesday', 'Lunch', '2026-04-21'),
(1, 5, 'Wednesday', 'Breakfast', '2026-04-22'),
(1, 2, 'Thursday', 'Dinner', '2026-04-23');


-- ============================================================
-- STEP 9 - UPDATE RECIPE INSTRUCTIONS
-- ============================================================
UPDATE Recipes SET instructions = 'Boil salted water and cook spaghetti until al dente. Fry bacon until crispy. Whisk eggs and parmesan together. Drain pasta and toss with bacon. Remove from heat and mix in egg mixture quickly. Add pasta water for creaminess and serve immediately.' WHERE title = 'Spaghetti Carbonara';

UPDATE Recipes SET instructions = 'Season chicken breast with cumin, chili powder, garlic and salt. Grill for 6-7 minutes each side. Slice into strips. Warm taco shells. Fill with chicken, salsa, shredded cheese and lettuce. Serve immediately.' WHERE title = 'Chicken Tacos';

UPDATE Recipes SET instructions = 'Chop romaine lettuce into bite sized pieces. Add croutons and shaved parmesan. Toss with caesar dressing. Season with black pepper and serve immediately.' WHERE title = 'Caesar Salad';

UPDATE Recipes SET instructions = 'Slice beef into thin strips. Heat oil in wok over high heat. Stir fry beef for 3 minutes. Add vegetables and stir fry 2 more minutes. Add soy sauce, garlic and ginger. Toss everything together and serve over steamed rice.' WHERE title = 'Beef Stir Fry';

UPDATE Recipes SET instructions = 'Mix flour, baking powder, sugar and salt. Whisk in eggs, milk and melted butter. Heat greased griddle over medium heat. Pour batter and cook until bubbles form. Flip and cook until golden. Serve with maple syrup and butter.' WHERE title = 'Pancakes';

UPDATE Recipes SET instructions = 'Whisk eggs with milk, cinnamon and vanilla. Dip bread slices in mixture. Fry in buttered pan until golden on both sides. Serve with maple syrup and powdered sugar.' WHERE title = 'French Toast';

UPDATE Recipes SET instructions = 'Peel and chop fresh mango. Add to blender with milk, yogurt and honey. Blend until smooth and creamy. Pour into glass and serve chilled.' WHERE title = 'Mango Smoothie';

UPDATE Recipes SET instructions = 'Bring water to boil. Add oats and reduce heat. Cook for 5 minutes stirring occasionally. Remove from heat and top with sliced banana, berries and a drizzle of honey.' WHERE title = 'Oatmeal';

UPDATE Recipes SET instructions = 'Season salmon with salt, pepper, garlic and lemon juice. Melt butter in pan over medium high heat. Cook salmon 4-5 minutes each side until golden. Squeeze lemon on top and serve with vegetables.' WHERE title = 'Grilled Salmon';

UPDATE Recipes SET instructions = 'Season wings with garlic powder, paprika, salt and pepper. Bake at 400F for 40 minutes flipping halfway. Toss in BBQ sauce. Return to oven for 5 more minutes until sticky and caramelized. Serve hot.' WHERE title = 'BBQ Chicken Wings';

UPDATE Recipes SET instructions = 'Brown ground beef in pan with onion and garlic. Drain fat. Season with cumin, chili powder and salt. Warm taco shells. Fill with beef mixture, shredded cheese, lettuce, tomato and sour cream.' WHERE title = 'Beef Tacos';


-- ============================================================
-- STEP 10 - DELETE EXTRA RECIPES
-- SQL: DELETE (removes unwanted recipes)
-- ============================================================
DELETE FROM Recipes WHERE title = 'Shrimp tacos';
DELETE FROM Recipes WHERE title = 'Avocado toast';
DELETE FROM Recipes WHERE title = 'Rice bowl';


-- ============================================================
-- STEP 11 - VERIFY EVERYTHING
-- ============================================================
SHOW TABLES;
SELECT * FROM Recipes;
SELECT * FROM Users;
SELECT * FROM Ingredients;
SELECT * FROM Favorites;
SELECT * FROM MealPlan;


-- ============================================================
-- STEP 12 - REQUIRED SQL COMMANDS (7 Total)
-- ============================================================

-- SELECT without JOIN #1 - Browse all recipes
SELECT * FROM Recipes;

-- SELECT without JOIN #2 - Get one recipe by ID
SELECT * FROM Recipes WHERE recipe_id = 1;

-- SELECT without JOIN #3 - Get ingredients for a recipe
SELECT * FROM Ingredients WHERE recipe_id = 1;

-- INSERT - Add meal to plan
INSERT INTO MealPlan (user_id, recipe_id, day_of_week, meal_type, week_start_date)
VALUES (1, 1, 'Monday', 'Dinner', '2026-04-20');

-- UPDATE - Update user profile
UPDATE Users SET username = 'jane_updated' WHERE user_id = 1;

-- DELETE - Remove recipe from favorites
DELETE FROM Favorites WHERE user_id = 1 AND recipe_id = 1;

-- SELECT with JOIN - View meal plan with recipe details
SELECT MealPlan.day_of_week, MealPlan.meal_type, Recipes.title, Recipes.prep_time
FROM MealPlan
JOIN Recipes ON MealPlan.recipe_id = Recipes.recipe_id
WHERE MealPlan.user_id = 1;


-- ============================================================
-- STEP 13 - VERIFY INGREDIENTS PER RECIPE (SELECT with JOIN)
-- ============================================================
SELECT Recipes.title, Ingredients.name, Ingredients.quantity, Ingredients.unit
FROM Recipes
JOIN Ingredients ON Recipes.recipe_id = Ingredients.recipe_id
ORDER BY Recipes.recipe_id;