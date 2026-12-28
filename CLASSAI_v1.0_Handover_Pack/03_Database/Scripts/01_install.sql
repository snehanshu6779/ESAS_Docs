-- Purpose: schema-only install script for ClassAI (no data).
-- From-version: empty database. To-version: snapshot of 11-12-2026.
-- Idempotent: NO (drops and recreates tables).
-- Author: generated from the repository dump. Date: 2026-12-28

-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: class_ai_db
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.22.04.6

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `academic_year`
--

DROP TABLE IF EXISTS `academic_year`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `academic_year` (
  `id` int NOT NULL AUTO_INCREMENT,
  `academic_year` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `academic_start_date` date DEFAULT NULL,
  `academic_end_date` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `academic_year`
--

/*!40000 ALTER TABLE `academic_year` DISABLE KEYS */;
/*!40000 ALTER TABLE `academic_year` ENABLE KEYS */;

--
-- Table structure for table `affiliated_board_master`
--

DROP TABLE IF EXISTS `affiliated_board_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `affiliated_board_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `affiliated_board_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `shortname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1' COMMENT 'active = 1 , inactive = 0',
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `affiliated_board_master`
--

/*!40000 ALTER TABLE `affiliated_board_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `affiliated_board_master` ENABLE KEYS */;

--
-- Table structure for table `api_logs`
--

DROP TABLE IF EXISTS `api_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `api_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `log_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `log_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `api_logs`
--

/*!40000 ALTER TABLE `api_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `api_logs` ENABLE KEYS */;

--
-- Table structure for table `assesment_master`
--

DROP TABLE IF EXISTS `assesment_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assesment_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `class_id` int NOT NULL,
  `section_id` bigint DEFAULT NULL,
  `subject_id` int NOT NULL,
  `exam_group_id` int NOT NULL,
  `exam_schedule_id` int DEFAULT NULL,
  `student_id` int NOT NULL,
  `marks` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grade` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `session_id` int NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  `grade_rule_id` int NOT NULL,
  `status` enum('Draft','Final') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Draft',
  `result_status` enum('Pending','Published') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `publish_date` timestamp NULL DEFAULT NULL,
  `force_published` enum('Pending','Published') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `assesment_master_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assesment_master`
--

/*!40000 ALTER TABLE `assesment_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `assesment_master` ENABLE KEYS */;

--
-- Table structure for table `assesment_master_bk`
--

DROP TABLE IF EXISTS `assesment_master_bk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assesment_master_bk` (
  `id` int NOT NULL DEFAULT '0',
  `school_id` int NOT NULL,
  `class_id` int NOT NULL,
  `section_id` bigint DEFAULT NULL,
  `subject_id` int NOT NULL,
  `examination_id` int NOT NULL,
  `exam_type` int DEFAULT NULL,
  `student_id` int NOT NULL,
  `marks` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_id` int NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `review_status` tinyint(1) NOT NULL DEFAULT '0',
  `approved_status` tinyint(1) NOT NULL DEFAULT '0',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assesment_master_bk`
--

/*!40000 ALTER TABLE `assesment_master_bk` DISABLE KEYS */;
/*!40000 ALTER TABLE `assesment_master_bk` ENABLE KEYS */;

--
-- Table structure for table `assesment_master_bk_19jan`
--

DROP TABLE IF EXISTS `assesment_master_bk_19jan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assesment_master_bk_19jan` (
  `id` int NOT NULL DEFAULT '0',
  `school_id` int NOT NULL,
  `class_id` int NOT NULL,
  `section_id` bigint DEFAULT NULL,
  `subject_id` int NOT NULL,
  `exam_group_id` int NOT NULL,
  `exam_schedule_id` int DEFAULT NULL,
  `student_id` int NOT NULL,
  `marks` decimal(10,2) DEFAULT NULL,
  `grade` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `session_id` int NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  `grade_rule_id` int NOT NULL,
  `status` enum('Draft','Final') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Draft',
  `result_status` enum('Pending','Published') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `publish_date` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assesment_master_bk_19jan`
--

/*!40000 ALTER TABLE `assesment_master_bk_19jan` DISABLE KEYS */;
/*!40000 ALTER TABLE `assesment_master_bk_19jan` ENABLE KEYS */;

--
-- Table structure for table `assignment_feedback`
--

DROP TABLE IF EXISTS `assignment_feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assignment_feedback` (
  `id` int NOT NULL AUTO_INCREMENT,
  `assignment_id` int NOT NULL,
  `student_id` int NOT NULL,
  `feedback` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `grade` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `submitted_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assignment_feedback`
--

/*!40000 ALTER TABLE `assignment_feedback` DISABLE KEYS */;
/*!40000 ALTER TABLE `assignment_feedback` ENABLE KEYS */;

--
-- Table structure for table `assignment_students`
--

DROP TABLE IF EXISTS `assignment_students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assignment_students` (
  `id` int NOT NULL AUTO_INCREMENT,
  `assignment_id` int NOT NULL,
  `student_id` int NOT NULL,
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assignment_students`
--

/*!40000 ALTER TABLE `assignment_students` DISABLE KEYS */;
/*!40000 ALTER TABLE `assignment_students` ENABLE KEYS */;

--
-- Table structure for table `assignment_teachers`
--

DROP TABLE IF EXISTS `assignment_teachers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assignment_teachers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `assignment_id` int NOT NULL,
  `teacher_id` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assignment_teachers`
--

/*!40000 ALTER TABLE `assignment_teachers` DISABLE KEYS */;
/*!40000 ALTER TABLE `assignment_teachers` ENABLE KEYS */;

--
-- Table structure for table `assignments`
--

DROP TABLE IF EXISTS `assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assignments` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `assignment_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `subject_id` int NOT NULL,
  `topic_id` int NOT NULL DEFAULT '0',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `attachment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `class_id` int NOT NULL,
  `section_id` int DEFAULT NULL,
  `group_id` int NOT NULL DEFAULT '0',
  `student_id` int DEFAULT NULL,
  `teacher_id` int DEFAULT NULL,
  `publish_date` date NOT NULL,
  `due_date` date NOT NULL,
  `session_id` int NOT NULL,
  `assign_for` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '1' COMMENT '1=Active, 0=Withdrawn',
  `created_by` int NOT NULL,
  `updated_by` int DEFAULT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `assignments_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assignments`
--

/*!40000 ALTER TABLE `assignments` DISABLE KEYS */;
/*!40000 ALTER TABLE `assignments` ENABLE KEYS */;

--
-- Table structure for table `attendance`
--

DROP TABLE IF EXISTS `attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `emp_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `punch_date_time` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `area` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_sn` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `academic_year_id` int DEFAULT NULL,
  `table_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `employee_id` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `punch_date` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `punch_time` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `punch_state_int` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `punch_state_char` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `work_code` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `upload_time` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purpose` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emp_id` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `temperature` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mask_flag` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verify_type_char` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verify_type_int` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance`
--

/*!40000 ALTER TABLE `attendance` DISABLE KEYS */;
/*!40000 ALTER TABLE `attendance` ENABLE KEYS */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 */ /*!50003 TRIGGER `after_attendance_insert` AFTER INSERT ON `attendance` FOR EACH ROW BEGIN
	DECLARE cnt INT;
	SET @school_id=3;	
	SET @master_id=null;
    SET @attn_type = '';
	SET @area='';
    
    if trim(NEW.area)='ESPL' then
		set @area='INDEX01';
    else 
		set @area=NEW.area;
    end if;
    
    select id into @school_id from school_master where institute_code COLLATE utf8mb4_unicode_ci =@area limit 1;
    
	
    
	SELECT 'S',a.id into @attn_type,@master_id
	FROM student_master a 
	WHERE student_id COLLATE utf8mb4_unicode_ci =NEW.emp_code COLLATE utf8mb4_unicode_ci 
	AND a.school_id=@school_id LIMIT 1;
    
	IF IFNULL(@attn_type,'') <> 'S' THEN
		
        
        
		SELECT 'O',a.id into @attn_type,@master_id
		FROM users a INNER JOIN school_master b ON b.id=a.school_id
		INNER JOIN teacher_master c on c.school_id=b.id AND c.id=a.teacher_map_id
		WHERE a.school_id=@school_id
		AND c.teacher_code  COLLATE utf8mb4_unicode_ci =NEW.emp_code COLLATE utf8mb4_unicode_ci
		LIMIT 1;
        
	END IF;
    
    SET @attn_type=IFNULL(@attn_type,'');

    
    IF @attn_type = 'S' then			
		SELECT COUNT(*) INTO cnt
		FROM student_attendance
		WHERE student_master_id=@master_id and school_id=@school_id 
		AND DATE(entry_date) = DATE(NEW.punch_date_time)
		AND attendance_type = 'm';

		IF cnt = 0 THEN
			INSERT INTO student_attendance (student_id, entry_date, device_id,student_master_id,mode_of_attendance,device_name,device_ip,school_id,academic_year_id)
			VALUES (NEW.emp_code, NEW.punch_date_time, NEW.device_sn,@master_id,NEW.verify_type_char,NEW.device_name,NEW.device_ip,@school_id,get_finyear_id(DATE(NEW.punch_date_time)));
		END IF;
		
    ELSEIF @attn_type = 'O' then	
		
        IF IFNULL(@master_id,0) = 0 THEN		
			SELECT a.id INTO @master_id FROM users a 
			WHERE  a.employee_id COLLATE utf8mb4_unicode_ci =NEW.emp_code 
            AND a.school_id=@school_id  limit 1;
        END IF;
        
		SELECT COUNT(*) INTO cnt
		FROM staff_attendance
		WHERE staff_primary_id=@master_id and school_id=@school_id 
		AND DATE(entry_date) = DATE(NEW.punch_date_time)
        AND attendance_type = 'm';
        
		
		
    
		IF cnt = 0 and IFNULL(@master_id,0) > 0 THEN
			INSERT INTO staff_attendance (staff_primary_id, staff_id,entry_date, device_id,mode_of_attendance,device_name,device_ip,school_id,academic_year_id)
			VALUES (@master_id,NEW.emp_code, NEW.punch_date_time, NEW.device_sn,NEW.verify_type_char,NEW.device_name,NEW.device_ip,@school_id,get_finyear_id(DATE(NEW.punch_date_time)));
		END IF;
        
    END IF;
    
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `attendance_raw_data`
--

DROP TABLE IF EXISTS `attendance_raw_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance_raw_data` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `emp_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'emp_code =employee id',
  `attendance_date` date DEFAULT NULL,
  `punch_date_time` datetime NOT NULL,
  `area` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device_sn` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Serial number',
  `device_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '192.168.29.190',
  `punch_date` date DEFAULT NULL,
  `punch_time` time DEFAULT NULL,
  `punch_state_int` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `punch_state_char` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `upload_time` datetime DEFAULT NULL,
  `purpose` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emp_id` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verify_type_char` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verify_type_int` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx1_attendance_raw_data` (`emp_code`,`attendance_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance_raw_data`
--

/*!40000 ALTER TABLE `attendance_raw_data` DISABLE KEYS */;
/*!40000 ALTER TABLE `attendance_raw_data` ENABLE KEYS */;

--
-- Table structure for table `attendance_tmp`
--

DROP TABLE IF EXISTS `attendance_tmp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance_tmp` (
  `id` bigint NOT NULL DEFAULT '0',
  `emp_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `punch_date_time` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `area` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_sn` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `academic_year_id` int DEFAULT NULL,
  `table_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `employee_id` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `punch_date` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `punch_time` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `punch_state_int` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `punch_state_char` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `work_code` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `upload_time` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purpose` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emp_id` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `temperature` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mask_flag` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verify_type_char` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verify_type_int` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance_tmp`
--

/*!40000 ALTER TABLE `attendance_tmp` DISABLE KEYS */;
/*!40000 ALTER TABLE `attendance_tmp` ENABLE KEYS */;

--
-- Table structure for table `bank_details`
--

DROP TABLE IF EXISTS `bank_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bank_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `bank_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `branch` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ifsc_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `account_no` bigint NOT NULL,
  `account_holder_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `upi_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `default_flag` bit(1) DEFAULT NULL,
  `is_active` bit(1) NOT NULL DEFAULT b'0' COMMENT '1 = active , inactive = 0',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bank_details`
--

/*!40000 ALTER TABLE `bank_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `bank_details` ENABLE KEYS */;

--
-- Table structure for table `birthday_wishes`
--

DROP TABLE IF EXISTS `birthday_wishes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `birthday_wishes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `teacher_id` int DEFAULT NULL,
  `wish_date` date NOT NULL,
  `notice_id` int NOT NULL,
  `user_type` tinyint(1) NOT NULL COMMENT '1 = Student, 2 = Staff',
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `birthday_wishes`
--

/*!40000 ALTER TABLE `birthday_wishes` DISABLE KEYS */;
/*!40000 ALTER TABLE `birthday_wishes` ENABLE KEYS */;

--
-- Table structure for table `calendar_events`
--

DROP TABLE IF EXISTS `calendar_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `calendar_events` (
  `id` int NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `event_date` date NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `event_type` enum('holiday','examination','event') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type_id` int DEFAULT NULL,
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` int NOT NULL,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `calendar_events_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `calendar_events`
--

/*!40000 ALTER TABLE `calendar_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `calendar_events` ENABLE KEYS */;

--
-- Table structure for table `calendar_events_21jan26`
--

DROP TABLE IF EXISTS `calendar_events_21jan26`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `calendar_events_21jan26` (
  `id` int NOT NULL DEFAULT '0',
  `school_id` int NOT NULL,
  `event_date` date NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `event_type` enum('holiday','examination','event') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type_id` int DEFAULT NULL,
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` int NOT NULL,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `calendar_events_21jan26`
--

/*!40000 ALTER TABLE `calendar_events_21jan26` DISABLE KEYS */;
/*!40000 ALTER TABLE `calendar_events_21jan26` ENABLE KEYS */;

--
-- Table structure for table `cities`
--

DROP TABLE IF EXISTS `cities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cities` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `state_id` int NOT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1' COMMENT '1=active, 2=delete, 0=inactive',
  `created_by` int NOT NULL,
  `updated_by` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cities`
--

/*!40000 ALTER TABLE `cities` DISABLE KEYS */;
/*!40000 ALTER TABLE `cities` ENABLE KEYS */;

--
-- Table structure for table `class_breaks`
--

DROP TABLE IF EXISTS `class_breaks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class_breaks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `break_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class_breaks`
--

/*!40000 ALTER TABLE `class_breaks` DISABLE KEYS */;
/*!40000 ALTER TABLE `class_breaks` ENABLE KEYS */;

--
-- Table structure for table `class_level`
--

DROP TABLE IF EXISTS `class_level`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class_level` (
  `id` int NOT NULL,
  `std_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `std_name` (`std_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class_level`
--

/*!40000 ALTER TABLE `class_level` DISABLE KEYS */;
/*!40000 ALTER TABLE `class_level` ENABLE KEYS */;

--
-- Table structure for table `class_master`
--

DROP TABLE IF EXISTS `class_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `class` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `is_active` bit(1) NOT NULL DEFAULT b'1' COMMENT '0=Inactive, 1=Active',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `class_level_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class_master`
--

/*!40000 ALTER TABLE `class_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `class_master` ENABLE KEYS */;

--
-- Table structure for table `class_notice_mapping`
--

DROP TABLE IF EXISTS `class_notice_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class_notice_mapping` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `class_id` int NOT NULL,
  `notice_id` int NOT NULL,
  `created_by` int NOT NULL,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `class_notice_mapping_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class_notice_mapping`
--

/*!40000 ALTER TABLE `class_notice_mapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `class_notice_mapping` ENABLE KEYS */;

--
-- Table structure for table `class_schedule`
--

DROP TABLE IF EXISTS `class_schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class_schedule` (
  `id` int NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `teacher_id` int NOT NULL,
  `class_id` int NOT NULL,
  `section_id` int NOT NULL,
  `subject_id` int NOT NULL,
  `topic` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time_slot_id` int NOT NULL,
  `class_start_time` time DEFAULT NULL,
  `class_end_time` time DEFAULT NULL,
  `class_date` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_id` int NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `class_schedule_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class_schedule`
--

/*!40000 ALTER TABLE `class_schedule` DISABLE KEYS */;
/*!40000 ALTER TABLE `class_schedule` ENABLE KEYS */;

--
-- Table structure for table `class_session_mapping`
--

DROP TABLE IF EXISTS `class_session_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class_session_mapping` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `class_id` int NOT NULL,
  `session_id` int NOT NULL,
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `class_session_mapping_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class_session_mapping`
--

/*!40000 ALTER TABLE `class_session_mapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `class_session_mapping` ENABLE KEYS */;

--
-- Table structure for table `class_subject_mapping`
--

DROP TABLE IF EXISTS `class_subject_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class_subject_mapping` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `class_id` bigint NOT NULL,
  `subject_id` bigint NOT NULL,
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `class_subject_mapping_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class_subject_mapping`
--

/*!40000 ALTER TABLE `class_subject_mapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `class_subject_mapping` ENABLE KEYS */;

--
-- Table structure for table `class_teacher_mapping`
--

DROP TABLE IF EXISTS `class_teacher_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class_teacher_mapping` (
  `id` int NOT NULL AUTO_INCREMENT,
  `teacher_id` int NOT NULL,
  `school_id` int NOT NULL,
  `class_id` int NOT NULL,
  `section_id` int NOT NULL,
  `is_active` enum('1','0') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `class_teacher_mapping_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class_teacher_mapping`
--

/*!40000 ALTER TABLE `class_teacher_mapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `class_teacher_mapping` ENABLE KEYS */;

--
-- Table structure for table `countries`
--

DROP TABLE IF EXISTS `countries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `countries` (
  `id` int NOT NULL AUTO_INCREMENT,
  `shortname` varchar(3) NOT NULL,
  `name` varchar(150) NOT NULL,
  `phonecode` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `countries`
--

/*!40000 ALTER TABLE `countries` DISABLE KEYS */;
/*!40000 ALTER TABLE `countries` ENABLE KEYS */;

--
-- Table structure for table `cron_logs`
--

DROP TABLE IF EXISTS `cron_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cron_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `log_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `log_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cron_logs`
--

/*!40000 ALTER TABLE `cron_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `cron_logs` ENABLE KEYS */;

--
-- Table structure for table `department_master`
--

DROP TABLE IF EXISTS `department_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department_master` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `department_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `school_id` int NOT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1' COMMENT 'active = 1 , inactive = 0',
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department_master`
--

/*!40000 ALTER TABLE `department_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `department_master` ENABLE KEYS */;

--
-- Table structure for table `device_master`
--

DROP TABLE IF EXISTS `device_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `device_master` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `school_id` bigint NOT NULL,
  `device_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `is_active` bit(1) NOT NULL DEFAULT b'1' COMMENT '1 = active , inactive = 0',
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `device_master`
--

/*!40000 ALTER TABLE `device_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `device_master` ENABLE KEYS */;

--
-- Table structure for table `evault_document_mapping`
--

DROP TABLE IF EXISTS `evault_document_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evault_document_mapping` (
  `id` int NOT NULL AUTO_INCREMENT,
  `evault_id` int NOT NULL,
  `evault_file` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` enum('1','0') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `evault_document_mapping_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evault_document_mapping`
--

/*!40000 ALTER TABLE `evault_document_mapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `evault_document_mapping` ENABLE KEYS */;

--
-- Table structure for table `evault_master`
--

DROP TABLE IF EXISTS `evault_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evault_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `teacher_id` int NOT NULL,
  `school_id` int NOT NULL,
  `subject` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` enum('1','0') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evault_master`
--

/*!40000 ALTER TABLE `evault_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `evault_master` ENABLE KEYS */;

--
-- Table structure for table `event_master`
--

DROP TABLE IF EXISTS `event_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `event_date` date NOT NULL,
  `school_id` int NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_by` int DEFAULT NULL,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_master`
--

/*!40000 ALTER TABLE `event_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `event_master` ENABLE KEYS */;

--
-- Table structure for table `examination_details`
--

DROP TABLE IF EXISTS `examination_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `examination_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `exam_id` int NOT NULL,
  `subject_id` int NOT NULL,
  `full_marks` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pass_marks` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examination_details`
--

/*!40000 ALTER TABLE `examination_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `examination_details` ENABLE KEYS */;

--
-- Table structure for table `examination_grade_details`
--

DROP TABLE IF EXISTS `examination_grade_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `examination_grade_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `grade_id` int NOT NULL,
  `grade` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `lower_bound` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `upper_bound` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_by` int DEFAULT NULL,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examination_grade_details`
--

/*!40000 ALTER TABLE `examination_grade_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `examination_grade_details` ENABLE KEYS */;

--
-- Table structure for table `examination_grade_master`
--

DROP TABLE IF EXISTS `examination_grade_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `examination_grade_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `rule_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examination_grade_master`
--

/*!40000 ALTER TABLE `examination_grade_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `examination_grade_master` ENABLE KEYS */;

--
-- Table structure for table `examination_group_master`
--

DROP TABLE IF EXISTS `examination_group_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `examination_group_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `group_title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `school_id` int NOT NULL,
  `academic_year_id` int NOT NULL,
  `session_id` int NOT NULL,
  `class_id` int DEFAULT NULL,
  `section_id` int DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_by` int DEFAULT NULL,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `exam_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examination_group_master`
--

/*!40000 ALTER TABLE `examination_group_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `examination_group_master` ENABLE KEYS */;

--
-- Table structure for table `examination_marksheet_group_items`
--

DROP TABLE IF EXISTS `examination_marksheet_group_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `examination_marksheet_group_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `marksheet_group_id` int NOT NULL,
  `exam_group_id` int NOT NULL,
  `full_marks` decimal(5,2) DEFAULT NULL,
  `weightage` decimal(5,2) DEFAULT NULL,
  `weightage_calculation` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1 = Yes, 0 = No',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `marksheet_group_id` (`marksheet_group_id`),
  CONSTRAINT `examination_marksheet_group_items_ibfk_1` FOREIGN KEY (`marksheet_group_id`) REFERENCES `examination_marksheet_group_master` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examination_marksheet_group_items`
--

/*!40000 ALTER TABLE `examination_marksheet_group_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `examination_marksheet_group_items` ENABLE KEYS */;

--
-- Table structure for table `examination_marksheet_group_master`
--

DROP TABLE IF EXISTS `examination_marksheet_group_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `examination_marksheet_group_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `academic_year_id` int NOT NULL,
  `session_id` int NOT NULL,
  `class_id` int NOT NULL,
  `group_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examination_marksheet_group_master`
--

/*!40000 ALTER TABLE `examination_marksheet_group_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `examination_marksheet_group_master` ENABLE KEYS */;

--
-- Table structure for table `examination_master`
--

DROP TABLE IF EXISTS `examination_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `examination_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `exam_type_id` int NOT NULL,
  `class_id` int NOT NULL,
  `school_id` int NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examination_master`
--

/*!40000 ALTER TABLE `examination_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `examination_master` ENABLE KEYS */;

--
-- Table structure for table `examination_present_days_master`
--

DROP TABLE IF EXISTS `examination_present_days_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `examination_present_days_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `school_id` int NOT NULL,
  `academic_year_id` int NOT NULL,
  `exam_group_id` int NOT NULL,
  `school_group_id` int NOT NULL,
  `present_days` int NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_present_days` (`student_id`,`school_id`,`academic_year_id`,`exam_group_id`,`school_group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examination_present_days_master`
--

/*!40000 ALTER TABLE `examination_present_days_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `examination_present_days_master` ENABLE KEYS */;

--
-- Table structure for table `examination_schedule`
--

DROP TABLE IF EXISTS `examination_schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `examination_schedule` (
  `id` int NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `class_id` int NOT NULL,
  `section_id` int NOT NULL DEFAULT '0',
  `subject_id` int NOT NULL,
  `exam_group_id` int NOT NULL,
  `grade_only` tinyint(1) NOT NULL DEFAULT '0',
  `exam_date` date NOT NULL,
  `exam_from_time` time DEFAULT NULL,
  `exam_to_time` time DEFAULT NULL,
  `exam_venue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `exam_venue_details` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `assigned_teacher_id` int DEFAULT NULL,
  `session_id` int NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_by` int DEFAULT NULL,
  `deleted_ts` datetime DEFAULT NULL,
  `academic_year_id` int DEFAULT NULL,
  `exam_unique_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_marks` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pass_marks` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `examination_schedule_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examination_schedule`
--

/*!40000 ALTER TABLE `examination_schedule` DISABLE KEYS */;
/*!40000 ALTER TABLE `examination_schedule` ENABLE KEYS */;

--
-- Table structure for table `examination_type_master`
--

DROP TABLE IF EXISTS `examination_type_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `examination_type_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `exam_type_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `term_id` int NOT NULL,
  `exam_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mapped_to_report` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `school_id` int NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examination_type_master`
--

/*!40000 ALTER TABLE `examination_type_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `examination_type_master` ENABLE KEYS */;

--
-- Table structure for table `examination_working_days_master`
--

DROP TABLE IF EXISTS `examination_working_days_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `examination_working_days_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `academic_year_id` int NOT NULL,
  `exam_group_id` int NOT NULL,
  `school_group_id` int NOT NULL,
  `number_days` int NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examination_working_days_master`
--

/*!40000 ALTER TABLE `examination_working_days_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `examination_working_days_master` ENABLE KEYS */;

--
-- Table structure for table `group_master`
--

DROP TABLE IF EXISTS `group_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `group_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `group_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `is_active` int NOT NULL DEFAULT '1' COMMENT '1 = active , inactive = 0',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `group_master`
--

/*!40000 ALTER TABLE `group_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `group_master` ENABLE KEYS */;

--
-- Table structure for table `group_notice_mapping`
--

DROP TABLE IF EXISTS `group_notice_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `group_notice_mapping` (
  `id` int NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `notice_id` int DEFAULT NULL,
  `notice_type_id` int NOT NULL,
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `group_notice_mapping_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `group_notice_mapping`
--

/*!40000 ALTER TABLE `group_notice_mapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `group_notice_mapping` ENABLE KEYS */;

--
-- Table structure for table `holiday_master`
--

DROP TABLE IF EXISTS `holiday_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `holiday_master` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `holiday_date` date NOT NULL,
  `school_id` int NOT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1' COMMENT 'active = 1 , inactive = 0',
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `holiday_master`
--

/*!40000 ALTER TABLE `holiday_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `holiday_master` ENABLE KEYS */;

--
-- Table structure for table `landing_page_master`
--

DROP TABLE IF EXISTS `landing_page_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `landing_page_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role_id` int NOT NULL,
  `page_url` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_by` int NOT NULL,
  `updated_by` int DEFAULT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `landing_page_master`
--

/*!40000 ALTER TABLE `landing_page_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `landing_page_master` ENABLE KEYS */;

--
-- Temporary view structure for view `marks_entry_data_status_view`
--

DROP TABLE IF EXISTS `marks_entry_data_status_view`;
/*!50001 DROP VIEW IF EXISTS `marks_entry_data_status_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `marks_entry_data_status_view` AS SELECT 
 1 AS `exam_unique_id`,
 1 AS `exam_name`,
 1 AS `class`,
 1 AS `subject_name`,
 1 AS `Student_name`,
 1 AS `roll_no`,
 1 AS `student_id`,
 1 AS `marks`,
 1 AS `grade`,
 1 AS `full_marks`,
 1 AS `pass_marks`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `menu_masters`
--

DROP TABLE IF EXISTS `menu_masters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_masters` (
  `id` int NOT NULL AUTO_INCREMENT,
  `parent_id` int DEFAULT NULL,
  `menu_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'null',
  `menu_link` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'null',
  `is_active` tinyint NOT NULL DEFAULT '1' COMMENT '1 = active , inactive = 0',
  `menu_rank` decimal(10,4) DEFAULT NULL,
  `action` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'null',
  `item_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'm' COMMENT 'm=menu, b=button',
  `menu_sublink` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'null',
  `menu_icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'null',
  `menu_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'null',
  `active_flag` enum('1','0') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '1',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `school_menu` int DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_masters`
--

/*!40000 ALTER TABLE `menu_masters` DISABLE KEYS */;
/*!40000 ALTER TABLE `menu_masters` ENABLE KEYS */;

--
-- Table structure for table `notice`
--

DROP TABLE IF EXISTS `notice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notice` (
  `id` int NOT NULL AUTO_INCREMENT,
  `notice_type_id` int NOT NULL,
  `image` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `attachment` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `publish_date` date DEFAULT NULL,
  `expiry_date` date NOT NULL,
  `school_id` int DEFAULT NULL,
  `status` int NOT NULL DEFAULT '0' COMMENT '1 = published , draft = 0',
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `notice_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notice`
--

/*!40000 ALTER TABLE `notice` DISABLE KEYS */;
/*!40000 ALTER TABLE `notice` ENABLE KEYS */;

--
-- Table structure for table `notice_mapping`
--

DROP TABLE IF EXISTS `notice_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notice_mapping` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `notice_id` bigint NOT NULL,
  `class_id` int DEFAULT NULL,
  `section_id` bigint DEFAULT NULL,
  `student_id` int DEFAULT NULL,
  `teacher_id` bigint DEFAULT NULL,
  `group_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL COMMENT 'for school staffs',
  `is_for_all` enum('1','0') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0' COMMENT '1=Yes, 0=No',
  `is_sos` tinyint(1) NOT NULL DEFAULT '0',
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notice_mapping`
--

/*!40000 ALTER TABLE `notice_mapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `notice_mapping` ENABLE KEYS */;

--
-- Table structure for table `notice_type_master`
--

DROP TABLE IF EXISTS `notice_type_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notice_type_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `notice_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `school_id` int DEFAULT NULL,
  `icon` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_active` bit(1) NOT NULL DEFAULT b'1' COMMENT '1 = active , inactive = 0',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notice_type_master`
--

/*!40000 ALTER TABLE `notice_type_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `notice_type_master` ENABLE KEYS */;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `student_id` bigint DEFAULT NULL,
  `notice_id` bigint DEFAULT NULL,
  `payment_id` bigint DEFAULT NULL,
  `notification_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'P=Payment Due, C=Confirm Payment, N=Notice',
  `login_phone_no` bigint DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '1=Read; 0=Unread',
  `created_ts` datetime DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;

--
-- Table structure for table `payment_adjustments`
--

DROP TABLE IF EXISTS `payment_adjustments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_adjustments` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `adjustment_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'P=penalty, W=waiver',
  `adjustment_mode` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'F=fixed, P=per-day',
  `remarks` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `student_id` int NOT NULL,
  `payment_id` int NOT NULL,
  `due_date` date DEFAULT NULL,
  `adj_amount` decimal(10,2) NOT NULL,
  `penalty_days` int DEFAULT NULL,
  `gross_amount` double(10,2) NOT NULL,
  `net_amount` double(10,2) NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`) /*!80000 INVISIBLE */,
  KEY `std_adj_idx` (`student_id`,`payment_id`),
  CONSTRAINT `payment_adjustments_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_adjustments`
--

/*!40000 ALTER TABLE `payment_adjustments` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_adjustments` ENABLE KEYS */;

--
-- Table structure for table `payment_adjustments_8jun`
--

DROP TABLE IF EXISTS `payment_adjustments_8jun`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_adjustments_8jun` (
  `id` bigint NOT NULL DEFAULT '0',
  `adjustment_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'P=penalty, W=waiver',
  `adjustment_mode` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'F=fixed, P=per-day',
  `remarks` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `student_id` int NOT NULL,
  `payment_id` int NOT NULL,
  `due_date` date DEFAULT NULL,
  `adj_amount` decimal(10,2) NOT NULL,
  `penalty_days` int DEFAULT NULL,
  `gross_amount` double(10,2) NOT NULL,
  `net_amount` double(10,2) NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_adjustments_8jun`
--

/*!40000 ALTER TABLE `payment_adjustments_8jun` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_adjustments_8jun` ENABLE KEYS */;

--
-- Temporary view structure for view `payment_adjustments_summary_view`
--

DROP TABLE IF EXISTS `payment_adjustments_summary_view`;
/*!50001 DROP VIEW IF EXISTS `payment_adjustments_summary_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `payment_adjustments_summary_view` AS SELECT 
 1 AS `payment_id`,
 1 AS `student_id`,
 1 AS `school_id`,
 1 AS `penalty_amount`,
 1 AS `waiver_amount`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `payment_entries`
--

DROP TABLE IF EXISTS `payment_entries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_entries` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `entry_id` bigint DEFAULT NULL COMMENT 'PK OF payment_entry_master table',
  `class_id` int DEFAULT NULL,
  `student_id` int DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `penalty` decimal(10,2) DEFAULT NULL,
  `waiver` decimal(10,2) DEFAULT NULL,
  `net_amount` decimal(10,2) DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `payment_confirm_date` date DEFAULT NULL,
  `payment_recieve_date` date DEFAULT NULL,
  `payment_mode` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `transaction_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `payment_batch_no` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `payment_response` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `txn_document` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_paid` int NOT NULL DEFAULT '0' COMMENT '1 = paid , pending = 0',
  `bill_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `receipt_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `receipt_date` date DEFAULT NULL,
  `receipt` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  `group_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`) /*!80000 INVISIBLE */,
  KEY `student_id_id` (`student_id`),
  CONSTRAINT `payment_entries_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_entries`
--

/*!40000 ALTER TABLE `payment_entries` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_entries` ENABLE KEYS */;

--
-- Table structure for table `payment_entries_1_apr_2026`
--

DROP TABLE IF EXISTS `payment_entries_1_apr_2026`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_entries_1_apr_2026` (
  `id` bigint NOT NULL DEFAULT '0',
  `entry_id` bigint DEFAULT NULL COMMENT 'PK OF payment_entry_master table',
  `class_id` int DEFAULT NULL,
  `student_id` int DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `penalty` decimal(10,2) DEFAULT NULL,
  `waiver` decimal(10,2) DEFAULT NULL,
  `net_amount` decimal(10,2) DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `payment_confirm_date` date DEFAULT NULL,
  `payment_recieve_date` date DEFAULT NULL,
  `payment_mode` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `transaction_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `payment_response` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `txn_document` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_paid` int NOT NULL DEFAULT '0' COMMENT '1 = paid , pending = 0',
  `bill_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `receipt_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `receipt_date` date DEFAULT NULL,
  `receipt` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  `group_id` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_entries_1_apr_2026`
--

/*!40000 ALTER TABLE `payment_entries_1_apr_2026` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_entries_1_apr_2026` ENABLE KEYS */;

--
-- Table structure for table `payment_entries_deleted_1stApr`
--

DROP TABLE IF EXISTS `payment_entries_deleted_1stApr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_entries_deleted_1stApr` (
  `id` bigint NOT NULL DEFAULT '0',
  `entry_id` bigint DEFAULT NULL COMMENT 'PK OF payment_entry_master table',
  `class_id` int DEFAULT NULL,
  `student_id` int DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `penalty` decimal(10,2) DEFAULT NULL,
  `waiver` decimal(10,2) DEFAULT NULL,
  `net_amount` decimal(10,2) DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `payment_confirm_date` date DEFAULT NULL,
  `payment_recieve_date` date DEFAULT NULL,
  `payment_mode` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `transaction_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `payment_response` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `txn_document` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_paid` int NOT NULL DEFAULT '0' COMMENT '1 = paid , pending = 0',
  `bill_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `receipt_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `receipt_date` date DEFAULT NULL,
  `receipt` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  `group_id` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_entries_deleted_1stApr`
--

/*!40000 ALTER TABLE `payment_entries_deleted_1stApr` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_entries_deleted_1stApr` ENABLE KEYS */;

--
-- Temporary view structure for view `payment_entries_not_migrated_view`
--

DROP TABLE IF EXISTS `payment_entries_not_migrated_view`;
/*!50001 DROP VIEW IF EXISTS `payment_entries_not_migrated_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `payment_entries_not_migrated_view` AS SELECT 
 1 AS `id`,
 1 AS `entry_id`,
 1 AS `group_id`,
 1 AS `roll_no`,
 1 AS `first_name`,
 1 AS `last_name`,
 1 AS `dob`,
 1 AS `student_id`,
 1 AS `new_student_code`,
 1 AS `payment_type`,
 1 AS `payment_type_id`,
 1 AS `payment_amount`,
 1 AS `due_date`,
 1 AS `payment_date`,
 1 AS `payment_confirm_date`,
 1 AS `payment_recieve_date`,
 1 AS `payment_mode`,
 1 AS `transaction_no`,
 1 AS `txn_reference_no`,
 1 AS `payment_response`,
 1 AS `txn_document`,
 1 AS `remarks`,
 1 AS `is_paid`,
 1 AS `bill_no`,
 1 AS `receipt_no`,
 1 AS `receipt_date`,
 1 AS `receipt`,
 1 AS `created_by`,
 1 AS `created_ts`,
 1 AS `updated_by`,
 1 AS `updated_ts`,
 1 AS `txnid`,
 1 AS `online_payment_status`,
 1 AS `online_payment_debit_amount`,
 1 AS `online_payment_udf5`,
 1 AS `online_payment_original_mode`,
 1 AS `online_payment_app`,
 1 AS `online_payment_bank_ref_no`,
 1 AS `online_payment_bank_ref_num`,
 1 AS `online_payment_error_Message`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `payment_entries_view`
--

DROP TABLE IF EXISTS `payment_entries_view`;
/*!50001 DROP VIEW IF EXISTS `payment_entries_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `payment_entries_view` AS SELECT 
 1 AS `id`,
 1 AS `entry_id`,
 1 AS `class_id`,
 1 AS `student_id`,
 1 AS `amount`,
 1 AS `penalty`,
 1 AS `waiver`,
 1 AS `net_amount`,
 1 AS `due_date`,
 1 AS `payment_date`,
 1 AS `payment_confirm_date`,
 1 AS `payment_recieve_date`,
 1 AS `payment_mode`,
 1 AS `transaction_no`,
 1 AS `payment_response`,
 1 AS `txn_document`,
 1 AS `remarks`,
 1 AS `is_paid`,
 1 AS `bill_no`,
 1 AS `receipt_no`,
 1 AS `receipt_date`,
 1 AS `receipt`,
 1 AS `created_by`,
 1 AS `created_ts`,
 1 AS `updated_by`,
 1 AS `updated_ts`,
 1 AS `academic_year_id`,
 1 AS `online_payment_status`,
 1 AS `online_payment_debit_amount`,
 1 AS `online_payment_udf5`,
 1 AS `online_payment_original_mode`,
 1 AS `online_payment_app`,
 1 AS `online_payment_bank_ref_no`,
 1 AS `online_payment_bank_ref_num`,
 1 AS `online_payment_error_Message`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `payment_entries_view2`
--

DROP TABLE IF EXISTS `payment_entries_view2`;
/*!50001 DROP VIEW IF EXISTS `payment_entries_view2`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `payment_entries_view2` AS SELECT 
 1 AS `id`,
 1 AS `entry_id`,
 1 AS `group_id`,
 1 AS `roll_no`,
 1 AS `first_name`,
 1 AS `last_name`,
 1 AS `dob`,
 1 AS `student_id`,
 1 AS `student_code`,
 1 AS `payment_amount`,
 1 AS `due_date`,
 1 AS `payment_date`,
 1 AS `payment_confirm_date`,
 1 AS `payment_recieve_date`,
 1 AS `payment_mode`,
 1 AS `transaction_no`,
 1 AS `txn_reference_no`,
 1 AS `payment_response`,
 1 AS `txn_document`,
 1 AS `remarks`,
 1 AS `is_paid`,
 1 AS `bill_no`,
 1 AS `receipt_no`,
 1 AS `receipt_date`,
 1 AS `receipt`,
 1 AS `created_by`,
 1 AS `created_ts`,
 1 AS `updated_by`,
 1 AS `updated_ts`,
 1 AS `txnid`,
 1 AS `online_payment_status`,
 1 AS `online_payment_debit_amount`,
 1 AS `online_payment_udf5`,
 1 AS `online_payment_original_mode`,
 1 AS `online_payment_app`,
 1 AS `online_payment_bank_ref_no`,
 1 AS `online_payment_bank_ref_num`,
 1 AS `online_payment_error_Message`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `payment_entries_view_new`
--

DROP TABLE IF EXISTS `payment_entries_view_new`;
/*!50001 DROP VIEW IF EXISTS `payment_entries_view_new`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `payment_entries_view_new` AS SELECT 
 1 AS `payment_id`,
 1 AS `student_code`,
 1 AS `school_id`,
 1 AS `section_id`,
 1 AS `session_id`,
 1 AS `roll_no`,
 1 AS `first_name`,
 1 AS `last_name`,
 1 AS `dob`,
 1 AS `txn_date`,
 1 AS `txn_date_sort`,
 1 AS `description`,
 1 AS `mode`,
 1 AS `txn_ref`,
 1 AS `credit`,
 1 AS `debit`,
 1 AS `penalty_amount`,
 1 AS `waiver_amount`,
 1 AS `final_amount`,
 1 AS `id`,
 1 AS `entry_id`,
 1 AS `class_id`,
 1 AS `student_id`,
 1 AS `amount`,
 1 AS `penalty`,
 1 AS `waiver`,
 1 AS `net_amount`,
 1 AS `due_date`,
 1 AS `payment_date`,
 1 AS `payment_confirm_date`,
 1 AS `payment_recieve_date`,
 1 AS `payment_mode`,
 1 AS `transaction_no`,
 1 AS `payment_response`,
 1 AS `txn_document`,
 1 AS `remarks`,
 1 AS `is_paid`,
 1 AS `bill_no`,
 1 AS `receipt_no`,
 1 AS `receipt_date`,
 1 AS `receipt`,
 1 AS `created_by`,
 1 AS `created_ts`,
 1 AS `updated_by`,
 1 AS `updated_ts`,
 1 AS `academic_year_id`,
 1 AS `group_id`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `payment_entry_master`
--

DROP TABLE IF EXISTS `payment_entry_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_entry_master` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `entry_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_type_id` int NOT NULL,
  `due_date` date NOT NULL,
  `payment_amount` decimal(10,2) NOT NULL,
  `is_advance` tinyint NOT NULL DEFAULT '0' COMMENT '1=Yes, 0=No',
  `payment_period_id` int NOT NULL DEFAULT '0',
  `adv_start_date` date DEFAULT NULL,
  `adv_end_date` date DEFAULT NULL,
  `due_day_of_month` int DEFAULT NULL,
  `school_id` int DEFAULT NULL,
  `created_by` int NOT NULL,
  `updated_by` int DEFAULT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_entry_master`
--

/*!40000 ALTER TABLE `payment_entry_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_entry_master` ENABLE KEYS */;

--
-- Table structure for table `payment_history_logs`
--

DROP TABLE IF EXISTS `payment_history_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_history_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `gateway` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'payu',
  `txnid` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `udf5` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `entry_ids` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `request_payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `response_payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `processed` tinyint(1) DEFAULT '0',
  `error_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_ts` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_history_logs`
--

/*!40000 ALTER TABLE `payment_history_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_history_logs` ENABLE KEYS */;

--
-- Table structure for table `payment_methods`
--

DROP TABLE IF EXISTS `payment_methods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_methods` (
  `id` int NOT NULL AUTO_INCREMENT,
  `method` varchar(20) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_methods`
--

/*!40000 ALTER TABLE `payment_methods` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_methods` ENABLE KEYS */;

--
-- Table structure for table `payment_period_master`
--

DROP TABLE IF EXISTS `payment_period_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_period_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `period_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1' COMMENT '1=Active, 0=Inactive',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_period_master`
--

/*!40000 ALTER TABLE `payment_period_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_period_master` ENABLE KEYS */;

--
-- Table structure for table `payment_types`
--

DROP TABLE IF EXISTS `payment_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_types` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `payment_type_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `school_id` int DEFAULT NULL,
  `payment_category` tinyint NOT NULL DEFAULT '0' COMMENT '1=School Fee, 0=Other Fee',
  `is_active` tinyint NOT NULL DEFAULT '1' COMMENT '0=Inactive, 1=Active',
  `created_by` int NOT NULL,
  `updated_by` int DEFAULT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_types`
--

/*!40000 ALTER TABLE `payment_types` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_types` ENABLE KEYS */;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `payment_entry_id` int NOT NULL,
  `student_id` int NOT NULL,
  `transaction_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `txn_reference_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `txn_document` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;

--
-- Table structure for table `penalties`
--

DROP TABLE IF EXISTS `penalties`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `penalties` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `school_id` int DEFAULT NULL,
  `group_id` int NOT NULL DEFAULT '0',
  `penalty_fees_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'F=Fixed, P=Per Day',
  `penalty_amount` double(10,2) NOT NULL,
  `penalty_applicable_after_day` int NOT NULL,
  `created_by` int NOT NULL,
  `updated_by` int DEFAULT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `penalties_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `penalties`
--

/*!40000 ALTER TABLE `penalties` DISABLE KEYS */;
/*!40000 ALTER TABLE `penalties` ENABLE KEYS */;

--
-- Table structure for table `relationship_master`
--

DROP TABLE IF EXISTS `relationship_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `relationship_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `relationship` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `is_active` bit(1) NOT NULL DEFAULT b'1' COMMENT '1 = active , inactive = 0',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `relationship_master`
--

/*!40000 ALTER TABLE `relationship_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `relationship_master` ENABLE KEYS */;

--
-- Table structure for table `school_board_mapping`
--

DROP TABLE IF EXISTS `school_board_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `school_board_mapping` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `affiliated_board_id` int NOT NULL,
  `created_by` int DEFAULT NULL,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `school_board_mapping`
--

/*!40000 ALTER TABLE `school_board_mapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `school_board_mapping` ENABLE KEYS */;

--
-- Table structure for table `school_group_mapping`
--

DROP TABLE IF EXISTS `school_group_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `school_group_mapping` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `school_group_id` int NOT NULL,
  `created_by` int DEFAULT NULL,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `school_group_mapping`
--

/*!40000 ALTER TABLE `school_group_mapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `school_group_mapping` ENABLE KEYS */;

--
-- Table structure for table `school_group_master`
--

DROP TABLE IF EXISTS `school_group_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `school_group_master` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `school_group_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `website` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1' COMMENT 'active = 1 , inactive = 0',
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `school_group_master`
--

/*!40000 ALTER TABLE `school_group_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `school_group_master` ENABLE KEYS */;

--
-- Table structure for table `school_master`
--

DROP TABLE IF EXISTS `school_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `school_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `school_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `institute_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `address_line_1` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `address_line_2` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `country_id` int NOT NULL,
  `state_id` int DEFAULT NULL,
  `city_id` int DEFAULT NULL,
  `lat` decimal(10,8) DEFAULT '0.00000000',
  `lng` decimal(10,8) DEFAULT '0.00000000',
  `phone_no` bigint DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `website` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `head_of_institution` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `owner_of_institution` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_active` tinyint DEFAULT '1' COMMENT '1 = active , inactive = 0',
  `created_by` int DEFAULT NULL,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `school_master`
--

/*!40000 ALTER TABLE `school_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `school_master` ENABLE KEYS */;

--
-- Table structure for table `school_weekoffs`
--

DROP TABLE IF EXISTS `school_weekoffs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `school_weekoffs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `day_of_week` tinyint NOT NULL COMMENT '1=Monday, 7=Sunday',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `school_weekoffs_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `school_weekoffs`
--

/*!40000 ALTER TABLE `school_weekoffs` DISABLE KEYS */;
/*!40000 ALTER TABLE `school_weekoffs` ENABLE KEYS */;

--
-- Table structure for table `section_master`
--

DROP TABLE IF EXISTS `section_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `section_master` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `section` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `class_id` int NOT NULL,
  `school_id` int DEFAULT NULL,
  `is_active` bit(1) NOT NULL DEFAULT b'1' COMMENT '1 = active , inactive = 0',
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `section_master`
--

/*!40000 ALTER TABLE `section_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `section_master` ENABLE KEYS */;

--
-- Table structure for table `section_notice_mapping`
--

DROP TABLE IF EXISTS `section_notice_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `section_notice_mapping` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `class_id` int NOT NULL,
  `notice_id` int NOT NULL,
  `created_by` int NOT NULL,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `section_notice_mapping_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `section_notice_mapping`
--

/*!40000 ALTER TABLE `section_notice_mapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `section_notice_mapping` ENABLE KEYS */;

--
-- Table structure for table `session_master`
--

DROP TABLE IF EXISTS `session_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `session_master` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `session_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1' COMMENT 'active = 1 , inactive = 0',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `session_master`
--

/*!40000 ALTER TABLE `session_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `session_master` ENABLE KEYS */;

--
-- Table structure for table `staff_attendance`
--

DROP TABLE IF EXISTS `staff_attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staff_attendance` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `staff_primary_id` int DEFAULT NULL,
  `staff_id` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `entry_date` datetime NOT NULL,
  `attendance_type` enum('d','m') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'd' COMMENT 'd=device,m=manual',
  `device_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  `device_ip` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `school_id` int DEFAULT NULL,
  `mode_of_attendance` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `device_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff_attendance`
--

/*!40000 ALTER TABLE `staff_attendance` DISABLE KEYS */;
/*!40000 ALTER TABLE `staff_attendance` ENABLE KEYS */;

--
-- Table structure for table `states`
--

DROP TABLE IF EXISTS `states`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `states` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `country_id` int NOT NULL DEFAULT '1',
  `is_active` tinyint NOT NULL DEFAULT '1' COMMENT '1=active, 2=delete, 0=inactive',
  `created_by` int NOT NULL,
  `updated_by` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `states`
--

/*!40000 ALTER TABLE `states` DISABLE KEYS */;
/*!40000 ALTER TABLE `states` ENABLE KEYS */;

--
-- Table structure for table `student_assignment_mapping`
--

DROP TABLE IF EXISTS `student_assignment_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_assignment_mapping` (
  `id` int NOT NULL AUTO_INCREMENT,
  `assignment_id` int NOT NULL,
  `student_id` int NOT NULL,
  `submission_date` date NOT NULL,
  `file_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` enum('1','0') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `student_assignment_mapping_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_assignment_mapping`
--

/*!40000 ALTER TABLE `student_assignment_mapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_assignment_mapping` ENABLE KEYS */;

--
-- Table structure for table `student_attendance`
--

DROP TABLE IF EXISTS `student_attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_attendance` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `student_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `entry_date` datetime NOT NULL,
  `attendance_type` enum('d','m') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'd' COMMENT 'd=device,m=manual',
  `device_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  `student_master_id` bigint DEFAULT NULL,
  `mode_of_attendance` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `device_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `device_ip` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `school_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  KEY `idx3_student_attendance` (`student_master_id`,`entry_date`,`academic_year_id`),
  CONSTRAINT `student_attendance_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_attendance`
--

/*!40000 ALTER TABLE `student_attendance` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_attendance` ENABLE KEYS */;

--
-- Table structure for table `student_device_log`
--

DROP TABLE IF EXISTS `student_device_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_device_log` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `login_id` bigint NOT NULL COMMENT 'Mobile number used for login',
  `device_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `imei_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `android_version` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_device_log`
--

/*!40000 ALTER TABLE `student_device_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_device_log` ENABLE KEYS */;

--
-- Table structure for table `student_enrollments`
--

DROP TABLE IF EXISTS `student_enrollments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_enrollments` (
  `enrollment_id` int NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `academic_year_id` int NOT NULL,
  `student_id` bigint NOT NULL,
  `class_id` int NOT NULL,
  `roll_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `group_id` int DEFAULT NULL,
  `section_id` int DEFAULT NULL,
  `session_id` int DEFAULT NULL,
  `enrollment_status` enum('promoted','detained','TC','dropout','new') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `feedback` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1' COMMENT '1 = ACTIVE , INACTIVE = 0',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`enrollment_id`),
  UNIQUE KEY `idx1_student_enrollments` (`school_id`,`academic_year_id`,`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_enrollments`
--

/*!40000 ALTER TABLE `student_enrollments` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_enrollments` ENABLE KEYS */;

--
-- Temporary view structure for view `student_enrollments_view`
--

DROP TABLE IF EXISTS `student_enrollments_view`;
/*!50001 DROP VIEW IF EXISTS `student_enrollments_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `student_enrollments_view` AS SELECT 
 1 AS `academic_year`,
 1 AS `academic_start_date`,
 1 AS `academic_end_date`,
 1 AS `session_name`,
 1 AS `enrollment_id`,
 1 AS `school_id`,
 1 AS `academic_year_id`,
 1 AS `student_id`,
 1 AS `class_id`,
 1 AS `roll_no`,
 1 AS `group_id`,
 1 AS `section_id`,
 1 AS `session_id`,
 1 AS `enrollment_status`,
 1 AS `feedback`,
 1 AS `is_active`,
 1 AS `created_by`,
 1 AS `created_ts`,
 1 AS `updated_by`,
 1 AS `updated_ts`,
 1 AS `class`,
 1 AS `section`,
 1 AS `group_name`,
 1 AS `student_code`,
 1 AS `registration_no`,
 1 AS `first_name`,
 1 AS `last_name`,
 1 AS `student_name`,
 1 AS `dob`,
 1 AS `aadhar_no`,
 1 AS `image`,
 1 AS `parent1_name`,
 1 AS `parent1_mobile`,
 1 AS `parent1_relationship_id`,
 1 AS `parent2_name`,
 1 AS `parent2_mobile`,
 1 AS `parent2_relationship_id`,
 1 AS `localgurdian_name`,
 1 AS `localgurdian_mobile`,
 1 AS `localgurdian_relationship_id`,
 1 AS `emergency_contact_no`,
 1 AS `parent1_image`,
 1 AS `parent2_image`,
 1 AS `localgurdian_image`,
 1 AS `gender`,
 1 AS `date_of_admission`,
 1 AS `religion`,
 1 AS `nationality`,
 1 AS `caste`,
 1 AS `blood_group`,
 1 AS `permanent_address`,
 1 AS `current_address`,
 1 AS `parent1_mpin`,
 1 AS `parent2_mpin`,
 1 AS `localgurdian_mpin`,
 1 AS `otp`,
 1 AS `sms_response`,
 1 AS `face_id`,
 1 AS `fingerprint`,
 1 AS `device_id`,
 1 AS `fcm_token`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `student_group_mapping`
--

DROP TABLE IF EXISTS `student_group_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_group_mapping` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `group_id` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `student_group_mapping_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_group_mapping`
--

/*!40000 ALTER TABLE `student_group_mapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_group_mapping` ENABLE KEYS */;

--
-- Table structure for table `student_master`
--

DROP TABLE IF EXISTS `student_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `student_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `registration_no` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `roll_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `first_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `last_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `dob` date NOT NULL,
  `aadhar_no` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `class_id` int NOT NULL,
  `group_id` int DEFAULT NULL,
  `section_id` int DEFAULT NULL,
  `session_id` int DEFAULT NULL,
  `parent1_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `parent1_mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `parent1_relationship_id` int DEFAULT NULL,
  `parent2_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `parent2_mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `parent2_relationship_id` int DEFAULT NULL,
  `localgurdian_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `localgurdian_mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `localgurdian_relationship_id` int DEFAULT NULL,
  `emergency_contact_no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `parent1_mpin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `parent2_mpin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `localgurdian_mpin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `parent1_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `parent2_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `localgurdian_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `gender` enum('Male','Female','Other') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `date_of_admission` date DEFAULT NULL,
  `religion` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nationality` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `caste` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `blood_group` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `permanent_address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `current_address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `otp` int DEFAULT NULL,
  `sms_response` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `face_id` bit(1) DEFAULT NULL,
  `fingerprint` bit(1) DEFAULT NULL,
  `device_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fcm_token` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `is_active` tinyint NOT NULL DEFAULT '1' COMMENT '1 = active , inactive = 0',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_master`
--

/*!40000 ALTER TABLE `student_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_master` ENABLE KEYS */;

--
-- Table structure for table `student_notice_mapping`
--

DROP TABLE IF EXISTS `student_notice_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_notice_mapping` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `notice_id` int DEFAULT NULL,
  `notice_type_id` int NOT NULL,
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `student_notice_mapping_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_notice_mapping`
--

/*!40000 ALTER TABLE `student_notice_mapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_notice_mapping` ENABLE KEYS */;

--
-- Table structure for table `student_subject_exclusions`
--

DROP TABLE IF EXISTS `student_subject_exclusions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_subject_exclusions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `academic_year_id` int DEFAULT NULL,
  `school_id` int NOT NULL,
  `class_id` int NOT NULL,
  `type_flag` enum('S','G') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'S',
  `subject_group_id` int NOT NULL,
  `student_id` int NOT NULL,
  `subject_Id` int NOT NULL,
  `flag` int NOT NULL DEFAULT '0',
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idxs_student_subject_exclusions` (`academic_year_id`,`school_id`,`student_id`,`subject_Id`),
  KEY `idxg_student_subject_exclusions` (`academic_year_id`,`school_id`,`subject_group_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_subject_exclusions`
--

/*!40000 ALTER TABLE `student_subject_exclusions` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_subject_exclusions` ENABLE KEYS */;

--
-- Table structure for table `subject_group_master`
--

DROP TABLE IF EXISTS `subject_group_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subject_group_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `subject_group_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `school_id` int DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_by` int DEFAULT NULL,
  `created_ts` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `updated_ts` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subject_group_master`
--

/*!40000 ALTER TABLE `subject_group_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `subject_group_master` ENABLE KEYS */;

--
-- Table structure for table `subject_teacher_mapping`
--

DROP TABLE IF EXISTS `subject_teacher_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subject_teacher_mapping` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `teacher_id` bigint unsigned NOT NULL COMMENT 'ID from teacher_master',
  `subject_id` bigint unsigned NOT NULL COMMENT 'ID from subject_master',
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `subject_teacher_mapping_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subject_teacher_mapping`
--

/*!40000 ALTER TABLE `subject_teacher_mapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `subject_teacher_mapping` ENABLE KEYS */;

--
-- Table structure for table `subject_type_master`
--

DROP TABLE IF EXISTS `subject_type_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subject_type_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `subject_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_by` int DEFAULT NULL,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subject_type_master`
--

/*!40000 ALTER TABLE `subject_type_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `subject_type_master` ENABLE KEYS */;

--
-- Table structure for table `subjects`
--

DROP TABLE IF EXISTS `subjects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subjects` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `subject_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `school_id` int NOT NULL,
  `subject_type` int NOT NULL COMMENT 'Primary Key of subject_type_master',
  `subject_group_id` int DEFAULT NULL,
  `is_active` tinyint NOT NULL DEFAULT '1' COMMENT '1=Active, 0=Inactive',
  `created_by` int NOT NULL,
  `updated_by` int DEFAULT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subjects`
--

/*!40000 ALTER TABLE `subjects` DISABLE KEYS */;
/*!40000 ALTER TABLE `subjects` ENABLE KEYS */;

--
-- Table structure for table `teacher_master`
--

DROP TABLE IF EXISTS `teacher_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teacher_master` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `last_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `teacher_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `school_id` int NOT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `emergency_contact_no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `otp` int DEFAULT NULL,
  `gender` enum('Male','Female','Other') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `current_address1` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `current_address2` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `current_city_id` int DEFAULT NULL,
  `current_state_id` int DEFAULT NULL,
  `current_country_id` int DEFAULT NULL,
  `permanent_address1` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `permanent_address2` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `permanent_city_id` int DEFAULT NULL,
  `permanent_state_id` int DEFAULT NULL,
  `permanent_country_id` int DEFAULT NULL,
  `profile_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `blood_group` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `degree` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `date_of_joining` date DEFAULT NULL,
  `sms_response` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `mpin` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `deleted_flag` tinyint NOT NULL DEFAULT '0',
  `is_active` tinyint DEFAULT '1' COMMENT '1=Active, 2=Inactive',
  `religion` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nationality` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cast` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `year_of_experience` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `current_role` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `department` int DEFAULT NULL,
  `session_id` int DEFAULT NULL,
  `face_id` tinyint(1) DEFAULT '0',
  `fingerprint` tinyint(1) DEFAULT '0',
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_by` int DEFAULT NULL,
  `deleted_ts` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teacher_master`
--

/*!40000 ALTER TABLE `teacher_master` DISABLE KEYS */;
/*!40000 ALTER TABLE `teacher_master` ENABLE KEYS */;

--
-- Table structure for table `teacher_notice_mapping`
--

DROP TABLE IF EXISTS `teacher_notice_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teacher_notice_mapping` (
  `id` int NOT NULL AUTO_INCREMENT,
  `teacher_id` int NOT NULL,
  `school_id` int NOT NULL,
  `notice_id` int NOT NULL,
  `notice_type_id` int NOT NULL,
  `is_sos` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1 = SOS, 0 = Others',
  `created_by` int NOT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `teacher_notice_mapping_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teacher_notice_mapping`
--

/*!40000 ALTER TABLE `teacher_notice_mapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `teacher_notice_mapping` ENABLE KEYS */;

--
-- Table structure for table `teacher_qualification`
--

DROP TABLE IF EXISTS `teacher_qualification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teacher_qualification` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `teacher_id` bigint NOT NULL COMMENT 'FK from teacher_master',
  `degree_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'e.g. B.Sc, M.Sc, Ph.D, B.Ed',
  `specialization` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'e.g. Physics, Mathematics',
  `university_board_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `year_of_passing` year DEFAULT NULL,
  `grade` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'Grade/Class/Division',
  `percentage` decimal(5,2) DEFAULT NULL COMMENT 'Percentage or CGPA',
  `mode_of_study` enum('Regular','Distance','Online') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'Regular',
  `certificate_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'Uploaded document path',
  `is_highest` tinyint(1) DEFAULT '0' COMMENT '1=Highest Qualification',
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teacher_qualification`
--

/*!40000 ALTER TABLE `teacher_qualification` DISABLE KEYS */;
/*!40000 ALTER TABLE `teacher_qualification` ENABLE KEYS */;

--
-- Table structure for table `temp_teacher_permission`
--

DROP TABLE IF EXISTS `temp_teacher_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `temp_teacher_permission` (
  `id` bigint NOT NULL DEFAULT '0',
  `user_id` int DEFAULT NULL,
  `role_id` int DEFAULT NULL,
  `menu_id` int DEFAULT NULL,
  `menu_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'null',
  `add_flag` int DEFAULT '0',
  `edit_flag` int DEFAULT '0',
  `listing_flag` int DEFAULT '0',
  `download_flag` int DEFAULT '0',
  `is_active` int NOT NULL DEFAULT '0' COMMENT '1 = active , inactive = 0',
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `temp_teacher_permission`
--

/*!40000 ALTER TABLE `temp_teacher_permission` DISABLE KEYS */;
/*!40000 ALTER TABLE `temp_teacher_permission` ENABLE KEYS */;

--
-- Table structure for table `test_payment`
--

DROP TABLE IF EXISTS `test_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_payment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `payment_response` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_payment`
--

/*!40000 ALTER TABLE `test_payment` DISABLE KEYS */;
/*!40000 ALTER TABLE `test_payment` ENABLE KEYS */;

--
-- Table structure for table `time_slots`
--

DROP TABLE IF EXISTS `time_slots`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `time_slots` (
  `id` int NOT NULL AUTO_INCREMENT,
  `school_id` int NOT NULL,
  `slot_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_by` int DEFAULT NULL,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `time_slots`
--

/*!40000 ALTER TABLE `time_slots` DISABLE KEYS */;
/*!40000 ALTER TABLE `time_slots` ENABLE KEYS */;

--
-- Table structure for table `tmp_schooladmin_permisssion`
--

DROP TABLE IF EXISTS `tmp_schooladmin_permisssion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tmp_schooladmin_permisssion` (
  `id` bigint NOT NULL DEFAULT '0',
  `user_id` int DEFAULT NULL,
  `role_id` int DEFAULT NULL,
  `menu_id` int DEFAULT NULL,
  `menu_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'null',
  `add_flag` int DEFAULT '0',
  `edit_flag` int DEFAULT '0',
  `listing_flag` int DEFAULT '0',
  `download_flag` int DEFAULT '0',
  `is_active` int NOT NULL DEFAULT '0' COMMENT '1 = active , inactive = 0',
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tmp_schooladmin_permisssion`
--

/*!40000 ALTER TABLE `tmp_schooladmin_permisssion` DISABLE KEYS */;
/*!40000 ALTER TABLE `tmp_schooladmin_permisssion` ENABLE KEYS */;

--
-- Table structure for table `tmp_staff`
--

DROP TABLE IF EXISTS `tmp_staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tmp_staff` (
  `id` bigint NOT NULL DEFAULT '0',
  `emp_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `punch_date_time` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `area` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_sn` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `academic_year_id` int DEFAULT NULL,
  `table_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `employee_id` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `punch_date` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `punch_time` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `punch_state_int` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `punch_state_char` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `work_code` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `upload_time` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purpose` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emp_id` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `temperature` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mask_flag` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verify_type_char` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verify_type_int` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tmp_staff`
--

/*!40000 ALTER TABLE `tmp_staff` DISABLE KEYS */;
/*!40000 ALTER TABLE `tmp_staff` ENABLE KEYS */;

--
-- Table structure for table `topics`
--

DROP TABLE IF EXISTS `topics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `topics` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `subject_id` int NOT NULL,
  `topic_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `attachment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_by` int NOT NULL,
  `updated_by` int DEFAULT NULL,
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_ts` timestamp NULL DEFAULT NULL COMMENT '1=Active, 0=Inactive',
  `academic_year_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `academic_year_id` (`academic_year_id`),
  CONSTRAINT `topics_ibfk_1` FOREIGN KEY (`academic_year_id`) REFERENCES `academic_year` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `topics`
--

/*!40000 ALTER TABLE `topics` DISABLE KEYS */;
/*!40000 ALTER TABLE `topics` ENABLE KEYS */;

--
-- Table structure for table `user_permissions`
--

DROP TABLE IF EXISTS `user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `role_id` int DEFAULT NULL,
  `menu_id` int DEFAULT NULL,
  `menu_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'null',
  `add_flag` int DEFAULT '0',
  `edit_flag` int DEFAULT '0',
  `listing_flag` int DEFAULT '0',
  `download_flag` int DEFAULT '0',
  `is_active` int NOT NULL DEFAULT '0' COMMENT '1 = active , inactive = 0',
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_permissions`
--

/*!40000 ALTER TABLE `user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_permissions` ENABLE KEYS */;

--
-- Table structure for table `user_roles`
--

DROP TABLE IF EXISTS `user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_roles` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `school_id` int NOT NULL,
  `is_active` bit(1) NOT NULL DEFAULT b'1' COMMENT '1 = active , inactive = 0',
  `school_user` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0 = Admin User, 1 = School User',
  `top_management` tinyint(1) DEFAULT NULL,
  `created_by` int DEFAULT NULL COMMENT 'id of users table',
  `created_ts` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL COMMENT 'id of users table',
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_roles`
--

/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `full_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `employee_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `department_id` int DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'email will be userid/anem for login',
  `school_id` int NOT NULL,
  `designation` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `gender` enum('Female','Male','Other') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `mobile_no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `address_line1` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `address_line2` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `state_id` int DEFAULT NULL,
  `district_id` int DEFAULT NULL,
  `city_village` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `pincode` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `profile_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `otp` int DEFAULT NULL,
  `teacher_map_id` int DEFAULT NULL,
  `is_active` bit(1) DEFAULT b'1' COMMENT '1 = active , inactive = 0',
  `created_by` int DEFAULT NULL,
  `created_ts` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` int DEFAULT NULL,
  `updated_ts` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

/*!40000 ALTER TABLE `users` DISABLE KEYS */;
/*!40000 ALTER TABLE `users` ENABLE KEYS */;

--
-- Dumping routines for database 'class_ai_db'
--
/*!50003 DROP FUNCTION IF EXISTS `get_finyear_id` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE FUNCTION `get_finyear_id`(p_date date) RETURNS int
BEGIN
	DECLARE vid int(11);
    SELECT id into vid  FROM academic_year where date(p_date) between academic_start_date and academic_end_date limit 1;    
	RETURN vid;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `get_student_subject_excl_flag` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE FUNCTION `get_student_subject_excl_flag`(`p_academic_year_id` INT, `p_school_id` INT, `p_student_id` BIGINT, `p_subject_id` BIGINT, `p_subject_group_id` BIGINT) RETURNS varchar(1) CHARSET utf8mb4 COLLATE utf8mb4_unicode_ci
BEGIN

	set @ret_val='N';
    
	SELECT 'Y' INTO @ret_val from student_subject_exclusions  a 
	INNER JOIN subjects s on (s.id=a.subject_id or s.subject_group_id=a.subject_group_id)
	WHERE a.academic_year_id=p_academic_year_id and a.school_id=p_school_id and a.student_id=p_student_id
	AND IFNULL(s.Id,0)=IF(p_subject_id=0,IFNULL(s.Id,0),p_subject_id) 
    AND IFNULL(s.subject_group_id,0)=IF(p_subject_group_id=0,IFNULL(s.subject_group_id,0),p_subject_group_id)
    LIMIT 1;

	RETURN IFNULL(@ret_val,'N');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `get_working_days` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE FUNCTION `get_working_days`(p_school_id int,p_from_date date, p_to_date date) RETURNS int
BEGIN
	DECLARE v_days int(10);
    DECLARE v_holidays int(10);
    DECLARE v_weeklyoff int(10);
    
	WITH RECURSIVE dates AS (
		SELECT p_from_date AS dt
		UNION ALL
		SELECT DATE_ADD(dt, INTERVAL 1 DAY)
		FROM dates
		WHERE dt < p_to_date
	)
	SELECT COUNT(*) into v_days
	FROM dates
	WHERE DAYOFWEEK(dt) NOT IN (1,7);

	SELECT COUNT(1) INTO v_holidays from holiday_master where school_id=p_school_id
	and start_date between p_from_date  and p_to_date	and is_active=1;

	set v_days=ifnull(v_days,0) - ifnull(v_holidays,0) - ifnull(v_weeklyoff,0);
    
	RETURN v_days;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `marks_entry_data_status_view`
--

/*!50001 DROP VIEW IF EXISTS `marks_entry_data_status_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `marks_entry_data_status_view` AS select `es`.`exam_unique_id` AS `exam_unique_id`,`eg`.`exam_name` AS `exam_name`,`c`.`class` AS `class`,`sb`.`subject_name` AS `subject_name`,concat(`s`.`first_name`,' ',`s`.`last_name`) AS `Student_name`,`s`.`roll_no` AS `roll_no`,`s`.`student_id` AS `student_id`,`a`.`marks` AS `marks`,`a`.`grade` AS `grade`,`es`.`full_marks` AS `full_marks`,`es`.`pass_marks` AS `pass_marks`,`a`.`status` AS `status` from ((((((`examination_group_master` `eg` join `examination_schedule` `es` on(((`es`.`exam_group_id` = `eg`.`id`) and (`es`.`is_active` = 1)))) join `class_master` `c` on(((`c`.`id` = `es`.`class_id`) and (`c`.`is_active` = 1)))) join `subjects` `sb` on(((`sb`.`id` = `es`.`subject_id`) and (`sb`.`is_active` = 1)))) join `session_master` `sm` on(((`sm`.`id` = `es`.`session_id`) and (`sm`.`is_active` = 1)))) join `student_master` `s` on(((`s`.`school_id` = `es`.`school_id`) and (`s`.`class_id` = `es`.`class_id`) and (`s`.`session_id` = `es`.`session_id`)))) left join `assesment_master` `a` on(((`a`.`exam_group_id` = `eg`.`id`) and (`a`.`school_id` = `es`.`school_id`) and (`a`.`class_id` = `es`.`class_id`) and (`a`.`subject_id` = `es`.`subject_id`) and (`a`.`is_active` = 1) and (`s`.`id` = `a`.`student_id`)))) where ((`eg`.`school_id` = 3) and (`eg`.`is_active` = 1)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `payment_adjustments_summary_view`
--

/*!50001 DROP VIEW IF EXISTS `payment_adjustments_summary_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `payment_adjustments_summary_view` AS select `pa`.`payment_id` AS `payment_id`,`pa`.`student_id` AS `student_id`,`sm`.`school_id` AS `school_id`,sum((case when (`pa`.`adjustment_type` = 'P') then `pa`.`adj_amount` else 0 end)) AS `penalty_amount`,sum((case when (`pa`.`adjustment_type` = 'W') then `pa`.`adj_amount` else 0 end)) AS `waiver_amount` from (`payment_adjustments` `pa` join `student_master` `sm` on((`sm`.`id` = `pa`.`student_id`))) group by `pa`.`payment_id`,`pa`.`student_id`,`sm`.`school_id` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `payment_entries_not_migrated_view`
--

/*!50001 DROP VIEW IF EXISTS `payment_entries_not_migrated_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `payment_entries_not_migrated_view` AS select 1 AS `id`,1 AS `entry_id`,1 AS `group_id`,1 AS `roll_no`,1 AS `first_name`,1 AS `last_name`,1 AS `dob`,1 AS `student_id`,1 AS `new_student_code`,1 AS `payment_type`,1 AS `payment_type_id`,1 AS `payment_amount`,1 AS `due_date`,1 AS `payment_date`,1 AS `payment_confirm_date`,1 AS `payment_recieve_date`,1 AS `payment_mode`,1 AS `transaction_no`,1 AS `txn_reference_no`,1 AS `payment_response`,1 AS `txn_document`,1 AS `remarks`,1 AS `is_paid`,1 AS `bill_no`,1 AS `receipt_no`,1 AS `receipt_date`,1 AS `receipt`,1 AS `created_by`,1 AS `created_ts`,1 AS `updated_by`,1 AS `updated_ts`,1 AS `txnid`,1 AS `online_payment_status`,1 AS `online_payment_debit_amount`,1 AS `online_payment_udf5`,1 AS `online_payment_original_mode`,1 AS `online_payment_app`,1 AS `online_payment_bank_ref_no`,1 AS `online_payment_bank_ref_num`,1 AS `online_payment_error_Message` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `payment_entries_view`
--

/*!50001 DROP VIEW IF EXISTS `payment_entries_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `payment_entries_view` AS select `a`.`id` AS `id`,`a`.`entry_id` AS `entry_id`,`a`.`class_id` AS `class_id`,`a`.`student_id` AS `student_id`,`a`.`amount` AS `amount`,`a`.`penalty` AS `penalty`,`a`.`waiver` AS `waiver`,`a`.`net_amount` AS `net_amount`,`a`.`due_date` AS `due_date`,`a`.`payment_date` AS `payment_date`,`a`.`payment_confirm_date` AS `payment_confirm_date`,`a`.`payment_recieve_date` AS `payment_recieve_date`,`a`.`payment_mode` AS `payment_mode`,`a`.`transaction_no` AS `transaction_no`,`a`.`payment_response` AS `payment_response`,`a`.`txn_document` AS `txn_document`,`a`.`remarks` AS `remarks`,`a`.`is_paid` AS `is_paid`,`a`.`bill_no` AS `bill_no`,`a`.`receipt_no` AS `receipt_no`,`a`.`receipt_date` AS `receipt_date`,`a`.`receipt` AS `receipt`,`a`.`created_by` AS `created_by`,`a`.`created_ts` AS `created_ts`,`a`.`updated_by` AS `updated_by`,`a`.`updated_ts` AS `updated_ts`,`a`.`academic_year_id` AS `academic_year_id`,json_unquote(json_extract(`a`.`payment_response`,'$.status')) AS `online_payment_status`,json_unquote(json_extract(`a`.`payment_response`,'$.amount')) AS `online_payment_debit_amount`,json_unquote(json_extract(`a`.`payment_response`,'$.udf5')) AS `online_payment_udf5`,json_unquote(json_extract(`a`.`payment_response`,'$.mode')) AS `online_payment_original_mode`,json_unquote(json_extract(`a`.`payment_response`,'$.field8')) AS `online_payment_app`,json_unquote(json_extract(`a`.`payment_response`,'$.bank_ref_no')) AS `online_payment_bank_ref_no`,json_unquote(json_extract(`a`.`payment_response`,'$.bank_ref_num')) AS `online_payment_bank_ref_num`,json_unquote(json_extract(`a`.`payment_response`,'$.error_Message')) AS `online_payment_error_Message` from `payment_entries` `a` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `payment_entries_view2`
--

/*!50001 DROP VIEW IF EXISTS `payment_entries_view2`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `payment_entries_view2` AS select `a`.`id` AS `id`,`a`.`entry_id` AS `entry_id`,`a`.`group_id` AS `group_id`,`b`.`roll_no` AS `roll_no`,`b`.`first_name` AS `first_name`,`b`.`last_name` AS `last_name`,`b`.`dob` AS `dob`,`a`.`student_id` AS `student_id`,`b`.`student_id` AS `student_code`,`a`.`amount` AS `payment_amount`,`a`.`due_date` AS `due_date`,`a`.`payment_date` AS `payment_date`,`a`.`payment_confirm_date` AS `payment_confirm_date`,`a`.`payment_recieve_date` AS `payment_recieve_date`,`a`.`payment_mode` AS `payment_mode`,`a`.`transaction_no` AS `transaction_no`,ifnull(`a`.`transaction_no`,json_unquote(json_extract(`a`.`payment_response`,'$.txnid'))) AS `txn_reference_no`,`a`.`payment_response` AS `payment_response`,`a`.`txn_document` AS `txn_document`,`a`.`remarks` AS `remarks`,`a`.`is_paid` AS `is_paid`,`a`.`bill_no` AS `bill_no`,`a`.`receipt_no` AS `receipt_no`,`a`.`receipt_date` AS `receipt_date`,`a`.`receipt` AS `receipt`,`a`.`created_by` AS `created_by`,`a`.`created_ts` AS `created_ts`,`a`.`updated_by` AS `updated_by`,`a`.`updated_ts` AS `updated_ts`,json_unquote(json_extract(`a`.`payment_response`,'$.txnid')) AS `txnid`,json_unquote(json_extract(`a`.`payment_response`,'$.status')) AS `online_payment_status`,json_unquote(json_extract(`a`.`payment_response`,'$.amount')) AS `online_payment_debit_amount`,json_unquote(json_extract(`a`.`payment_response`,'$.udf5')) AS `online_payment_udf5`,json_unquote(json_extract(`a`.`payment_response`,'$.mode')) AS `online_payment_original_mode`,json_unquote(json_extract(`a`.`payment_response`,'$.field8')) AS `online_payment_app`,json_unquote(json_extract(`a`.`payment_response`,'$.bank_ref_no')) AS `online_payment_bank_ref_no`,json_unquote(json_extract(`a`.`payment_response`,'$.bank_ref_num')) AS `online_payment_bank_ref_num`,json_unquote(json_extract(`a`.`payment_response`,'$.error_Message')) AS `online_payment_error_Message` from (`payment_entries` `a` join `student_master` `b` on((`b`.`id` = `a`.`student_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `payment_entries_view_new`
--

/*!50001 DROP VIEW IF EXISTS `payment_entries_view_new`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `payment_entries_view_new` AS select `pe`.`id` AS `payment_id`,`sm`.`student_id` AS `student_code`,`sm`.`school_id` AS `school_id`,`sm`.`section_id` AS `section_id`,`sm`.`session_id` AS `session_id`,`sm`.`roll_no` AS `roll_no`,`sm`.`first_name` AS `first_name`,`sm`.`last_name` AS `last_name`,`sm`.`dob` AS `dob`,date_format(`pe`.`created_ts`,'%d-%m-%Y') AS `txn_date`,cast(`pe`.`created_ts` as date) AS `txn_date_sort`,ifnull(`pem`.`payment_type`,'Monthly Fees') AS `description`,if((`pe`.`is_paid` = 1),`pe`.`payment_mode`,'') AS `mode`,`pe`.`transaction_no` AS `txn_ref`,if((`pe`.`is_paid` = 1),((ifnull(`pe`.`amount`,0) + ifnull(`pv`.`penalty_amount`,0)) - ifnull(`pv`.`waiver_amount`,0)),0) AS `credit`,if((`pe`.`is_paid` = 0),((ifnull(`pe`.`amount`,0) + ifnull(`pv`.`penalty_amount`,0)) - ifnull(`pv`.`waiver_amount`,0)),0) AS `debit`,ifnull(`pv`.`penalty_amount`,0) AS `penalty_amount`,ifnull(`pv`.`waiver_amount`,0) AS `waiver_amount`,((ifnull(`pe`.`amount`,0) + ifnull(`pv`.`penalty_amount`,0)) - ifnull(`pv`.`waiver_amount`,0)) AS `final_amount`,`pe`.`id` AS `id`,`pe`.`entry_id` AS `entry_id`,`pe`.`class_id` AS `class_id`,`pe`.`student_id` AS `student_id`,`pe`.`amount` AS `amount`,`pe`.`penalty` AS `penalty`,`pe`.`waiver` AS `waiver`,`pe`.`net_amount` AS `net_amount`,`pe`.`due_date` AS `due_date`,`pe`.`payment_date` AS `payment_date`,`pe`.`payment_confirm_date` AS `payment_confirm_date`,`pe`.`payment_recieve_date` AS `payment_recieve_date`,`pe`.`payment_mode` AS `payment_mode`,`pe`.`transaction_no` AS `transaction_no`,`pe`.`payment_response` AS `payment_response`,`pe`.`txn_document` AS `txn_document`,`pe`.`remarks` AS `remarks`,`pe`.`is_paid` AS `is_paid`,`pe`.`bill_no` AS `bill_no`,`pe`.`receipt_no` AS `receipt_no`,`pe`.`receipt_date` AS `receipt_date`,`pe`.`receipt` AS `receipt`,`pe`.`created_by` AS `created_by`,`pe`.`created_ts` AS `created_ts`,`pe`.`updated_by` AS `updated_by`,`pe`.`updated_ts` AS `updated_ts`,`pe`.`academic_year_id` AS `academic_year_id`,`pe`.`group_id` AS `group_id` from (((`payment_entries` `pe` left join `payment_entry_master` `pem` on((`pem`.`id` = `pe`.`entry_id`))) join `student_master` `sm` on((`sm`.`id` = `pe`.`student_id`))) left join `payment_adjustments_summary_view` `pv` on(((`pv`.`payment_id` = `pe`.`id`) and (`pv`.`student_id` = `pe`.`student_id`)))) order by cast(`pe`.`created_ts` as date) desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `student_enrollments_view`
--

/*!50001 DROP VIEW IF EXISTS `student_enrollments_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `student_enrollments_view` AS select `b`.`academic_year` AS `academic_year`,`b`.`academic_start_date` AS `academic_start_date`,`b`.`academic_end_date` AS `academic_end_date`,`ses`.`session_name` AS `session_name`,`a`.`enrollment_id` AS `enrollment_id`,`a`.`school_id` AS `school_id`,`a`.`academic_year_id` AS `academic_year_id`,`a`.`student_id` AS `student_id`,`a`.`class_id` AS `class_id`,`a`.`roll_no` AS `roll_no`,`a`.`group_id` AS `group_id`,`a`.`section_id` AS `section_id`,`a`.`session_id` AS `session_id`,`a`.`enrollment_status` AS `enrollment_status`,`a`.`feedback` AS `feedback`,`a`.`is_active` AS `is_active`,`a`.`created_by` AS `created_by`,`a`.`created_ts` AS `created_ts`,`a`.`updated_by` AS `updated_by`,`a`.`updated_ts` AS `updated_ts`,`cm`.`class` AS `class`,`sec`.`section` AS `section`,`gm`.`group_name` AS `group_name`,`sm`.`student_id` AS `student_code`,`sm`.`registration_no` AS `registration_no`,`sm`.`first_name` AS `first_name`,`sm`.`last_name` AS `last_name`,concat(`sm`.`first_name`,' ',`sm`.`last_name`) AS `student_name`,`sm`.`dob` AS `dob`,`sm`.`aadhar_no` AS `aadhar_no`,`sm`.`image` AS `image`,`sm`.`parent1_name` AS `parent1_name`,`sm`.`parent1_mobile` AS `parent1_mobile`,`sm`.`parent1_relationship_id` AS `parent1_relationship_id`,`sm`.`parent2_name` AS `parent2_name`,`sm`.`parent2_mobile` AS `parent2_mobile`,`sm`.`parent2_relationship_id` AS `parent2_relationship_id`,`sm`.`localgurdian_name` AS `localgurdian_name`,`sm`.`localgurdian_mobile` AS `localgurdian_mobile`,`sm`.`localgurdian_relationship_id` AS `localgurdian_relationship_id`,`sm`.`emergency_contact_no` AS `emergency_contact_no`,`sm`.`parent1_image` AS `parent1_image`,`sm`.`parent2_image` AS `parent2_image`,`sm`.`localgurdian_image` AS `localgurdian_image`,`sm`.`gender` AS `gender`,`sm`.`date_of_admission` AS `date_of_admission`,`sm`.`religion` AS `religion`,`sm`.`nationality` AS `nationality`,`sm`.`caste` AS `caste`,`sm`.`blood_group` AS `blood_group`,`sm`.`permanent_address` AS `permanent_address`,`sm`.`current_address` AS `current_address`,`sm`.`parent1_mpin` AS `parent1_mpin`,`sm`.`parent2_mpin` AS `parent2_mpin`,`sm`.`localgurdian_mpin` AS `localgurdian_mpin`,`sm`.`otp` AS `otp`,`sm`.`sms_response` AS `sms_response`,`sm`.`face_id` AS `face_id`,`sm`.`fingerprint` AS `fingerprint`,`sm`.`device_id` AS `device_id`,`sm`.`fcm_token` AS `fcm_token` from ((((((`student_enrollments` `a` left join `academic_year` `b` on((`b`.`id` = `a`.`academic_year_id`))) left join `student_master` `sm` on((`sm`.`id` = `a`.`student_id`))) left join `class_master` `cm` on((`cm`.`id` = `a`.`class_id`))) left join `section_master` `sec` on((`sec`.`id` = `a`.`section_id`))) left join `session_master` `ses` on((`ses`.`id` = `a`.`session_id`))) left join `group_master` `gm` on((`gm`.`id` = `a`.`group_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-11 18:00:08
