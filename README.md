# Bakery Database

A MySQL database for a bakery chain with five branches in New York and Miami.
It tracks the branches, staff, menu, recipes and customer orders.

Group project for CSCI 300 Database Management, Fall 2026.

## Running it

The whole database is built by one script, [`main.mysql`](main.mysql). It creates
the `Bakery` schema, its tables, and the sample data.

**MySQL Workbench:** open `main.mysql` and run the whole file (the lightning-bolt button).

**Command line:**

```sh
mysql -u root -p < main.mysql
```

Run it on a server that doesn't already have a `Bakery` database. The inserts use
fixed IDs, so running the script a second time stops with duplicate-key errors.
To start over, run `DROP DATABASE Bakery;` first.

## Tables

| Table | What it holds | Key | Rows |
|---|---|---|---|
| `Locations` | Branches: address, city, state, hours, phone | `Branch_Number` | 5 |
| `Employees` | Staff, their salary, and the branch they work at | `Employee_ID` | 30 |
| `Categories` | Menu sections (Drinks, Pastries, Pizza, ...) and how many products each has | `Category_Name` | 6 |
| `Products` | Menu items and their prices | `Product_Name` | 49 |
| `Ingredients` | Ingredients and equipment needed for each product | `Product_Name` | 49 |
| `Orders` | Customer orders: who, when, which branch, total | `Order_ID` | 30 |
| `Order_Items` | Which products are in each order, and how many | `Order_ID` + `Product_Name` | 77 |

## How the tables connect

```mermaid
erDiagram
    Locations  ||--o{ Employees   : "employs"
    Locations  ||--o{ Orders      : "takes"
    Categories ||--o{ Products    : "groups"
    Products   ||--|| Ingredients : "is made with"
    Orders     ||--|{ Order_Items : "contains"
    Products   ||--o{ Order_Items : "appears in"
```

- Every employee and every order belongs to one branch (`Branch_Number`).
- Every product belongs to one category (`Category_Name`).
- `Ingredients` has one row per product, keyed by `Product_Name`.
- `Order_Items` links orders to products, so one order can hold several
  products and one product can appear in many orders. This replaces the single
  "products ordered" column in the original data sheet.

## Data

The sample data was collected by the group in a shared Google Sheet and then
written into `main.mysql`. Order totals in `Orders` match the sum of each
order's items in `Order_Items` at the listed product prices.

## Project checklist

What the course project asks for, and where this repo stands:

- [x] Database diagram (ER diagram), shown above
- [x] Designs for the tables, in `main.mysql`
- [x] The tables of data, in `main.mysql`
- [ ] SQL query statements
- [ ] The results of running those queries

Milestones:

| Phase | What | When |
|---|---|---|
| I | Form the group | Sep 30 |
| II | Proposal presentation, in class | Nov 2 |
| III | Oral presentation, in class | Dec 7 & 9 |
| IV | Final written report | Dec 16 |

## Team

- [@nastiiqq](https://github.com/nastiiqq)
- [@andgrusha](https://github.com/andgrusha)
- [@christianfirecup](https://github.com/christianfirecup)
