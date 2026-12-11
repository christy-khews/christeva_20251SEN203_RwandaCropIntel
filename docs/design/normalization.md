# Data Normalization — Rwanda Crop Production and Market Intelligence System

**Student:** Christeva Ikuzwe  
**Student ID:** 20251SEN203  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Data Source:** Rwanda Seasonal Agricultural Survey (SAS) 2025, National Institute of Statistics of Rwanda (NISR)

## 1. Purpose of Normalization

Normalization organizes data into related tables to reduce duplication, prevent update anomalies, and improve data consistency.

The cultivated-area dataset contains district and season information alongside many crop columns. This wide structure is suitable for reporting, but it is not the best structure for a relational database.

The design below demonstrates the transformation from Unnormalized Form (UNF) to First Normal Form (1NF), Second Normal Form (2NF), and Third Normal Form (3NF).

The examples use selected values from the processed cultivated-area dataset. They are illustrative records, not the complete dataset.

## 2. Unnormalized Form (UNF)

In the original wide format, one row represents a district in a particular season. Several crop measurements are stored in separate columns.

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
- Querying and comparing individual crops requires handling many columns.

This structure is retained as the original source format, but it is not the final relational design.

## 3. First Normal Form (1NF)

To achieve 1NF, each field must contain a single value, and repeating crop measurements are converted into separate rows.

Each row now represents one district, one season, and one crop measurement.

| Season | District | Crop | Cultivated Area (Ha) |
|---|---|---|---:|
| A | Nyarugenge | Maize | 679.3093 |
| A | Nyarugenge | Cassava | 1001.295 |
| A | Gasabo | Maize | 3297.745 |
| A | Gasabo | Cassava | 3789.891 |

**Changes made:**
- Converted crop columns into individual crop records.
- Each row contains one crop measurement.
- Missing values remain missing; they are not automatically converted to zero.

**Result:** The data now follows 1NF because each cell contains a single value and each observation can be identified individually.

## 4. Second Normal Form (2NF)

The 1NF observation can be identified using a composite key consisting of District, Season, and Crop.

However, descriptive information such as district details, season details, and crop details should not be repeated in every measurement record.

To remove partial dependencies, the data is separated into the following tables:

### District

| district_id (PK) | district_name |
|---|---|
| D01 | Nyarugenge |
| D02 | Gasabo |

### Season

| season_id (PK) | season_name |
|---|---|
| S01 | Season A |
| S02 | Season B |

### Crop

| crop_id (PK) | crop_name |
|---|---|
| C01 | Maize |
| C02 | Cassava |

### CultivatedAreaObservation

| district_id (PK, FK) | season_id (PK, FK) | crop_id (PK, FK) | cultivated_area_ha |
|---|---|---|---:|
| D01 | S01 | C01 | 679.3093 |
| D01 | S01 | C02 | 1001.295 |
| D02 | S01 | C01 | 3297.745 |
| D02 | S01 | C02 | 3789.891 |

**Changes made:**
- District details are stored in the District table.
- Season details are stored in the Season table.
- Crop details are stored in the Crop table.
- Measurement values are stored in CultivatedAreaObservation.
- Foreign keys connect each observation to its district, season, and crop.

**Result:** Non-key descriptive attributes are stored in their appropriate tables, removing partial dependencies from the measurement design.

## 5. Third Normal Form (3NF)

To achieve 3NF, the design must also remove transitive dependencies. For example, if a district belongs to a province, the province name depends on the district rather than directly on an individual cultivated-area observation.

A separate Province table avoids repeating province information for every district.

### Province

| province_id (PK) | province_name |
|---|---|
| P01 | Kigali City |
| P02 | Eastern Province |

### District (revised)

| district_id (PK) | district_name | province_id (FK) |
|---|---|---|
| D01 | Nyarugenge | P01 |
| D02 | Gasabo | P01 |

The other tables remain:

- Season
- Crop
- CultivatedAreaObservation

**Changes made:**
- Province information is stored separately.
- District references Province through a foreign key.
- Cultivated-area measurements reference District, Season, and Crop.
- Descriptive attributes are kept in the tables where they depend on the primary key.

**Result:** The design separates independent entities and avoids storing province details repeatedly in district measurement records.

## 6. Proposed Relational Tables

The proposed database design includes these related entities:

| Table | Purpose |
|---|---|
| Province | Stores province information. |
| District | Stores districts and their province relationships. |
| Season | Stores agricultural seasons. |
| Crop | Stores crop names and categories. |
| CultivatedAreaObservation | Stores cultivated-area measurements by district, season, and crop. |
| FertilizerIndicator | Stores descriptions of fertilizer indicators and measures. |
| FertilizerObservation | Stores fertilizer measurements by district and indicator. |
| FertilizerSource | Stores fertilizer source categories. |

Fertilizer information is modeled separately from cultivated-area measurements because the NISR fertilizer tables contain different indicators and observation measures. They should not be combined as though they all represent the same type of measurement.

## 7. Functional Dependencies

The main functional dependencies in the proposed design are:

- province_id → province_name
- district_id → district_name, province_id
- season_id → season_name
- crop_id → crop_name, crop_category
- (district_id, season_id, crop_id) → cultivated_area_ha

These dependencies guide the placement of attributes in the relational tables.

## 8. Conclusion

The normalization process transforms the wide cultivated-area dataset into related tables. The resulting design reduces repeated descriptive information, supports consistent updates, and makes it easier to query crop measurements by district, season, and crop.

The final logical design will be represented in the Entity Relationship Diagram (ERD) and data dictionary. Oracle-specific data types and implementation details will be determined during the database implementation phase.

## 9. Data Source

National Institute of Statistics of Rwanda (NISR), Rwanda Seasonal Agricultural Survey 2025.

Source: https://www.statistics.gov.rw/print/pdf/node/793
