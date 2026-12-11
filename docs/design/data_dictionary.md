# Data Dictionary — Rwanda Crop Production and Market Intelligence System

**Student:** Christeva Ikuzwe  
**Student ID:** 20251SEN203  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Data Source:** Rwanda Seasonal Agricultural Survey (SAS) 2025, NISR

## 1. Purpose

This data dictionary describes the proposed logical database structure for the Rwanda Crop Production and Market Intelligence System.

It identifies each entity, its attributes, primary keys (PKs), foreign keys (FKs), relationships, and the meaning of each field.

The design separates crop cultivated-area observations from fertilizer observations because the source workbook contains different types of agricultural indicators.

The definitions are logical. Oracle-specific data types will be assigned during the implementation phase.

## 2. Province Table

**Purpose:** Stores the provinces of Rwanda, including the City of Kigali.

| Attribute | Key | Logical type | Description |
|---|---|---|---|
| province_id | PK | Identifier | Unique identifier for each province. |
| province_name | — | Text | Official name of the province. |

**Primary key:** province_id

## 3. District Table

**Purpose:** Stores district information and associates each district with its province.

| Attribute | Key | Logical type | Description |
|---|---|---|---|
| district_id | PK | Identifier | Unique identifier for each district. |
| district_name | — | Text | Name of the district. |
| province_id | FK | Identifier | References the province where the district belongs. |

**Primary key:** district_id  
**Foreign key:** province_id references Province(province_id).

## 4. Season Table

**Purpose:** Stores agricultural seasons used in the NISR survey.

| Attribute | Key | Logical type | Description |
|---|---|---|---|
| season_id | PK | Identifier | Unique identifier for each season. |
| season_name | — | Text | Agricultural season, such as Season A, Season B, or Season C. |

**Primary key:** season_id

## 5. Crop Table

**Purpose:** Stores crop names and their categories.

| Attribute | Key | Logical type | Description |
|---|---|---|---|
| crop_id | PK | Identifier | Unique identifier for each crop. |
| crop_name | — | Text | Name of the crop, such as maize or cassava. |
| crop_category | — | Text | Crop group, such as cereals, tubers and roots, or legumes. |

**Primary key:** crop_id

## 6. CultivatedAreaObservation Table

**Purpose:** Stores cultivated-area measurements for each crop, district, and season.

| Attribute | Key | Logical type | Description |
|---|---|---|---|
| district_id | PK, FK | Identifier | References the district where the measurement was recorded. |
| season_id | PK, FK | Identifier | References the agricultural season. |
| crop_id | PK, FK | Identifier | References the measured crop. |
| cultivated_area_ha | — | Decimal number | Cultivated area measured in hectares. |

**Primary key:** Composite key (district_id, season_id, crop_id).

**Foreign keys:**
- district_id references District(district_id).
- season_id references Season(season_id).
- crop_id references Crop(crop_id).

**Important:** A missing or unreported measurement must remain distinguishable from a recorded value of zero.

## 7. FertilizerIndicator Table

**Purpose:** Defines the different fertilizer indicators and measurement types reported in the NISR fertilizer tables.

| Attribute | Key | Logical type | Description |
|---|---|---|---|
| indicator_id | PK | Identifier | Unique identifier for each fertilizer indicator. |
| indicator_name | — | Text | Name of the indicator being measured. |
| fertilizer_type | — | Text | Type of fertilizer, such as organic or inorganic, where applicable. |
| measurement_basis | — | Text | Describes what is measured, such as percentage of farmers, plots, or area. |

**Primary key:** indicator_id

## 8. FertilizerSource Table

**Purpose:** Stores categories describing where inorganic fertilizer is obtained.

| Attribute | Key | Logical type | Description |
|---|---|---|---|
| source_id | PK | Identifier | Unique identifier for each fertilizer source. |
| source_name | — | Text | Name or category of the fertilizer source. |

**Primary key:** source_id

## 9. FertilizerObservation Table

**Purpose:** Stores fertilizer indicator measurements reported for districts and, where applicable, seasons, farmer types, and fertilizer sources.

| Attribute | Key | Logical type | Description |
|---|---|---|---|
| observation_id | PK | Identifier | Unique identifier for each fertilizer observation. |
| district_id | FK | Identifier | References the district associated with the observation. |
| season_id | FK, optional | Identifier | References the season when the source table provides a seasonal measurement. |
| indicator_id | FK | Identifier | References the fertilizer indicator being measured. |
| source_id | FK, optional | Identifier | References a fertilizer source when the observation concerns a source category. |
| farmer_type | — | Text | Farmer category, such as overall, small-scale, or large-scale, where applicable. |
| measurement_value | — | Decimal number | Recorded numerical value of the fertilizer indicator. |
| measurement_unit | — | Text | Unit or basis of the measurement, such as percentage. |
| source_table_number | — | Text or number | Identifies the original NISR source table, such as Table 43. |

**Primary key:** observation_id

**Foreign keys:**
- district_id references District(district_id).
- season_id references Season(season_id), when applicable.
- indicator_id references FertilizerIndicator(indicator_id).
- source_id references FertilizerSource(source_id), when applicable.

Optional fields must be left empty when the corresponding information is not provided by the source. They must not be filled with invented values.

## 10. Relationship Summary

| Parent table | Child table | Relationship |
|---|---|---|
| Province | District | One province has many districts. |
| District | CultivatedAreaObservation | One district has many cultivated-area observations. |
| Season | CultivatedAreaObservation | One season has many cultivated-area observations. |
| Crop | CultivatedAreaObservation | One crop can appear in many cultivated-area observations. |
| District | FertilizerObservation | One district has many fertilizer observations. |
| Season | FertilizerObservation | One season can be associated with many fertilizer observations. |
| FertilizerIndicator | FertilizerObservation | One indicator can have many observations. |
| FertilizerSource | FertilizerObservation | One fertilizer source can be associated with many observations. |

## 11. Design Notes and Limitations

1. The source dataset contains published aggregate agricultural statistics, not individual farm-level records.
2. Cultivated-area values are measured in hectares.
3. Fertilizer tables report different indicators, including percentages of farmers, plots, and agricultural area. These measures must retain their original meanings and units.
4. Season and fertilizer-source relationships are optional where the original source table does not provide those details.
5. The fertilizer structure is a proposed logical design and must be checked against Tables 43–57 before final implementation.
6. The source table number is retained to support traceability from database observations back to the published NISR workbook.
7. No personal or identifying farmer information is included in this proposed design.

## 12. Data Source

National Institute of Statistics of Rwanda (NISR), Rwanda Seasonal Agricultural Survey 2025.

Source: https://www.statistics.gov.rw/print/pdf/node/793
