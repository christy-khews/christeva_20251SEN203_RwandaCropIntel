# Data Dictionary — Rwanda Crop Production and Market Intelligence System

**Student:** Christeva Ikuzwe  
**Student ID:** 20251SEN203  
**Group:** B  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Data Source:** Rwanda Seasonal Agricultural Survey (SAS) 2025, National Institute of Statistics of Rwanda (NISR)

## 1. Purpose

This data dictionary describes the logical and physical database structure for the Rwanda Crop Production and Market Intelligence System.

It identifies each entity, its attributes, primary keys (PKs), foreign keys (FKs), data types, relationships, constraints and the meaning of each field.

The design separates cultivated-area, crop-production and fertilizer observations because the source workbook contains different agricultural indicators and measurement levels.

The logical design is based on the updated Phase II Entity Relationship Diagram (ERD). Oracle-specific data types and constraints will be finalized during Phase IV after checking the actual source data.

## 2. Province Table

**Purpose:** Stores the provinces of Rwanda, including the City of Kigali.

| Attribute | Key | Logical type | Description |
|---|---|---|---|
| province_id | PK | Identifier | Unique identifier for each province. |
| province_name | — | Text | Official name of the province. |

**Primary key:** province_id

**Design justification:** The province table prevents province names from being unnecessarily repeated in district records.

## 3. District Table

**Purpose:** Stores district information and associates each district with its province.

| Attribute | Key | Logical type | Description |
|---|---|---|---|
| district_id | PK | Identifier | Unique identifier for each district. |
| district_name | — | Text | Name of the district. |
| province_id | FK | Identifier | References the province where the district belongs. |

**Primary key:** district_id

**Foreign key:** province_id references Province(province_id).

**Design justification:** Each district belongs to a province. Storing province information separately maintains consistent geographic reference data.

## 4. Season Table

**Purpose:** Stores agricultural seasons used in the NISR survey.

| Attribute | Key | Logical type | Description |
|---|---|---|---|
| season_id | PK | Identifier | Unique identifier for each season. |
| season_name | — | Text | Agricultural season, such as Season A, Season B or Season C. |

**Primary key:** season_id

**Design justification:** Season information is maintained separately so observations can reference a consistent season record.

## 5. Crop Table

**Purpose:** Stores crop names and their categories.

| Attribute | Key | Logical type | Description |
|---|---|---|---|
| crop_id | PK | Identifier | Unique identifier for each crop. |
| crop_name | — | Text | Name of the crop, such as maize or cassava. |
| crop_category | — | Text | Crop group, such as cereals, roots and tubers or legumes. |

**Primary key:** crop_id

**Design justification:** Separating crop information avoids repeating crop names and categories in agricultural observation records.

## 6. CultivatedAreaObservation Table

**Purpose:** Stores cultivated-area measurements for each crop, district and agricultural season.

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

**Design justification:** Cultivated area is stored separately because it represents a different agricultural measurement from crop production.

**Important:** A missing or unreported measurement must remain distinguishable from a recorded value of zero.

## 7. CropProductionObservation Table

**Purpose:** Stores crop-production quantities for each crop, district and agricultural season.

**Source:** NISR SAS 2025 Table 24, Season A.

| Attribute | Key | Logical type | Description |
|---|---|---|---|
| district_id | PK, FK | Identifier | References the district where the production was recorded. |
| season_id | PK, FK | Identifier | References the agricultural season. |
| crop_id | PK, FK | Identifier | References the crop being measured. |
| production_mt | — | Decimal number | Crop production quantity measured in metric tonnes (MT). |

**Primary key:** Composite key (district_id, season_id, crop_id).

**Foreign keys:**
- district_id references District(district_id).
- season_id references Season(season_id).
- crop_id references Crop(crop_id).

**Design justification:** Crop-production measurements are stored separately from cultivated-area measurements because they represent different agricultural indicators.

