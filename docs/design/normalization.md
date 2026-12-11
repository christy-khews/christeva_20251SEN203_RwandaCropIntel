# Data Normalization — Rwanda Crop Production and Market Intelligence System

**Student:** Christeva Ikuzwe  
**Student ID:** 20251SEN203  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Data Source:** Rwanda Seasonal Agricultural Survey (SAS) 2025, National Institute of Statistics of Rwanda (NISR)

## 1. Purpose of Normalization

Normalization is the process of organizing data into related tables to reduce duplication, prevent insertion, update and deletion anomalies, and improve data consistency.

The NISR cultivated-area dataset contains district and season information alongside multiple crop measurements stored in separate columns. Although this wide structure is suitable for reporting, it is not ideal for a relational database.

This document demonstrates the transformation of the cultivated-area dataset from Unnormalized Form (UNF) to First Normal Form (1NF), Second Normal Form (2NF), and Third Normal Form (3NF).

The examples use selected values from the processed NISR SAS 2025 cultivated-area dataset. They are illustrative records and do not represent the complete dataset.

Crop-production and fertilizer datasets are also included in the overall project database design. They are modeled separately because they contain different indicators, measurements and observation levels.

## 2. Unnormalized Form (UNF)

In the original wide format, one row represents a district in a particular agricultural season. Several crop measurements are stored in separate columns.

| Season | District | Maize (Ha) | Cassava (Ha) | Irish Potato (Ha) |
|---|---|---:|---:|---:|
| A | Nyarugenge | 679.3093 | 1001.295 | — |
| A | Gasabo | 3297.745 | 3789.891 | — |
| B | Nyarugenge | — | — | — |
| B | Gasabo | — | — | — |

**Problems identified:**

- Crop measurements are spread across multiple columns.
- Adding a new crop may require adding another column.
- Missing or unreported values must be distinguished from actual zero values.
- Querying and comparing individual crops requires handling multiple columns.

This structure represents the original reporting format, but it is not the preferred relational design.

## 3. First Normal Form (1NF)

To achieve 1NF, each field must contain a single value, and repeating crop measurements are converted into separate rows.

Each row represents one district, one season and one crop measurement.

| Season | District | Crop | Cultivated Area (Ha) |
|---|---|---|---:|
| A | Nyarugenge | Maize | 679.3093 |
| A | Nyarugenge | Cassava | 1001.295 |
| A | Gasabo | Maize | 3297.745 |
| A | Gasabo | Cassava | 3789.891 |

**Changes made:**

- Converted crop columns into individual crop records.
- Each cell contains one value.
- Each row represents one district-season-crop observation.
- Missing values remain missing; they are not automatically converted to zero.

**Primary key identification:**

The observation can be uniquely identified using a composite key consisting of:

`(district_id, season_id, crop_id)`

The combination identifies a particular crop measurement for a specific district and agricultural season.

**Result:** The dataset satisfies 1NF because each field contains a single value, repeating crop measurements are represented as separate rows, and observations can be uniquely identified.

## 4. Second Normal Form (2NF)

A relation is in 2NF when it is already in 1NF and every non-key attribute depends on the whole candidate key, not just part of it.

In the 1NF cultivated-area relation, the composite key is:

`(district_id, season_id, crop_id)`

The following partial dependencies can be identified:

- `district_id → district_name`
- `season_id → season_name`
- `crop_id → crop_name, crop_category`

These attributes depend on only part of the composite key rather than the complete key. To remove these partial dependencies, the design is separated into the following tables.

### 4.1 District

| district_id (PK) | district_name |
|---|---|
| D01 | Nyarugenge |
| D02 | Gasabo |

### 4.2 Season

| season_id (PK) | season_name |
|---|---|
| S01 | Season A |
| S02 | Season B |

### 4.3 Crop

| crop_id (PK) | crop_name |
|---|---|
| C01 | Maize |
| C02 | Cassava |

### 4.4 CultivatedAreaObservation

| district_id (PK, FK) | season_id (PK, FK) | crop_id (PK, FK) | cultivated_area_ha
