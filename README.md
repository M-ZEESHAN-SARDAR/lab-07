# Lab 07 - Book Management System (ASP.NET Core Razor Pages CRUD)

A Book Management System (BMS) built with **ASP.NET Core Razor Pages** and **ADO.NET (`Microsoft.Data.SqlClient`)** using **Microsoft SQL Server**.

## Features
- View all books
- Add a new book
- Edit book details
- Delete a book (with confirmation)
- Parameterized SQL queries for safe database operations
- Bootstrap 5 UI

## Tech Stack
- .NET 9 (ASP.NET Core Razor Pages)
- ADO.NET (`Microsoft.Data.SqlClient`)
- Microsoft SQL Server / LocalDB
- Bootstrap 5

## Project Structure
```text
Lab07/
├── CRUD_Razor/                     # ASP.NET Core Razor Pages project
│   ├── Models/Book.cs
│   ├── Pages/
│   │   ├── Books/                  # CRUD pages (Index/Create/Edit/Delete)
│   │   ├── Shared/_Layout.cshtml
│   │   └── Index.cshtml
│   ├── appsettings.json
│   ├── CRUD_Razor.csproj
│   └── Program.cs
├── database/database.sql           # SQL Server schema + sample data
└── README.md
```

## Database Setup
1. Open SQL Server Management Studio (SSMS) or Azure Data Studio.
2. Execute [`database/database.sql`](database/database.sql).

This creates the `Lab07BMS` database and `books` table with sample data (including records by Arif Nawaz).

## Configuration
Update the connection string in `CRUD_Razor/appsettings.json` if needed:

```json
"ConnectionStrings": {
  "DefaultConnection": "Server=localhost;Database=Lab07BMS;Trusted_Connection=True;TrustServerCertificate=True;"
}
```

> Note: For SQL Server Express use `Server=.\\SQLEXPRESS`; for LocalDB use `Server=(localdb)\\mssqllocaldb`.

## Run Locally
```bash
cd CRUD_Razor
dotnet restore
dotnet run
```

Open the URL shown in the console and go to `/Books` (or click **Manage Books** on the home page).

## Author
**M Zeeshan Sardar** (M-ZEESHAN-SARDAR)
