# 🌌 Universe Database Project

## Overview
This project is a relational PostgreSQL database created as part of the freeCodeCamp Relational Database Certification.

The database models a fictional universe containing galaxies, stars, planets, moons, and space stations. It demonstrates core database design principles such as table relationships, normalization, primary keys, foreign keys, constraints, and data organization using PostgreSQL.

---

# 📌 Features

- Relational database design using PostgreSQL
- Multiple interconnected tables
- Primary and foreign key relationships
- Data integrity constraints
- Auto-incrementing sequences
- Structured sample data insertion
- Realistic hierarchical universe structure

---

# 🗂 Database Structure

| Table | Description |
|---|---|
| `galaxy` | Stores galaxy information |
| `star` | Stores stars linked to galaxies |
| `planet` | Stores planets linked to stars |
| `moon` | Stores moons linked to planets |
| `space_station` | Stores space stations linked to planets |

---

# 🔗 Relationships

- One galaxy can contain many stars
- One star can contain many planets
- One planet can contain many moons
- One planet can contain many space stations

---

# 🛠 Technologies Used

- PostgreSQL
- SQL
- pg_dump
- Ubuntu/Linux environment

---

# 📚 Concepts Demonstrated

This project demonstrates understanding of:

- Database schema creation
- Table normalization
- Primary keys
- Foreign keys
- Constraints
- Sequences
- Data insertion
- Relational database management

---

# 🧪 Example Queries

## Find all planets that support life

```sql
SELECT name
FROM planet
WHERE has_life = true;
```

## Count the number of moons for each planet

```sql
SELECT planet.name, COUNT(moon.moon_id) AS total_moons
FROM planet
LEFT JOIN moon
ON planet.planet_id = moon.planet_id
GROUP BY planet.name;
```

## Retrieve all stars and their galaxies

```sql
SELECT star.name AS star_name, galaxy.name AS galaxy_name
FROM star
JOIN galaxy
ON star.galaxy_id = galaxy.galaxy_id;
```

---

# 🚀 How to Run the Project

1. Install PostgreSQL
2. Create a PostgreSQL database
3. Import the SQL dump file:

```bash
psql -U postgres -d universe -f universe.sql
```

4. Run SQL queries using PostgreSQL

---

# 📖 What I Learned

Through this project, I gained practical experience in:

- Designing relational databases
- Creating linked tables with constraints
- Managing structured datasets
- Using PostgreSQL commands and SQL syntax
- Understanding database relationships and normalization principles

---

# 👨‍💻 Author

Adekunle Andrew Adeyemi

- GitHub: github.com/Ultimate-Ade
- LinkedIn: 

---

# 📄 License

This project was created for educational purposes as part of the freeCodeCamp Relational Database curriculum.
