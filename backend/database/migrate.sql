-- Migration: Add missing columns to existing exam_manager database
-- Run this in phpMyAdmin: select exam_manager → SQL tab → paste → Go

USE exam_manager;

-- Add rows_count and cols_count to rooms table (if not already present)
ALTER TABLE rooms
    ADD COLUMN IF NOT EXISTS rows_count INT NOT NULL DEFAULT 6,
    ADD COLUMN IF NOT EXISTS cols_count INT NOT NULL DEFAULT 8;

-- Update existing rooms that have capacity but no rows/cols
UPDATE rooms SET rows_count = 6, cols_count = 8 WHERE rows_count = 0 OR cols_count = 0;

-- Add course_code and shift to exams table (if not already present)
ALTER TABLE exams
    ADD COLUMN IF NOT EXISTS course_code VARCHAR(50) NOT NULL DEFAULT '' AFTER name,
    ADD COLUMN IF NOT EXISTS shift VARCHAR(50) NOT NULL DEFAULT 'Shift 1 (Morning)' AFTER end_time;

-- Verify columns exist
SELECT 'rooms columns:' AS info;
DESCRIBE rooms;

SELECT 'exams columns:' AS info;
DESCRIBE exams;
