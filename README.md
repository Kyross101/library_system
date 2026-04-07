# 📚 Library Management System v2.0

A browser-based Library Management System built with vanilla HTML, CSS, and JavaScript. Features full CRUD for books, borrow/return workflows, a waiting queue, overdue fine tracking, and real-time Google Books search integration — all persisted via `localStorage` with no backend required.

🌐 **Live Demo:** [https://kyross101.github.io/library_system/](https://kyross101.github.io/library_system/)

---

## 🗂️ Project Structure

```
library-management-system/
├── index.html       # Login & Registration page
├── dashboard.html   # Main dashboard (books, queue, stack, stats)
├── login.css        # Styles for the login/register UI
├── login.js         # Auth logic (login, register, toast notifications)
├── style.css        # Dashboard styles
├── script.js        # Core LMS logic (books, borrow, return, overdue, search)
├── README.md        # This file
└── deploy.bat       # Windows Git deployment script
```

---

## ✨ Features

### 🔐 Authentication (`index.html` + `login.js`)
- Animated login/register toggle panel
- Hardcoded admin login: **username:** `admin` | **password:** `1234`
- Registration saves users to `localStorage`
- Toast notification feedback on all form actions
- Redirects to `dashboard.html` on successful login

### 📊 Dashboard (`dashboard.html` + `script.js`)
- **5 live stat cards** — Total Books, Available, Borrowed, Waiting, Overdue (with animated number counters)
- **Sidebar navigation** — Dashboard, Books, Waiting List, Returned
- **Global book search** — Fetches real book data from the Google Books API (title, author, genre, cover, description)
- **Add books** manually (ID, Title, Author, Genre) or directly from Google Books search results
- **Borrow books** — sets borrower name, borrow date, and due date
- **Return books** — auto-assigns to next person in waiting queue if one exists
- **Edit books** — inline modal for editing Title, Author, and Genre
- **Delete books** — only allowed if the book is not currently borrowed
- **Search & filter** — filter by title/ID/author and by genre in the book list
- **Overdue detection** — calculates days late and fine (₱5/day) on return; bulk overdue check via sidebar button
- **Return Stack** — reverse-chronological log of all returned books
- All data persists in `localStorage` across sessions

---

## 🚀 Getting Started

### Prerequisites
- A modern web browser (Chrome, Firefox, Edge, Safari)
- No build tools, Node.js, or backend required

### Run Locally

```bash
# Clone the repository
git clone https://github.com/Kyross101/library_system.git
cd library_system

# Open in browser
# Simply double-click index.html
# OR use a local server (recommended to avoid CORS issues with Google Books API):
npx serve .
# Then open http://localhost:3000
```

### Default Login
| Field    | Value   |
|----------|---------|
| Username | `admin` |
| Password | `1234`  |

---

## 📖 How to Use

### Adding a Book
1. Go to **Dashboard**
2. Fill in Book ID (e.g. `BK001`), Title, Author, and Genre
3. Click **➕ Add Book**

### Borrowing a Book
1. Enter the **Book ID** and **Borrower Name** in the Borrow/Return card
2. Set a **Due Date** (defaults to 14 days from today)
3. Click **📤 Borrow**
4. If the book is unavailable, the borrower is added to the **Waiting List** automatically

### Returning a Book
1. Enter the **Book ID** in the Borrow/Return card
2. Click **📥 Return**
3. If a queue exists, the book is automatically assigned to the next person
4. Overdue fines are calculated and shown if the return is late

### Google Books Search
1. Use the search bar at the top of the dashboard
2. Search by title, author, or ISBN
3. Click **➕ Add to Library** on any result to add it directly

### Checking Overdue Books
- Click **🚨 Check Overdue** in the sidebar to see all overdue books with fine amounts

---

## 💾 Data Storage

All data is saved in the browser's `localStorage` under these keys:

| Key            | Contents                        |
|----------------|---------------------------------|
| `lms_books`    | Array of all book objects       |
| `lms_booksMap` | Map of book ID → book object    |
| `lms_queue`    | Waiting queue per book ID       |
| `lms_stack`    | Return history stack            |
| `users`        | Registered user accounts        |

> ⚠️ Clearing browser data or `localStorage` will reset the system.

---

## ⚠️ Known Limitations

- **No real backend** — data is browser-local only; not shared across devices
- **Hardcoded admin credentials** — for production, replace with a real auth system
- **Google Books API** — free tier; may hit rate limits on heavy usage
- **No session persistence** — login state resets on page refresh (no JWT/session)

---

## 🛠️ Tech Stack

| Technology       | Usage                            |
|------------------|----------------------------------|
| HTML5            | Page structure                   |
| CSS3             | Styling, animations, transitions |
| Vanilla JS (ES6) | All logic and DOM manipulation   |
| localStorage     | Client-side data persistence     |
| Google Books API | Real-time internet book search   |
| Boxicons         | Icons on the login page          |

---

## 📜 Credits

- Login UI design inspired by [@leonam-silva-de-souza](https://github.com/leonam-silva-de-souza)
- Google Books API — [developers.google.com/books](https://developers.google.com/books)
- Boxicons — [boxicons.com](https://boxicons.com)

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).
