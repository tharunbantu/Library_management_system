import mysql.connector

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Tharun@123",
    database="library_management_system"
)

cursor = conn.cursor()

def view_books():
    cursor.execute("SELECT * FROM books")

    for row in cursor.fetchall():
        print(row)

def add_book():
    title = input("Enter Book Title: ")
    author = input("Enter Author Name: ")
    quantity = int(input("Enter Quantity: "))

    query = """
    INSERT INTO books(book_title, book_author, quantity)
    VALUES (%s, %s, %s)
    """

    cursor.execute(query, (title, author, quantity))
    conn.commit()

    print("Book Added Successfully!")


def search_book():
    title = input("Enter Book Title: ")

    query = """
    SELECT * FROM books
    WHERE book_title = %s
    """

    cursor.execute(query, (title,))

    for row in cursor.fetchall():
        print(row)


def issue_book():
    student_id = int(input("Enter Student ID: "))
    book_id = int(input("Enter Book ID: "))

    query = """
    INSERT INTO issued_books(student_id, book_id, issued_date)
    VALUES (%s, %s, CURDATE())
    """

    cursor.execute(query, (student_id, book_id))

    cursor.execute(
        "UPDATE books SET quantity = quantity - 1 WHERE book_id = %s",
        (book_id,)
    )

    conn.commit()

    print("Book Issued Successfully!")


def return_book():
    issue_id = int(input("Enter Issue ID: "))

    cursor.execute(
        """
        UPDATE issued_books
        SET returned_date = CURDATE()
        WHERE issued_id = %s
        """,
        (issue_id,)
    )

    conn.commit()

    print("Book Returned Successfully!")



def login():
    print("===== LOGIN =====")

    username = input("Enter username: ")
    password = input("Enter password: ")

    if username == "admin" and password == "admin123":
        print("Login Successful!\n")
        return True
    else:
        print("Invalid credentials!")
        return False
    
    
    
if not login():
        exit()

while True:
    print("\nLibrary management system")
    print("1. View Books")
    print("2. Add Book")
    print("3. Search Book")
    print("4. Issue Book")
    print("5. Return Book")
    print("6. EXIT")

    choice = int(input("Enter Choice: "))

    if choice == 1:
        view_books()

    elif choice == 2:
        add_book()

    elif choice == 3:
        search_book()

    elif choice == 4:
        issue_book()

    elif choice == 5:
        return_book()

    elif choice == 6:
        print("THANK YOU!")
        break

    else:
        print("Invalid choice")

conn.close()