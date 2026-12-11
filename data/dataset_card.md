# Data Documentation
## Rwanda Crop Production and Market Intelligence System

**Student:** Christeva Ikuzwe  
**Student ID:** 20251SEN203  
**Project:** Rwanda Crop Production and Market Intelligence System

## 1. Purpose of the Data Folder

This folder contains the original agricultural data source, prepared datasets and documentation for developing the Rwanda Crop Production and Market Intelligence System.

The data supports analysis of crop production, cultivated land, fertilizer use and agricultural performance across Rwanda's districts and seasons.

## 2. Primary Data Source

**Institution:** National Institute of Statistics of Rwanda (NISR)  
**Survey:** Rwanda Seasonal Agricultural Survey (SAS) 2025  
**Source:** [NISR SAS 2025](https://www.statistics.gov.rw/print/pdf/node/793)  
**Original file:** `SAS 2025_Annual Tables.xlsx`  
**Format:** Microsoft Excel (.xlsx)

The NISR publication provides agricultural statistics covering Rwanda's districts and agricultural seasons.
## 2.1 Dataset Metadata

| Metadata | Description |
|---|---|
| Original dataset | SAS 2025 Annual Tables |
| Source institution | National Institute of Statistics of Rwanda (NISR) |
| File format | Microsoft Excel (.xlsx) |
| Original file size | 379.51 KB |
| Date collected | [Enter the actual date downloaded] |
| Licence | Licence and redistribution conditions have not yet been independently verified. |
| Geographic coverage | All 30 districts of Rwanda |
| Time coverage | Agricultural Seasons A, B and C, where applicable |

## 2.2 Meaning of a Record

- **Original workbook:** A record represents an observation or published statistic within an individual NISR table. Its meaning depends on the particular table.
- **Cultivated-area dataset:** One row represents cultivated-area information for a particular district and agricultural season.
- **Fertilizer dataset:** One row represents a fertilizer-related statistic from a particular source table. Its meaning depends on the indicator and measurement basis
- **Crop-production dataset:** One row represents crop-production statistics for a particular district and crop category for Season A 2025. Production measurements are expressed in metric tones (MT).

The record counts from different tables must be reported separately or clearly identified by source table. They must not automatically be interpreted as unique farms or independent observations.
## 3. Available Datasets

### 3.1 Original Dataset

**File:** `SAS 2025_Annual Tables.xlsx`  
**Location:** `data/raw/`

This is the original NISR workbook, preserved as downloaded. It contains published agricultural statistics and serves as the source for the prepared datasets.

### 3.2 Processed Cultivated Area Dataset

**File:** `combined_cultivated_area_seasons_A_B_C.xlsx`  
**Location:** `data/processed/`  
**Source tables:** NISR SAS 2025 Tables 13, 14 and 15.

This dataset combines cultivated-area statistics for Seasons A, B and C. It contains 90 district-season records, representing 30 districts across three agricultural seasons.

The measurements are expressed in hectares. Crop categories are retained according to the source tables, with differences in category availability between seasons documented.

### 3.3 Processed Fertilizer Dataset

**File:** `fertilizer_tables_SAS2025_combined.xlsx`  
**Location:** `data/processed/`  
**Source tables:** NISR SAS 2025 Tables 43–57.

This workbook organizes fertilizer-related statistics, including:

- Organic fertilizer use.
- Inorganic fertilizer use.
- Sources of inorganic fertilizer.
- Sources by fertilizer type.
- Plots using different types of inorganic fertilizer.

These tables represent different measures and observation levels. They must be interpreted separately rather than treated as identical observations.
### 3.4 Processed Crop Production Dataset

**File:** `crop_production_season_A_2025.xlsx`  
**Location:** `data/processed/`  
**Source table:** NISR SAS 2025 Table 24.

This dataset contains Season A 2025 crop-production statistics for Rwanda's 30 districts.

It includes production information for different crop categories, such as maize, sorghum, rice, wheat, cassava, sweet potatoes, Irish potatoes, bananas and beans.

Production measurements are expressed in metric tonnes (MT).

Each district record represents published aggregate crop-production statistics, not an individual farm or farmer.
## 4. Data Characteristics and Limitations

The available NISR annual tables contain published aggregate statistics, mainly organized by district, agricultural season, crop category and fertilizer-related measures.

They are not farm-level microdata. Therefore, they cannot automatically provide individual farm records, farmer identities or farm-specific fertilizer costs.

Some project variables, such as post-harvest losses, crop utilization and potential marketable supply, will only be included if suitable data can be obtained from documented sources.

The selected datasets currently contain 529 table-level observations:

| Dataset | Source tables | Observation rows |
|---|---|---:|
| Cultivated area | Tables 13–15 | 90 |
| Fertilizer statistics | Tables 43–57 | 409 |
| Crop production (Season A) | Table 24 | 30 |
| **Total** | | **529** |

These observations come from different NISR statistical tables and have different measurement levels. They must not be interpreted as 529 individual farms or as 529 homogeneous records.

The 529 observations provide a preliminary count of selected data rows. Compliance with the assignment's minimum of 500 raw records must be confirmed against the lecturer's definition of a record and the original source data.

## 5. Preliminary Data Quality Observations

The following issues have been identified during initial inspection:

1. **Missing values:** Some cells are blank or contain dashes. These must not automatically be interpreted as zero.
2. **Inconsistent labels:** Some crop and land-category names differ between seasonal tables.
3. **Different observation levels:** Fertilizer tables describe different measures and cannot all be combined into one uniform dataset.
4. **Variable availability:** Not all crop categories or measurements appear in every season.
5. **Measurement units:** Units and definitions must be checked before combining or comparing variables.
6. **Aggregate data:** Published district-level statistics cannot be interpreted as individual farm-level observations.

These issues will be documented and addressed during the data preparation and normalization stages.

## 6. Planned Folder Structure

```text
data/
├── README.md
├── dataset_card.md
├── raw/
│   └── SAS 2025_Annual Tables.xlsx
└── processed/
    ├── combined_cultivated_area_seasons_A_B_C.xlsx
    ├── fertilizer_tables_SAS2025_combined.xlsx
    └── crop_production_season_A_2025.xlsx
```

The original workbook is retained in `raw/`, while prepared workbooks are stored in `processed/`.

## 7. Data Preparation and Database Integration

The next stages will include:

1. Inspecting the original and prepared workbooks.
2. Recording dataset dimensions, columns and record counts.
3. Identifying entities, attributes and relationships.
4. Identifying repeating groups and resolving many-to-many relationships.
5. Performing normalization from UNF through 1NF and 2NF to 3NF.
6. Mapping source fields to the proposed database tables.
7. Preparing the logical ERD and data dictionary.
8. Planning data cleaning, transformation and Oracle Database loading.

## 8. Data Privacy and Usage

The project uses published agricultural statistics from NISR for educational purposes.

Personal identifying information will not be included in the database or published in the repository. Data redistribution and licensing conditions will be checked before further distribution of source materials.

## 9. Current Data Status

**Status:** Original source workbook obtained, and three processed datasets uploaded to the repository.

The prepared datasets currently include:

- Cultivated-area statistics for Seasons A, B and C.
- Fertilizer statistics from NISR Tables 43–57.
- Season A 2025 crop-production statistics from NISR Table 24.

The selected datasets contain 529 table-level observations in total. These are aggregate statistical observations from different source tables, not individual farm records.

Further data-quality assessment, source-record verification, normalization and database design are required before Oracle Database implementation.
