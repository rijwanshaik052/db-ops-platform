#!/bin/bash

# DBOPS platform configuration file

# Project Root
Project_Name = "DBOPS Platform"

# Directories
LOG_DIR="./log"
REPORT_DIR="./report"

# Log Files

LINUX_LOG="$LOG_DIR/linux_health.log"
DB_LOG="$LOG_DIR/db_health.log"

# Database Details

DB_HOST="localhost"
DB_PORT="5433"
DB_USER="rijwan"
DB_NAME="dbops"
#DB_PASSWORD="password"

# Monitoring Thresholds
CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=90
 
# Date format

TODAY=$(date +"%Y-%m-%d")
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
