/*
===============================================================================
Project: Nashville Housing Data Cleaning
Database: MySQL 8.0
Author: Kanishka Dilhara

Description:
This project demonstrates common SQL data cleaning techniques, including:
1. Standardizing date formats
2. Filling missing property addresses
3. Splitting address fields
4. Standardizing categorical values
5. Removing duplicate records
6. Dropping unnecessary columns
===============================================================================
*/

USE portfolio_project;

-- =============================================================================
-- 1. Preview Dataset
-- =============================================================================

SELECT *
FROM nashville_housing;

-- =============================================================================
-- 2. Standardize Sale Date
-- =============================================================================

-- Check current values

SELECT SaleDate
FROM nashville_housing;

-- Create a new column for the cleaned date

ALTER TABLE nashville_housing
ADD COLUMN SaleDateConverted DATE;

-- Convert SaleDate into DATE format
-- Change the format string if your dataset uses another format.

UPDATE nashville_housing
SET SaleDateConverted = STR_TO_DATE(SaleDate,'%M %d, %Y');

-- Verify

SELECT SaleDate,
       SaleDateConverted
FROM nashville_housing;

-- =============================================================================
-- 3. Populate Missing Property Addresses
-- =============================================================================

SELECT *
FROM nashville_housing
WHERE PropertyAddress IS NULL;

UPDATE nashville_housing a
JOIN nashville_housing b
      ON a.ParcelID = b.ParcelID
     AND a.UniqueID <> b.UniqueID
SET a.PropertyAddress = IFNULL(a.PropertyAddress,b.PropertyAddress)
WHERE a.PropertyAddress IS NULL;

-- Verify

SELECT *
FROM nashville_housing
WHERE PropertyAddress IS NULL;

-- =============================================================================
-- 4. Split Property Address
-- =============================================================================

ALTER TABLE nashville_housing
ADD COLUMN PropertySplitAddress VARCHAR(255),
ADD COLUMN PropertySplitCity VARCHAR(255);

UPDATE nashville_housing
SET
PropertySplitAddress =
TRIM(SUBSTRING_INDEX(PropertyAddress,',',1)),

PropertySplitCity =
TRIM(SUBSTRING_INDEX(PropertyAddress,',',-1));

-- Verify

SELECT
PropertyAddress,
PropertySplitAddress,
PropertySplitCity
FROM nashville_housing;

-- =============================================================================
-- 5. Split Owner Address
-- =============================================================================

ALTER TABLE nashville_housing
ADD COLUMN OwnerSplitAddress VARCHAR(255),
ADD COLUMN OwnerSplitCity VARCHAR(255),
ADD COLUMN OwnerSplitState VARCHAR(255);

UPDATE nashville_housing
SET
OwnerSplitAddress =
TRIM(SUBSTRING_INDEX(OwnerAddress,',',1)),

OwnerSplitCity =
TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(OwnerAddress,',',2),',',-1)),

OwnerSplitState =
TRIM(SUBSTRING_INDEX(OwnerAddress,',',-1));

-- Verify

SELECT
OwnerAddress,
OwnerSplitAddress,
OwnerSplitCity,
OwnerSplitState
FROM nashville_housing;

-- =============================================================================
-- 6. Standardize SoldAsVacant Values
-- =============================================================================

SELECT
SoldAsVacant,
COUNT(*) AS Total
FROM nashville_housing
GROUP BY SoldAsVacant;

UPDATE nashville_housing
SET SoldAsVacant =
CASE
    WHEN SoldAsVacant='Y' THEN 'Yes'
    WHEN SoldAsVacant='N' THEN 'No'
    ELSE SoldAsVacant
END;

-- Verify

SELECT DISTINCT SoldAsVacant
FROM nashville_housing;

-- =============================================================================
-- 7. Identify Duplicate Records
-- =============================================================================

WITH DuplicateRecords AS
(
SELECT *,
ROW_NUMBER() OVER
(
PARTITION BY
ParcelID,
PropertyAddress,
SalePrice,
SaleDateConverted,
LegalReference
ORDER BY UniqueID
) AS row_num
FROM nashville_housing
)

SELECT *
FROM DuplicateRecords
WHERE row_num > 1;

-- =============================================================================
-- 8. Delete Duplicate Records
-- =============================================================================

DELETE nh
FROM nashville_housing nh
JOIN
(
SELECT UniqueID
FROM
(
SELECT
UniqueID,
ROW_NUMBER() OVER
(
PARTITION BY
ParcelID,
PropertyAddress,
SalePrice,
SaleDateConverted,
LegalReference
ORDER BY UniqueID
) AS row_num
FROM nashville_housing
) x
WHERE row_num > 1
) d
ON nh.UniqueID = d.UniqueID;

-- =============================================================================
-- 9. Remove Unnecessary Columns
-- =============================================================================

ALTER TABLE nashville_housing
DROP COLUMN OwnerAddress,
DROP COLUMN TaxDistrict,
DROP COLUMN PropertyAddress;

-- =============================================================================
-- 10. Final Cleaned Dataset
-- =============================================================================

SELECT *
FROM nashville_housing;