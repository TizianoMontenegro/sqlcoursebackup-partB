from cs50 import SQL

db = SQL("sqlite:///dont-panic.db")
new_password = input("Enter a password: ")

db.execute(
    """
    UPDATE "users" SET "password" = ?
    WHERE "username" = 'admin';
    """,
    new_password
)
