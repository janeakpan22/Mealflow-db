# ============================================================
# MEALFLOW - Recipe & Meal Planner
# CPSC 4345 - Database Systems
# Team: MealFlow | Team Number: 10 | Student: Jane A
# ============================================================

from flask import Flask, render_template, request, redirect, url_for, session
import pymysql
from datetime import date

app = Flask(__name__)
app.secret_key = 'mealflow123'

# ============================================================
# DATABASE CONNECTION
# ============================================================
def get_db():
    return pymysql.connect(
        host="localhost",
        user="root",
        password="1022",
        database="mealflow_db"
    )


# ============================================================
# FEATURE 1 - RECIPE BROWSER
# SQL: SELECT without JOIN (browses all recipes)
# ============================================================
@app.route('/')
def home():
    db = get_db()
    cursor = db.cursor()
    # SELECT without JOIN #1 - Get all recipes
    cursor.execute("SELECT * FROM Recipes")
    recipes = cursor.fetchall()
    db.close()
    return render_template('home.html', recipes=recipes)


# ============================================================
# FEATURE 1 - RECIPE DETAIL PAGE
# SQL: SELECT without JOIN (get one recipe + its ingredients)
# ============================================================
@app.route('/recipe/<int:recipe_id>')
def recipe_detail(recipe_id):
    db = get_db()
    cursor = db.cursor()
    # SELECT without JOIN #2 - Get one recipe by ID
    cursor.execute("SELECT * FROM Recipes WHERE recipe_id = %s", (recipe_id,))
    recipe = cursor.fetchone()
    # SELECT without JOIN #3 - Get ingredients for that recipe
    cursor.execute("SELECT * FROM Ingredients WHERE recipe_id = %s", (recipe_id,))
    ingredients = cursor.fetchall()
    db.close()
    return render_template('recipe_detail.html', recipe=recipe, ingredients=ingredients)


# ============================================================
# FEATURE 2 - USER ACCOUNTS: REGISTER
# SQL: INSERT (adds a new user to the database)
# ============================================================
@app.route('/register', methods=['GET', 'POST'])
def register():
    if request.method == 'POST':
        username = request.form['username']
        email = request.form['email']
        password = request.form['password']
        db = get_db()
        cursor = db.cursor()
        # INSERT - Add new user to Users table
        cursor.execute("INSERT INTO Users (username, email, password_hash) VALUES (%s, %s, %s)",
                      (username, email, password))
        db.commit()
        db.close()
        return redirect(url_for('login'))
    return render_template('register.html')


# ============================================================
# FEATURE 2 - USER ACCOUNTS: LOGIN
# SQL: SELECT without JOIN (checks user credentials)
# ============================================================
@app.route('/login', methods=['GET', 'POST'])
def login():
    if request.method == 'POST':
        email = request.form['email']
        password = request.form['password']
        db = get_db()
        cursor = db.cursor()
        # SELECT without JOIN - Verify user email and password
        cursor.execute("SELECT * FROM Users WHERE email=%s AND password_hash=%s",
                      (email, password))
        user = cursor.fetchone()
        db.close()
        if user:
            session['user_id'] = user[0]
            session['username'] = user[1]
            return redirect(url_for('home'))
        else:
            return render_template('login.html', error='Invalid email or password!')
    return render_template('login.html')


# ============================================================
# FEATURE 2 - USER ACCOUNTS: UPDATE PROFILE
# SQL: UPDATE (updates username and email)
# ============================================================
@app.route('/update_profile', methods=['GET', 'POST'])
def update_profile():
    if 'user_id' not in session:
        return redirect(url_for('login'))
    if request.method == 'POST':
        username = request.form['username']
        email = request.form['email']
        db = get_db()
        cursor = db.cursor()
        # UPDATE - Update user profile information
        cursor.execute("UPDATE Users SET username = %s, email = %s WHERE user_id = %s",
                      (username, email, session['user_id']))
        db.commit()
        session['username'] = username
        db.close()
        return redirect(url_for('home'))
    db = get_db()
    cursor = db.cursor()
    cursor.execute("SELECT * FROM Users WHERE user_id = %s", (session['user_id'],))
    user = cursor.fetchone()
    db.close()
    return render_template('update_profile.html', user=user)


# ============================================================
# FEATURE 2 - USER ACCOUNTS: LOGOUT
# ============================================================
@app.route('/logout')
def logout():
    session.clear()
    return redirect(url_for('home'))


# ============================================================
# FEATURE 3 - SAVE FAVORITES: VIEW FAVORITES
# SQL: SELECT with JOIN (joins Favorites and Recipes tables)
# ============================================================
@app.route('/favorites')
def favorites():
    if 'user_id' not in session:
        return redirect(url_for('login'))
    db = get_db()
    cursor = db.cursor()
    # SELECT with JOIN - Get all favorites with recipe details
    cursor.execute("""
        SELECT Recipes.recipe_id, Recipes.title, Recipes.description,
               Recipes.cuisine_type, Recipes.prep_time, Recipes.cook_time, Recipes.servings
        FROM Favorites
        JOIN Recipes ON Favorites.recipe_id = Recipes.recipe_id
        WHERE Favorites.user_id = %s
    """, (session['user_id'],))
    favorites = cursor.fetchall()
    db.close()
    return render_template('favorites.html', favorites=favorites)