## 8. FertilizerIndicator Table

**Purpose:** Defines fertilizer indicators and measurement types reported in the NISR fertilizer tables.

| Attribute | Key | Logical type | Description |
|---|---|---|---|
| indicator_id | PK | Identifier | Unique identifier for each fertilizer indicator. |
| indicator_name | — | Text | Name of the indicator being measured. |
| fertilizer_type | — | Text | Type of fertilizer, such as organic or inorganic, where applicable. |
| measurement_basis | — | Text | Describes what is measured, such as percentage of farmers, plots or agricultural area. |

**Primary key:** indicator_id

**Design justification:** Fertilizer indicator definitions are stored separately from the measurements to avoid repeating indicator descriptions.

## 9. FertilizerSource Table

**Purpose:** Stores categories describing where inorganic fertilizer is obtained.

| Attribute | Key | Logical type | Description |
|---|---|---|---|
| source_id | PK | Identifier | Unique identifier for each fertilizer source. |
| source_name | — | Text | Name or category of the fertilizer source. |

**Primary key:** source_id

**Design justification:** Separate source records provide consistent descriptions of fertilizer-source categories.

## 10. FertilizerObservation Table

**Purpose:** Stores fertilizer-related measurements reported in the NISR source tables.

| Attribute | Key | Logical type | Description |
|---|---|---|---|
| observation_id | PK | Identifier | Unique identifier for each fertilizer observation. |
| district_id | FK, optional | Identifier | References the district when the source observation is district-based. |
| season_id | FK, optional | Identifier | References the agricultural season when provided by the source. |
| indicator_id | FK | Identifier | References the fertilizer indicator being measured. |
| source_id | FK, optional | Identifier | References a fertilizer source when the observation concerns a source category. |
| farmer_type | — | Text | Farmer category, such as overall, small-scale or large-scale, where applicable. |
| measurement_value | — | Decimal number | Recorded numerical value of the fertilizer indicator. |
| measurement_unit | — | Text | Unit or basis of measurement, such as percentage. |
| source_table_number | — | Text or number | Identifies the original NISR source table, such as Table 43. |

**Primary key:** observation_id

**Foreign keys:**
- district_id references District(district_id), when applicable.
- season_id references Season(season_id), when applicable.
- indicator_id references FertilizerIndicator(indicator_id).
- source_id references FertilizerSource(source_id), when applicable.

**Design justification:** Fertilizer observations are stored separately from fertilizer indicator and source reference information. This allows measurements from different source tables to be recorded while retaining their original measurement meaning.

**Important:** Fertilizer type is recorded in the FertilizerIndicator table in the updated ERD. Some fertilizer tables are organized by district, while others are organized by fertilizer type or source. The final implementation must preserve the actual observation level and measurement dimensions of each source table. Optional fields must remain empty when the source does not provide the information.

## 11. Relationship Summary

| Parent table | Child table | Relationship |
|---|---|---|
| Province | District | One province has multiple districts. |
| District | CultivatedAreaObservation | One district can have zero or many cultivated-area observations. |
| Season | CultivatedAreaObservation | One season can have zero or many cultivated-area observations. |
| Crop | CultivatedAreaObservation | One crop can appear in many cultivated-area observations. |
| District | CropProductionObservation | One district can have zero or many crop-production observations. |
| Season | CropProductionObservation | One season can have zero or many crop-production observations. |
| Crop | CropProductionObservation | One crop can appear in many crop-production observations. |
| District | FertilizerObservation | One district can have zero or many fertilizer observations. |
| Season | FertilizerObservation | One season can be associated with zero or many fertilizer observations. |
| FertilizerIndicator | FertilizerObservation | One indicator can have many observations. |
| FertilizerSource | FertilizerObservation | One fertilizer source can be associated with many observations. |

## 12. Design Notes and Limitations

