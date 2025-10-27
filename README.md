# Practical Assessment: Flutter Expense Tracker App with Bloc & Supabase

---

## 1. Introduction

The purpose of this assessment is to evaluate your ability to build a fully functional Flutter application using modern tools and technologies. You will develop a "Simple Expense Tracker" application that allows users to record and manage their daily expenses. This project focuses on implementing fundamental and advanced concepts such as state management using **Bloc** and working with a backend database using **Supabase**.

## 2. Project Concept

An expense tracking application that allows users to create their own accounts, record and categorize their expenses, and review them. Each user should have their own expense records that cannot be accessed by other users.

## 3. Core Technical Requirements

To successfully complete this project, you must use the following technologies:

- **Programming Language:** Dart
- **Framework:** Flutter
- **State Management:** [Flutter Bloc](https://bloclibrary.dev/)
- **Backend as a Service (BaaS):** [Supabase](https://supabase.io/)

## 4. Required Features List

The project is divided into three levels of features. Completing the **Basic and Intermediate** levels is mandatory, while the **Advanced** level is optional for those who wish to earn extra credit.

### Basic Level (60% of grade)

- **Authentication:**
  - Screen for creating a new account (Sign Up) using email and password.
  - Screen for signing in (Sign In).
  - Mechanism for signing out (Sign Out).

- **Display Expenses:**
  - Main screen displaying a list of all expenses recorded for the current user.

- **Add Expense:**
  - Form for adding a new expense containing the following fields: Amount, Description, and Category.

- **Delete Expense:**
  - Ability to delete any expense from the list.

### Intermediate Level (30% of grade)

- **Edit Expense:**
  - Ability to edit data of a previously recorded expense.

- **Expense Categories:**
  - Categories should be a predefined list (e.g., Food, Transportation, Bills, Entertainment, Health).

- **UI State Management:**
  - All possible UI states must be handled clearly using Bloc, including:
    - Loading state while fetching data or executing an operation.
    - Success state when the operation completes successfully.
    - Error state to display an appropriate error message when an operation fails.

- **Clean User Interface:**
  - Design a simple, organized, and user-friendly interface.

### Advanced Level (10% of grade - Optional)

- **Filter Expenses:**
  - Add functionality to filter the displayed expenses in the list based on category.

- **Expense Summary:**
  - On the main screen or a separate screen, display a simple expense summary. This can be in text format (e.g., "Total spending in Food category: $500") or a simple chart (Bonus).

- **Real-time Updates:**
  - Update the expense list in real-time when adding or editing any expense without needing to manually reload the page.


## 5. Supabase Setup

1. Create a new project in [Supabase](https://app.supabase.io/).

2. Use the SQL editor to create an `expenses` table with the following structure:

| Column Name   | Type         | Constraints                                    |
| :------------ | :----------- | :--------------------------------------------- |
| `id`          | `uuid`       | Primary Key, default `uuid_generate_v4()`      |
| `user_id`     | `uuid`       | Foreign Key referencing `auth.users(id)`       |
| `amount`      | `numeric`    | Not Null                                       |
| `description` | `text`       |                                                |
| `category`    | `text`       | Not Null                                       |
| `created_at`  | `timestamptz`| default `now()`                                |


## 6. Evaluation Criteria

Your project will be evaluated based on the following criteria:

| Criterion                                      | Percentage |
| :--------------------------------------------- | :--------- |
| **Architecture and Code Quality**              | 20%        |
| **Correct Implementation of Bloc/Cubit**       | 30%        |
| **Proper Integration with Supabase**           | 25%        |
| **Completeness of Required Features**          | 20%        |
| **UI Quality and User Experience**             | 5%         |

---

**Good luck with your project!**