# ============================================================
# FEATURE 3 - SAVE FAVORITES: ADD FAVORITE
# SQL: INSERT (adds a recipe to favorites)
# ============================================================
@app.route('/add_favorite/<int:recipe_id>')
def add_favorite(recipe_id):
    if 'user_id' not in session:
        return redirect(url_for('login'))
    db = get_db()
    cursor = db.cursor()
    cursor.execute("SELECT * FROM Favorites WHERE user_id=%s AND recipe_id=%s",
                  (session['user_id'], recipe_id))
    existing = cursor.fetchone()
    if not existing:
        # INSERT - Add recipe to Favorites table
        cursor.execute("INSERT INTO Favorites (user_id, recipe_id) VALUES (%s, %s)",
                      (session['user_id'], recipe_id))
        db.commit()
    db.close()
    return redirect(url_for('home'))


# ============================================================
# FEATURE 3 - SAVE FAVORITES: REMOVE FAVORITE
# SQL: DELETE (removes a recipe from favorites)
# ============================================================
@app.route('/remove_favorite/<int:recipe_id>')
def remove_favorite(recipe_id):
    if 'user_id' not in session:
        return redirect(url_for('login'))
    db = get_db()
    cursor = db.cursor()
    # DELETE - Remove recipe from Favorites table
    cursor.execute("DELETE FROM Favorites WHERE user_id=%s AND recipe_id=%s",
                  (session['user_id'], recipe_id))
    db.commit()
    db.close()
    return redirect(url_for('favorites'))


# ============================================================
# FEATURE 4 - WEEKLY MEAL PLANNER: VIEW MEAL PLAN
# SQL: SELECT with JOIN (joins MealPlan and Recipes tables)
# ============================================================
@app.route('/mealplan')
def mealplan():
    if 'user_id' not in session:
        return redirect(url_for('login'))
    db = get_db()
    cursor = db.cursor()
    # SELECT with JOIN - Get meal plan with recipe details
    cursor.execute("""
        SELECT MealPlan.plan_id, MealPlan.day_of_week, MealPlan.meal_type,
               Recipes.title, Recipes.prep_time, Recipes.cook_time
        FROM MealPlan
        JOIN Recipes ON MealPlan.recipe_id = Recipes.recipe_id
        WHERE MealPlan.user_id = %s
        ORDER BY FIELD(MealPlan.day_of_week, 'Monday', 'Tuesday', 'Wednesday',
                      'Thursday', 'Friday', 'Saturday', 'Sunday')
    """, (session['user_id'],))
    meals = cursor.fetchall()
    cursor.execute("SELECT * FROM Recipes")
    recipes = cursor.fetchall()
    db.close()
    return render_template('mealplan.html', meals=meals, recipes=recipes)


# ============================================================
# FEATURE 4 - WEEKLY MEAL PLANNER: ADD MEAL
# SQL: INSERT (adds a meal to the plan)
# ============================================================
@app.route('/add_meal', methods=['POST'])
def add_meal():
    if 'user_id' not in session:
        return redirect(url_for('login'))
    recipe_id = request.form['recipe_id']
    day_of_week = request.form['day_of_week']
    meal_type = request.form['meal_type']
    week_start_date = date.today().strftime('%Y-%m-%d')
    db = get_db()
    cursor = db.cursor()
    # INSERT - Add meal to MealPlan table
    cursor.execute("""INSERT INTO MealPlan
                   (user_id, recipe_id, day_of_week, meal_type, week_start_date)
                   VALUES (%s, %s, %s, %s, %s)""",
                  (session['user_id'], recipe_id, day_of_week, meal_type, week_start_date))
    db.commit()
    db.close()
    return redirect(url_for('mealplan'))


# ============================================================
# FEATURE 4 - WEEKLY MEAL PLANNER: REMOVE MEAL
# SQL: DELETE (removes a meal from the plan)
# ============================================================
@app.route('/remove_meal/<int:plan_id>')
def remove_meal(plan_id):
    if 'user_id' not in session:
        return redirect(url_for('login'))
    db = get_db()
    cursor = db.cursor()
    # DELETE - Remove meal from MealPlan table
    cursor.execute("DELETE FROM MealPlan WHERE plan_id=%s AND user_id=%s",
                  (plan_id, session['user_id']))
    db.commit()
    db.close()
    return redirect(url_for('mealplan'))


# ============================================================
# RUN THE APP
# ============================================================
if __name__ == '__main__':
    app.run(debug=True)