--loss by country

CREATE VIEW IF NOT EXISTS view_loss_by_country AS
SELECT
    c.country,
    c.m49_code,
    ROUND(AVG(f.loss_percentage), 2) AS avg_loss_percentage,
    COUNT(*) AS total_records
FROM fact_food_loss f
JOIN dim_country c ON f.m49_code = c.m49_code
GROUP BY c.country, c.m49_code;


--trends pery ear
CREATE VIEW IF NOT EXISTS view_loss_by_year AS
SELECT
    f.year,
    c.country,
    ROUND(AVG(f.loss_percentage), 2) AS avg_loss_percentage
FROM fact_food_loss f
JOIN dim_country c ON f.m49_code = c.m49_code
GROUP BY f.year, c.country;


--loss by suipply chain stage
CREATE VIEW IF NOT EXISTS view_loss_by_stage AS
SELECT
    s.food_supply_stage,
    ROUND(AVG(f.loss_percentage), 2) AS avg_loss_percentage,
    COUNT(*) AS total_records
FROM fact_food_loss f
JOIN dim_stage s ON f.stage_id = s.stage_id
GROUP BY s.food_supply_stage
ORDER BY avg_loss_percentage DESC;


-- loss by stage & commodity
CREATE VIEW IF NOT EXISTS view_loss_by_stage_commodity AS
SELECT
    s.food_supply_stage,
    cm.commodity,
    ROUND(AVG(f.loss_percentage), 2) AS avg_loss_percentage,
    COUNT(*) AS total_records
FROM fact_food_loss f
JOIN dim_stage s ON f.stage_id = s.stage_id
JOIN dim_commodity cm ON f.cpc_code = cm.cpc_code
GROUP BY s.food_supply_stage, cm.commodity
ORDER BY avg_loss_percentage DESC;



-- Philippines focused
CREATE VIEW IF NOT EXISTS view_philippines AS
SELECT
    cm.commodity,
    s.food_supply_stage,
    f.year,
    ROUND(AVG(f.loss_percentage), 2) AS avg_loss_percentage,
    COUNT(*) AS total_records
FROM fact_food_loss f
JOIN dim_country c ON f.m49_code = c.m49_code
JOIN dim_commodity cm ON f.cpc_code = cm.cpc_code
JOIN dim_stage s ON f.stage_id = s.stage_id
WHERE c.country = 'Philippines'
GROUP BY cm.commodity, s.food_supply_stage, f.year
ORDER BY avg_loss_percentage DESC;


-- loss across Asia (the top 10)
CREATE VIEW IF NOT EXISTS view_top_commodities AS
SELECT
    cm.commodity,
    ROUND(AVG(f.loss_percentage), 2) AS avg_loss_percentage,
    COUNT(*) AS total_records
FROM fact_food_loss f
JOIN dim_commodity cm ON f.cpc_code = cm.cpc_code
GROUP BY cm.commodity
ORDER BY avg_loss_percentage DESC
LIMIT 10;