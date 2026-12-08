-- 1. Overall Sweep KPIs
SELECT
    COUNT(*) AS total_Points,
    ROUND(MIN(S11_dB), 2) AS min_s11_db,
    ROUND(AVG(S11_dB), 2) AS avg_s11_db,
    SUM(CASE WHEN Below_Minus10dB = 'Yes' THEN 1 ELSE 0 END) AS points_below_minus10db
FROM Antenna_S11_Cleaned;

-- 2. Target 2.35 - 2.45 GHz Band vs Outside Band
SELECT 
    Band_24GHz,
    COUNT(*) AS sweep_points,
    ROUND(AVG(S11_dB), 2) AS avg_s11_db,
    ROUND(MIN(S11_dB), 2) AS best_s11_db
FROM Antenna_S11_Cleaned t 
GROUP BY Band_24GHz;

-- 3. Top 5 Best Return Loss Frequencies Around 2.4 GHz (2.30 - 2.50 GHz)
SELECT 
    Freq_GHz,
    ROUND(S11_dB, 2) AS s11_db,
    ROUND(S11_Phase_deg, 1) AS phase_deg,
    VSWR_Clean
FROM Antenna_S11_Cleaned t 
WHERE Freq_GHz BETWEEN 2.30 AND 2.50
ORDER BY S11_dB ASC 
LIMIT 5;

-- 4. Points Meeting <= -10 dB Benchmark Around 2.4 GHz (2.30 - 2.50 GHz)
SELECT 
    COUNT(*) AS matched_Points_in_band,
    ROUND(MIN(Freq_GHz), 4) AS min_matched_freq_ghz,
    ROUND(MAX(freq_GHz), 4) AS max_matched_freq_ghz,
    ROUND(MIN(S11_dB), 2) AS strongest_s11_db
FROM Antenna_S11_Cleaned t 
WHERE Freq_GHz BETWEEN 2.30 AND 2.50
  AND S11_dB <= -10;