1. The source dataset contains published aggregate agricultural statistics, not individual farm-level records.
2. Cultivated-area values are measured in hectares.
3. Crop-production values are measured in metric tonnes (MT).
4. Fertilizer tables report different indicators, including percentages of farmers, plots and agricultural area. These measures must retain their original meanings and units.
5. Season and fertilizer-source relationships are optional where the original source table does not provide those details.
6. The fertilizer structure is a proposed logical design and must be validated against Tables 43–57 before final implementation.
7. The source table number is retained to support traceability from database observations back to the published NISR workbook.
8. Missing or unreported measurements must not automatically be treated as zero.
9. No personal or identifying farmer information is included in this proposed design.
10. The proposed database structure will be refined during implementation based on the final verified source fields and relationships.

## 13. Data Source

National Institute of Statistics of Rwanda (NISR), Rwanda Seasonal Agricultural Survey 2025.

Source: https://www.statistics.gov.rw/print/pdf/node/793

## 14. Phase IV — Oracle Database Implementation

This section extends the logical data dictionary with the physical database specifications required for Oracle AI Database 26ai.

The final implementation specifications will document:

1. Oracle data types and column sizes.
2. NULL and NOT NULL requirements.
3. Primary key, foreign key, unique and check constraints.
4. Default values where appropriate.
5. Constraint names and validation status.
6. Foreign key deletion rules.
7. Indexes and their purposes.

### 14.1 Third Normal Form (3NF) Justification

The database separates province, district, season, crop, fertilizer indicator and fertilizer source reference information from agricultural observation records.

This reduces repeated descriptions and helps maintain consistent reference information.

Each observation table stores measurements at its appropriate level:

- CultivatedAreaObservation stores cultivated-area measurements.
- CropProductionObservation stores crop-production measurements.
- FertilizerObservation stores fertilizer-related measurements.

Each table has a primary key, and non-key attributes describe the entity or observation identified by that key. This supports the principles of Third Normal Form (3NF).

### 14.2 Primary Key Justification

- Province: province_id uniquely identifies each province.
- District: district_id uniquely identifies each district.
- Season: season_id uniquely identifies each season.
- Crop: crop_id uniquely identifies each crop.
- CultivatedAreaObservation: district_id, season_id and crop_id form a composite primary key.
- CropProductionObservation: district_id, season_id and crop_id form a composite primary key.
- FertilizerIndicator: indicator_id uniquely identifies each indicator.
- FertilizerSource: source_id uniquely identifies each fertilizer source.
- FertilizerObservation: observation_id uniquely identifies each observation.

### 14.3 Oracle Data Type and Column Verification

Oracle data types, column sizes, precision, nullability and additional constraints will be finalized after checking the actual SAS 2025 workbook values and the requirements of each observation table.

Proposed Oracle types will include VARCHAR2 for text and identifiers, and NUMBER for numeric measurements, with suitable lengths and precision determined from the source data.

Missing measurements will not automatically be converted to zero.

### 14.4 Foreign Key Delete Rules

The final foreign key delete rules will be documented and tested during Phase IV.

The implementation will evaluate ON DELETE CASCADE, ON DELETE SET NULL and the default NO ACTION rule according to the relationships, optionality and data-retention requirements.

### 14.5 Constraints and Indexes

The Oracle implementation will include:

- Primary key constraints to ensure unique record identification.
- Foreign key constraints to maintain referential integrity.
- NOT NULL constraints for mandatory fields.
- UNIQUE constraints where required by verified business rules.
- CHECK constraints to validate acceptable values.
- DEFAULT constraints only where a valid business default exists.
- Indexes on foreign keys and commonly queried columns to support database performance.

All implemented constraints will be checked to confirm that they are ENABLED and VALIDATED.

### 14.6 Implementation Status

The logical data dictionary is based on the updated Phase II ERD.

The physical Oracle specifications, constraints, indexes and delete rules will be completed alongside the Phase IV table creation, data loading and validation activities.
