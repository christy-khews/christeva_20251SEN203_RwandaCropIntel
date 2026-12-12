
/*
Student: Christeva Ikuzwe
Student ID: 20251SEN203
Group: B
Project: Rwanda Crop Production and Market Intelligence System
Phase IV: Create Indexes
*/

CREATE INDEX idx_district_province
ON district(province_id)
TABLESPACE RCI_IDX;

CREATE INDEX idx_cultarea_season
ON cultivated_area_observation(season_id)
TABLESPACE RCI_IDX;

CREATE INDEX idx_cultarea_crop
ON cultivated_area_observation(crop_id)
TABLESPACE RCI_IDX;

CREATE INDEX idx_cropprod_season
ON crop_production_observation(season_id)
TABLESPACE RCI_IDX;

CREATE INDEX idx_cropprod_crop
ON crop_production_observation(crop_id)
TABLESPACE RCI_IDX;

CREATE INDEX idx_fertobs_district
ON fertilizer_observation(district_id)
TABLESPACE RCI_IDX;

CREATE INDEX idx_fertobs_season
ON fertilizer_observation(season_id)
TABLESPACE RCI_IDX;

CREATE INDEX idx_fertobs_indicator
ON fertilizer_observation(indicator_id)
TABLESPACE RCI_IDX;

CREATE INDEX idx_fertobs_source
ON fertilizer_observation(source_id)
TABLESPACE RCI_IDX;

-- Composite index for district and season filtering

CREATE INDEX idx_fertobs_district_season
ON fertilizer_observation (district_id, season_id)
TABLESPACE RCI_IDX;
