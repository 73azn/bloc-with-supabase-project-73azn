# Flutter Expense Tracker (Bloc & Supabase)

This project is a "Simple Expense Tracker" application built for a practical assessment. It allows users to register, log in, and manage their daily expenses.

The app is built using Flutter, with **Flutter Bloc** for state management and **Supabase** as the backend-as-a-service (BaaS) for authentication and database operations.

## 📺 Demo Video

Check out a quick demonstration of the app's features here:
[**Watch Demo Video on Google Drive.**](<https://drive.google.com/file/d/1kC2k9mAk2drLcG6xcfkpXjzconeu07r3/view?usp=drive_link>)

## 📸 Screenshots

| Login Screen | Expense List | Delete Expense | Expense Summary & Filter |
| :----------: | :----------: | :--------------: | :----------------------: |
| ![Login Screen](<flutter_02.png>) | ![Expense List](<flutter_01.png>) | ![delete Expense](<flutter_03.png>) | ![Expense Summary & Filter](<flutter_04.png>) |


---

## 🛠️ Core Technologies Used

* **Framework:** Flutter
* **Language:** Dart
* **State Management:** Flutter Bloc
* **Backend & Database:** Supabase

---

## ✨ Features

This project implements all features specified in the assessment requirements.

### 🔒 Basic Level (Mandatory)

* **Authentication:**
    * [x] User Sign Up (Email & Password)
    * [x] User Sign In
    * [x] User Sign Out
* **Expense Management:**
    * [x] Display a list of all expenses for the current user.
    * [x] Add a new expense (Amount, Description, Category).
    * [x] Delete an expense from the list.

### 📈 Intermediate Level (Mandatory)

* **Expense Management:**
    * [x] Edit an existing expense.
    * [x] Categories are a predefined list (Food, Transportation, Bills, Entertainment, Health).
* **UI & State Management:**
    * [x] All UI states are handled clearly using Bloc (Loading, Success, Error).
    * [x] A clean, organized, and user-friendly interface.

### 🚀 Advanced Level (Optional Bonus)

* **Real-time Updates:**
    * [x] The expense list updates in real-time (using Supabase Realtime) when an expense is added, edited, or deleted.
* **Filtering:**
    * [x] Ability to filter the displayed expenses by category.
* **Expense Summary:**
    * [x] The main screen displays a simple text-based summary of spending (e.g., "Total spending in Food category: $500").

---

## 🗄️ Supabase Database Setup

The application relies on a single `expenses` table in Supabase, linked to the `auth.users` table for user-specific data.

**`expenses` Table Structure:**

| Column | Type | Constraints |
| :--- | :--- | :--- |
| `id` | `uuid` | Primary Key, default `uuid_generate_v4()` |
| `user_id` | `uuid` | Foreign Key referencing `auth.users(id)` |
| `amount` | `numeric` | Not Null |
| `description` | `text` | |
| `category` | `text` | Not Null |
| `created_at` | `timestamptz` | default `now()` |

---

## 🚀 Getting Started

To run this project, you will need to set up your own Supabase project.

1.  **Clone the repository:**
    ```sh
    git clone https://github.com/Camp-management/bloc-with-supabase-project-73azn.git
    cd bloc-with-supabase-project-73azn

    ```

2.  **Install dependencies:**
    ```sh
    flutter pub get
    ```

3.  **Set up Supabase:**
    * Create a new project on [Supabase](https://supabase.com/).
    * Use the SQL Editor to create the `expenses` table using the schema above.
    * In your Flutter project, configure your Supabase URL and Anon Key. This is typically done in your `main.dart` or a separate configuration file.

4.  **Run the app:**
    ```sh
    flutter run
    ```