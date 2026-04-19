# CS 6360 Database Design - Team 3
## TPC-H MySQL Environment Setup

---

## Prerequisites

Make sure the following are installed on your machine before starting:

- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- Python 3.x
- TPC-H `.tbl` data files (download from [Kaggle](https://www.kaggle.com/datasets/fven7u/tpch-1gb))

---

## Step 1. Clone the Repository

```bash
git clone https://github.com/sithsiri/automatic-expiring-indexer.git
cd dbdesign_project
```

---

## Step 2. Set Up Environment Variables

```bash
cp .env.example .env
```

Open `.env` file and set password and user info:

```
MYSQL_ROOT_PASSWORD=your_password
MYSQL_DATABASE=tpch
MYSQL_USER=your_username
MYSQL_PASSWORD=your_password
```

---

## Step 3. Add TPC-H Data Files

Create `tpch_data/` folder in the project foldre, and put '.tbl' files downloaded from Kaggle.

```bash
mkdir tpch_data
```

```
tpch_data/
├── customer.tbl
├── lineitem.tbl
├── nation.tbl
├── orders.tbl
├── part.tbl
├── partsupp.tbl
├── region.tbl
└── supplier.tbl
```

> ⚠️ The `tpch_data/` directory is included in `.gitignore` and will not be pushed to GitHub. You must manually add it.

---

## Step 4. Start the MySQL Container

```bash
docker compose up -d
```

Use the command below to verify that the container is running properly:

```bash
docker compose ps
```

If the `tpch_mysql` status is `running`, everything is normal.

---

## Step 5. Load TPC-H Data

```bash
pip install mysql-connector-python python-dotenv
python load_data.py
```

Each table is loaded in order, and when the process is complete, the following message is displayed:

```
Loading region...
  ✅ region done
Loading nation...
  ✅ nation done
...
🎉 All tables loaded!
```

> ⚠️ The `lineitem` table contains approximately 6 million rows, so this may take some time.

---

## Useful Commands

```bash
# Stop container (preserve data)
docker compose down

# Restart container
docker compose up -d

# check logs
docker compose logs mysql

# Complete Database Reset (Data Deletion)
docker compose down -v
```

---

## Workload-Aware Index Lifecycle (Create/Drop)

This project includes [workload_aware_index_manager.py](workload_aware_index_manager.py), a deterministic index manager that:

- Parses recent SQL workload from [usage.sql](usage.sql)
- Scores columns used in `JOIN`, `WHERE`, `GROUP BY`, `ORDER BY`
- Applies write-penalty from `INSERT` / `UPDATE` / `DELETE` frequency
- Creates missing high-benefit indexes
- Drops low-value non-unique indexes (while preserving PK/unique/FK-supporting indexes)

Install dependencies:

```bash
pip install mysql-connector-python python-dotenv
```

Preview actions (safe dry-run):

```bash
python workload_aware_index_manager.py --usage-file usage.sql
```

Execute actions in MySQL:

```bash
python workload_aware_index_manager.py --usage-file usage.sql --apply
```

Tune behavior:

```bash
python workload_aware_index_manager.py \
  --usage-file usage.sql \
  --min-score 6 \
  --min-pair-hits 3 \
  --write-penalty 0.5 \
  --apply
```