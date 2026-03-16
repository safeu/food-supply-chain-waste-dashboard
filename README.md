# 🌾 Food Loss & Waste Supply Chain Dashboard

An end-to-end data analytics project analyzing food loss and waste across Asian supply chains, with a focus on the Philippines. Built using Python, SQLite, and Power BI.

---

## 📊 Dashboard Preview

### Asia Food Loss Overview
![Asia Overview](screenshots/page1.png)

### Supply Chain Stage Analysis
![Stage Analysis](screenshots/page2.png)

### Philippines Deep Dive
![Philippines](screenshots/page3.png)

---

## 🔍 Project Overview

Food loss is a critical issue across Asia, with significant economic and humanitarian impact. This project analyzes FAO food loss data across 24 Asian countries and 97 commodities, identifying where in the supply chain the most food is lost and which commodities are most at risk — with a specific focus on the Philippines.

---

## 🛠️ Tech Stack

| Tool | Purpose |
|------|---------|
| Python + Pandas | Data cleaning and EDA |
| SQLite | Database design and storage |
| SQL | Schema design, views, and aggregations |
| Power BI | Interactive dashboard and visualization |

---

## 📁 Project Structure
```
food-loss-waste-ph/
├── data/
│   ├── raw_dataset.csv        # Original FAO dataset (untouched)
│   └── cleaned_dataset.csv    # Cleaned and processed dataset
├── notebooks/
│   └── cleaning_eda.ipynb     # Data cleaning, EDA, and SQLite loading
├── sql/
│   ├── schema.sql             # Database schema (star schema design)
│   └── views.sql              # SQL views for Power BI
├── dashboard/
│   └── food_loss_dashboard.pbix
├── screenshots/
│   ├── page1_asia_overview.png
│   ├── page2_stage_analysis.png
│   ├── page3_philippines_deep_dive.png
└── README.md
```

---

## 🧹 Data Cleaning Process

**Dataset:** FAO Food Loss and Waste Database (fao.org)  
**Raw rows:** 30,301 | **Cleaned rows:** 3,329 (filtered to Asia)

**Issues found and resolved:**
- Dropped 8 columns with >84% null values (`region`, `loss_quantity`, 
  `cause_of_loss`, `treatment`, `sample_size`, `notes`, `url`, `reference`)
- Removed regional aggregate rows (e.g. 'World', 'Asia', 'Western Africa') 
  from the `country` column — kept only actual countries
- Filtered dataset to 24 Asian countries for regional focus
- Standardized `food_supply_stage` labels — grouped 18 inconsistent values 
  into 8 clean categories (e.g. 'Post-harvest' → 'Harvest', 'Trader' → 'Wholesale')
- Filled 8 null values in `method_data_collection` with 'Unknown'
- Dropped `loss_percentage_original` — redundant with the clean `loss_percentage` column
- Reset index after all filtering operations

---

## 🗄️ Database Design

Star schema with 3 dimension tables and 1 fact table:

- `dim_country` — country name and M49 code
- `dim_commodity` — commodity name and CPC code  
- `dim_stage` — supply chain stage
- `fact_food_loss` — loss percentage, year, method of data collection

---

## 📈 Key Findings

- **Whole Supply Chain** accounts for the highest average food loss across Asia at **8.4%**, followed by Harvest at 6.9% and Retail at 6.6%
- **Democratic People's Republic of Korea** has the highest average loss percentage at **16.3%**
- **Philippines** sees the highest loss in **Pineapples and Bananas** at the Retail stage and it has an average loss percentage of **7.91%**
- Average food loss across Asia is **6.98%** across all commodities and stages

---

## 📦 Data Source

FAO Food Loss and Waste Database  
🔗 https://www.fao.org/platform-food-loss-waste/flw-data/en

