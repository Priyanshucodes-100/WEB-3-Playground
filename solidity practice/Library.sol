// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

/*
 ============================================================
   CONCEPT: A simple on-chain Library.
   - Stores books on the blockchain (no central database).
   - Anyone can add, borrow, and return books.
   - Records are transparent and permanent.

   Solidity basics used:
   - struct  : groups a book's data together.
   - mapping : stores books by their id (like a dictionary).
   - require : stops the action if a rule is broken.
 ============================================================
*/

contract Library {
    // A single book.
    struct Book {
        string title;
        bool isAvailable;
    }

    // How many books exist.
    uint256 public bookCount;

    // book id => Book
    mapping(uint256 => Book) public books;

    // Add a new book to the library.
    function addBook(string memory _title) public {
        bookCount++;
        books[bookCount] = Book(_title, true);
    }

    // Borrow a book (must be available).
    function borrowBook(uint256 _id) public {
        require(books[_id].isAvailable, "Book not available");
        books[_id].isAvailable = false;
    }

    // Return a borrowed book.
    function returnBook(uint256 _id) public {
        require(!books[_id].isAvailable, "Book was not borrowed");
        books[_id].isAvailable = true;
    }
}