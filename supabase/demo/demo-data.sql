-- =============================================================================================
-- supabase/demo/demo-data.sql - the demo database for a local run
-- =============================================================================================
-- Loaded by `npm run demo` (scripts/demo.mjs) into a FRESH local Supabase, right after the
-- migrations.  It is a data-only snapshot of a database built with tools/create_test_admin.py,
-- tools/seed_demo.sql and tools/create_test_personas.py, and it contains:
--
--   * the demo tenant (institution, programmes, students, staff, timetable, attendance,
--     results, fees, documents, staff profile ...), and
--   * three sign-in accounts, all with the password SimsTest@2026:
--        sims.test.admin@gmail.com     SUPER_ADMIN   (everything)
--        sims.test.employee@gmail.com  FACULTY       (employee DEMO-E001)
--        sims.test.student@gmail.com   STUDENT       (student DEMO-S001)
--
-- LOCAL DEVELOPMENT ONLY.  It empties every table of `public` and `sims_private` before it
-- loads, so never run it against a database whose data you want to keep.  It runs as the
-- local superuser with triggers paused (session_replication_role = replica), the way a dump
-- is restored, so the rows arrive exactly as they were snapshotted.
-- =============================================================================================

\set ON_ERROR_STOP on
BEGIN;
SET session_replication_role = replica;

-- The migrations wrote the reference seeds; the snapshot carries them too.
DO $$
DECLARE r record;
BEGIN
  FOR r IN SELECT schemaname, tablename FROM pg_tables WHERE schemaname IN ('public', 'sims_private') LOOP
    EXECUTE format('TRUNCATE TABLE %I.%I CASCADE', r.schemaname, r.tablename);
  END LOOP;
END $$;

--
-- PostgreSQL database dump
--


-- Dumped from database version 17.11
-- Dumped by pg_dump version 17.11

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

INSERT INTO auth.users VALUES ('00000000-0000-0000-0000-000000000000', 'd2bdc7b9-2b82-4059-abe5-596e1043c12e', 'authenticated', 'authenticated', 'sims.test.admin@gmail.com', '$2a$10$9OBp1M9LiPM0HpHY8YwiwOCrgmLnapLwcWvqFf3X7qaBaiAkbhl46', '2026-12-18 13:30:30.889572+00', NULL, '', NULL, '', NULL, '', '', NULL, '2026-12-18 13:30:31.105668+00', '{"provider": "email", "providers": ["email"]}', '{"email_verified": true}', false, '2026-12-18 13:30:30.889572+00', '2026-12-18 13:30:31.110188+00', NULL, NULL, '', '', NULL, DEFAULT, '', 0, NULL, '', NULL, false, NULL, false);
INSERT INTO auth.users VALUES ('00000000-0000-0000-0000-000000000000', '16e8b043-a638-4465-b566-96d605042409', 'authenticated', 'authenticated', 'sims.test.employee@gmail.com', '$2a$10$Wr20GgRRJKUEEDBIBz5HTunxcqSObE5/lAvsoYQPxqmp7C99rbQl2', '2026-12-18 13:30:32.969726+00', NULL, '', NULL, '', NULL, '', '', NULL, '2026-12-18 13:30:32.974941+00', '{"provider": "email", "providers": ["email"]}', '{"sub": "16e8b043-a638-4465-b566-96d605042409", "email": "sims.test.employee@gmail.com", "email_verified": true, "phone_verified": false}', NULL, '2026-12-18 13:30:32.959627+00', '2026-12-18 13:30:32.978323+00', NULL, NULL, '', '', NULL, DEFAULT, '', 0, NULL, '', NULL, false, NULL, false);
INSERT INTO auth.users VALUES ('00000000-0000-0000-0000-000000000000', 'f42b6a36-555a-4d47-b159-21b5b2829930', 'authenticated', 'authenticated', 'sims.test.student@gmail.com', '$2a$10$buy5AzrWEB3Sw.Ngc8FhP.YzWHcU97RxFTsVVsdc433NiqSIKZC1i', '2026-12-18 13:30:33.121119+00', NULL, '', NULL, '', NULL, '', '', NULL, '2026-12-18 13:30:33.124795+00', '{"provider": "email", "providers": ["email"]}', '{"sub": "f42b6a36-555a-4d47-b159-21b5b2829930", "email": "sims.test.student@gmail.com", "email_verified": true, "phone_verified": false}', NULL, '2026-12-18 13:30:33.115141+00', '2026-12-18 13:30:33.126775+00', NULL, NULL, '', '', NULL, DEFAULT, '', 0, NULL, '', NULL, false, NULL, false);


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

INSERT INTO auth.identities VALUES ('d2bdc7b9-2b82-4059-abe5-596e1043c12e', 'd2bdc7b9-2b82-4059-abe5-596e1043c12e', '{"sub": "d2bdc7b9-2b82-4059-abe5-596e1043c12e", "email": "sims.test.admin@gmail.com", "email_verified": true, "phone_verified": false}', 'email', '2026-12-18 13:30:30.889572+00', '2026-12-18 13:30:30.889572+00', '2026-12-18 13:30:30.889572+00', DEFAULT, '04a84c59-33cf-4203-a864-c9a3f5978fe3');
INSERT INTO auth.identities VALUES ('16e8b043-a638-4465-b566-96d605042409', '16e8b043-a638-4465-b566-96d605042409', '{"sub": "16e8b043-a638-4465-b566-96d605042409", "email": "sims.test.employee@gmail.com", "email_verified": false, "phone_verified": false}', 'email', '2026-12-18 13:30:32.964523+00', '2026-12-18 13:30:32.964561+00', '2026-12-18 13:30:32.964561+00', DEFAULT, '2ec90c29-1228-46af-a3cf-dc9ad5b2d25f');
INSERT INTO auth.identities VALUES ('f42b6a36-555a-4d47-b159-21b5b2829930', 'f42b6a36-555a-4d47-b159-21b5b2829930', '{"sub": "f42b6a36-555a-4d47-b159-21b5b2829930", "email": "sims.test.student@gmail.com", "email_verified": false, "phone_verified": false}', 'email', '2026-12-18 13:30:33.117874+00', '2026-12-18 13:30:33.117907+00', '2026-12-18 13:30:33.117907+00', DEFAULT, '53e80966-c07d-40ba-a346-ca16e249be5f');


--
-- PostgreSQL database dump complete
--



--
-- PostgreSQL database dump
--


-- Dumped from database version 17.11
-- Dumped by pg_dump version 17.11

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: academic_year; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.academic_year VALUES (1, '2025-26', '2025-06-01', '2026-05-31', 'ACTIVE');
INSERT INTO public.academic_year VALUES (2, '2026-27', '2026-06-01', '2027-05-31', 'PLANNED');


--
-- Data for Name: academic_term; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.academic_term VALUES (1, 1, '2025-26-ODD', 'Odd Semester 2025-26', 'ODD', '2025-07-01', '2025-11-30', '2025-06-15', '2025-07-15', 'ACTIVE');
INSERT INTO public.academic_term VALUES (2, 1, '2025-26-EVEN', 'Even Semester 2025-26', 'EVEN', '2025-12-01', '2026-04-30', '2025-11-15', '2025-12-15', 'PLANNED');


--
-- Data for Name: access_action; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.access_action VALUES (1, 'CREATE', 'Create', 'Create a new record', true);
INSERT INTO public.access_action VALUES (2, 'READ', 'Read', 'View a record or list', true);
INSERT INTO public.access_action VALUES (3, 'UPDATE', 'Update', 'Modify an existing record', true);
INSERT INTO public.access_action VALUES (4, 'DELETE', 'Delete', 'Soft-delete or remove a record where permitted', true);
INSERT INTO public.access_action VALUES (5, 'APPROVE', 'Approve', 'Approve or reject a workflow item', true);
INSERT INTO public.access_action VALUES (6, 'PUBLISH', 'Publish', 'Publish an approved record', true);
INSERT INTO public.access_action VALUES (7, 'EXPORT', 'Export', 'Export data or reports', true);
INSERT INTO public.access_action VALUES (8, 'ASSIGN', 'Assign', 'Assign users, faculty, students or responsibilities', true);
INSERT INTO public.access_action VALUES (9, 'VERIFY', 'Verify', 'Verify submitted data or documents', true);
INSERT INTO public.access_action VALUES (10, 'CONFIGURE', 'Configure', 'Change module configuration', true);
INSERT INTO public.access_action VALUES (11, 'IMPERSONATE', 'Impersonate', 'Access the system as another user for support', true);
INSERT INTO public.access_action VALUES (12, 'DOWNLOAD', 'Download', 'Download an authorized stored document', true);


--
-- Data for Name: access_module; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.access_module VALUES (1, 'IAM', 'Identity and Access Management', NULL, 1, true);
INSERT INTO public.access_module VALUES (2, 'INSTITUTION', 'Institution Structure', NULL, 2, true);
INSERT INTO public.access_module VALUES (3, 'ACADEMIC_CALENDAR', 'Academic Calendar', NULL, 3, true);
INSERT INTO public.access_module VALUES (4, 'CURRICULUM', 'Curriculum and Course Catalog', NULL, 4, true);
INSERT INTO public.access_module VALUES (5, 'STUDENT', 'Student Records', NULL, 5, true);
INSERT INTO public.access_module VALUES (6, 'EMPLOYEE', 'Employee Records', NULL, 6, true);
INSERT INTO public.access_module VALUES (7, 'ADMISSION', 'Admissions', NULL, 7, true);
INSERT INTO public.access_module VALUES (8, 'REGISTRATION', 'Registration and Enrolment', NULL, 8, true);
INSERT INTO public.access_module VALUES (9, 'TEACHING', 'Course Offering and Teaching', NULL, 9, true);
INSERT INTO public.access_module VALUES (10, 'TIMETABLE', 'Timetable', NULL, 10, true);
INSERT INTO public.access_module VALUES (11, 'ATTENDANCE', 'Attendance', NULL, 11, true);
INSERT INTO public.access_module VALUES (12, 'ASSESSMENT', 'Continuous Assessment', NULL, 12, true);
INSERT INTO public.access_module VALUES (13, 'RESULT', 'Examination and Results', NULL, 13, true);
INSERT INTO public.access_module VALUES (14, 'FEEDBACK', 'Feedback', NULL, 14, true);
INSERT INTO public.access_module VALUES (15, 'MENTORING', 'Mentoring and Counselling', NULL, 15, true);
INSERT INTO public.access_module VALUES (16, 'GRIEVANCE', 'Grievance', NULL, 16, true);
INSERT INTO public.access_module VALUES (17, 'DOCUMENT', 'Documents and Certificates', NULL, 17, true);
INSERT INTO public.access_module VALUES (18, 'COMMUNICATION', 'Announcements and Notifications', NULL, 18, true);
INSERT INTO public.access_module VALUES (19, 'REPORTING', 'Reports and Analytics', NULL, 19, true);
INSERT INTO public.access_module VALUES (20, 'AUDIT', 'Audit and Compliance', NULL, 20, true);
INSERT INTO public.access_module VALUES (21, 'FEES', 'Fees and Financial Management', 'Student fee structures, assessments, payments, concessions, refunds and audit.', 160, true);
INSERT INTO public.access_module VALUES (22, 'STAFF_PROFILE', 'Staff Academic and Professional Profile', 'Academic, research, professional development, industry, consultancy, awards, memberships, co-curricular and extra-curricular staff profile.', 170, true);


--
-- Data for Name: access_resource; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.access_resource VALUES (1, 1, 'ALL', 'Identity and Access Management - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (2, 2, 'ALL', 'Institution Structure - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (3, 3, 'ALL', 'Academic Calendar - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (4, 4, 'ALL', 'Curriculum and Course Catalog - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (5, 5, 'ALL', 'Student Records - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (6, 6, 'ALL', 'Employee Records - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (7, 7, 'ALL', 'Admissions - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (8, 8, 'ALL', 'Registration and Enrolment - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (9, 9, 'ALL', 'Course Offering and Teaching - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (10, 10, 'ALL', 'Timetable - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (11, 11, 'ALL', 'Attendance - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (12, 12, 'ALL', 'Continuous Assessment - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (13, 13, 'ALL', 'Examination and Results - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (14, 14, 'ALL', 'Feedback - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (15, 15, 'ALL', 'Mentoring and Counselling - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (16, 16, 'ALL', 'Grievance - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (17, 17, 'ALL', 'Documents and Certificates - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (18, 18, 'ALL', 'Announcements and Notifications - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (19, 19, 'ALL', 'Reports and Analytics - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (20, 20, 'ALL', 'Audit and Compliance - All Resources', NULL, true);
INSERT INTO public.access_resource VALUES (21, 6, 'QUALIFICATION', 'Employee Qualification', 'Employee qualification and educational history.', true);
INSERT INTO public.access_resource VALUES (22, 6, 'EXPERIENCE', 'Previous Employment Experience', 'Employee previous employment and experience.', true);
INSERT INTO public.access_resource VALUES (23, 6, 'BANK_ACCOUNT', 'Employee Bank Account', 'Restricted employee bank account information.', true);
INSERT INTO public.access_resource VALUES (24, 6, 'PAN', 'Employee PAN', 'Highly restricted employee PAN information.', true);
INSERT INTO public.access_resource VALUES (25, 6, 'AADHAAR', 'Employee Aadhaar', 'Highly restricted employee Aadhaar information.', true);
INSERT INTO public.access_resource VALUES (26, 6, 'EMPLOYEE_DOCUMENT', 'Employee Evidence Document', 'Employee evidence files, verification and access control.', true);
INSERT INTO public.access_resource VALUES (27, 21, 'FEE_STRUCTURE', 'Fee Structure', 'Configure and approve programme fee structures.', true);
INSERT INTO public.access_resource VALUES (28, 21, 'FEE_ASSESSMENT', 'Student Fee Assessment', 'Raise and maintain student fee demands.', true);
INSERT INTO public.access_resource VALUES (29, 21, 'FEE_PAYMENT', 'Fee Payment and Receipt', 'Record payments, allocate collections and issue receipts.', true);
INSERT INTO public.access_resource VALUES (30, 21, 'FEE_BENEFIT', 'Concession and Scholarship', 'Administer concessions, scholarships and sponsorships.', true);
INSERT INTO public.access_resource VALUES (31, 21, 'FEE_REFUND', 'Refund and Adjustment', 'Approve and process refunds, waivers and adjustments.', true);
INSERT INTO public.access_resource VALUES (32, 21, 'FEE_REPORT', 'Fee Reports and Audit', 'View outstanding dues, collections and audit reports.', true);
INSERT INTO public.access_resource VALUES (33, 22, 'STAFF_ACTIVITY', 'Staff Activity Records', 'Create and maintain staff academic and professional activity records.', true);
INSERT INTO public.access_resource VALUES (34, 22, 'STAFF_EVIDENCE', 'Staff Evidence Documents', 'Upload, preview, download, version, verify and approve staff evidence documents.', true);
INSERT INTO public.access_resource VALUES (35, 22, 'STAFF_RESEARCH', 'Staff Research and Projects', 'Maintain research proposals, funded projects and project utilization.', true);
INSERT INTO public.access_resource VALUES (36, 22, 'STAFF_REPORT', 'Staff Profile Reports', 'Search, filter, report and export staff profile and evidence data.', true);
INSERT INTO public.access_resource VALUES (37, 5, 'STUDENT_ACTIVITY', 'Student Activity Records', 'Create and maintain student conference, workshop, hackathon, sports, cultural, technical and other activity records.', true);
INSERT INTO public.access_resource VALUES (38, 5, 'STUDENT_ACTIVITY_EVIDENCE', 'Student Activity Evidence', 'Upload, preview, download, version, verify and approve evidence for student activities.', true);
INSERT INTO public.access_resource VALUES (39, 5, 'STUDENT_ACTIVITY_REPORT', 'Student Activity Reports', 'Search, filter, report and export student activities and achievements.', true);
INSERT INTO public.access_resource VALUES (40, 22, 'ALL', 'Staff Academic and Professional Profile - All Resources', NULL, true);


--
-- Data for Name: user_account; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.user_account VALUES (1, 'sims.test.admin@gmail.com', '!supabase-auth', 'sims.test.admin@gmail.com', 'ACTIVE', false, false, 0, NULL, '2026-12-18 13:30:30.889572+00', '2026-12-18 13:30:30.889572+00', '2026-12-18 13:30:30.889572+00', '2026-12-18 13:30:30.889572+00');
INSERT INTO public.user_account VALUES (2, 'sims.test.employee@gmail.com', '!supabase-auth', 'sims.test.employee@gmail.com', 'ACTIVE', false, false, 0, NULL, NULL, NULL, '2026-12-18 13:30:32.989875+00', '2026-12-18 13:30:33.019526+00');
INSERT INTO public.user_account VALUES (3, 'sims.test.student@gmail.com', '!supabase-auth', 'sims.test.student@gmail.com', 'ACTIVE', false, false, 0, NULL, NULL, NULL, '2026-12-18 13:30:33.135886+00', '2026-12-18 13:30:33.148102+00');


--
-- Data for Name: activity_audit; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.activity_audit VALUES (1, NULL, 'ATTENDANCE', 'INSERT', 'attendance_status', '101', '2026-12-18 13:30:18.164667+00', NULL, NULL, NULL, '{"is_active": true, "status_code": "PRESENT", "status_name": "Present (Default)", "counts_as_present": true, "attendance_status_id": 101}', NULL);
INSERT INTO public.activity_audit VALUES (2, NULL, 'ATTENDANCE', 'INSERT', 'attendance_status', '102', '2026-12-18 13:30:18.164667+00', NULL, NULL, NULL, '{"is_active": true, "status_code": "ABSENT", "status_name": "Absent (Default)", "counts_as_present": false, "attendance_status_id": 102}', NULL);
INSERT INTO public.activity_audit VALUES (3, NULL, 'ATTENDANCE', 'INSERT', 'attendance_status', '103', '2026-12-18 13:30:18.164667+00', NULL, NULL, NULL, '{"is_active": true, "status_code": "LATE", "status_name": "Late (Default)", "counts_as_present": true, "attendance_status_id": 103}', NULL);
INSERT INTO public.activity_audit VALUES (4, NULL, 'ATTENDANCE', 'INSERT', 'attendance_status', '104', '2026-12-18 13:30:18.164667+00', NULL, NULL, NULL, '{"is_active": true, "status_code": "EXCUSED", "status_name": "Excused", "counts_as_present": false, "attendance_status_id": 104}', NULL);
INSERT INTO public.activity_audit VALUES (5, NULL, 'ATTENDANCE', 'INSERT', 'attendance_status', '105', '2026-12-18 13:30:18.164667+00', NULL, NULL, NULL, '{"is_active": true, "status_code": "ON_LEAVE", "status_name": "On Leave", "counts_as_present": false, "attendance_status_id": 105}', NULL);
INSERT INTO public.activity_audit VALUES (6, NULL, 'RESULT', 'INSERT', 'grade_scale', '101', '2026-12-18 13:30:18.164667+00', NULL, NULL, NULL, '{"is_active": true, "scale_name": "PERCENTAGE_10_POINT", "effective_to": null, "effective_from": "2020-01-01", "grade_scale_id": 101}', NULL);
INSERT INTO public.activity_audit VALUES (7, NULL, 'RESULT', 'INSERT', 'grade_rule', '1', '2026-12-18 13:30:18.164667+00', NULL, NULL, NULL, '{"grade_point": 10.00, "grade_letter": "O", "grade_rule_id": 1, "result_status": "PASS", "grade_scale_id": 101, "maximum_percentage": 100.00, "minimum_percentage": 90.00}', NULL);
INSERT INTO public.activity_audit VALUES (8, NULL, 'RESULT', 'INSERT', 'grade_rule', '2', '2026-12-18 13:30:18.164667+00', NULL, NULL, NULL, '{"grade_point": 9.00, "grade_letter": "A+", "grade_rule_id": 2, "result_status": "PASS", "grade_scale_id": 101, "maximum_percentage": 89.99, "minimum_percentage": 80.00}', NULL);
INSERT INTO public.activity_audit VALUES (9, NULL, 'RESULT', 'INSERT', 'grade_rule', '3', '2026-12-18 13:30:18.164667+00', NULL, NULL, NULL, '{"grade_point": 8.00, "grade_letter": "A", "grade_rule_id": 3, "result_status": "PASS", "grade_scale_id": 101, "maximum_percentage": 79.99, "minimum_percentage": 70.00}', NULL);
INSERT INTO public.activity_audit VALUES (10, NULL, 'RESULT', 'INSERT', 'grade_rule', '4', '2026-12-18 13:30:18.164667+00', NULL, NULL, NULL, '{"grade_point": 7.00, "grade_letter": "B+", "grade_rule_id": 4, "result_status": "PASS", "grade_scale_id": 101, "maximum_percentage": 69.99, "minimum_percentage": 60.00}', NULL);
INSERT INTO public.activity_audit VALUES (11, NULL, 'RESULT', 'INSERT', 'grade_rule', '5', '2026-12-18 13:30:18.164667+00', NULL, NULL, NULL, '{"grade_point": 6.00, "grade_letter": "B", "grade_rule_id": 5, "result_status": "PASS", "grade_scale_id": 101, "maximum_percentage": 59.99, "minimum_percentage": 50.00}', NULL);
INSERT INTO public.activity_audit VALUES (12, NULL, 'RESULT', 'INSERT', 'grade_rule', '6', '2026-12-18 13:30:18.164667+00', NULL, NULL, NULL, '{"grade_point": 5.00, "grade_letter": "C", "grade_rule_id": 6, "result_status": "PASS", "grade_scale_id": 101, "maximum_percentage": 49.99, "minimum_percentage": 40.00}', NULL);
INSERT INTO public.activity_audit VALUES (13, NULL, 'RESULT', 'INSERT', 'grade_rule', '7', '2026-12-18 13:30:18.164667+00', NULL, NULL, NULL, '{"grade_point": 0.00, "grade_letter": "F", "grade_rule_id": 7, "result_status": "FAIL", "grade_scale_id": 101, "maximum_percentage": 39.99, "minimum_percentage": 0.00}', NULL);
INSERT INTO public.activity_audit VALUES (14, NULL, 'IAM', 'INSERT', 'user_role_assignment', '1', '2026-12-18 13:30:30.889572+00', NULL, NULL, NULL, '{"role_id": 1, "user_id": 1, "valid_to": null, "campus_id": null, "created_at": "2026-12-18T13:30:30.889572+00:00", "is_primary": false, "scope_type": "GLOBAL", "valid_from": "2026-12-18T13:30:30.889572+00:00", "programme_id": null, "department_id": null, "institution_id": null, "scope_entity_id": 0, "assignment_reason": "Created by tools/create_test_admin.py", "assignment_status": "ACTIVE", "assigned_by_user_id": null, "user_role_assignment_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (15, NULL, 'INSTITUTION', 'INSERT', 'university', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"city": "Haveri", "email": null, "phone": null, "state_id": 101, "is_active": true, "created_at": "2026-12-18T13:30:31.683619+00:00", "legal_name": "Demo University Society", "updated_at": "2026-12-18T13:30:31.683619+00:00", "postal_code": null, "website_url": null, "university_id": 1, "address_line_1": null, "address_line_2": null, "university_code": "DEMO-UNIV", "university_name": "Demo University", "university_type": "PRIVATE"}', NULL);
INSERT INTO public.activity_audit VALUES (16, NULL, 'INSTITUTION', 'INSERT', 'institution', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"email": "office@demo-univ.edu", "phone": "+91-9000000000", "is_active": true, "created_at": "2026-12-18T13:30:31.683619+00:00", "legal_name": "Demo Institute of Technology", "updated_at": "2026-12-18T13:30:31.683619+00:00", "website_url": null, "university_id": 1, "institution_id": 1, "institution_code": "DEMO-INST", "institution_name": "Demo Institute of Technology"}', NULL);
INSERT INTO public.activity_audit VALUES (17, NULL, 'INSTITUTION', 'INSERT', 'campus', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"city": "Haveri", "email": null, "phone": null, "state_id": 101, "campus_id": 1, "is_active": true, "campus_code": "DEMO-CAMPUS", "campus_name": "Demo Main Campus", "postal_code": null, "address_line_1": "1 College Road", "address_line_2": null, "institution_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (18, NULL, 'INSTITUTION', 'INSERT', 'department', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"campus_id": 1, "is_active": true, "department_id": 1, "department_code": "DEMO-CSE", "department_name": "Department of Computer Science", "department_type": "ACADEMIC"}', NULL);
INSERT INTO public.activity_audit VALUES (19, NULL, 'INSTITUTION', 'INSERT', 'department', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"campus_id": 1, "is_active": true, "department_id": 2, "department_code": "DEMO-MGT", "department_name": "Department of Management", "department_type": "ACADEMIC"}', NULL);
INSERT INTO public.activity_audit VALUES (20, NULL, 'INSTITUTION', 'INSERT', 'programme', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "award_name": "B.Sc.", "programme_id": 1, "department_id": 1, "programme_code": "DEMO-BSC-CS", "programme_name": "Bachelor of Science in Computer Science", "programme_level": "UG", "duration_semesters": 6, "maximum_duration_semesters": 8}', NULL);
INSERT INTO public.activity_audit VALUES (21, NULL, 'INSTITUTION', 'INSERT', 'programme', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "award_name": "MBA", "programme_id": 2, "department_id": 2, "programme_code": "DEMO-MBA", "programme_name": "Master of Business Administration", "programme_level": "PG", "duration_semesters": 2, "maximum_duration_semesters": 4}', NULL);
INSERT INTO public.activity_audit VALUES (22, NULL, 'INSTITUTION', 'INSERT', 'programme_specialization', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "programme_id": 1, "specialization_id": 1, "specialization_code": "DEMO-CS-DS", "specialization_name": "Data Science"}', NULL);
INSERT INTO public.activity_audit VALUES (23, NULL, 'INSTITUTION', 'INSERT', 'building', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"land_id": null, "campus_id": 1, "is_active": true, "building_id": 1, "total_floors": null, "building_code": "DEMO-BLDG-A", "building_name": "Academic Block A", "construction_year": null}', NULL);
INSERT INTO public.activity_audit VALUES (24, NULL, 'TIMETABLE', 'INSERT', 'room', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"room_id": 1, "capacity": 60, "floor_id": null, "area_sqft": null, "is_active": true, "room_code": "DEMO-101", "room_name": "Lecture Hall 101", "room_type": "CLASSROOM", "building_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (25, NULL, 'INSTITUTION', 'INSERT', 'facility_type', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "applies_to": "BOTH", "description": "Surveillance camera", "facility_code": "CCTV", "facility_name": "CCTV camera", "facility_type_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (26, NULL, 'INSTITUTION', 'INSERT', 'facility_type', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "applies_to": "ROOM", "description": "Split or window air conditioner", "facility_code": "AIR_CONDITIONER", "facility_name": "Air conditioner", "facility_type_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (27, NULL, 'INSTITUTION', 'INSERT', 'facility_type', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "applies_to": "BOTH", "description": "Portable fire extinguisher", "facility_code": "FIRE_EXTINGUISHER", "facility_name": "Fire extinguisher", "facility_type_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (28, NULL, 'INSTITUTION', 'INSERT', 'facility_type', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "applies_to": "ROOM", "description": "Ceiling mounted projector", "facility_code": "PROJECTOR", "facility_name": "Projector", "facility_type_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (29, NULL, 'INSTITUTION', 'INSERT', 'facility_type', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "applies_to": "FLOOR", "description": "Ceiling sprinkler heads", "facility_code": "WATER_SPRINKLER", "facility_name": "Water sprinkler", "facility_type_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (30, NULL, 'INSTITUTION', 'INSERT', 'facility_type', '6', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "applies_to": "FLOOR", "description": "Marked emergency exit door", "facility_code": "EMERGENCY_EXIT", "facility_name": "Emergency exit", "facility_type_id": 6}', NULL);
INSERT INTO public.activity_audit VALUES (31, NULL, 'INSTITUTION', 'INSERT', 'facility_type', '7', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "applies_to": "ROOM", "description": "Wall whiteboard", "facility_code": "WHITEBOARD", "facility_name": "Whiteboard", "facility_type_id": 7}', NULL);
INSERT INTO public.activity_audit VALUES (32, NULL, 'INSTITUTION', 'INSERT', 'facility_type', '8', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "applies_to": "ROOM", "description": "Ceiling mounted fan", "facility_code": "CEILING_FAN", "facility_name": "Ceiling fan", "facility_type_id": 8}', NULL);
INSERT INTO public.activity_audit VALUES (33, NULL, 'INSTITUTION', 'INSERT', 'facility_type', '9', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "applies_to": "FLOOR", "description": "Ceiling mounted smoke detectors", "facility_code": "SMOKE_DETECTOR", "facility_name": "Smoke detector", "facility_type_id": 9}', NULL);
INSERT INTO public.activity_audit VALUES (34, NULL, 'INSTITUTION', 'INSERT', 'facility_type', '10', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "applies_to": "ROOM", "description": "Long wooden bench seating", "facility_code": "WOODEN_BENCH", "facility_name": "Wooden bench", "facility_type_id": 10}', NULL);
INSERT INTO public.activity_audit VALUES (35, NULL, 'INSTITUTION', 'INSERT', 'facility_type', '11', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "applies_to": "ROOM", "description": "Individual chair", "facility_code": "CHAIR", "facility_name": "Chair", "facility_type_id": 11}', NULL);
INSERT INTO public.activity_audit VALUES (36, NULL, 'INSTITUTION', 'INSERT', 'facility_type', '12', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "applies_to": "FLOOR", "description": "Passenger or goods lift serving the floor", "facility_code": "LIFT", "facility_name": "Lift / elevator", "facility_type_id": 12}', NULL);
INSERT INTO public.activity_audit VALUES (37, NULL, 'INSTITUTION', 'INSERT', 'facility_type', '13', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "applies_to": "BOTH", "description": "Wall mounted first aid box", "facility_code": "FIRST_AID_KIT", "facility_name": "First aid kit", "facility_type_id": 13}', NULL);
INSERT INTO public.activity_audit VALUES (38, NULL, 'INSTITUTION', 'INSERT', 'facility_type', '14', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "applies_to": "FLOOR", "description": "Manual call points and sounders", "facility_code": "FIRE_ALARM", "facility_name": "Fire alarm", "facility_type_id": 14}', NULL);
INSERT INTO public.activity_audit VALUES (39, NULL, 'INSTITUTION', 'INSERT', 'land', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"address": "Survey 114, Demonstration Road, Bengaluru 560064", "land_id": 1, "campus_id": 1, "land_name": "Main Campus Plot", "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "survey_number": "DEMO-SURVEY-001", "total_area_sqft": 120000.00}', NULL);
INSERT INTO public.activity_audit VALUES (40, NULL, 'INSTITUTION', 'INSERT', 'land', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"address": "Survey 115, Demonstration Road, Bengaluru 560064", "land_id": 2, "campus_id": 1, "land_name": "Sports Ground Plot", "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "survey_number": "DEMO-SURVEY-002", "total_area_sqft": 45000.00}', NULL);
INSERT INTO public.activity_audit VALUES (41, NULL, 'INSTITUTION', 'UPDATE', 'building', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, '{"land_id": null, "total_floors": null, "construction_year": null}', '{"land_id": 1, "total_floors": 3, "construction_year": 2015}', NULL);
INSERT INTO public.activity_audit VALUES (42, NULL, 'INSTITUTION', 'INSERT', 'floor', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"floor_id": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "floor_name": "First Floor", "updated_at": "2026-12-18T13:30:31.683619+00:00", "building_id": 1, "floor_number": 1}', NULL);
INSERT INTO public.activity_audit VALUES (43, NULL, 'INSTITUTION', 'INSERT', 'floor', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"floor_id": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "floor_name": "Ground Floor", "updated_at": "2026-12-18T13:30:31.683619+00:00", "building_id": 1, "floor_number": 0}', NULL);
INSERT INTO public.activity_audit VALUES (44, NULL, 'INSTITUTION', 'INSERT', 'floor', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"floor_id": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "floor_name": "Second Floor", "updated_at": "2026-12-18T13:30:31.683619+00:00", "building_id": 1, "floor_number": 2}', NULL);
INSERT INTO public.activity_audit VALUES (45, NULL, 'INSTITUTION', 'INSERT', 'floor_facility', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "floor_id": 2, "quantity": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "facility_type_id": 3, "floor_facility_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (46, NULL, 'INSTITUTION', 'INSERT', 'floor_facility', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "floor_id": 2, "quantity": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "facility_type_id": 6, "floor_facility_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (47, NULL, 'INSTITUTION', 'INSERT', 'floor_facility', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "floor_id": 2, "quantity": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "facility_type_id": 1, "floor_facility_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (48, NULL, 'INSTITUTION', 'INSERT', 'floor_facility', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "floor_id": 2, "quantity": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "facility_type_id": 13, "floor_facility_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (49, NULL, 'INSTITUTION', 'INSERT', 'floor_facility', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "floor_id": 1, "quantity": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "facility_type_id": 3, "floor_facility_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (50, NULL, 'INSTITUTION', 'INSERT', 'floor_facility', '6', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "floor_id": 1, "quantity": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "facility_type_id": 12, "floor_facility_id": 6}', NULL);
INSERT INTO public.activity_audit VALUES (51, NULL, 'INSTITUTION', 'INSERT', 'floor_facility', '7', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "floor_id": 1, "quantity": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "facility_type_id": 14, "floor_facility_id": 7}', NULL);
INSERT INTO public.activity_audit VALUES (52, NULL, 'INSTITUTION', 'INSERT', 'floor_facility', '8', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "floor_id": 3, "quantity": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "facility_type_id": 3, "floor_facility_id": 8}', NULL);
INSERT INTO public.activity_audit VALUES (53, NULL, 'INSTITUTION', 'INSERT', 'floor_facility', '9', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "floor_id": 3, "quantity": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "facility_type_id": 12, "floor_facility_id": 9}', NULL);
INSERT INTO public.activity_audit VALUES (54, NULL, 'INSTITUTION', 'INSERT', 'floor_facility', '10', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "floor_id": 3, "quantity": 12, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "facility_type_id": 9, "floor_facility_id": 10}', NULL);
INSERT INTO public.activity_audit VALUES (55, NULL, 'INSTITUTION', 'INSERT', 'room_facility', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "room_id": 1, "quantity": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "facility_type_id": 2, "room_facility_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (56, NULL, 'INSTITUTION', 'INSERT', 'room_facility', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "room_id": 1, "quantity": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "facility_type_id": 4, "room_facility_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (57, NULL, 'INSTITUTION', 'INSERT', 'room_facility', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "room_id": 1, "quantity": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "facility_type_id": 7, "room_facility_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (58, NULL, 'INSTITUTION', 'INSERT', 'room_facility', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "room_id": 1, "quantity": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "facility_type_id": 8, "room_facility_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (59, NULL, 'INSTITUTION', 'INSERT', 'room_facility', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "room_id": 1, "quantity": 30, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "facility_type_id": 10, "room_facility_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (60, NULL, 'TIMETABLE', 'UPDATE', 'room', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, '{"floor_id": null, "area_sqft": null}', '{"floor_id": 2, "area_sqft": 920.50}', NULL);
INSERT INTO public.activity_audit VALUES (61, NULL, 'INSTITUTION', 'INSERT', 'land_document', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"land_id": 1, "remarks": "Registered before the sub-registrar, Bengaluru", "created_at": "2026-12-18T13:30:31.683619+00:00", "issue_date": "1987-06-15", "updated_at": "2026-12-18T13:30:31.683619+00:00", "expiry_date": null, "document_name": "Registered sale deed - Main Campus Plot", "document_type": "SALE_DEED", "file_object_id": null, "document_number": "DEMO-DEED-1987-114", "land_document_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (62, NULL, 'INSTITUTION', 'INSERT', 'land_document', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"land_id": 1, "remarks": "Latest phodhi survey of the parcel", "created_at": "2026-12-18T13:30:31.683619+00:00", "issue_date": "2018-02-10", "updated_at": "2026-12-18T13:30:31.683619+00:00", "expiry_date": null, "document_name": "Land survey record - Main Campus Plot", "document_type": "SURVEY_RECORD", "file_object_id": null, "document_number": "DEMO-SURVEY-001/PH-2", "land_document_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (63, NULL, 'INSTITUTION', 'INSERT', 'building_document', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Renewed every year with the fire officer''s inspection", "created_at": "2026-12-18T13:30:31.683619+00:00", "issue_date": "2026-04-01", "updated_at": "2026-12-18T13:30:31.683619+00:00", "building_id": 1, "expiry_date": "2027-03-31", "document_name": "Fire safety NOC - Academic Block A", "document_type": "FIRE_NOC", "file_object_id": null, "document_number": "DEMO-FNOC-2026-1177", "building_document_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (64, NULL, 'INSTITUTION', 'INSERT', 'building_document', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Issued by the city corporation on completion", "created_at": "2026-12-18T13:30:31.683619+00:00", "issue_date": "2015-05-20", "updated_at": "2026-12-18T13:30:31.683619+00:00", "building_id": 1, "expiry_date": null, "document_name": "Completion certificate - Academic Block A", "document_type": "COMPLETION_CERTIFICATE", "file_object_id": null, "document_number": "DEMO-CC-2015-0431", "building_document_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (65, NULL, 'INSTITUTION', 'INSERT', 'building_document', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Issued before the first academic year in the building", "created_at": "2026-12-18T13:30:31.683619+00:00", "issue_date": "2015-06-30", "updated_at": "2026-12-18T13:30:31.683619+00:00", "building_id": 1, "expiry_date": null, "document_name": "Occupancy certificate - Academic Block A", "document_type": "OCCUPANCY_CERTIFICATE", "file_object_id": null, "document_number": "DEMO-OC-2015-0388", "building_document_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (66, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'academic_year', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "ACTIVE", "end_date": "2026-05-31", "year_code": "2025-26", "start_date": "2025-06-01", "academic_year_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (67, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'academic_term', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "ACTIVE", "end_date": "2025-11-30", "term_code": "2025-26-ODD", "term_name": "Odd Semester 2025-26", "term_type": "ODD", "start_date": "2025-07-01", "academic_term_id": 1, "academic_year_id": 1, "registration_end_date": "2025-07-15", "registration_start_date": "2025-06-15"}', NULL);
INSERT INTO public.activity_audit VALUES (68, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'academic_term', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "PLANNED", "end_date": "2026-04-30", "term_code": "2025-26-EVEN", "term_name": "Even Semester 2025-26", "term_type": "EVEN", "start_date": "2025-12-01", "academic_term_id": 2, "academic_year_id": 1, "registration_end_date": "2025-12-15", "registration_start_date": "2025-11-15"}', NULL);
INSERT INTO public.activity_audit VALUES (69, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'semester', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"semester_id": 1, "semester_name": "Semester 2", "semester_number": 2}', NULL);
INSERT INTO public.activity_audit VALUES (70, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'semester', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"semester_id": 2, "semester_name": "Semester 5", "semester_number": 5}', NULL);
INSERT INTO public.activity_audit VALUES (71, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'semester', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"semester_id": 3, "semester_name": "Semester 6", "semester_number": 6}', NULL);
INSERT INTO public.activity_audit VALUES (72, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'semester', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"semester_id": 4, "semester_name": "Semester 4", "semester_number": 4}', NULL);
INSERT INTO public.activity_audit VALUES (73, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'semester', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"semester_id": 5, "semester_name": "Semester 1", "semester_number": 1}', NULL);
INSERT INTO public.activity_audit VALUES (74, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'semester', '6', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"semester_id": 6, "semester_name": "Semester 3", "semester_number": 3}', NULL);
INSERT INTO public.activity_audit VALUES (75, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'time_slot', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"end_time": "10:00:00", "is_break": false, "campus_id": 1, "is_active": true, "slot_code": "DEMO-T1", "start_time": "09:00:00", "time_slot_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (76, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'time_slot', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"end_time": "11:15:00", "is_break": false, "campus_id": 1, "is_active": true, "slot_code": "DEMO-T2", "start_time": "10:15:00", "time_slot_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (77, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'time_slot', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"end_time": "12:30:00", "is_break": false, "campus_id": 1, "is_active": true, "slot_code": "DEMO-T3", "start_time": "11:30:00", "time_slot_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (78, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'time_slot', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"end_time": "14:30:00", "is_break": false, "campus_id": 1, "is_active": true, "slot_code": "DEMO-T4", "start_time": "13:30:00", "time_slot_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (79, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'time_slot', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"end_time": "15:45:00", "is_break": false, "campus_id": 1, "is_active": true, "slot_code": "DEMO-T5", "start_time": "14:45:00", "time_slot_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (80, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'academic_year', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "PLANNED", "end_date": "2027-05-31", "year_code": "2026-27", "start_date": "2026-06-01", "academic_year_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (81, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"title": "Term Schedule - 2026-27", "end_date": "2026-12-12", "created_at": "2026-12-18T13:30:31.683619+00:00", "start_date": "2026-08-03", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 1, "description": "Term commencement, end of term and examination dates per course.", "is_published": true, "calendar_type": "TERM", "academic_year_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (82, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"title": "Calendar of Events - Odd Semester 2026-27", "end_date": "2026-11-30", "created_at": "2026-12-18T13:30:31.683619+00:00", "start_date": "2026-08-03", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "description": "Weekly calendar of events for the 3rd, 5th and 7th semester and the 1st semester, as published by the registrar''s office.", "is_published": true, "calendar_type": "ACADEMIC", "academic_year_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (83, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'holiday', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 1, "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "description": "National holiday", "is_optional": false, "holiday_date": "2026-08-15", "holiday_name": "Independence Day", "holiday_type": "GAZETTED"}', NULL);
INSERT INTO public.activity_audit VALUES (84, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'holiday', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 2, "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "description": "National holiday", "is_optional": false, "holiday_date": "2026-08-26", "holiday_name": "Id-Milad / Prophet''s Birthday", "holiday_type": "GAZETTED"}', NULL);
INSERT INTO public.activity_audit VALUES (85, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'holiday', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 3, "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "description": "State holiday", "is_optional": false, "holiday_date": "2026-09-14", "holiday_name": "Ganesh Chaturthi", "holiday_type": "GAZETTED"}', NULL);
INSERT INTO public.activity_audit VALUES (86, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'holiday', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 4, "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "description": "National holiday", "is_optional": false, "holiday_date": "2026-10-02", "holiday_name": "Gandhi Jayanthi", "holiday_type": "GAZETTED"}', NULL);
INSERT INTO public.activity_audit VALUES (87, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'holiday', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 5, "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "description": "State holiday", "is_optional": false, "holiday_date": "2026-10-10", "holiday_name": "Mahalaya Amavasya", "holiday_type": "GAZETTED"}', NULL);
INSERT INTO public.activity_audit VALUES (88, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'holiday', '6', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 6, "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "description": "State holiday", "is_optional": false, "holiday_date": "2026-10-19", "holiday_name": "Ayudhya Pooja", "holiday_type": "GAZETTED"}', NULL);
INSERT INTO public.activity_audit VALUES (89, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'holiday', '7', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 7, "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "description": "State holiday", "is_optional": false, "holiday_date": "2026-10-20", "holiday_name": "Maharishi Valmiki Jayanthi", "holiday_type": "GAZETTED"}', NULL);
INSERT INTO public.activity_audit VALUES (90, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'holiday', '8', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 8, "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "description": "State holiday", "is_optional": false, "holiday_date": "2026-10-21", "holiday_name": "Vijayadashami", "holiday_type": "GAZETTED"}', NULL);
INSERT INTO public.activity_audit VALUES (91, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'holiday', '9', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 9, "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "description": "State holiday", "is_optional": false, "holiday_date": "2026-11-01", "holiday_name": "Kannada Rajyotsava", "holiday_type": "GAZETTED"}', NULL);
INSERT INTO public.activity_audit VALUES (92, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'holiday', '10', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 10, "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "description": "Compensating the Deepavali week", "is_optional": false, "holiday_date": "2026-11-09", "holiday_name": "Compensatory Holiday", "holiday_type": "INSTITUTIONAL"}', NULL);
INSERT INTO public.activity_audit VALUES (93, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'holiday', '11', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 11, "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "description": "Festival of lights", "is_optional": false, "holiday_date": "2026-11-10", "holiday_name": "Deepavali", "holiday_type": "GAZETTED"}', NULL);
INSERT INTO public.activity_audit VALUES (94, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": "Registration Day: 3rd Aug; Commencement of 3rd & 5th Sem: 3rd Aug; 1st Sem Student Induction Program: 3rd to 6th Aug", "week_id": 1, "week_no": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Aug", "week_end_date": "2026-08-09", "week_start_date": "2026-08-03", "no_of_working_days": 6}', NULL);
INSERT INTO public.activity_audit VALUES (95, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": "Last date for the registration: 10th Aug; Independence Day: 15th Aug", "week_id": 2, "week_no": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Aug", "week_end_date": "2026-08-16", "week_start_date": "2026-08-10", "no_of_working_days": 6}', NULL);
INSERT INTO public.activity_audit VALUES (384, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 4.00, "is_active": true, "choice_text": "Good", "display_order": 2, "feedback_choice_id": 3, "feedback_question_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (96, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": null, "week_id": 3, "week_no": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Aug", "week_end_date": "2026-08-23", "week_start_date": "2026-08-17", "no_of_working_days": 6}', NULL);
INSERT INTO public.activity_audit VALUES (97, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": "Id-Milad: 26th Aug", "week_id": 4, "week_no": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Aug", "week_end_date": "2026-08-30", "week_start_date": "2026-08-24", "no_of_working_days": 5}', NULL);
INSERT INTO public.activity_audit VALUES (98, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": "Class Committee Meeting-1: 31st Aug & 1st Sept; Monthly attendance report: 1st Sept", "week_id": 5, "week_no": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Sept", "week_end_date": "2026-09-06", "week_start_date": "2026-08-31", "no_of_working_days": 6}', NULL);
INSERT INTO public.activity_audit VALUES (99, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '6', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": "Formative Feedback: 7th to 9th Sept", "week_id": 6, "week_no": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Sept", "week_end_date": "2026-09-13", "week_start_date": "2026-09-07", "no_of_working_days": 6}', NULL);
INSERT INTO public.activity_audit VALUES (100, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '7', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": "Ganesh Chathurthi: 14th Sept", "week_id": 7, "week_no": 7, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Sept", "week_end_date": "2026-09-20", "week_start_date": "2026-09-14", "no_of_working_days": 5}', NULL);
INSERT INTO public.activity_audit VALUES (101, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '8', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": "Minor - 1: 21st & 23rd Sept; Student Counselling: 24th to 30th Sept; Last date for Remedial/Make-up minor - 1: 25th Sept; Make-Up Minor - 1: 26th Sept", "week_id": 8, "week_no": 8, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Sept", "week_end_date": "2026-09-27", "week_start_date": "2026-09-21", "no_of_working_days": 6}', NULL);
INSERT INTO public.activity_audit VALUES (102, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '9', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": "Class Committee Meeting-2: 28th & 29th Sept; Minor - 1 Marks Display: 1st Oct; Monthly attendance report: 1st Oct; Gandhi Jayanthi: 2nd Oct", "week_id": 9, "week_no": 9, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Sept", "week_end_date": "2026-10-04", "week_start_date": "2026-09-28", "no_of_working_days": 5}', NULL);
INSERT INTO public.activity_audit VALUES (103, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '10', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": "Working with Friday Time Table: 3rd Oct; Working with Saturday Time Table: 4th Oct; Last date for course (s) dropping: 6th Oct; Mahalaya Amavasya: 10th Oct", "week_id": 10, "week_no": 10, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Oct", "week_end_date": "2026-10-11", "week_start_date": "2026-10-05", "no_of_working_days": 5}', NULL);
INSERT INTO public.activity_audit VALUES (104, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '11', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": null, "week_id": 11, "week_no": 11, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Oct", "week_end_date": "2026-10-18", "week_start_date": "2026-10-12", "no_of_working_days": 6}', NULL);
INSERT INTO public.activity_audit VALUES (105, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '12', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": "Ayudhya Pooja: 19th Oct; Maharishi Valmiki Jayanthi: 20th Oct; Vijayadashami: 21st Oct", "week_id": 12, "week_no": 12, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Oct", "week_end_date": "2026-10-25", "week_start_date": "2026-10-19", "no_of_working_days": 4}', NULL);
INSERT INTO public.activity_audit VALUES (106, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '13', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": "Summative Feedback: 26th Oct; Class Committee Meeting-3: 30th & 31st Oct; Kannada Rajyotsava: 1st Nov", "week_id": 13, "week_no": 13, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Oct", "week_end_date": "2026-11-01", "week_start_date": "2026-10-26", "no_of_working_days": 5}', NULL);
INSERT INTO public.activity_audit VALUES (107, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '14', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": "Monthly attendance report: 2nd Nov; Minor - 2: 5th, 6th & 7th Nov; Student Counselling - 2: 5th to 16th Nov", "week_id": 14, "week_no": 14, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Nov", "week_end_date": "2026-11-08", "week_start_date": "2026-11-02", "no_of_working_days": 5}', NULL);
INSERT INTO public.activity_audit VALUES (108, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '15', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": "Compensatory Holiday: 9th Nov; Deepavali: 10th Nov; Last date for applying to Make-Up minor - 2: 11th Nov; Make-Up Minor - 2: 12th & 13th Nov", "week_id": 15, "week_no": 15, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Nov", "week_end_date": "2026-11-15", "week_start_date": "2026-11-09", "no_of_working_days": 4}', NULL);
INSERT INTO public.activity_audit VALUES (109, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '16', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": "Minor - 2 Marks Display: 17th Nov; Last date for course (s) withdrawl: 21st Nov", "week_id": 16, "week_no": 16, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Nov", "week_end_date": "2026-11-22", "week_start_date": "2026-11-16", "no_of_working_days": 6}', NULL);
INSERT INTO public.activity_audit VALUES (110, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '17', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": "3rd & 7th Sem Final attendance/Marks display: 24th Nov; End Term for 3rd & 5th Sem: 24th Nov", "week_id": 17, "week_no": 17, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Nov", "week_end_date": "2026-11-29", "week_start_date": "2026-11-23", "no_of_working_days": 6}', NULL);
INSERT INTO public.activity_audit VALUES (111, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week', '18', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"events": "1st Sem Final attendance/Marks Display: 30th Nov; End of Term for 1st Sem: 30th Nov", "week_id": 18, "week_no": 18, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 2, "month_label": "Nov", "week_end_date": "2026-12-06", "week_start_date": "2026-11-30", "no_of_working_days": 1}', NULL);
INSERT INTO public.activity_audit VALUES (112, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 1, "day_date": "2026-08-03", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 1, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (113, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 1, "day_date": "2026-08-04", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 2, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (114, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 1, "day_date": "2026-08-05", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 3, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (115, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 1, "day_date": "2026-08-06", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 4, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (116, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 1, "day_date": "2026-08-07", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 5, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (117, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '6', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 1, "day_date": "2026-08-08", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 6, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (118, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '7', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 1, "day_date": "2026-08-09", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 7, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (119, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '8', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 2, "day_date": "2026-08-10", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 8, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (120, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '9', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 2, "day_date": "2026-08-11", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 9, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (121, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '10', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 2, "day_date": "2026-08-12", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 10, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (122, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '11', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 2, "day_date": "2026-08-13", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 11, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (123, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '12', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 2, "day_date": "2026-08-14", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 12, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (124, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '13', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 2, "day_date": "2026-08-15", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 1, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 13, "day_category": "HOLIDAY"}', NULL);
INSERT INTO public.activity_audit VALUES (125, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '14', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 2, "day_date": "2026-08-16", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 14, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (126, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '15', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 3, "day_date": "2026-08-17", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 15, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (127, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '16', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 3, "day_date": "2026-08-18", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 16, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (128, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '17', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 3, "day_date": "2026-08-19", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 17, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (129, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '18', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 3, "day_date": "2026-08-20", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 18, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (130, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '19', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 3, "day_date": "2026-08-21", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 19, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (131, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '20', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 3, "day_date": "2026-08-22", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 20, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (132, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '21', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 3, "day_date": "2026-08-23", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 21, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (133, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '22', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 4, "day_date": "2026-08-24", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 22, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (134, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '23', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 4, "day_date": "2026-08-25", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 23, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (135, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '24', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 4, "day_date": "2026-08-26", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 2, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 24, "day_category": "HOLIDAY"}', NULL);
INSERT INTO public.activity_audit VALUES (136, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '25', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 4, "day_date": "2026-08-27", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 25, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (137, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '26', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 4, "day_date": "2026-08-28", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 26, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (138, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '27', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 4, "day_date": "2026-08-29", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 27, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (139, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '28', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 4, "day_date": "2026-08-30", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 28, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (140, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '29', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 5, "day_date": "2026-08-31", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 29, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (141, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '30', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 5, "day_date": "2026-09-01", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 30, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (142, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '31', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 5, "day_date": "2026-09-02", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 31, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (143, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '32', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 5, "day_date": "2026-09-03", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 32, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (144, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '33', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 5, "day_date": "2026-09-04", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 33, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (145, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '34', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 5, "day_date": "2026-09-05", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 34, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (146, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '35', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 5, "day_date": "2026-09-06", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 35, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (147, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '36', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 6, "day_date": "2026-09-07", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 36, "day_category": "MARKS_DISPLAY"}', NULL);
INSERT INTO public.activity_audit VALUES (148, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '37', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 6, "day_date": "2026-09-08", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 37, "day_category": "MARKS_DISPLAY"}', NULL);
INSERT INTO public.activity_audit VALUES (149, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '38', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 6, "day_date": "2026-09-09", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 38, "day_category": "MARKS_DISPLAY"}', NULL);
INSERT INTO public.activity_audit VALUES (150, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '39', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 6, "day_date": "2026-09-10", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 39, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (151, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '40', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 6, "day_date": "2026-09-11", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 40, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (152, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '41', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 6, "day_date": "2026-09-12", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 41, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (153, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '42', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 6, "day_date": "2026-09-13", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 42, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (154, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '43', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 7, "day_date": "2026-09-14", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 3, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 43, "day_category": "HOLIDAY"}', NULL);
INSERT INTO public.activity_audit VALUES (155, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '44', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 7, "day_date": "2026-09-15", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 44, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (156, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '45', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 7, "day_date": "2026-09-16", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 45, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (157, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '46', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 7, "day_date": "2026-09-17", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 46, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (158, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '47', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 7, "day_date": "2026-09-18", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 47, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (159, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '48', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 7, "day_date": "2026-09-19", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 48, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (160, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '49', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 7, "day_date": "2026-09-20", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 49, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (161, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '50', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 8, "day_date": "2026-09-21", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 50, "day_category": "REMEDIAL_CLASS"}', NULL);
INSERT INTO public.activity_audit VALUES (162, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '51', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 8, "day_date": "2026-09-22", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 51, "day_category": "REMEDIAL_CLASS"}', NULL);
INSERT INTO public.activity_audit VALUES (163, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '52', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 8, "day_date": "2026-09-23", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 52, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (164, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '53', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 8, "day_date": "2026-09-24", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 53, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (165, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '54', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 8, "day_date": "2026-09-25", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 54, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (166, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '55', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 8, "day_date": "2026-09-26", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 55, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (167, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '56', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 8, "day_date": "2026-09-27", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 56, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (168, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '57', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 9, "day_date": "2026-09-28", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 57, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (169, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '58', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 9, "day_date": "2026-09-29", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 58, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (170, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '59', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 9, "day_date": "2026-09-30", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 59, "day_category": "MAKEUP_EXAM"}', NULL);
INSERT INTO public.activity_audit VALUES (171, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '60', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 9, "day_date": "2026-10-01", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 60, "day_category": "MAKEUP_EXAM"}', NULL);
INSERT INTO public.activity_audit VALUES (172, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '61', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 9, "day_date": "2026-10-02", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 4, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 61, "day_category": "HOLIDAY"}', NULL);
INSERT INTO public.activity_audit VALUES (173, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '62', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 9, "day_date": "2026-10-03", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 62, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (174, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '63', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 9, "day_date": "2026-10-04", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 63, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (175, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '64', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 10, "day_date": "2026-10-05", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 64, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (176, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '65', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 10, "day_date": "2026-10-06", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 65, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (177, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '66', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 10, "day_date": "2026-10-07", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 66, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (178, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '67', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 10, "day_date": "2026-10-08", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 67, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (179, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '68', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 10, "day_date": "2026-10-09", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 68, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (180, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '69', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 10, "day_date": "2026-10-10", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 5, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 69, "day_category": "HOLIDAY"}', NULL);
INSERT INTO public.activity_audit VALUES (181, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '70', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 10, "day_date": "2026-10-11", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 70, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (182, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '71', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 11, "day_date": "2026-10-12", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 71, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (183, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '72', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 11, "day_date": "2026-10-13", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 72, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (184, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '73', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 11, "day_date": "2026-10-14", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 73, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (185, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '74', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 11, "day_date": "2026-10-15", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 74, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (186, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '75', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 11, "day_date": "2026-10-16", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 75, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (187, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '76', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 11, "day_date": "2026-10-17", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 76, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (188, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '77', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 11, "day_date": "2026-10-18", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 77, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (189, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '78', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 12, "day_date": "2026-10-19", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 6, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 78, "day_category": "HOLIDAY"}', NULL);
INSERT INTO public.activity_audit VALUES (190, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '79', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 12, "day_date": "2026-10-20", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 7, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 79, "day_category": "HOLIDAY"}', NULL);
INSERT INTO public.activity_audit VALUES (191, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '80', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 12, "day_date": "2026-10-21", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 8, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 80, "day_category": "HOLIDAY"}', NULL);
INSERT INTO public.activity_audit VALUES (192, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '81', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 12, "day_date": "2026-10-22", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 81, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (193, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '82', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 12, "day_date": "2026-10-23", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 82, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (194, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '83', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 12, "day_date": "2026-10-24", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 83, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (195, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '84', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 12, "day_date": "2026-10-25", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 84, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (196, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '85', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 13, "day_date": "2026-10-26", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 85, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (197, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '86', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 13, "day_date": "2026-10-27", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 86, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (198, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '87', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 13, "day_date": "2026-10-28", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 87, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (199, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '88', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 13, "day_date": "2026-10-29", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 88, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (200, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '89', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 13, "day_date": "2026-10-30", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 89, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (201, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '90', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 13, "day_date": "2026-10-31", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 90, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (202, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '91', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 13, "day_date": "2026-11-01", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 9, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 91, "day_category": "HOLIDAY"}', NULL);
INSERT INTO public.activity_audit VALUES (203, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '92', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 14, "day_date": "2026-11-02", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 92, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (204, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '93', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 14, "day_date": "2026-11-03", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 93, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (205, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '94', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 14, "day_date": "2026-11-04", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 94, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (206, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '95', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 14, "day_date": "2026-11-05", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 95, "day_category": "MINOR_EXAM"}', NULL);
INSERT INTO public.activity_audit VALUES (207, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '96', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 14, "day_date": "2026-11-06", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 96, "day_category": "MINOR_EXAM"}', NULL);
INSERT INTO public.activity_audit VALUES (208, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '97', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 14, "day_date": "2026-11-07", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 97, "day_category": "MINOR_EXAM"}', NULL);
INSERT INTO public.activity_audit VALUES (209, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '98', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 14, "day_date": "2026-11-08", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 98, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (210, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '99', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 15, "day_date": "2026-11-09", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 10, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 99, "day_category": "HOLIDAY"}', NULL);
INSERT INTO public.activity_audit VALUES (211, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '100', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 15, "day_date": "2026-11-10", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": 11, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 100, "day_category": "HOLIDAY"}', NULL);
INSERT INTO public.activity_audit VALUES (212, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '101', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 15, "day_date": "2026-11-11", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 101, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (213, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '102', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 15, "day_date": "2026-11-12", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 102, "day_category": "MAKEUP_EXAM"}', NULL);
INSERT INTO public.activity_audit VALUES (214, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '103', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 15, "day_date": "2026-11-13", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 103, "day_category": "MAKEUP_EXAM"}', NULL);
INSERT INTO public.activity_audit VALUES (215, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '104', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 15, "day_date": "2026-11-14", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 104, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (216, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '105', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 15, "day_date": "2026-11-15", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 105, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (217, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '106', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 16, "day_date": "2026-11-16", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 106, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (218, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '107', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 16, "day_date": "2026-11-17", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 107, "day_category": "MARKS_DISPLAY"}', NULL);
INSERT INTO public.activity_audit VALUES (219, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '108', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 16, "day_date": "2026-11-18", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 108, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (220, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '109', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 16, "day_date": "2026-11-19", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 109, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (221, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '110', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 16, "day_date": "2026-11-20", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 110, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (222, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '111', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 16, "day_date": "2026-11-21", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 111, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (223, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '112', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 16, "day_date": "2026-11-22", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 112, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (224, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '113', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 17, "day_date": "2026-11-23", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 113, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (225, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '114', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 17, "day_date": "2026-11-24", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 114, "day_category": "MARKS_DISPLAY"}', NULL);
INSERT INTO public.activity_audit VALUES (226, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '115', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 17, "day_date": "2026-11-25", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 115, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (227, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '116', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 17, "day_date": "2026-11-26", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 116, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (228, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '117', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 17, "day_date": "2026-11-27", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 117, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (229, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '118', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 17, "day_date": "2026-11-28", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 118, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (230, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '119', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 17, "day_date": "2026-11-29", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 119, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (231, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '120', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 18, "day_date": "2026-11-30", "day_index": 0, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 120, "day_category": "MARKS_DISPLAY"}', NULL);
INSERT INTO public.activity_audit VALUES (232, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '121', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 18, "day_date": "2026-12-01", "day_index": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 121, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (233, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '122', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 18, "day_date": "2026-12-02", "day_index": 2, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 122, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (234, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '123', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 18, "day_date": "2026-12-03", "day_index": 3, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 123, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (235, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '124', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 18, "day_date": "2026-12-04", "day_index": 4, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 124, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (236, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '125', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 18, "day_date": "2026-12-05", "day_index": 5, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 125, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (237, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_week_day', '126', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"week_id": 18, "day_date": "2026-12-06", "day_index": 6, "created_at": "2026-12-18T13:30:31.683619+00:00", "holiday_id": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "week_day_id": 126, "day_category": "WORKING_DAY"}', NULL);
INSERT INTO public.activity_audit VALUES (238, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_term_schedule', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 1, "course_label": "7th Sem B.E & 3rd Sem BBA, BCA, MCA (Int.) & B.Com", "theory_exam_end": "2026-12-12", "end_of_term_date": "2026-11-24", "term_schedule_id": 1, "theory_exam_start": "2026-12-05", "practical_exam_end": "2026-12-07", "practical_exam_start": "2026-11-28", "term_commencement_date": "2026-08-03"}', NULL);
INSERT INTO public.activity_audit VALUES (239, NULL, 'ACADEMIC_CALENDAR', 'INSERT', 'calendar_term_schedule', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "calendar_id": 1, "course_label": "1st Sem BBA, BCA, MCA (Int.), B.Com & B.Sc (FAD)", "theory_exam_end": null, "end_of_term_date": "2026-11-30", "term_schedule_id": 2, "theory_exam_start": "2026-12-10", "practical_exam_end": "2026-12-07", "practical_exam_start": "2026-12-03", "term_commencement_date": "2026-08-03"}', NULL);
INSERT INTO public.activity_audit VALUES (240, NULL, 'CURRICULUM', 'INSERT', 'course_category', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "is_graded": true, "category_code": "DEMO-CORE", "category_name": "Core", "contributes_to_gpa": true, "course_category_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (241, NULL, 'CURRICULUM', 'INSERT', 'course_category', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "is_graded": true, "category_code": "DEMO-ELECTIVE", "category_name": "Elective", "contributes_to_gpa": true, "course_category_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (242, NULL, 'CURRICULUM', 'INSERT', 'course_category', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "is_graded": false, "category_code": "DEMO-SKILL", "category_name": "Skill", "contributes_to_gpa": false, "course_category_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (274, NULL, 'TEACHING', 'INSERT', 'course_offering_section', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"session_type": "PRACTICAL", "class_batch_id": 1, "class_batch_key": 1, "class_section_id": 1, "course_offering_id": 2, "course_offering_section_id": 2, "programme_term_offering_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (243, NULL, 'CURRICULUM', 'INSERT', 'course_catalog', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"credits": 4.0, "course_id": 1, "is_active": true, "course_code": "DEMO-CS101", "course_type": "THEORY", "short_title": null, "course_title": "Programming Fundamentals", "effective_to": null, "lecture_hours": 4.0, "effective_from": "2025-06-01", "tutorial_hours": 0.0, "practical_hours": 0.0, "self_study_hours": 2.0, "course_category_id": 1, "owning_department_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (244, NULL, 'CURRICULUM', 'INSERT', 'course_catalog', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"credits": 4.0, "course_id": 2, "is_active": true, "course_code": "DEMO-CS102", "course_type": "THEORY_LAB", "short_title": null, "course_title": "Data Structures and Algorithms", "effective_to": null, "lecture_hours": 3.0, "effective_from": "2025-06-01", "tutorial_hours": 0.0, "practical_hours": 2.0, "self_study_hours": 1.0, "course_category_id": 1, "owning_department_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (245, NULL, 'CURRICULUM', 'INSERT', 'course_catalog', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"credits": 2.0, "course_id": 3, "is_active": true, "course_code": "DEMO-CS103", "course_type": "THEORY_LAB", "short_title": null, "course_title": "Programming Laboratory", "effective_to": null, "lecture_hours": 0.0, "effective_from": "2025-06-01", "tutorial_hours": 0.0, "practical_hours": 4.0, "self_study_hours": 0.0, "course_category_id": 1, "owning_department_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (246, NULL, 'CURRICULUM', 'INSERT', 'course_catalog', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"credits": 3.0, "course_id": 4, "is_active": true, "course_code": "DEMO-MGT101", "course_type": "THEORY", "short_title": null, "course_title": "Principles of Management", "effective_to": null, "lecture_hours": 3.0, "effective_from": "2025-06-01", "tutorial_hours": 0.0, "practical_hours": 0.0, "self_study_hours": 1.0, "course_category_id": 1, "owning_department_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (247, NULL, 'CURRICULUM', 'INSERT', 'curriculum_scheme', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "ACTIVE", "scheme_code": "DEMO-UGCS-2025", "scheme_name": "UG Computer Science 2025", "effective_to": null, "programme_id": 1, "total_credits": 120.0, "effective_from": "2025-06-01", "regulation_year": 2025, "specialization_id": null, "curriculum_scheme_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (248, NULL, 'CURRICULUM', 'INSERT', 'curriculum_course', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"course_id": 1, "semester_id": 5, "is_mandatory": true, "display_order": 1, "passing_marks": 40.00, "course_category_id": 1, "external_max_marks": 70.00, "internal_max_marks": 30.00, "elective_group_code": null, "curriculum_course_id": 1, "curriculum_scheme_id": 1, "exam_duration_minutes": 120}', NULL);
INSERT INTO public.activity_audit VALUES (249, NULL, 'CURRICULUM', 'INSERT', 'curriculum_course', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"course_id": 2, "semester_id": 1, "is_mandatory": true, "display_order": 3, "passing_marks": 40.00, "course_category_id": 1, "external_max_marks": 70.00, "internal_max_marks": 30.00, "elective_group_code": null, "curriculum_course_id": 2, "curriculum_scheme_id": 1, "exam_duration_minutes": 120}', NULL);
INSERT INTO public.activity_audit VALUES (250, NULL, 'CURRICULUM', 'INSERT', 'curriculum_course', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"course_id": 3, "semester_id": 5, "is_mandatory": true, "display_order": 2, "passing_marks": 40.00, "course_category_id": 1, "external_max_marks": 70.00, "internal_max_marks": 30.00, "elective_group_code": null, "curriculum_course_id": 3, "curriculum_scheme_id": 1, "exam_duration_minutes": 120}', NULL);
INSERT INTO public.activity_audit VALUES (251, NULL, 'STUDENT', 'INSERT', 'student', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "caste_id": null, "gender_id": 101, "last_name": "Shah", "photo_url": null, "created_at": "2026-12-18T13:30:31.683619+00:00", "first_name": "Vikram", "student_id": 1, "updated_at": "2026-12-18T13:30:31.683619+00:00", "middle_name": null, "religion_id": 101, "display_name": "Vikram Shah", "sub_caste_id": null, "date_of_birth": "2003-11-02", "primary_email": "vikram.shah@demo.edu", "primary_phone": "+91-9000000002", "admission_date": "2025-08-01", "blood_group_id": 103, "student_number": "DEMO-S002", "student_status": "ACTIVE", "social_category_id": 102, "nationality_country_id": 101, "university_seat_number": null}', NULL);
INSERT INTO public.activity_audit VALUES (252, NULL, 'STUDENT', 'INSERT', 'student', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "caste_id": null, "gender_id": 102, "last_name": "Rao", "photo_url": null, "created_at": "2026-12-18T13:30:31.683619+00:00", "first_name": "Asha", "student_id": 2, "updated_at": "2026-12-18T13:30:31.683619+00:00", "middle_name": null, "religion_id": 101, "display_name": "Asha Rao", "sub_caste_id": null, "date_of_birth": "2004-03-12", "primary_email": "asha.rao@demo.edu", "primary_phone": "+91-9000000001", "admission_date": "2025-08-01", "blood_group_id": 105, "student_number": "DEMO-S001", "student_status": "ACTIVE", "social_category_id": 101, "nationality_country_id": 101, "university_seat_number": null}', NULL);
INSERT INTO public.activity_audit VALUES (253, NULL, 'STUDENT', 'INSERT', 'student', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"notes": null, "caste_id": null, "gender_id": 102, "last_name": "Iyer", "photo_url": null, "created_at": "2026-12-18T13:30:31.683619+00:00", "first_name": "Meera", "student_id": 3, "updated_at": "2026-12-18T13:30:31.683619+00:00", "middle_name": null, "religion_id": 101, "display_name": "Meera Iyer", "sub_caste_id": null, "date_of_birth": "2004-07-25", "primary_email": "meera.iyer@demo.edu", "primary_phone": "+91-9000000003", "admission_date": "2025-08-01", "blood_group_id": 101, "student_number": "DEMO-S003", "student_status": "ACTIVE", "social_category_id": 103, "nationality_country_id": 101, "university_seat_number": null}', NULL);
INSERT INTO public.activity_audit VALUES (254, NULL, 'ADMISSION', 'INSERT', 'student_programme_enrolment', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"student_id": 3, "enrolment_id": 1, "programme_id": 1, "admission_date": "2025-08-01", "enrolment_status": "ACTIVE", "specialization_id": 1, "curriculum_scheme_id": 1, "admission_category_id": 101, "admission_semester_id": 5, "expected_completion_date": "2028-05-31", "admission_academic_year_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (255, NULL, 'ADMISSION', 'INSERT', 'student_programme_enrolment', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"student_id": 1, "enrolment_id": 2, "programme_id": 1, "admission_date": "2025-08-01", "enrolment_status": "ACTIVE", "specialization_id": 1, "curriculum_scheme_id": 1, "admission_category_id": 101, "admission_semester_id": 5, "expected_completion_date": "2028-05-31", "admission_academic_year_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (256, NULL, 'ADMISSION', 'INSERT', 'student_programme_enrolment', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"student_id": 2, "enrolment_id": 3, "programme_id": 1, "admission_date": "2025-08-01", "enrolment_status": "ACTIVE", "specialization_id": 1, "curriculum_scheme_id": 1, "admission_category_id": 101, "admission_semester_id": 5, "expected_completion_date": "2028-05-31", "admission_academic_year_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (275, NULL, 'TEACHING', 'INSERT', 'faculty_course_assignment', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"end_date": "2026-05-31", "start_date": "2025-07-01", "employee_id": 2, "workload_hours": 16.00, "assignment_role": "PRIMARY_INSTRUCTOR", "assignment_status": "ACTIVE", "faculty_assignment_id": 1, "course_offering_section_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (257, NULL, 'EMPLOYEE', 'INSERT', 'employee', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"caste_id": null, "gender_id": 101, "last_name": "Kumar", "photo_url": null, "created_at": "2026-12-18T13:30:31.683619+00:00", "first_name": "Suresh", "updated_at": "2026-12-18T13:30:31.683619+00:00", "employee_id": 1, "middle_name": null, "religion_id": null, "display_name": "Suresh Kumar", "joining_date": "2020-06-01", "sub_caste_id": null, "date_of_birth": "1985-09-30", "primary_email": "suresh.kumar@demo.edu", "primary_phone": "+91-9000000012", "blood_group_id": null, "institution_id": 1, "employee_number": "DEMO-E002", "employment_type": "REGULAR", "employment_status": "ACTIVE", "external_agency_id": null, "social_category_id": null, "employment_source_id": 1, "agency_employee_number": null, "nationality_country_id": null}', NULL);
INSERT INTO public.activity_audit VALUES (258, NULL, 'EMPLOYEE', 'INSERT', 'employee', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"caste_id": null, "gender_id": 102, "last_name": "Rao", "photo_url": null, "created_at": "2026-12-18T13:30:31.683619+00:00", "first_name": "Anita", "updated_at": "2026-12-18T13:30:31.683619+00:00", "employee_id": 2, "middle_name": null, "religion_id": null, "display_name": "Anita Rao", "joining_date": "2020-06-01", "sub_caste_id": null, "date_of_birth": "1978-04-22", "primary_email": "anita.rao@demo.edu", "primary_phone": "+91-9000000011", "blood_group_id": null, "institution_id": 1, "employee_number": "DEMO-E001", "employment_type": "REGULAR", "employment_status": "ACTIVE", "external_agency_id": null, "social_category_id": null, "employment_source_id": 1, "agency_employee_number": null, "nationality_country_id": null}', NULL);
INSERT INTO public.activity_audit VALUES (259, NULL, 'EMPLOYEE', 'INSERT', 'employee_assignment', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"end_date": null, "campus_id": 1, "is_primary": true, "start_date": "2020-06-01", "employee_id": 1, "department_id": 1, "designation_id": 1, "employee_assignment_id": 1, "current_primary_employee_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (260, NULL, 'EMPLOYEE', 'INSERT', 'employee_assignment', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"end_date": null, "campus_id": 1, "is_primary": true, "start_date": "2020-06-01", "employee_id": 2, "department_id": 1, "designation_id": 1, "employee_assignment_id": 2, "current_primary_employee_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (261, NULL, 'ADMISSION', 'INSERT', 'admission_applicant', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"caste_id": null, "gender_id": 102, "last_name": "Iyer", "created_at": "2026-12-18T13:30:31.683619+00:00", "first_name": "Meera", "updated_at": "2026-12-18T13:30:31.683619+00:00", "middle_name": null, "display_name": "Meera Iyer", "sub_caste_id": null, "date_of_birth": "2004-07-25", "primary_email": "meera.iyer@demo.edu", "primary_phone": "+91-9000000003", "social_category_id": 103, "admission_applicant_id": 1, "nationality_country_id": 101}', NULL);
INSERT INTO public.activity_audit VALUES (262, NULL, 'ADMISSION', 'INSERT', 'admission_applicant', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"caste_id": null, "gender_id": 101, "last_name": "Nair", "created_at": "2026-12-18T13:30:31.683619+00:00", "first_name": "Kiran", "updated_at": "2026-12-18T13:30:31.683619+00:00", "middle_name": null, "display_name": "Kiran Nair", "sub_caste_id": null, "date_of_birth": "2004-05-18", "primary_email": "kiran.nair@demo.edu", "primary_phone": "+91-9000000004", "social_category_id": 102, "admission_applicant_id": 2, "nationality_country_id": 101}', NULL);
INSERT INTO public.activity_audit VALUES (263, NULL, 'ADMISSION', 'INSERT', 'admission_application', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Admitted on the strength of the entrance examination score.", "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "programme_id": 1, "application_id": 1, "academic_year_id": 1, "application_date": "2025-07-10", "specialization_id": 1, "application_number": "DEMO-APPLICATION-001", "application_status": "ADMITTED", "eligibility_status": "ELIGIBLE", "admitted_student_id": 3, "admission_category_id": 101, "admission_applicant_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (264, NULL, 'ADMISSION', 'INSERT', 'admission_application', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Documents are still being verified.", "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "programme_id": 1, "application_id": 2, "academic_year_id": 1, "application_date": "2025-08-05", "specialization_id": 1, "application_number": "DEMO-APPLICATION-002", "application_status": "UNDER_REVIEW", "eligibility_status": "PENDING", "admitted_student_id": null, "admission_category_id": 101, "admission_applicant_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (265, NULL, 'REGISTRATION', 'INSERT', 'programme_term_offering', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "ACTIVE", "semester_id": 5, "programme_id": 1, "academic_term_id": 1, "specialization_id": 1, "specialization_key": 1, "curriculum_scheme_id": 1, "programme_term_offering_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (266, NULL, 'REGISTRATION', 'INSERT', 'class_section', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"capacity": 60, "is_active": true, "home_room_id": 1, "section_code": "DEMO-A", "section_name": "Section A", "class_section_id": 1, "programme_term_offering_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (267, NULL, 'REGISTRATION', 'INSERT', 'class_batch', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"capacity": 30, "is_active": true, "batch_code": "DEMO-B1", "batch_name": "Batch 1", "class_batch_id": 1, "class_section_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (268, NULL, 'REGISTRATION', 'INSERT', 'student_term_registration', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"roll_number": "DEMO-R002", "enrolment_id": 2, "class_batch_id": 1, "class_section_id": 1, "registration_date": "2025-07-20", "registration_status": "REGISTERED", "term_registration_id": 1, "programme_term_offering_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (269, NULL, 'REGISTRATION', 'INSERT', 'student_term_registration', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"roll_number": "DEMO-R001", "enrolment_id": 3, "class_batch_id": 1, "class_section_id": 1, "registration_date": "2025-07-20", "registration_status": "REGISTERED", "term_registration_id": 2, "programme_term_offering_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (270, NULL, 'REGISTRATION', 'INSERT', 'student_term_registration', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"roll_number": "DEMO-R003", "enrolment_id": 1, "class_batch_id": 1, "class_section_id": 1, "registration_date": "2025-07-20", "registration_status": "REGISTERED", "term_registration_id": 3, "programme_term_offering_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (271, NULL, 'TEACHING', 'INSERT', 'course_offering', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "ACTIVE", "course_id": 1, "offering_code": "DEMO-CS101", "course_offering_id": 1, "curriculum_course_id": 1, "registration_capacity": 60, "programme_term_offering_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (272, NULL, 'TEACHING', 'INSERT', 'course_offering', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "ACTIVE", "course_id": 3, "offering_code": "DEMO-CS103", "course_offering_id": 2, "curriculum_course_id": 3, "registration_capacity": 60, "programme_term_offering_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (273, NULL, 'TEACHING', 'INSERT', 'course_offering_section', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"session_type": "LECTURE", "class_batch_id": null, "class_batch_key": 0, "class_section_id": 1, "course_offering_id": 1, "course_offering_section_id": 1, "programme_term_offering_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (276, NULL, 'TEACHING', 'INSERT', 'faculty_course_assignment', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"end_date": "2026-05-31", "start_date": "2025-07-01", "employee_id": 1, "workload_hours": 12.00, "assignment_role": "LAB_INSTRUCTOR", "assignment_status": "ACTIVE", "faculty_assignment_id": 2, "course_offering_section_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (277, NULL, 'REGISTRATION', 'INSERT', 'student_course_registration', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"registration_date": "2025-07-21", "registration_type": "REGULAR", "course_offering_id": 1, "registration_status": "REGISTERED", "term_registration_id": 1, "course_registration_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (278, NULL, 'REGISTRATION', 'INSERT', 'student_course_registration', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"registration_date": "2025-07-21", "registration_type": "REGULAR", "course_offering_id": 2, "registration_status": "REGISTERED", "term_registration_id": 1, "course_registration_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (279, NULL, 'REGISTRATION', 'INSERT', 'student_course_registration', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"registration_date": "2025-07-21", "registration_type": "REGULAR", "course_offering_id": 1, "registration_status": "REGISTERED", "term_registration_id": 2, "course_registration_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (280, NULL, 'REGISTRATION', 'INSERT', 'student_course_registration', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"registration_date": "2025-07-21", "registration_type": "REGULAR", "course_offering_id": 2, "registration_status": "REGISTERED", "term_registration_id": 2, "course_registration_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (281, NULL, 'REGISTRATION', 'INSERT', 'student_course_registration', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"registration_date": "2025-07-21", "registration_type": "REGULAR", "course_offering_id": 1, "registration_status": "REGISTERED", "term_registration_id": 3, "course_registration_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (282, NULL, 'REGISTRATION', 'INSERT', 'student_course_registration', '6', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"registration_date": "2025-07-21", "registration_type": "REGULAR", "course_offering_id": 2, "registration_status": "REGISTERED", "term_registration_id": 3, "course_registration_id": 6}', NULL);
INSERT INTO public.activity_audit VALUES (283, NULL, 'REGISTRATION', 'INSERT', 'course_offering_section_student', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"effective_to": null, "roster_status": "ACTIVE", "effective_from": "2025-07-21", "course_offering_id": 1, "course_registration_id": 1, "course_offering_section_id": 1, "course_offering_section_student_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (284, NULL, 'REGISTRATION', 'INSERT', 'course_offering_section_student', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"effective_to": null, "roster_status": "ACTIVE", "effective_from": "2025-07-21", "course_offering_id": 2, "course_registration_id": 2, "course_offering_section_id": 2, "course_offering_section_student_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (285, NULL, 'REGISTRATION', 'INSERT', 'course_offering_section_student', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"effective_to": null, "roster_status": "ACTIVE", "effective_from": "2025-07-21", "course_offering_id": 1, "course_registration_id": 3, "course_offering_section_id": 1, "course_offering_section_student_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (286, NULL, 'REGISTRATION', 'INSERT', 'course_offering_section_student', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"effective_to": null, "roster_status": "ACTIVE", "effective_from": "2025-07-21", "course_offering_id": 2, "course_registration_id": 4, "course_offering_section_id": 2, "course_offering_section_student_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (287, NULL, 'REGISTRATION', 'INSERT', 'course_offering_section_student', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"effective_to": null, "roster_status": "ACTIVE", "effective_from": "2025-07-21", "course_offering_id": 1, "course_registration_id": 5, "course_offering_section_id": 1, "course_offering_section_student_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (288, NULL, 'REGISTRATION', 'INSERT', 'course_offering_section_student', '6', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"effective_to": null, "roster_status": "ACTIVE", "effective_from": "2025-07-21", "course_offering_id": 2, "course_registration_id": 6, "course_offering_section_id": 2, "course_offering_section_student_id": 6}', NULL);
INSERT INTO public.activity_audit VALUES (289, NULL, 'ATTENDANCE', 'INSERT', 'class_session', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"room_id": 1, "end_time": "10:00:00", "created_at": "2026-12-18T13:30:31.683619+00:00", "start_time": "09:00:00", "class_number": 2, "session_date": "2025-08-06", "session_type": "LECTURE", "planned_topic": "Control flow and functions", "topic_covered": "Control flow and functions", "session_status": "CONDUCTED", "class_session_id": 1, "timetable_session_id": null, "faculty_assignment_id": 1, "course_offering_section_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (290, NULL, 'ATTENDANCE', 'INSERT', 'class_session', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"room_id": 1, "end_time": "10:00:00", "created_at": "2026-12-18T13:30:31.683619+00:00", "start_time": "09:00:00", "class_number": 1, "session_date": "2025-08-04", "session_type": "LECTURE", "planned_topic": "Introduction to programming", "topic_covered": "Introduction to programming", "session_status": "CONDUCTED", "class_session_id": 2, "timetable_session_id": null, "faculty_assignment_id": 1, "course_offering_section_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (291, NULL, 'ATTENDANCE', 'INSERT', 'class_session', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"room_id": 1, "end_time": "15:45:00", "created_at": "2026-12-18T13:30:31.683619+00:00", "start_time": "14:45:00", "class_number": 1, "session_date": "2025-08-08", "session_type": "PRACTICAL", "planned_topic": "Programming laboratory 1", "topic_covered": "Programming laboratory 1", "session_status": "CONDUCTED", "class_session_id": 3, "timetable_session_id": null, "faculty_assignment_id": 2, "course_offering_section_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (292, NULL, 'ASSESSMENT', 'INSERT', 'assessment_component', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_mandatory": true, "maximum_marks": 70.00, "component_code": "END", "component_name": "End Semester Examination", "component_type": "OTHER", "weightage_percent": 60.00, "course_offering_id": 1, "assessment_component_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (293, NULL, 'ASSESSMENT', 'INSERT', 'assessment_component', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_mandatory": true, "maximum_marks": 30.00, "component_code": "IA1", "component_name": "Internal Assessment 1", "component_type": "INTERNAL_TEST", "weightage_percent": 40.00, "course_offering_id": 1, "assessment_component_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (294, NULL, 'ASSESSMENT', 'INSERT', 'assessment_component', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_mandatory": true, "maximum_marks": 70.00, "component_code": "END", "component_name": "End Semester Examination", "component_type": "OTHER", "weightage_percent": 60.00, "course_offering_id": 2, "assessment_component_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (295, NULL, 'ASSESSMENT', 'INSERT', 'assessment_component', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_mandatory": true, "maximum_marks": 30.00, "component_code": "IA1", "component_name": "Internal Assessment 1", "component_type": "INTERNAL_TEST", "weightage_percent": 40.00, "course_offering_id": 2, "assessment_component_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (381, NULL, 'FEEDBACK', 'INSERT', 'feedback_question', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "question_text": "How would you rate the support you received from the faculty?", "response_type": "RATING", "feedback_category_id": 3, "feedback_question_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (296, NULL, 'ASSESSMENT', 'INSERT', 'assessment_event', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "CONDUCTED", "details": "Laboratory end semester examination.", "end_time": "12:00:00", "start_time": "09:00:00", "event_title": "End Semester Examination", "event_number": 1, "maximum_marks": 70.00, "assessment_date": "2025-11-07", "course_offering_id": 2, "assessment_event_id": 1, "reduced_maximum_marks": null, "assessment_component_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (297, NULL, 'ASSESSMENT', 'INSERT', 'assessment_event', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "CONDUCTED", "details": "Laboratory internal assessment.", "end_time": "11:15:00", "start_time": "10:15:00", "event_title": "Internal Assessment 1", "event_number": 1, "maximum_marks": 30.00, "assessment_date": "2025-09-12", "course_offering_id": 2, "assessment_event_id": 2, "reduced_maximum_marks": null, "assessment_component_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (298, NULL, 'ASSESSMENT', 'INSERT', 'assessment_event', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "CONDUCTED", "details": "End semester examination paper.", "end_time": "12:00:00", "start_time": "09:00:00", "event_title": "End Semester Examination", "event_number": 1, "maximum_marks": 70.00, "assessment_date": "2025-11-05", "course_offering_id": 1, "assessment_event_id": 3, "reduced_maximum_marks": null, "assessment_component_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (299, NULL, 'ASSESSMENT', 'INSERT', 'assessment_event', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "CONDUCTED", "details": "First internal assessment of the odd semester.", "end_time": "11:15:00", "start_time": "10:15:00", "event_title": "Internal Assessment 1", "event_number": 1, "maximum_marks": 30.00, "assessment_date": "2025-09-10", "course_offering_id": 1, "assessment_event_id": 4, "reduced_maximum_marks": null, "assessment_component_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (300, NULL, 'ASSESSMENT', 'INSERT', 'student_assessment_mark', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": null, "evaluated_at": "2025-11-07T18:00:00+00:00", "reduced_marks": null, "marks_obtained": 60.00, "attendance_status": "PRESENT", "course_offering_id": 2, "assessment_event_id": 1, "course_registration_id": 4, "student_assessment_mark_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (301, NULL, 'ASSESSMENT', 'INSERT', 'student_assessment_mark', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": null, "evaluated_at": "2025-11-07T18:00:00+00:00", "reduced_marks": null, "marks_obtained": 58.00, "attendance_status": "PRESENT", "course_offering_id": 2, "assessment_event_id": 1, "course_registration_id": 2, "student_assessment_mark_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (302, NULL, 'ASSESSMENT', 'INSERT', 'student_assessment_mark', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": null, "evaluated_at": "2025-11-07T18:00:00+00:00", "reduced_marks": null, "marks_obtained": 50.00, "attendance_status": "PRESENT", "course_offering_id": 2, "assessment_event_id": 1, "course_registration_id": 6, "student_assessment_mark_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (303, NULL, 'ASSESSMENT', 'INSERT', 'student_assessment_mark', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": null, "evaluated_at": "2025-09-12T18:00:00+00:00", "reduced_marks": null, "marks_obtained": 24.00, "attendance_status": "PRESENT", "course_offering_id": 2, "assessment_event_id": 2, "course_registration_id": 4, "student_assessment_mark_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (304, NULL, 'ASSESSMENT', 'INSERT', 'student_assessment_mark', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": null, "evaluated_at": "2025-09-12T18:00:00+00:00", "reduced_marks": null, "marks_obtained": 22.00, "attendance_status": "PRESENT", "course_offering_id": 2, "assessment_event_id": 2, "course_registration_id": 2, "student_assessment_mark_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (305, NULL, 'ASSESSMENT', 'INSERT', 'student_assessment_mark', '6', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Absent for the internal assessment.", "evaluated_at": "2025-09-12T18:00:00+00:00", "reduced_marks": null, "marks_obtained": null, "attendance_status": "ABSENT", "course_offering_id": 2, "assessment_event_id": 2, "course_registration_id": 6, "student_assessment_mark_id": 6}', NULL);
INSERT INTO public.activity_audit VALUES (306, NULL, 'ASSESSMENT', 'INSERT', 'student_assessment_mark', '7', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": null, "evaluated_at": "2025-11-05T18:00:00+00:00", "reduced_marks": null, "marks_obtained": 64.00, "attendance_status": "PRESENT", "course_offering_id": 1, "assessment_event_id": 3, "course_registration_id": 3, "student_assessment_mark_id": 7}', NULL);
INSERT INTO public.activity_audit VALUES (307, NULL, 'ASSESSMENT', 'INSERT', 'student_assessment_mark', '8', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": null, "evaluated_at": "2025-11-05T18:00:00+00:00", "reduced_marks": null, "marks_obtained": 55.00, "attendance_status": "PRESENT", "course_offering_id": 1, "assessment_event_id": 3, "course_registration_id": 1, "student_assessment_mark_id": 8}', NULL);
INSERT INTO public.activity_audit VALUES (308, NULL, 'ASSESSMENT', 'INSERT', 'student_assessment_mark', '9', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": null, "evaluated_at": "2025-11-05T18:00:00+00:00", "reduced_marks": null, "marks_obtained": 48.00, "attendance_status": "PRESENT", "course_offering_id": 1, "assessment_event_id": 3, "course_registration_id": 5, "student_assessment_mark_id": 9}', NULL);
INSERT INTO public.activity_audit VALUES (309, NULL, 'ASSESSMENT', 'INSERT', 'student_assessment_mark', '10', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": null, "evaluated_at": "2025-09-10T18:00:00+00:00", "reduced_marks": null, "marks_obtained": 26.00, "attendance_status": "PRESENT", "course_offering_id": 1, "assessment_event_id": 4, "course_registration_id": 3, "student_assessment_mark_id": 10}', NULL);
INSERT INTO public.activity_audit VALUES (310, NULL, 'ASSESSMENT', 'INSERT', 'student_assessment_mark', '11', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": null, "evaluated_at": "2025-09-10T18:00:00+00:00", "reduced_marks": null, "marks_obtained": 21.00, "attendance_status": "PRESENT", "course_offering_id": 1, "assessment_event_id": 4, "course_registration_id": 1, "student_assessment_mark_id": 11}', NULL);
INSERT INTO public.activity_audit VALUES (311, NULL, 'ASSESSMENT', 'INSERT', 'student_assessment_mark', '12', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": null, "evaluated_at": "2025-09-10T18:00:00+00:00", "reduced_marks": null, "marks_obtained": 18.00, "attendance_status": "PRESENT", "course_offering_id": 1, "assessment_event_id": 4, "course_registration_id": 5, "student_assessment_mark_id": 12}', NULL);
INSERT INTO public.activity_audit VALUES (312, NULL, 'ASSESSMENT', 'UPDATE', 'assessment_event', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, '{"status": "CONDUCTED"}', '{"status": "PUBLISHED"}', NULL);
INSERT INTO public.activity_audit VALUES (313, NULL, 'ASSESSMENT', 'UPDATE', 'assessment_event', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, '{"status": "CONDUCTED"}', '{"status": "PUBLISHED"}', NULL);
INSERT INTO public.activity_audit VALUES (314, NULL, 'ASSESSMENT', 'UPDATE', 'assessment_event', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, '{"status": "CONDUCTED"}', '{"status": "PUBLISHED"}', NULL);
INSERT INTO public.activity_audit VALUES (315, NULL, 'ASSESSMENT', 'UPDATE', 'assessment_event', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, '{"status": "CONDUCTED"}', '{"status": "PUBLISHED"}', NULL);
INSERT INTO public.activity_audit VALUES (316, NULL, 'RESULT', 'INSERT', 'student_course_result', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": null, "grade_point": 7.00, "result_date": "2025-11-20", "total_marks": 66.00, "grade_letter": "B+", "result_status": "PASS", "attempt_number": 1, "credits_earned": 4.0, "external_marks": 48.00, "internal_marks": 18.00, "course_registration_id": 5, "student_course_result_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (382, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 2.00, "is_active": true, "choice_text": "Poor", "display_order": 4, "feedback_choice_id": 1, "feedback_question_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (317, NULL, 'RESULT', 'INSERT', 'student_course_result', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": null, "grade_point": 8.00, "result_date": "2025-11-20", "total_marks": 76.00, "grade_letter": "A", "result_status": "PASS", "attempt_number": 1, "credits_earned": 4.0, "external_marks": 55.00, "internal_marks": 21.00, "course_registration_id": 1, "student_course_result_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (318, NULL, 'RESULT', 'INSERT', 'student_course_result', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": null, "grade_point": 10.00, "result_date": "2025-11-20", "total_marks": 90.00, "grade_letter": "O", "result_status": "PASS", "attempt_number": 1, "credits_earned": 4.0, "external_marks": 64.00, "internal_marks": 26.00, "course_registration_id": 3, "student_course_result_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (319, NULL, 'RESULT', 'INSERT', 'student_course_result', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Absent for the internal assessment.", "grade_point": 6.00, "result_date": "2025-11-20", "total_marks": 50.00, "grade_letter": "B", "result_status": "PASS", "attempt_number": 1, "credits_earned": 2.0, "external_marks": 50.00, "internal_marks": 0.00, "course_registration_id": 6, "student_course_result_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (320, NULL, 'RESULT', 'INSERT', 'student_course_result', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": null, "grade_point": 9.00, "result_date": "2025-11-20", "total_marks": 80.00, "grade_letter": "A+", "result_status": "PASS", "attempt_number": 1, "credits_earned": 2.0, "external_marks": 58.00, "internal_marks": 22.00, "course_registration_id": 2, "student_course_result_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (321, NULL, 'RESULT', 'INSERT', 'student_course_result', '6', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": null, "grade_point": 9.00, "result_date": "2025-11-20", "total_marks": 84.00, "grade_letter": "A+", "result_status": "PASS", "attempt_number": 1, "credits_earned": 2.0, "external_marks": 60.00, "internal_marks": 24.00, "course_registration_id": 4, "student_course_result_id": 6}', NULL);
INSERT INTO public.activity_audit VALUES (322, NULL, 'RESULT', 'INSERT', 'student_term_result', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"cgpa": 8.33, "sgpa": 8.33, "published_at": null, "result_status": "PASS", "credits_earned": 6.0, "credits_registered": 6.0, "term_registration_id": 1, "student_term_result_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (323, NULL, 'RESULT', 'INSERT', 'student_term_result', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"cgpa": 9.67, "sgpa": 9.67, "published_at": null, "result_status": "PASS", "credits_earned": 6.0, "credits_registered": 6.0, "term_registration_id": 2, "student_term_result_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (324, NULL, 'RESULT', 'INSERT', 'student_term_result', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"cgpa": 6.67, "sgpa": 6.67, "published_at": null, "result_status": "PASS", "credits_earned": 6.0, "credits_registered": 6.0, "term_registration_id": 3, "student_term_result_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (325, NULL, 'RESULT', 'UPDATE', 'student_term_result', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, '{"published_at": null}', '{"published_at": "2025-11-22T10:00:00+00:00"}', NULL);
INSERT INTO public.activity_audit VALUES (326, NULL, 'RESULT', 'UPDATE', 'student_term_result', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, '{"published_at": null}', '{"published_at": "2025-11-22T10:00:00+00:00"}', NULL);
INSERT INTO public.activity_audit VALUES (327, NULL, 'RESULT', 'UPDATE', 'student_term_result', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, '{"published_at": null}', '{"published_at": "2025-11-22T10:00:00+00:00"}', NULL);
INSERT INTO public.activity_audit VALUES (328, NULL, 'COMMUNICATION', 'INSERT', 'announcement_type', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "type_code": "DEMO-GENERAL", "type_name": "Demo General", "announcement_type_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (329, NULL, 'COMMUNICATION', 'INSERT', 'announcement_type', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "type_code": "DEMO-ACADEMIC", "type_name": "Demo Academic", "announcement_type_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (330, NULL, 'COMMUNICATION', 'INSERT', 'announcement_type', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "type_code": "DEMO-EXAM", "type_name": "Demo Examination", "announcement_type_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (331, NULL, 'COMMUNICATION', 'INSERT', 'announcement', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"title": "Mid semester study leave", "created_at": "2026-12-18T13:30:31.683619+00:00", "publish_to": "2025-10-08T09:00:00+00:00", "description": "The mid semester study leave runs from 2025-10-01 to 2025-10-07.", "publish_from": "2025-09-25T09:00:00+00:00", "audience_type": "STUDENTS", "department_id": 1, "announcement_id": 1, "approval_status": "APPROVED", "announcement_type_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (332, NULL, 'COMMUNICATION', 'INSERT', 'announcement', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"title": "Demo University orientation", "created_at": "2026-12-18T13:30:31.683619+00:00", "publish_to": null, "description": "The orientation for the odd semester starts on 2025-08-04 in the academic block.", "publish_from": "2025-08-01T09:00:00+00:00", "audience_type": "ALL", "department_id": null, "announcement_id": 2, "approval_status": "APPROVED", "announcement_type_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (333, NULL, 'STAFF_PROFILE', 'INSERT', 'staff_activity', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Awaiting verification and approval.", "end_date": "2025-09-30", "outcomes": "Manuscript prepared and submitted to a peer reviewed journal.", "campus_id": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "start_date": "2025-07-14", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "description": "Research record for the journal article on the laboratory attendance of the first year.", "employee_id": 2, "verified_at": null, "department_id": 1, "activity_title": "Attendance analytics of the first year programming laboratory", "institution_id": 1, "deletion_reason": null, "academic_year_id": 1, "activity_type_id": 1, "approval_remarks": null, "rejection_reason": null, "staff_activity_id": 1, "approval_status_id": 1, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "verified_by_user_id": null, "primary_role_type_id": 1, "verification_remarks": null, "participation_level_id": 1, "verification_status_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (350, NULL, 'GRIEVANCE', 'INSERT', 'grievance', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "UNDER_REVIEW", "subject": "The hostel water supply is out of order", "priority": "NORMAL", "resolution": null, "student_id": 1, "description": "There has been no water in the hostel block since the second week of September.", "resolved_at": null, "grievance_id": 1, "submitted_at": "2025-09-10T08:40:00+00:00", "department_id": 1, "grievance_number": "DEMO-GRV-002", "grievance_category_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (351, NULL, 'GRIEVANCE', 'INSERT', 'grievance', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "CLOSED", "subject": "The laboratory slot clashes with the theory class", "priority": "HIGH", "resolution": "The laboratory was moved to the fifth slot of the afternoon.", "student_id": 2, "description": "The programming laboratory is scheduled at the same time as the theory class, so the practical cannot be attended.", "resolved_at": "2025-09-12T11:00:00+00:00", "grievance_id": 2, "submitted_at": "2025-09-05T09:15:00+00:00", "department_id": 1, "grievance_number": "DEMO-GRV-001", "grievance_category_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (334, NULL, 'STUDENT', 'INSERT', 'student_activity', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"city": "Haveri", "remarks": "Awaiting verification and approval.", "end_date": "2025-09-28", "outcomes": "Won the 100 metres race.", "state_id": null, "campus_id": 1, "team_name": "Demo Athletics Team", "award_name": "Winner of the 100 metres race", "country_id": null, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "event_name": "Demo Inter-college Athletics Meet", "start_date": "2025-09-27", "student_id": 2, "updated_at": "2026-12-18T13:30:31.683619+00:00", "venue_name": "Demo Sports Ground", "approved_at": null, "description": "Represented the department in the inter-college athletics meet.", "verified_at": null, "activity_url": null, "programme_id": 1, "award_details": null, "currency_code": "INR", "department_id": 1, "event_mode_id": 2, "position_rank": 1, "activity_title": "Inter-college athletics meet", "institution_id": 1, "organizer_name": null, "deletion_reason": null, "academic_year_id": 1, "achievement_type": "WINNER", "approval_remarks": null, "rejection_reason": null, "cash_prize_amount": null, "approval_status_id": 1, "certificate_number": "DEMO-CERT-S001", "created_by_user_id": null, "deleted_by_user_id": null, "participation_role": "Captain", "updated_by_user_id": null, "approved_by_user_id": null, "student_activity_id": 1, "verified_by_user_id": null, "verification_remarks": null, "participation_level_id": 1, "verification_status_id": 2, "external_organization_id": null, "student_activity_type_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (335, NULL, 'STUDENT', 'INSERT', 'student_activity', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"city": "Haveri", "remarks": "Awaiting verification and approval.", "end_date": "2025-09-13", "outcomes": "Built a working prototype of the attendance analytics dashboard.", "state_id": null, "campus_id": 1, "team_name": "CodeCraft", "award_name": null, "country_id": null, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "event_name": "Smart India Hackathon 2025", "start_date": "2025-09-12", "student_id": 1, "updated_at": "2026-12-18T13:30:31.683619+00:00", "venue_name": "Demo Innovation Centre", "approved_at": null, "description": "Participated in the Smart India Hackathon as a member of the CodeCraft team.", "verified_at": null, "activity_url": null, "programme_id": 1, "award_details": null, "currency_code": "INR", "department_id": 1, "event_mode_id": 2, "position_rank": null, "activity_title": "Smart India Hackathon", "institution_id": 1, "organizer_name": null, "deletion_reason": null, "academic_year_id": 1, "achievement_type": "PARTICIPATION", "approval_remarks": null, "rejection_reason": null, "cash_prize_amount": null, "approval_status_id": 1, "certificate_number": null, "created_by_user_id": null, "deleted_by_user_id": null, "participation_role": "Developer", "updated_by_user_id": null, "approved_by_user_id": null, "student_activity_id": 2, "verified_by_user_id": null, "verification_remarks": null, "participation_level_id": 1, "verification_status_id": 2, "external_organization_id": null, "student_activity_type_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (336, NULL, 'TIMETABLE', 'INSERT', 'timetable_session', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"room_id": 1, "day_of_week": 4, "effective_to": "2026-05-31", "time_slot_id": 2, "effective_from": "2025-07-01", "timetable_session_id": 1, "faculty_assignment_id": 1, "course_offering_section_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (337, NULL, 'TIMETABLE', 'INSERT', 'timetable_session', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"room_id": 1, "day_of_week": 2, "effective_to": "2026-05-31", "time_slot_id": 2, "effective_from": "2025-07-01", "timetable_session_id": 2, "faculty_assignment_id": 1, "course_offering_section_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (338, NULL, 'TIMETABLE', 'INSERT', 'timetable_session', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"room_id": 1, "day_of_week": 5, "effective_to": "2026-05-31", "time_slot_id": 1, "effective_from": "2025-07-01", "timetable_session_id": 3, "faculty_assignment_id": 1, "course_offering_section_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (339, NULL, 'TIMETABLE', 'INSERT', 'timetable_session', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"room_id": 1, "day_of_week": 3, "effective_to": "2026-05-31", "time_slot_id": 1, "effective_from": "2025-07-01", "timetable_session_id": 4, "faculty_assignment_id": 1, "course_offering_section_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (340, NULL, 'TIMETABLE', 'INSERT', 'timetable_session', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"room_id": 1, "day_of_week": 1, "effective_to": "2026-05-31", "time_slot_id": 1, "effective_from": "2025-07-01", "timetable_session_id": 5, "faculty_assignment_id": 1, "course_offering_section_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (341, NULL, 'TIMETABLE', 'INSERT', 'timetable_session', '6', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"room_id": 1, "day_of_week": 5, "effective_to": "2026-05-31", "time_slot_id": 5, "effective_from": "2025-07-01", "timetable_session_id": 6, "faculty_assignment_id": 2, "course_offering_section_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (342, NULL, 'TIMETABLE', 'INSERT', 'timetable_session', '7', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"room_id": 1, "day_of_week": 4, "effective_to": "2026-05-31", "time_slot_id": 5, "effective_from": "2025-07-01", "timetable_session_id": 7, "faculty_assignment_id": 2, "course_offering_section_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (343, NULL, 'TIMETABLE', 'INSERT', 'timetable_session', '8', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"room_id": 1, "day_of_week": 3, "effective_to": "2026-05-31", "time_slot_id": 5, "effective_from": "2025-07-01", "timetable_session_id": 8, "faculty_assignment_id": 2, "course_offering_section_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (344, NULL, 'TIMETABLE', 'INSERT', 'timetable_session', '9', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"room_id": 1, "day_of_week": 2, "effective_to": "2026-05-31", "time_slot_id": 5, "effective_from": "2025-07-01", "timetable_session_id": 9, "faculty_assignment_id": 2, "course_offering_section_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (345, NULL, 'TIMETABLE', 'INSERT', 'timetable_session', '10', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"room_id": 1, "day_of_week": 1, "effective_to": "2026-05-31", "time_slot_id": 5, "effective_from": "2025-07-01", "timetable_session_id": 10, "faculty_assignment_id": 2, "course_offering_section_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (346, NULL, 'GRIEVANCE', 'INSERT', 'grievance_category', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "category_code": "DEMO-ACADEMIC", "category_name": "Demo Academic", "grievance_category_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (347, NULL, 'GRIEVANCE', 'INSERT', 'grievance_category', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "category_code": "DEMO-HOSTEL", "category_name": "Demo Hostel and Facilities", "grievance_category_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (348, NULL, 'GRIEVANCE', 'INSERT', 'grievance_category', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "category_code": "DEMO-FEES", "category_name": "Demo Fees and Payments", "grievance_category_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (349, NULL, 'GRIEVANCE', 'INSERT', 'grievance_category', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "category_code": "DEMO-EXAM", "category_name": "Demo Examinations", "grievance_category_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (383, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 3.00, "is_active": true, "choice_text": "Average", "display_order": 3, "feedback_choice_id": 2, "feedback_question_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (352, NULL, 'GRIEVANCE', 'INSERT', 'grievance', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "SUBMITTED", "subject": "The laboratory fee was charged twice", "priority": "URGENT", "resolution": null, "student_id": 3, "description": "The laboratory fee appears on two different fee assessments for the same semester.", "resolved_at": null, "grievance_id": 3, "submitted_at": "2025-09-15T14:05:00+00:00", "department_id": 1, "grievance_number": "DEMO-GRV-003", "grievance_category_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (353, NULL, 'MENTORING', 'INSERT', 'mentor_assignment', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"end_date": null, "start_date": "2025-07-01", "student_id": 2, "employee_id": 2, "assignment_status": "ACTIVE", "mentor_assignment_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (354, NULL, 'MENTORING', 'INSERT', 'mentor_assignment', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"end_date": null, "start_date": "2025-07-01", "student_id": 3, "employee_id": 2, "assignment_status": "ACTIVE", "mentor_assignment_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (355, NULL, 'MENTORING', 'INSERT', 'mentor_assignment', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"end_date": null, "start_date": "2025-07-01", "student_id": 1, "employee_id": 1, "assignment_status": "ACTIVE", "mentor_assignment_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (356, NULL, 'DOCUMENT', 'INSERT', 'file_object', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"mime_type": "application/pdf", "deleted_at": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "storage_key": "DEMO/employee/DEMO-E001/pan/pan-card.pdf", "storage_url": null, "uploaded_at": "2025-09-02T09:00:00+00:00", "is_encrypted": false, "file_extension": "pdf", "file_object_id": 1, "checksum_sha256": "3d3f73b71b23cb3d62499bcb2114ddcaae5d35020dbb907b57ad5983b3ac90ed", "file_size_bytes": 45056, "storage_provider": "supabase-storage", "stored_file_name": "pan-card.pdf", "virus_scanned_at": "2025-09-02T09:00:00+00:00", "virus_scan_status": "CLEAN", "original_file_name": "pan-card.pdf", "uploaded_by_user_id": null, "confidentiality_level": "HIGHLY_RESTRICTED", "encryption_key_reference": null}', NULL);
INSERT INTO public.activity_audit VALUES (357, NULL, 'DOCUMENT', 'INSERT', 'file_object', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"mime_type": "application/pdf", "deleted_at": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "storage_key": "DEMO/student/DEMO-S003/migration-certificate.pdf", "storage_url": null, "uploaded_at": "2025-08-14T10:15:00+00:00", "is_encrypted": false, "file_extension": "pdf", "file_object_id": 2, "checksum_sha256": "7442ec115f77c6248beabbc12f678b93535ca725f4a44006b40338839a0d9c4d", "file_size_bytes": 98304, "storage_provider": "supabase-storage", "stored_file_name": "migration-certificate.pdf", "virus_scanned_at": "2025-08-14T10:15:00+00:00", "virus_scan_status": "CLEAN", "original_file_name": "migration-certificate.pdf", "uploaded_by_user_id": null, "confidentiality_level": "INTERNAL", "encryption_key_reference": null}', NULL);
INSERT INTO public.activity_audit VALUES (358, NULL, 'DOCUMENT', 'INSERT', 'file_object', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"mime_type": "application/pdf", "deleted_at": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "storage_key": "DEMO/employee/DEMO-E001/qualification/phd-award-certificate.pdf", "storage_url": null, "uploaded_at": "2025-09-01T09:00:00+00:00", "is_encrypted": false, "file_extension": "pdf", "file_object_id": 3, "checksum_sha256": "729224069944ef7c51a4d8a25a23e15cd137525e3f1cdda1969deeacc0f53ee6", "file_size_bytes": 245760, "storage_provider": "supabase-storage", "stored_file_name": "phd-award-certificate.pdf", "virus_scanned_at": "2025-09-01T09:00:00+00:00", "virus_scan_status": "CLEAN", "original_file_name": "phd-award-certificate.pdf", "uploaded_by_user_id": null, "confidentiality_level": "CONFIDENTIAL", "encryption_key_reference": null}', NULL);
INSERT INTO public.activity_audit VALUES (359, NULL, 'DOCUMENT', 'INSERT', 'file_object', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"mime_type": "application/pdf", "deleted_at": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "storage_key": "DEMO/employee/DEMO-E001/aadhaar/e-aadhaar.pdf", "storage_url": null, "uploaded_at": "2025-09-02T09:05:00+00:00", "is_encrypted": false, "file_extension": "pdf", "file_object_id": 4, "checksum_sha256": "ca8c07baeca27678544329c151343f84917737881384db4d1427dd82bad4871c", "file_size_bytes": 61440, "storage_provider": "supabase-storage", "stored_file_name": "e-aadhaar.pdf", "virus_scanned_at": "2025-09-02T09:05:00+00:00", "virus_scan_status": "CLEAN", "original_file_name": "e-aadhaar.pdf", "uploaded_by_user_id": null, "confidentiality_level": "HIGHLY_RESTRICTED", "encryption_key_reference": null}', NULL);
INSERT INTO public.activity_audit VALUES (360, NULL, 'DOCUMENT', 'INSERT', 'file_object', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"mime_type": "application/pdf", "deleted_at": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "storage_key": "DEMO/employee/DEMO-E002/qualification/masters-degree-certificate.pdf", "storage_url": null, "uploaded_at": "2025-09-01T09:05:00+00:00", "is_encrypted": false, "file_extension": "pdf", "file_object_id": 5, "checksum_sha256": "2013281572f6d97412031543ce469af049784601faecf5b59880656d357152f1", "file_size_bytes": 204800, "storage_provider": "supabase-storage", "stored_file_name": "masters-degree-certificate.pdf", "virus_scanned_at": "2025-09-01T09:05:00+00:00", "virus_scan_status": "CLEAN", "original_file_name": "masters-degree-certificate.pdf", "uploaded_by_user_id": null, "confidentiality_level": "CONFIDENTIAL", "encryption_key_reference": null}', NULL);
INSERT INTO public.activity_audit VALUES (361, NULL, 'DOCUMENT', 'INSERT', 'file_object', '6', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"mime_type": "application/pdf", "deleted_at": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "storage_key": "DEMO/employee/DEMO-E001/general/appointment-letter.pdf", "storage_url": null, "uploaded_at": "2025-09-01T09:15:00+00:00", "is_encrypted": false, "file_extension": "pdf", "file_object_id": 6, "checksum_sha256": "2ace404bfc0ccaa5f6764a2aba7e0bd4ae066ddbdc196ed5303f279215ade4c2", "file_size_bytes": 53248, "storage_provider": "supabase-storage", "stored_file_name": "appointment-letter.pdf", "virus_scanned_at": "2025-09-01T09:15:00+00:00", "virus_scan_status": "CLEAN", "original_file_name": "appointment-letter.pdf", "uploaded_by_user_id": null, "confidentiality_level": "CONFIDENTIAL", "encryption_key_reference": null}', NULL);
INSERT INTO public.activity_audit VALUES (362, NULL, 'DOCUMENT', 'INSERT', 'file_object', '7', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"mime_type": "application/pdf", "deleted_at": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "storage_key": "DEMO/student/DEMO-S001/marks-card-sem1.pdf", "storage_url": null, "uploaded_at": "2025-08-10T09:00:00+00:00", "is_encrypted": false, "file_extension": "pdf", "file_object_id": 7, "checksum_sha256": "d96bf84faab25084685228fb1caafbc0d30e72ffec0d4fa5be5edd54645d12ff", "file_size_bytes": 184320, "storage_provider": "supabase-storage", "stored_file_name": "marks-card-sem1.pdf", "virus_scanned_at": "2025-08-10T09:00:00+00:00", "virus_scan_status": "CLEAN", "original_file_name": "marks-card-sem1.pdf", "uploaded_by_user_id": null, "confidentiality_level": "INTERNAL", "encryption_key_reference": null}', NULL);
INSERT INTO public.activity_audit VALUES (363, NULL, 'DOCUMENT', 'INSERT', 'file_object', '8', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"mime_type": "application/pdf", "deleted_at": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "storage_key": "DEMO/employee/DEMO-E002/general/staff-identity-card.pdf", "storage_url": null, "uploaded_at": "2025-09-01T09:20:00+00:00", "is_encrypted": false, "file_extension": "pdf", "file_object_id": 8, "checksum_sha256": "d21d1198d67740f2d0b9002c6a916385e1d4cd6520636ec0e0a7d1b52667b285", "file_size_bytes": 30720, "storage_provider": "supabase-storage", "stored_file_name": "staff-identity-card.pdf", "virus_scanned_at": "2025-09-01T09:20:00+00:00", "virus_scan_status": "CLEAN", "original_file_name": "staff-identity-card.pdf", "uploaded_by_user_id": null, "confidentiality_level": "INTERNAL", "encryption_key_reference": null}', NULL);
INSERT INTO public.activity_audit VALUES (364, NULL, 'DOCUMENT', 'INSERT', 'file_object', '9', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"mime_type": "application/pdf", "deleted_at": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "storage_key": "DEMO/student/DEMO-S002/consolidated-marks-sem1.pdf", "storage_url": null, "uploaded_at": "2025-08-12T09:30:00+00:00", "is_encrypted": false, "file_extension": "pdf", "file_object_id": 9, "checksum_sha256": "5a8d16b98f68f4d22c36ec82f8fe5169c8ea2450a127588b8c3e67caeadf8a4e", "file_size_bytes": 156800, "storage_provider": "supabase-storage", "stored_file_name": "consolidated-marks-sem1.pdf", "virus_scanned_at": "2025-08-12T09:30:00+00:00", "virus_scan_status": "CLEAN", "original_file_name": "consolidated-marks-sem1.pdf", "uploaded_by_user_id": null, "confidentiality_level": "INTERNAL", "encryption_key_reference": null}', NULL);
INSERT INTO public.activity_audit VALUES (365, NULL, 'DOCUMENT', 'INSERT', 'file_object', '10', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"mime_type": "application/pdf", "deleted_at": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "storage_key": "DEMO/employee/DEMO-E002/bank/bank-confirmation.pdf", "storage_url": null, "uploaded_at": "2025-09-02T09:10:00+00:00", "is_encrypted": false, "file_extension": "pdf", "file_object_id": 10, "checksum_sha256": "6f6d50be5040b199c074529e3c7174052d642285ab00d8c82abef1b090c39636", "file_size_bytes": 36864, "storage_provider": "supabase-storage", "stored_file_name": "bank-confirmation.pdf", "virus_scanned_at": "2025-09-02T09:10:00+00:00", "virus_scan_status": "CLEAN", "original_file_name": "bank-confirmation.pdf", "uploaded_by_user_id": null, "confidentiality_level": "HIGHLY_RESTRICTED", "encryption_key_reference": null}', NULL);
INSERT INTO public.activity_audit VALUES (366, NULL, 'DOCUMENT', 'INSERT', 'file_object', '11', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"mime_type": "application/pdf", "deleted_at": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "storage_key": "DEMO/employee/DEMO-E001/experience/relieving-letter.pdf", "storage_url": null, "uploaded_at": "2025-09-01T09:10:00+00:00", "is_encrypted": false, "file_extension": "pdf", "file_object_id": 11, "checksum_sha256": "595423f7e88720156b02542022b36918f359100890fc0bf9162136f15be46e90", "file_size_bytes": 40960, "storage_provider": "supabase-storage", "stored_file_name": "relieving-letter.pdf", "virus_scanned_at": "2025-09-01T09:10:00+00:00", "virus_scan_status": "CLEAN", "original_file_name": "relieving-letter.pdf", "uploaded_by_user_id": null, "confidentiality_level": "CONFIDENTIAL", "encryption_key_reference": null}', NULL);
INSERT INTO public.activity_audit VALUES (367, NULL, 'DOCUMENT', 'INSERT', 'file_object', '12', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"mime_type": "application/pdf", "deleted_at": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "storage_key": "DEMO/certificate/DEMO-CERT-REQ-003-bonafide.pdf", "storage_url": null, "uploaded_at": "2025-09-10T12:05:00+00:00", "is_encrypted": false, "file_extension": "pdf", "file_object_id": 12, "checksum_sha256": "f4493f51bb6d47b4b9f5f6dc75032a5d44f97c17acad092089bc8a8f2e061d6e", "file_size_bytes": 65536, "storage_provider": "supabase-storage", "stored_file_name": "bonafide-certificate.pdf", "virus_scanned_at": "2025-09-10T12:05:00+00:00", "virus_scan_status": "CLEAN", "original_file_name": "bonafide-certificate.pdf", "uploaded_by_user_id": null, "confidentiality_level": "CONFIDENTIAL", "encryption_key_reference": null}', NULL);
INSERT INTO public.activity_audit VALUES (368, NULL, 'DOCUMENT', 'INSERT', 'student_document', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Verified against the examination cell record.", "issue_date": "2025-08-10", "student_id": 2, "expiry_date": null, "verified_at": "2025-08-12T10:00:00+00:00", "file_object_id": 7, "document_number": "DEMO-S001-MC-2025", "document_type_id": 1, "student_document_id": 1, "verification_status": "VERIFIED"}', NULL);
INSERT INTO public.activity_audit VALUES (369, NULL, 'DOCUMENT', 'INSERT', 'student_document', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Verified against the examination cell record.", "issue_date": "2025-08-12", "student_id": 1, "expiry_date": null, "verified_at": "2025-08-14T11:00:00+00:00", "file_object_id": 9, "document_number": "DEMO-S002-CMC-2025", "document_type_id": 5, "student_document_id": 2, "verification_status": "VERIFIED"}', NULL);
INSERT INTO public.activity_audit VALUES (370, NULL, 'DOCUMENT', 'INSERT', 'student_document', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Verified against the admission record.", "issue_date": "2025-08-14", "student_id": 3, "expiry_date": null, "verified_at": "2025-08-16T09:30:00+00:00", "file_object_id": 2, "document_number": "DEMO-S003-MIG-2025", "document_type_id": 7, "student_document_id": 3, "verification_status": "VERIFIED"}', NULL);
INSERT INTO public.activity_audit VALUES (371, NULL, 'DOCUMENT', 'INSERT', 'certificate_request', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"purpose": "Applied for a no dues certificate for the transfer application.", "issued_at": "2025-09-10T12:00:00+00:00", "student_id": 3, "requested_at": "2025-09-06T09:45:00+00:00", "file_object_id": 12, "request_number": "DEMO-CERT-REQ-003", "request_status": "ISSUED", "certificate_number": "DEMO-CERT-2025-0003", "certificate_type_id": 3, "certificate_request_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (372, NULL, 'DOCUMENT', 'INSERT', 'certificate_request', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"purpose": "Applied for a character certificate for a passport application.", "issued_at": null, "student_id": 1, "requested_at": "2025-09-04T11:30:00+00:00", "file_object_id": null, "request_number": "DEMO-CERT-REQ-002", "request_status": "APPROVED", "certificate_number": null, "certificate_type_id": 2, "certificate_request_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (373, NULL, 'DOCUMENT', 'INSERT', 'certificate_request', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"purpose": "Applied for a bonafide certificate for a bank loan.", "issued_at": null, "student_id": 2, "requested_at": "2025-09-02T10:00:00+00:00", "file_object_id": null, "request_number": "DEMO-CERT-REQ-001", "request_status": "SUBMITTED", "certificate_number": null, "certificate_type_id": 1, "certificate_request_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (374, NULL, 'FEEDBACK', 'INSERT', 'feedback_question_category', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "category_code": "DEMO-TEACHING", "category_name": "Demo Teaching and Learning", "feedback_category_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (375, NULL, 'FEEDBACK', 'INSERT', 'feedback_question_category', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "category_code": "DEMO-COURSE-CONTENT", "category_name": "Demo Course Content", "feedback_category_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (376, NULL, 'FEEDBACK', 'INSERT', 'feedback_question_category', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "category_code": "DEMO-FACULTY", "category_name": "Demo Faculty Support", "feedback_category_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (377, NULL, 'FEEDBACK', 'INSERT', 'feedback_question', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "question_text": "How would you rate the clarity of the lectures?", "response_type": "RATING", "feedback_category_id": 1, "feedback_question_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (378, NULL, 'FEEDBACK', 'INSERT', 'feedback_question', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "question_text": "How often did you receive feedback on your progress?", "response_type": "MULTIPLE_CHOICE", "feedback_category_id": 3, "feedback_question_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (379, NULL, 'FEEDBACK', 'INSERT', 'feedback_question', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "question_text": "What should be improved in this course?", "response_type": "TEXT", "feedback_category_id": 2, "feedback_question_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (380, NULL, 'FEEDBACK', 'INSERT', 'feedback_question', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "question_text": "How much of the course material was covered?", "response_type": "SINGLE_CHOICE", "feedback_category_id": 2, "feedback_question_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (385, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 5.00, "is_active": true, "choice_text": "Excellent", "display_order": 1, "feedback_choice_id": 4, "feedback_question_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (386, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 0.00, "is_active": true, "choice_text": "Never", "display_order": 6, "feedback_choice_id": 5, "feedback_question_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (387, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '6', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 1.00, "is_active": true, "choice_text": "Rarely", "display_order": 5, "feedback_choice_id": 6, "feedback_question_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (388, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '7', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 2.00, "is_active": true, "choice_text": "Once a month", "display_order": 4, "feedback_choice_id": 7, "feedback_question_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (389, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '8', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 3.00, "is_active": true, "choice_text": "Every fortnight", "display_order": 3, "feedback_choice_id": 8, "feedback_question_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (390, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '9', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 4.00, "is_active": true, "choice_text": "Every week", "display_order": 2, "feedback_choice_id": 9, "feedback_question_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (391, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '10', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 5.00, "is_active": true, "choice_text": "After every session", "display_order": 1, "feedback_choice_id": 10, "feedback_question_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (392, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '11', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 1.00, "is_active": true, "choice_text": "Very little", "display_order": 3, "feedback_choice_id": 11, "feedback_question_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (393, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '12', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 3.00, "is_active": true, "choice_text": "About half", "display_order": 2, "feedback_choice_id": 12, "feedback_question_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (394, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '13', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 5.00, "is_active": true, "choice_text": "Almost everything", "display_order": 1, "feedback_choice_id": 13, "feedback_question_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (395, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '14', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 2.00, "is_active": true, "choice_text": "Poor", "display_order": 4, "feedback_choice_id": 14, "feedback_question_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (396, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '15', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 3.00, "is_active": true, "choice_text": "Average", "display_order": 3, "feedback_choice_id": 15, "feedback_question_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (397, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '16', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 4.00, "is_active": true, "choice_text": "Good", "display_order": 2, "feedback_choice_id": 16, "feedback_question_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (398, NULL, 'FEEDBACK', 'INSERT', 'feedback_choice', '17', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"score": 5.00, "is_active": true, "choice_text": "Excellent", "display_order": 1, "feedback_choice_id": 17, "feedback_question_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (399, NULL, 'FEEDBACK', 'INSERT', 'feedback_questionnaire', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "ACTIVE", "is_anonymous": true, "questionnaire_id": 1, "questionnaire_code": "DEMO-FB-COURSE-2025", "questionnaire_name": "Demo Course Feedback 2025", "questionnaire_type": "COURSE"}', NULL);
INSERT INTO public.activity_audit VALUES (400, NULL, 'FEEDBACK', 'INSERT', 'feedback_questionnaire', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"status": "ACTIVE", "is_anonymous": true, "questionnaire_id": 2, "questionnaire_code": "DEMO-FB-FACULTY-2025", "questionnaire_name": "Demo Faculty Feedback 2025", "questionnaire_type": "FACULTY"}', NULL);
INSERT INTO public.activity_audit VALUES (401, NULL, 'FEEDBACK', 'INSERT', 'feedback_questionnaire_item', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"weightage": 30.00, "is_required": true, "display_order": 2, "questionnaire_id": 1, "feedback_question_id": 4, "questionnaire_item_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (402, NULL, 'FEEDBACK', 'INSERT', 'feedback_questionnaire_item', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"weightage": 30.00, "is_required": true, "display_order": 3, "questionnaire_id": 1, "feedback_question_id": 3, "questionnaire_item_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (403, NULL, 'FEEDBACK', 'INSERT', 'feedback_questionnaire_item', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"weightage": 40.00, "is_required": true, "display_order": 1, "questionnaire_id": 1, "feedback_question_id": 1, "questionnaire_item_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (404, NULL, 'FEEDBACK', 'INSERT', 'feedback_questionnaire_item', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"weightage": 60.00, "is_required": true, "display_order": 1, "questionnaire_id": 2, "feedback_question_id": 5, "questionnaire_item_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (405, NULL, 'FEEDBACK', 'INSERT', 'feedback_questionnaire_item', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"weightage": 40.00, "is_required": true, "display_order": 2, "questionnaire_id": 2, "feedback_question_id": 2, "questionnaire_item_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (406, NULL, 'FEEDBACK', 'INSERT', 'feedback_cycle', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"end_at": "2026-12-31T23:59:59+00:00", "status": "OPEN", "start_at": "2025-10-01T00:00:00+00:00", "cycle_name": "Demo Faculty Feedback - Odd Semester 2025", "academic_term_id": 1, "questionnaire_id": 2, "feedback_cycle_id": 1, "result_visibility": "ADMIN_ONLY"}', NULL);
INSERT INTO public.activity_audit VALUES (407, NULL, 'FEEDBACK', 'INSERT', 'feedback_cycle', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"end_at": "2026-12-31T23:59:59+00:00", "status": "OPEN", "start_at": "2025-10-01T00:00:00+00:00", "cycle_name": "Demo Course Feedback - Odd Semester 2025", "academic_term_id": 1, "questionnaire_id": 1, "feedback_cycle_id": 2, "result_visibility": "FACULTY"}', NULL);
INSERT INTO public.activity_audit VALUES (408, NULL, 'EMPLOYEE', 'INSERT', 'employee_document', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "is_private": true, "issue_date": "2010-06-01", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "employee_id": 1, "expiry_date": null, "verified_at": "2025-09-01T09:35:00+00:00", "document_scope": "QUALIFICATION", "document_title": "Master Degree Certificate", "file_object_id": 5, "version_number": 1, "approval_status": "NOT_REQUIRED", "document_number": "DEMO-E002-MTECH-2010", "employee_pan_id": null, "approval_remarks": null, "document_type_id": 2, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "employee_aadhaar_id": null, "verification_status": "VERIFIED", "verified_by_user_id": null, "employee_document_id": 1, "verification_remarks": "Checked against the awarding body. Verified copy of the master degree certificate.", "confidentiality_level": "CONFIDENTIAL", "employee_bank_account_id": null, "employee_qualification_id": 1, "employee_document_category_id": 1, "employee_previous_employment_id": null, "supersedes_employee_document_id": null}', NULL);
INSERT INTO public.activity_audit VALUES (409, NULL, 'EMPLOYEE', 'INSERT', 'employee_document', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "is_private": true, "issue_date": "2016-06-15", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "employee_id": 2, "expiry_date": null, "verified_at": "2025-09-01T09:30:00+00:00", "document_scope": "QUALIFICATION", "document_title": "Ph.D. Award Certificate", "file_object_id": 3, "version_number": 1, "approval_status": "NOT_REQUIRED", "document_number": "DEMO-E001-PHD-2016", "employee_pan_id": null, "approval_remarks": null, "document_type_id": 9, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "employee_aadhaar_id": null, "verification_status": "VERIFIED", "verified_by_user_id": null, "employee_document_id": 2, "verification_remarks": "Checked against the awarding body. Verified copy of the doctorate certificate.", "confidentiality_level": "CONFIDENTIAL", "employee_bank_account_id": null, "employee_qualification_id": 2, "employee_document_category_id": 1, "employee_previous_employment_id": null, "supersedes_employee_document_id": null}', NULL);
INSERT INTO public.activity_audit VALUES (410, NULL, 'EMPLOYEE', 'INSERT', 'employee_document', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "is_private": true, "issue_date": "2016-12-31", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "employee_id": 2, "expiry_date": null, "verified_at": "2025-09-01T09:40:00+00:00", "document_scope": "PREVIOUS_EMPLOYMENT", "document_title": "Relieving Letter", "file_object_id": 11, "version_number": 1, "approval_status": "NOT_REQUIRED", "document_number": "DEMO-E001-REL-2016", "employee_pan_id": null, "approval_remarks": null, "document_type_id": 12, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "employee_aadhaar_id": null, "verification_status": "VERIFIED", "verified_by_user_id": null, "employee_document_id": 3, "verification_remarks": "Checked against the previous employer. Relieving letter from the previous employer.", "confidentiality_level": "CONFIDENTIAL", "employee_bank_account_id": null, "employee_qualification_id": null, "employee_document_category_id": 2, "employee_previous_employment_id": 1, "supersedes_employee_document_id": null}', NULL);
INSERT INTO public.activity_audit VALUES (411, NULL, 'EMPLOYEE', 'INSERT', 'employee_document', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "is_private": true, "issue_date": "2020-06-01", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "employee_id": 2, "expiry_date": null, "verified_at": "2025-09-01T09:45:00+00:00", "document_scope": "EMPLOYEE_GENERAL", "document_title": "Appointment Letter", "file_object_id": 6, "version_number": 1, "approval_status": "NOT_REQUIRED", "document_number": "DEMO-E001-APPT-2020", "employee_pan_id": null, "approval_remarks": null, "document_type_id": 13, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "employee_aadhaar_id": null, "verification_status": "VERIFIED", "verified_by_user_id": null, "employee_document_id": 4, "verification_remarks": "Checked against the appointment file. Appointment letter issued by the demo institute.", "confidentiality_level": "CONFIDENTIAL", "employee_bank_account_id": null, "employee_qualification_id": null, "employee_document_category_id": 6, "employee_previous_employment_id": null, "supersedes_employee_document_id": null}', NULL);
INSERT INTO public.activity_audit VALUES (412, NULL, 'EMPLOYEE', 'INSERT', 'employee_document', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "is_private": true, "issue_date": "2020-06-01", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "employee_id": 1, "expiry_date": null, "verified_at": "2025-09-01T09:50:00+00:00", "document_scope": "EMPLOYEE_GENERAL", "document_title": "Staff Identity Card", "file_object_id": 8, "version_number": 1, "approval_status": "NOT_REQUIRED", "document_number": "DEMO-E002-ID-2020", "employee_pan_id": null, "approval_remarks": null, "document_type_id": 28, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "employee_aadhaar_id": null, "verification_status": "VERIFIED", "verified_by_user_id": null, "employee_document_id": 5, "verification_remarks": "Checked against the appointment file. Identity card issued by the demo institute.", "confidentiality_level": "INTERNAL", "employee_bank_account_id": null, "employee_qualification_id": null, "employee_document_category_id": 6, "employee_previous_employment_id": null, "supersedes_employee_document_id": null}', NULL);
INSERT INTO public.activity_audit VALUES (413, NULL, 'EMPLOYEE', 'INSERT', 'employee_document_access_rule', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"role_id": 33, "user_id": null, "can_view": true, "valid_to": null, "can_update": false, "can_verify": true, "created_at": "2026-12-18T13:30:31.683619+00:00", "valid_from": "2025-09-01T00:00:00+00:00", "can_approve": false, "can_download": true, "granted_by_user_id": null, "employee_document_id": 4, "employee_document_access_rule_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (414, NULL, 'EMPLOYEE', 'INSERT', 'employee_document_access_rule', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"role_id": 11, "user_id": null, "can_view": true, "valid_to": null, "can_update": false, "can_verify": false, "created_at": "2026-12-18T13:30:31.683619+00:00", "valid_from": "2025-09-01T00:00:00+00:00", "can_approve": false, "can_download": true, "granted_by_user_id": null, "employee_document_id": 2, "employee_document_access_rule_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (415, NULL, 'STAFF_PROFILE', 'INSERT', 'organization_type', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "organization_type_id": 1, "organization_type_code": "EDUCATIONAL_INSTITUTE", "organization_type_name": "Educational Institute"}', NULL);
INSERT INTO public.activity_audit VALUES (416, NULL, 'STAFF_PROFILE', 'INSERT', 'organization_type', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "organization_type_id": 2, "organization_type_code": "FUNDING_AGENCY", "organization_type_name": "Funding Agency"}', NULL);
INSERT INTO public.activity_audit VALUES (417, NULL, 'STAFF_PROFILE', 'INSERT', 'organization_type', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "organization_type_id": 3, "organization_type_code": "CONFERENCE_ORGANIZER", "organization_type_name": "Conference Organizer"}', NULL);
INSERT INTO public.activity_audit VALUES (418, NULL, 'STAFF_PROFILE', 'INSERT', 'organization_type', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "organization_type_id": 4, "organization_type_code": "PUBLISHER", "organization_type_name": "Publisher"}', NULL);
INSERT INTO public.activity_audit VALUES (419, NULL, 'STAFF_PROFILE', 'INSERT', 'organization_type', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "organization_type_id": 5, "organization_type_code": "PROFESSIONAL_BODY", "organization_type_name": "Professional Body"}', NULL);
INSERT INTO public.activity_audit VALUES (420, NULL, 'STAFF_PROFILE', 'INSERT', 'organization_type', '6', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "organization_type_id": 6, "organization_type_code": "SPONSOR", "organization_type_name": "Sponsoring Organization"}', NULL);
INSERT INTO public.activity_audit VALUES (421, NULL, 'STAFF_PROFILE', 'INSERT', 'industry_sector', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "description": "Software, services and internet companies.", "sector_code": "IT", "sector_name": "Information Technology", "industry_sector_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (422, NULL, 'STAFF_PROFILE', 'INSERT', 'industry_sector', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "description": "Hospitals, diagnostics and life sciences.", "sector_code": "HLTH", "sector_name": "Healthcare", "industry_sector_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (423, NULL, 'STAFF_PROFILE', 'INSERT', 'industry_sector', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "description": "Schools, higher education and training providers.", "sector_code": "EDU", "sector_name": "Education", "industry_sector_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (424, NULL, 'STAFF_PROFILE', 'INSERT', 'industry_sector', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "description": "Industrial and manufacturing companies.", "sector_code": "MFG", "sector_name": "Manufacturing", "industry_sector_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (425, NULL, 'STAFF_PROFILE', 'INSERT', 'industry_sector', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "description": "Banks, insurance and financial services.", "sector_code": "FIN", "sector_name": "Financial Services", "industry_sector_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (426, NULL, 'STAFF_PROFILE', 'INSERT', 'evidence_tag', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"tag_code": "VERIFIED", "tag_name": "Verified", "is_active": true, "evidence_tag_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (427, NULL, 'STAFF_PROFILE', 'INSERT', 'evidence_tag', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"tag_code": "ARCHIVED", "tag_name": "Archived", "is_active": true, "evidence_tag_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (428, NULL, 'STAFF_PROFILE', 'INSERT', 'evidence_tag', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"tag_code": "REJECTED", "tag_name": "Rejected", "is_active": true, "evidence_tag_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (429, NULL, 'STAFF_PROFILE', 'INSERT', 'evidence_tag', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"tag_code": "PENDING", "tag_name": "Pending Verification", "is_active": true, "evidence_tag_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (430, NULL, 'STAFF_PROFILE', 'INSERT', 'evidence_tag', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"tag_code": "PUBLICATION", "tag_name": "Publication Evidence", "is_active": true, "evidence_tag_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (431, NULL, 'STAFF_PROFILE', 'INSERT', 'external_organization', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"city": "Haveri", "email": "office@conf.demo-univ.edu", "phone": "+91-9000000102", "state_id": 101, "is_active": true, "country_id": 101, "created_at": "2026-12-18T13:30:31.683619+00:00", "short_name": "Demo Conf", "updated_at": "2026-12-18T13:30:31.683619+00:00", "postal_code": "580002", "website_url": "https://conf.demo-univ.edu", "address_line_1": "2 Conference Avenue", "address_line_2": null, "organization_id": 1, "organization_code": "DEMO-ORG-DEMOCONF", "organization_name": "Demo Conference Association"}', NULL);
INSERT INTO public.activity_audit VALUES (432, NULL, 'STAFF_PROFILE', 'INSERT', 'external_organization', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"city": "Haveri", "email": "grants@demo-univ.edu", "phone": "+91-9000000103", "state_id": 101, "is_active": true, "country_id": 101, "created_at": "2026-12-18T13:30:31.683619+00:00", "short_name": "Demo Council", "updated_at": "2026-12-18T13:30:31.683619+00:00", "postal_code": "580003", "website_url": "https://council.demo-univ.edu", "address_line_1": "3 Council Road", "address_line_2": null, "organization_id": 2, "organization_code": "DEMO-ORG-DEMOFUND", "organization_name": "Demo Research Council"}', NULL);
INSERT INTO public.activity_audit VALUES (433, NULL, 'STAFF_PROFILE', 'INSERT', 'external_organization', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"city": "Bengaluru", "email": "hr@demo-systems.example", "phone": "+91-9000000104", "state_id": 101, "is_active": true, "country_id": 101, "created_at": "2026-12-18T13:30:31.683619+00:00", "short_name": "Demo Systems", "updated_at": "2026-12-18T13:30:31.683619+00:00", "postal_code": "560001", "website_url": "https://www.demo-systems.example", "address_line_1": "4 Industrial Layout", "address_line_2": null, "organization_id": 3, "organization_code": "DEMO-ORG-DEMOSPON", "organization_name": "Demo Systems Private Limited"}', NULL);
INSERT INTO public.activity_audit VALUES (434, NULL, 'STAFF_PROFILE', 'INSERT', 'external_organization', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"city": "Haveri", "email": "press@demo-univ.edu", "phone": "+91-9000000101", "state_id": 101, "is_active": true, "country_id": 101, "created_at": "2026-12-18T13:30:31.683619+00:00", "short_name": "Demo Press", "updated_at": "2026-12-18T13:30:31.683619+00:00", "postal_code": "580001", "website_url": "https://press.demo-univ.edu", "address_line_1": "1 University Road", "address_line_2": null, "organization_id": 4, "organization_code": "DEMO-ORG-DEMOUNIV", "organization_name": "Demo University Press"}', NULL);
INSERT INTO public.activity_audit VALUES (435, NULL, 'STAFF_PROFILE', 'INSERT', 'external_organization_type', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"organization_id": 2, "organization_type_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (436, NULL, 'STAFF_PROFILE', 'INSERT', 'external_organization_type', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"organization_id": 1, "organization_type_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (437, NULL, 'STAFF_PROFILE', 'INSERT', 'external_organization_type', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"organization_id": 4, "organization_type_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (438, NULL, 'STAFF_PROFILE', 'INSERT', 'external_organization_type', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"organization_id": 3, "organization_type_id": 6}', NULL);
INSERT INTO public.activity_audit VALUES (439, NULL, 'STAFF_PROFILE', 'INSERT', 'organizer', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "organizer_id": 1, "organization_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (440, NULL, 'STAFF_PROFILE', 'INSERT', 'publisher', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "publisher_id": 1, "organization_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (441, NULL, 'STAFF_PROFILE', 'INSERT', 'funding_agency', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "agency_category": "Demo Government Research Council", "funding_type_id": 4, "organization_id": 2, "funding_agency_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (442, NULL, 'STAFF_PROFILE', 'INSERT', 'funding_agency', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"is_active": true, "agency_category": "Demo Industry Research Cell", "funding_type_id": 3, "organization_id": 3, "funding_agency_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (443, NULL, 'EMPLOYEE', 'INSERT', 'external_agency', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"email": "facilities@demo-univ.edu", "phone": "+91-9000000202", "address": "2 Campus Road, Haveri", "is_active": true, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "agency_code": "DEMO-AGENCY-002", "agency_name": "Demo Housekeeping Services", "service_type": "Facility management", "contact_person": "Latha Iyer", "institution_id": 1, "contract_end_date": "2026-06-30", "external_agency_id": 1, "contract_start_date": "2025-07-01"}', NULL);
INSERT INTO public.activity_audit VALUES (444, NULL, 'EMPLOYEE', 'INSERT', 'external_agency', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"email": "placement@demo-univ.edu", "phone": "+91-9000000201", "address": "1 University Road, Haveri", "is_active": true, "created_at": "2026-12-18T13:30:31.683619+00:00", "updated_at": "2026-12-18T13:30:31.683619+00:00", "agency_code": "DEMO-AGENCY-001", "agency_name": "Demo Placement Cell", "service_type": "Placement and recruitment", "contact_person": "Kiran Nair", "institution_id": 1, "contract_end_date": "2026-05-31", "external_agency_id": 2, "contract_start_date": "2025-06-01"}', NULL);
INSERT INTO public.activity_audit VALUES (445, NULL, 'STAFF_PROFILE', 'INSERT', 'journal', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"issn": "3456-7890", "eissn": null, "is_active": true, "country_id": 101, "created_at": "2026-12-18T13:30:31.683619+00:00", "journal_id": 1, "updated_at": "2026-12-18T13:30:31.683619+00:00", "website_url": "https://proc.demo-univ.edu", "journal_name": "Demo Conference Proceedings in Computing", "publisher_id": 1, "journal_type_id": 2, "is_open_access_default": true, "is_peer_reviewed_default": false}', NULL);
INSERT INTO public.activity_audit VALUES (446, NULL, 'STAFF_PROFILE', 'INSERT', 'journal', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"issn": "1234-5678", "eissn": "1234-5679", "is_active": true, "country_id": 101, "created_at": "2026-12-18T13:30:31.683619+00:00", "journal_id": 2, "updated_at": "2026-12-18T13:30:31.683619+00:00", "website_url": "https://journal.demo-univ.edu", "journal_name": "Demo Journal of Computing", "publisher_id": 1, "journal_type_id": 1, "is_open_access_default": false, "is_peer_reviewed_default": true}', NULL);
INSERT INTO public.activity_audit VALUES (447, NULL, 'STAFF_PROFILE', 'INSERT', 'journal', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"issn": "2345-6789", "eissn": "2345-6790", "is_active": true, "country_id": 101, "created_at": "2026-12-18T13:30:31.683619+00:00", "journal_id": 3, "updated_at": "2026-12-18T13:30:31.683619+00:00", "website_url": "https://dms.demo-univ.edu", "journal_name": "Demo Journal of Management Studies", "publisher_id": 1, "journal_type_id": 2, "is_open_access_default": true, "is_peer_reviewed_default": true}', NULL);
INSERT INTO public.activity_audit VALUES (448, NULL, 'STAFF_PROFILE', 'INSERT', 'conference_event', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"city": "Bengaluru", "end_date": "2025-08-16", "state_id": 101, "is_active": true, "country_id": 101, "created_at": "2026-12-18T13:30:31.683619+00:00", "start_date": "2025-08-14", "updated_at": "2026-12-18T13:30:31.683619+00:00", "venue_name": "Demo Convention Centre", "brochure_url": "https://conf.demo-univ.edu/2025/brochure.pdf", "organizer_id": 1, "event_mode_id": 3, "conference_title": "Demo International Conference on Computing", "conference_edition": "2025 Edition", "conference_website": "https://conf.demo-univ.edu/2025", "conference_event_id": 1, "participation_level_id": 7, "proceedings_publisher_id": 1, "sponsoring_organization_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (449, NULL, 'STAFF_PROFILE', 'INSERT', 'conference_event', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"city": "Haveri", "end_date": "2026-02-06", "state_id": 101, "is_active": true, "country_id": 101, "created_at": "2026-12-18T13:30:31.683619+00:00", "start_date": "2026-02-05", "updated_at": "2026-12-18T13:30:31.683619+00:00", "venue_name": "Demo Business School Auditorium", "brochure_url": null, "organizer_id": 1, "event_mode_id": 2, "conference_title": "Demo National Conference on Management", "conference_edition": "First Edition", "conference_website": "https://conf.demo-univ.edu/mgmt2026", "conference_event_id": 2, "participation_level_id": 6, "proceedings_publisher_id": 1, "sponsoring_organization_id": null}', NULL);
INSERT INTO public.activity_audit VALUES (450, NULL, 'CURRICULUM', 'INSERT', 'course_prerequisite', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"course_id": 2, "minimum_grade": "B", "prerequisite_course_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (451, NULL, 'CURRICULUM', 'INSERT', 'course_prerequisite', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"course_id": 3, "minimum_grade": "B", "prerequisite_course_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (452, NULL, 'ADMISSION', 'INSERT', 'enrolment_status_history', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"reason": "Enrolment confirmed after the admission was approved.", "new_status": "ACTIVE", "old_status": null, "enrolment_id": 3, "effective_date": "2025-08-01", "enrolment_status_history_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (453, NULL, 'ADMISSION', 'INSERT', 'enrolment_status_history', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"reason": "Provisional admission confirmed after the documents were verified.", "new_status": "ACTIVE", "old_status": "PROVISIONAL", "enrolment_id": 2, "effective_date": "2025-08-05", "enrolment_status_history_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (454, NULL, 'ADMISSION', 'INSERT', 'enrolment_status_history', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"reason": "Provisional admission confirmed after the documents were verified.", "new_status": "ACTIVE", "old_status": "PROVISIONAL", "enrolment_id": 1, "effective_date": "2025-08-06", "enrolment_status_history_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (455, NULL, 'DOCUMENT', 'INSERT', 'student_exit', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Transfer applied for and recorded; the exit stays open until the registrar closes the enrolment.", "exit_date": "2026-04-30", "exit_type": "TRANSFER", "enrolment_id": 2, "student_exit_id": 1, "destination_institution": "Demo College of Commerce", "old_registration_number": "DEMO-OLD-002"}', NULL);
INSERT INTO public.activity_audit VALUES (456, NULL, 'DOCUMENT', 'INSERT', 'student_exit', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Transfer applied for and recorded; the exit stays open until the registrar closes the enrolment.", "exit_date": "2026-04-30", "exit_type": "TRANSFER", "enrolment_id": 1, "student_exit_id": 2, "destination_institution": "Demo College of Commerce", "old_registration_number": "DEMO-OLD-003"}', NULL);
INSERT INTO public.activity_audit VALUES (457, NULL, 'STAFF_PROFILE', 'INSERT', 'activity_evidence_requirement', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"valid_to": null, "is_active": true, "valid_from": "2025-06-01", "is_mandatory": true, "maximum_files": 2, "minimum_files": 1, "activity_type_id": 15, "document_type_id": 28, "evidence_type_id": 16, "activity_evidence_requirement_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (458, NULL, 'STAFF_PROFILE', 'INSERT', 'activity_evidence_requirement', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"valid_to": null, "is_active": true, "valid_from": "2025-06-01", "is_mandatory": true, "maximum_files": 5, "minimum_files": 1, "activity_type_id": 10, "document_type_id": 28, "evidence_type_id": 32, "activity_evidence_requirement_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (459, NULL, 'STAFF_PROFILE', 'INSERT', 'activity_evidence_requirement', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"valid_to": null, "is_active": true, "valid_from": "2025-06-01", "is_mandatory": true, "maximum_files": 2, "minimum_files": 1, "activity_type_id": 5, "document_type_id": 28, "evidence_type_id": 13, "activity_evidence_requirement_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (460, NULL, 'STAFF_PROFILE', 'INSERT', 'activity_evidence_requirement', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"valid_to": null, "is_active": true, "valid_from": "2025-06-01", "is_mandatory": true, "maximum_files": 3, "minimum_files": 1, "activity_type_id": 2, "document_type_id": 28, "evidence_type_id": 9, "activity_evidence_requirement_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (461, NULL, 'STAFF_PROFILE', 'INSERT', 'activity_evidence_requirement', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"valid_to": null, "is_active": true, "valid_from": "2025-06-01", "is_mandatory": true, "maximum_files": 3, "minimum_files": 1, "activity_type_id": 1, "document_type_id": 28, "evidence_type_id": 1, "activity_evidence_requirement_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (462, NULL, 'STUDENT', 'INSERT', 'student_activity_evidence_requirement', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"valid_to": null, "is_active": true, "valid_from": "2025-06-01", "is_mandatory": true, "maximum_files": 2, "minimum_files": 1, "document_type_id": null, "evidence_type_id": 8, "document_type_key": 0, "student_activity_type_id": 9, "student_activity_evidence_requirement_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (463, NULL, 'STUDENT', 'INSERT', 'student_activity_evidence_requirement', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"valid_to": null, "is_active": true, "valid_from": "2025-06-01", "is_mandatory": true, "maximum_files": 2, "minimum_files": 1, "document_type_id": null, "evidence_type_id": 11, "document_type_key": 0, "student_activity_type_id": 2, "student_activity_evidence_requirement_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (464, NULL, 'STUDENT', 'INSERT', 'student_activity_evidence_requirement', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"valid_to": null, "is_active": true, "valid_from": "2025-06-01", "is_mandatory": true, "maximum_files": 2, "minimum_files": 1, "document_type_id": null, "evidence_type_id": 12, "document_type_key": 0, "student_activity_type_id": 1, "student_activity_evidence_requirement_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (465, NULL, 'STUDENT', 'INSERT', 'student_activity_evidence_requirement', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"valid_to": null, "is_active": true, "valid_from": "2025-06-01", "is_mandatory": true, "maximum_files": 3, "minimum_files": 1, "document_type_id": null, "evidence_type_id": 57, "document_type_key": 0, "student_activity_type_id": 4, "student_activity_evidence_requirement_id": 4}', NULL);
INSERT INTO public.activity_audit VALUES (466, NULL, 'STUDENT', 'INSERT', 'student_activity_evidence_requirement', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"valid_to": null, "is_active": true, "valid_from": "2025-06-01", "is_mandatory": false, "maximum_files": 2, "minimum_files": 0, "document_type_id": null, "evidence_type_id": 59, "document_type_key": 0, "student_activity_type_id": 5, "student_activity_evidence_requirement_id": 5}', NULL);
INSERT INTO public.activity_audit VALUES (467, NULL, 'STAFF_PROFILE', 'INSERT', 'staff_activity', '2', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Awaiting verification and approval.", "end_date": "2025-08-16", "outcomes": "Paper presented and the proceedings published.", "campus_id": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "start_date": "2025-08-14", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "description": "Conference paper presented at the demo international conference on computing.", "employee_id": 1, "verified_at": null, "department_id": 2, "activity_title": "Adaptive feedback in the programming laboratory", "institution_id": 1, "deletion_reason": null, "academic_year_id": 1, "activity_type_id": 2, "approval_remarks": null, "rejection_reason": null, "staff_activity_id": 2, "approval_status_id": 1, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "verified_by_user_id": null, "primary_role_type_id": 9, "verification_remarks": null, "participation_level_id": 6, "verification_status_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (468, NULL, 'STAFF_PROFILE', 'INSERT', 'staff_activity', '3', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Awaiting verification and approval.", "end_date": null, "outcomes": "The thesis is under review.", "campus_id": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "start_date": "2025-09-01", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "description": "Supervision of the research scholar registered with the demo university.", "employee_id": 1, "verified_at": null, "department_id": 2, "activity_title": "Ph.D. supervision of the demo research scholar", "institution_id": 1, "deletion_reason": null, "academic_year_id": 1, "activity_type_id": 17, "approval_remarks": null, "rejection_reason": null, "staff_activity_id": 3, "approval_status_id": 1, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "verified_by_user_id": null, "primary_role_type_id": 9, "verification_remarks": null, "participation_level_id": 6, "verification_status_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (469, NULL, 'STAFF_PROFILE', 'INSERT', 'staff_activity', '4', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Awaiting verification and approval.", "end_date": "2026-06-30", "outcomes": "Two papers and one prototype delivered.", "campus_id": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "start_date": "2025-07-01", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "description": "Funded research project on adaptive learning techniques for the first year programming laboratory.", "employee_id": 1, "verified_at": null, "department_id": 2, "activity_title": "Adaptive learning in the programming laboratory", "institution_id": 1, "deletion_reason": null, "academic_year_id": 1, "activity_type_id": 10, "approval_remarks": null, "rejection_reason": null, "staff_activity_id": 4, "approval_status_id": 1, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "verified_by_user_id": null, "primary_role_type_id": 9, "verification_remarks": null, "participation_level_id": 6, "verification_status_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (470, NULL, 'STAFF_PROFILE', 'INSERT', 'evidence_document_tag', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"evidence_tag_id": 4, "evidence_document_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (471, NULL, 'STAFF_PROFILE', 'INSERT', 'evidence_document_tag', '1', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"evidence_tag_id": 5, "evidence_document_id": 1}', NULL);
INSERT INTO public.activity_audit VALUES (472, NULL, 'DOCUMENT', 'INSERT', 'file_object', '13', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"mime_type": "application/pdf", "deleted_at": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "storage_key": "DEMO/student/DEMO-S001/activity/athletics-participation-certificate.pdf", "storage_url": null, "uploaded_at": "2025-09-28T11:00:00+00:00", "is_encrypted": false, "file_extension": "pdf", "file_object_id": 13, "checksum_sha256": "c2e5d1f3a4b60798879a5b4c3d2e1f0a9b8c7d6e5f4a3b2c1d0e9f8a7b6c5d4e", "file_size_bytes": 131072, "storage_provider": "supabase-storage", "stored_file_name": "athletics-participation-certificate.pdf", "virus_scanned_at": "2025-09-28T11:00:00+00:00", "virus_scan_status": "CLEAN", "original_file_name": "athletics-participation-certificate.pdf", "uploaded_by_user_id": 1, "confidentiality_level": "INTERNAL", "encryption_key_reference": null}', NULL);
INSERT INTO public.activity_audit VALUES (473, NULL, 'DOCUMENT', 'INSERT', 'file_object', '14', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"mime_type": "application/pdf", "deleted_at": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "storage_key": "DEMO/announcement/demo-university-orientation-brochure.pdf", "storage_url": null, "uploaded_at": "2025-08-01T09:30:00+00:00", "is_encrypted": false, "file_extension": "pdf", "file_object_id": 14, "checksum_sha256": "d3f6e2a4b5c70899a8b6c5d4e3f2a1b0c9d8e7f6a5b4c3d2e1f0a9b8c7d6e5f4", "file_size_bytes": 196608, "storage_provider": "supabase-storage", "stored_file_name": "demo-university-orientation-brochure.pdf", "virus_scanned_at": "2025-08-01T09:30:00+00:00", "virus_scan_status": "CLEAN", "original_file_name": "demo-university-orientation-brochure.pdf", "uploaded_by_user_id": 1, "confidentiality_level": "PUBLIC", "encryption_key_reference": null}', NULL);
INSERT INTO public.activity_audit VALUES (474, NULL, 'DOCUMENT', 'INSERT', 'file_object', '15', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"mime_type": "application/pdf", "deleted_at": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "storage_key": "DEMO/employee/DEMO-E001/publication/attendance-analytics-paper.pdf", "storage_url": null, "uploaded_at": "2025-09-30T10:00:00+00:00", "is_encrypted": false, "file_extension": "pdf", "file_object_id": 15, "checksum_sha256": "b1f4c0d2e3a5968778695a4b3c2d1e0f9a8b7c6d5e4f3a2b1c0d9e8f7a6b5c4d", "file_size_bytes": 262144, "storage_provider": "supabase-storage", "stored_file_name": "attendance-analytics-paper.pdf", "virus_scanned_at": "2025-09-30T10:00:00+00:00", "virus_scan_status": "CLEAN", "original_file_name": "attendance-analytics-paper.pdf", "uploaded_by_user_id": 1, "confidentiality_level": "CONFIDENTIAL", "encryption_key_reference": null}', NULL);
INSERT INTO public.activity_audit VALUES (475, NULL, 'DOCUMENT', 'INSERT', 'file_object', '16', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"mime_type": "application/pdf", "deleted_at": null, "updated_at": "2026-12-18T13:30:31.683619+00:00", "storage_key": "DEMO/student/DEMO-S002/activity/hackathon-participation-certificate.pdf", "storage_url": null, "uploaded_at": "2025-09-13T11:00:00+00:00", "is_encrypted": false, "file_extension": "pdf", "file_object_id": 16, "checksum_sha256": "a4c7e91b2d5f60831a4c7e91b2d5f60831a4c7e91b2d5f60831a4c7e91b2d5f6", "file_size_bytes": 131072, "storage_provider": "supabase-storage", "stored_file_name": "hackathon-participation-certificate.pdf", "virus_scanned_at": "2025-09-13T11:00:00+00:00", "virus_scan_status": "CLEAN", "original_file_name": "hackathon-participation-certificate.pdf", "uploaded_by_user_id": 1, "confidentiality_level": "INTERNAL", "encryption_key_reference": null}', NULL);
INSERT INTO public.activity_audit VALUES (476, NULL, 'STAFF_PROFILE', 'INSERT', 'staff_activity', '5', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Awaiting verification and approval.", "end_date": null, "outcomes": "The proposal is with the demo research council.", "campus_id": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "start_date": "2025-06-20", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "description": "Proposal for an adaptive assessment model for the first year programming laboratory.", "employee_id": 1, "verified_at": null, "department_id": 2, "activity_title": "Adaptive assessment in the programming laboratory", "institution_id": 1, "deletion_reason": null, "academic_year_id": 1, "activity_type_id": 9, "approval_remarks": null, "rejection_reason": null, "staff_activity_id": 5, "approval_status_id": 1, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "verified_by_user_id": null, "primary_role_type_id": 4, "verification_remarks": null, "participation_level_id": 6, "verification_status_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (477, NULL, 'STAFF_PROFILE', 'INSERT', 'staff_activity', '6', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Awaiting verification and approval.", "end_date": "2026-01-31", "outcomes": "The curriculum review report was delivered.", "campus_id": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "start_date": "2025-08-01", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "description": "Consultancy assignment to review the software engineering curriculum of Demo Systems.", "employee_id": 1, "verified_at": null, "department_id": 2, "activity_title": "Curriculum consulting for Demo Systems", "institution_id": 1, "deletion_reason": null, "academic_year_id": 1, "activity_type_id": 11, "approval_remarks": null, "rejection_reason": null, "staff_activity_id": 6, "approval_status_id": 1, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "verified_by_user_id": null, "primary_role_type_id": 7, "verification_remarks": null, "participation_level_id": 6, "verification_status_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (478, NULL, 'STAFF_PROFILE', 'INSERT', 'staff_activity', '7', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Awaiting verification and approval.", "end_date": "2026-04-15", "outcomes": "The award was received at the annual day.", "campus_id": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "start_date": "2026-04-15", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "description": "The best teacher award of the demo university for the year 2025-26.", "employee_id": 1, "verified_at": null, "department_id": 2, "activity_title": "Best teacher award of the demo university", "institution_id": 1, "deletion_reason": null, "academic_year_id": 1, "activity_type_id": 15, "approval_remarks": null, "rejection_reason": null, "staff_activity_id": 7, "approval_status_id": 1, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "verified_by_user_id": null, "primary_role_type_id": 9, "verification_remarks": null, "participation_level_id": 3, "verification_status_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (479, NULL, 'STAFF_PROFILE', 'INSERT', 'staff_activity', '8', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Awaiting verification and approval.", "end_date": "2025-12-06", "outcomes": "The department won the group dance competition.", "campus_id": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "start_date": "2025-12-05", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "description": "Cultural festival of the demo university.", "employee_id": 1, "verified_at": null, "department_id": 2, "activity_title": "Demo university cultural festival", "institution_id": 1, "deletion_reason": null, "academic_year_id": 1, "activity_type_id": 14, "approval_remarks": null, "rejection_reason": null, "staff_activity_id": 8, "approval_status_id": 1, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "verified_by_user_id": null, "primary_role_type_id": 9, "verification_remarks": null, "participation_level_id": 5, "verification_status_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (480, NULL, 'STAFF_PROFILE', 'INSERT', 'staff_activity', '9', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Awaiting verification and approval.", "end_date": "2025-10-11", "outcomes": "Forty students took part in the induction event.", "campus_id": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "start_date": "2025-10-11", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "description": "Mentoring of the first year students at the demo coding club induction event.", "employee_id": 1, "verified_at": null, "department_id": 2, "activity_title": "Demo coding club mentoring event", "institution_id": 1, "deletion_reason": null, "academic_year_id": 1, "activity_type_id": 13, "approval_remarks": null, "rejection_reason": null, "staff_activity_id": 9, "approval_status_id": 1, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "verified_by_user_id": null, "primary_role_type_id": 10, "verification_remarks": null, "participation_level_id": 1, "verification_status_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (481, NULL, 'STAFF_PROFILE', 'INSERT', 'staff_activity', '10', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Awaiting verification and approval.", "end_date": "2025-07-31", "outcomes": "The prototype of the attendance dashboard was handed over to the company.", "campus_id": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "start_date": "2025-06-02", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "description": "Industry internship carried out with Demo Systems on the attendance analytics platform.", "employee_id": 1, "verified_at": null, "department_id": 2, "activity_title": "Industry internship with Demo Systems", "institution_id": 1, "deletion_reason": null, "academic_year_id": 1, "activity_type_id": 8, "approval_remarks": null, "rejection_reason": null, "staff_activity_id": 10, "approval_status_id": 1, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "verified_by_user_id": null, "primary_role_type_id": 11, "verification_remarks": null, "participation_level_id": 6, "verification_status_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (482, NULL, 'STAFF_PROFILE', 'INSERT', 'staff_activity', '11', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Awaiting verification and approval.", "end_date": "2025-07-12", "outcomes": "The training material was uploaded to the staff profile.", "campus_id": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "start_date": "2025-07-07", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "description": "Faculty development programme on outcome based education held at the demo university.", "employee_id": 1, "verified_at": null, "department_id": 2, "activity_title": "Faculty development programme on outcome based education", "institution_id": 1, "deletion_reason": null, "academic_year_id": 1, "activity_type_id": 5, "approval_remarks": null, "rejection_reason": null, "staff_activity_id": 11, "approval_status_id": 1, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "verified_by_user_id": null, "primary_role_type_id": 12, "verification_remarks": null, "participation_level_id": 6, "verification_status_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (483, NULL, 'STAFF_PROFILE', 'INSERT', 'staff_activity', '12', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL, '{"remarks": "Awaiting verification and approval.", "end_date": "2027-08-31", "outcomes": "The membership is renewed every two years.", "campus_id": 1, "created_at": "2026-12-18T13:30:31.683619+00:00", "deleted_at": null, "start_date": "2025-09-01", "updated_at": "2026-12-18T13:30:31.683619+00:00", "approved_at": null, "description": "Professional membership of the Demo Institute of Professional Studies.", "employee_id": 1, "verified_at": null, "department_id": 2, "activity_title": "Membership of the Demo Institute of Professional Studies", "institution_id": 1, "deletion_reason": null, "academic_year_id": 1, "activity_type_id": 16, "approval_remarks": null, "rejection_reason": null, "staff_activity_id": 12, "approval_status_id": 1, "created_by_user_id": null, "deleted_by_user_id": null, "updated_by_user_id": null, "approved_by_user_id": null, "verified_by_user_id": null, "primary_role_type_id": 17, "verification_remarks": null, "participation_level_id": 6, "verification_status_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (484, 1, 'IAM', 'PROVISION', 'user_account', '2', '2026-12-18 13:30:32.989875+00', NULL, NULL, NULL, '{"email": "sims.test.employee@gmail.com", "student_id": null, "employee_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (485, 1, 'IAM', 'INSERT', 'user_role_assignment', '2', '2026-12-18 13:30:32.999312+00', NULL, NULL, NULL, '{"role_id": 16, "user_id": 2, "valid_to": null, "campus_id": null, "created_at": "2026-12-18T13:30:32.999312+00:00", "is_primary": false, "scope_type": "DEPARTMENT", "valid_from": "2026-12-18T13:30:32.999312+00:00", "programme_id": null, "department_id": 1, "institution_id": null, "scope_entity_id": 1, "assignment_reason": "test persona created by tools/create_test_personas.py", "assignment_status": "ACTIVE", "assigned_by_user_id": 1, "user_role_assignment_id": 2}', NULL);
INSERT INTO public.activity_audit VALUES (486, 1, 'IAM', 'PROVISION', 'user_account', '3', '2026-12-18 13:30:33.135886+00', NULL, NULL, NULL, '{"email": "sims.test.student@gmail.com", "student_id": 2, "employee_id": null}', NULL);
INSERT INTO public.activity_audit VALUES (487, 1, 'IAM', 'INSERT', 'user_role_assignment', '3', '2026-12-18 13:30:33.141075+00', NULL, NULL, NULL, '{"role_id": 29, "user_id": 3, "valid_to": null, "campus_id": null, "created_at": "2026-12-18T13:30:33.141075+00:00", "is_primary": false, "scope_type": "SELF", "valid_from": "2026-12-18T13:30:33.141075+00:00", "programme_id": null, "department_id": null, "institution_id": null, "scope_entity_id": 3, "assignment_reason": "test persona created by tools/create_test_personas.py", "assignment_status": "ACTIVE", "assigned_by_user_id": 1, "user_role_assignment_id": 3}', NULL);
INSERT INTO public.activity_audit VALUES (488, NULL, 'IAM', 'INSERT', 'user_permission_override', '1', '2026-12-18 13:30:33.654688+00', NULL, NULL, NULL, '{"user_id": 3, "valid_to": "2026-06-30T23:59:59+00:00", "created_at": "2026-12-18T13:30:33.654688+00:00", "scope_type": "GLOBAL", "valid_from": "2025-07-01T00:00:00+00:00", "justification": "The demo super administrator reads the fee benefit records of the whole institution.", "permission_id": 278, "scope_entity_id": null, "permission_effect": "ALLOW", "granted_by_user_id": 3, "normalized_scope_entity_id": 0, "user_permission_override_id": 1}', NULL);


--
-- Data for Name: activity_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.activity_type VALUES (1, 'JOURNAL_PUBLICATION', 'Journal Publication', 'PUBLICATION', NULL, true);
INSERT INTO public.activity_type VALUES (2, 'CONFERENCE_PUBLICATION', 'Conference Publication', 'CONFERENCE', NULL, true);
INSERT INTO public.activity_type VALUES (3, 'CONFERENCE_PRESENTATION', 'Conference Presentation', 'CONFERENCE', NULL, true);
INSERT INTO public.activity_type VALUES (4, 'WORKSHOP', 'Workshop', 'PROFESSIONAL_DEVELOPMENT', NULL, true);
INSERT INTO public.activity_type VALUES (5, 'FDP', 'Faculty Development Programme', 'PROFESSIONAL_DEVELOPMENT', NULL, true);
INSERT INTO public.activity_type VALUES (6, 'STTP', 'Short-Term Training Programme', 'PROFESSIONAL_DEVELOPMENT', NULL, true);
INSERT INTO public.activity_type VALUES (7, 'TRAINING', 'Training Programme', 'PROFESSIONAL_DEVELOPMENT', NULL, true);
INSERT INTO public.activity_type VALUES (8, 'FACULTY_INTERNSHIP', 'Faculty / Industry Internship', 'INTERNSHIP', NULL, true);
INSERT INTO public.activity_type VALUES (9, 'RESEARCH_PROPOSAL', 'Research Proposal', 'RESEARCH', NULL, true);
INSERT INTO public.activity_type VALUES (10, 'FUNDED_RESEARCH_PROJECT', 'Funded Research Project', 'RESEARCH', NULL, true);
INSERT INTO public.activity_type VALUES (11, 'CONSULTANCY', 'Consultancy Assignment', 'CONSULTANCY', NULL, true);
INSERT INTO public.activity_type VALUES (12, 'INDUSTRY_SPONSORED_PROJECT', 'Industry-Sponsored Project', 'CONSULTANCY', NULL, true);
INSERT INTO public.activity_type VALUES (13, 'CO_CURRICULAR', 'Co-Curricular Activity', 'CO_CURRICULAR', NULL, true);
INSERT INTO public.activity_type VALUES (14, 'EXTRA_CURRICULAR', 'Extra-Curricular Activity', 'EXTRA_CURRICULAR', NULL, true);
INSERT INTO public.activity_type VALUES (15, 'AWARD_RECOGNITION', 'Award / Honour / Recognition', 'AWARD', NULL, true);
INSERT INTO public.activity_type VALUES (16, 'PROFESSIONAL_MEMBERSHIP', 'Professional Membership / Academic Body', 'MEMBERSHIP', NULL, true);
INSERT INTO public.activity_type VALUES (17, 'ACADEMIC_PROFESSIONAL_CONTRIBUTION', 'Academic / Professional Contribution', 'ACADEMIC_PROFESSIONAL_CONTRIBUTION', NULL, true);


--
-- Data for Name: document_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.document_type VALUES (1, 'MARKS_CARD', 'Marks Card', true, true);
INSERT INTO public.document_type VALUES (2, 'DEGREE_CERT', 'Degree Certificate', true, true);
INSERT INTO public.document_type VALUES (3, 'PROVISIONAL_DEGREE', 'Provisional Degree Certificate', true, true);
INSERT INTO public.document_type VALUES (4, 'CONVOCATION_CERT', 'Convocation Certificate', true, true);
INSERT INTO public.document_type VALUES (5, 'CONSOLIDATED_MARKS', 'Consolidated Marks Card', true, true);
INSERT INTO public.document_type VALUES (6, 'TRANSCRIPT', 'Academic Transcript', true, true);
INSERT INTO public.document_type VALUES (7, 'MIGRATION_CERT', 'Migration Certificate', true, true);
INSERT INTO public.document_type VALUES (8, 'ELIGIBILITY_CERT', 'Eligibility Certificate', true, true);
INSERT INTO public.document_type VALUES (9, 'PHD_AWARD_CERT', 'Ph.D. Award Certificate', true, true);
INSERT INTO public.document_type VALUES (10, 'PROF_CERT', 'Professional Certification', true, true);
INSERT INTO public.document_type VALUES (11, 'EXPERIENCE_CERT', 'Experience Certificate', true, true);
INSERT INTO public.document_type VALUES (12, 'RELIEVING_LETTER', 'Relieving Letter', true, true);
INSERT INTO public.document_type VALUES (13, 'APPOINTMENT_LETTER', 'Appointment Letter', true, true);
INSERT INTO public.document_type VALUES (14, 'JOINING_LETTER', 'Joining Letter', true, true);
INSERT INTO public.document_type VALUES (15, 'SERVICE_CERT', 'Service Certificate', true, true);
INSERT INTO public.document_type VALUES (16, 'SALARY_CERT', 'Salary Certificate', true, true);
INSERT INTO public.document_type VALUES (17, 'PAY_SLIP', 'Pay Slip', true, true);
INSERT INTO public.document_type VALUES (18, 'PROMOTION_ORDER', 'Promotion Order', true, true);
INSERT INTO public.document_type VALUES (19, 'BANK_PASSBOOK_FRONT', 'Bank Passbook Front Page', true, true);
INSERT INTO public.document_type VALUES (20, 'CANCELLED_CHEQUE', 'Cancelled Cheque', true, true);
INSERT INTO public.document_type VALUES (21, 'BANK_STATEMENT', 'Bank Statement', true, true);
INSERT INTO public.document_type VALUES (22, 'BANK_CONFIRMATION', 'Bank Account Confirmation', true, true);
INSERT INTO public.document_type VALUES (23, 'PAN_CARD', 'PAN Card', true, true);
INSERT INTO public.document_type VALUES (24, 'PAN_VERIFICATION', 'PAN Verification Document', true, true);
INSERT INTO public.document_type VALUES (25, 'AADHAAR_FRONT', 'Aadhaar Front', true, true);
INSERT INTO public.document_type VALUES (26, 'AADHAAR_BACK', 'Aadhaar Back', true, true);
INSERT INTO public.document_type VALUES (27, 'E_AADHAAR', 'e-Aadhaar / Aadhaar PDF', true, true);
INSERT INTO public.document_type VALUES (28, 'OTHER_EMPLOYEE_DOC', 'Other Employee Supporting Document', true, true);


--
-- Data for Name: evidence_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.evidence_type VALUES (1, 'PUBLISHED_PAPER', 'Published Paper PDF', NULL, true);
INSERT INTO public.evidence_type VALUES (2, 'FIRST_PAGE', 'First Page of Publication', NULL, true);
INSERT INTO public.evidence_type VALUES (3, 'JOURNAL_COVER', 'Journal Cover Page', NULL, true);
INSERT INTO public.evidence_type VALUES (4, 'TABLE_OF_CONTENTS', 'Table of Contents', NULL, true);
INSERT INTO public.evidence_type VALUES (5, 'DOI_PROOF', 'DOI Proof', NULL, true);
INSERT INTO public.evidence_type VALUES (6, 'INDEXING_PROOF', 'Indexing Proof', NULL, true);
INSERT INTO public.evidence_type VALUES (7, 'ACCEPTANCE_LETTER', 'Acceptance Letter', NULL, true);
INSERT INTO public.evidence_type VALUES (8, 'PUBLICATION_CERTIFICATE', 'Publication Certificate', NULL, true);
INSERT INTO public.evidence_type VALUES (9, 'CONFERENCE_PAPER', 'Conference Paper', NULL, true);
INSERT INTO public.evidence_type VALUES (10, 'PROCEEDINGS_COPY', 'Proceedings Copy', NULL, true);
INSERT INTO public.evidence_type VALUES (11, 'PRESENTATION_CERTIFICATE', 'Presentation Certificate', NULL, true);
INSERT INTO public.evidence_type VALUES (12, 'PARTICIPATION_CERTIFICATE', 'Participation Certificate', NULL, true);
INSERT INTO public.evidence_type VALUES (13, 'COMPLETION_CERTIFICATE', 'Completion Certificate', NULL, true);
INSERT INTO public.evidence_type VALUES (14, 'RESOURCE_PERSON_CERTIFICATE', 'Resource Person Certificate', NULL, true);
INSERT INTO public.evidence_type VALUES (15, 'REGISTRATION_PROOF', 'Registration Proof', NULL, true);
INSERT INTO public.evidence_type VALUES (16, 'AWARD_CERTIFICATE', 'Award / Best Paper Certificate', NULL, true);
INSERT INTO public.evidence_type VALUES (17, 'BROCHURE', 'Program / Conference Brochure', NULL, true);
INSERT INTO public.evidence_type VALUES (18, 'PHOTOGRAPH', 'Photograph', NULL, true);
INSERT INTO public.evidence_type VALUES (19, 'INVITATION_LETTER', 'Invitation Letter', NULL, true);
INSERT INTO public.evidence_type VALUES (20, 'ATTENDANCE_PROOF', 'Attendance Proof', NULL, true);
INSERT INTO public.evidence_type VALUES (21, 'TRAINING_MATERIAL', 'Training Material', NULL, true);
INSERT INTO public.evidence_type VALUES (22, 'INTERNSHIP_OFFER', 'Internship Offer Letter', NULL, true);
INSERT INTO public.evidence_type VALUES (23, 'INTERNSHIP_CERTIFICATE', 'Internship Certificate', NULL, true);
INSERT INTO public.evidence_type VALUES (24, 'INDUSTRY_EVALUATION', 'Industry Evaluation', NULL, true);
INSERT INTO public.evidence_type VALUES (25, 'INTERNSHIP_REPORT', 'Internship Report', NULL, true);
INSERT INTO public.evidence_type VALUES (26, 'STIPEND_PROOF', 'Stipend / Incentive Proof', NULL, true);
INSERT INTO public.evidence_type VALUES (27, 'MOU_AGREEMENT', 'MoU / Agreement', NULL, true);
INSERT INTO public.evidence_type VALUES (28, 'RESEARCH_PROPOSAL', 'Research Proposal', NULL, true);
INSERT INTO public.evidence_type VALUES (29, 'SUBMISSION_ACK', 'Proposal Submission Acknowledgement', NULL, true);
INSERT INTO public.evidence_type VALUES (30, 'APPROVAL_LETTER', 'Approval Letter', NULL, true);
INSERT INTO public.evidence_type VALUES (31, 'SANCTION_LETTER', 'Sanction Letter', NULL, true);
INSERT INTO public.evidence_type VALUES (32, 'FUNDING_ORDER', 'Funding Order', NULL, true);
INSERT INTO public.evidence_type VALUES (33, 'PROGRESS_REPORT', 'Progress Report', NULL, true);
INSERT INTO public.evidence_type VALUES (34, 'UTILIZATION_CERTIFICATE', 'Utilization Certificate', NULL, true);
INSERT INTO public.evidence_type VALUES (35, 'STATEMENT_EXPENDITURE', 'Statement of Expenditure', NULL, true);
INSERT INTO public.evidence_type VALUES (36, 'AUDITED_STATEMENT', 'Audited Financial Statement', NULL, true);
INSERT INTO public.evidence_type VALUES (37, 'PROJECT_COMPLETION_REPORT', 'Project Completion Report', NULL, true);
INSERT INTO public.evidence_type VALUES (38, 'OUTCOME_REPORT', 'Outcome Report', NULL, true);
INSERT INTO public.evidence_type VALUES (39, 'WORK_ORDER', 'Work Order', NULL, true);
INSERT INTO public.evidence_type VALUES (40, 'PURCHASE_ORDER', 'Purchase Order', NULL, true);
INSERT INTO public.evidence_type VALUES (41, 'INVOICE', 'Invoice', NULL, true);
INSERT INTO public.evidence_type VALUES (42, 'PAYMENT_PROOF', 'Payment Proof', NULL, true);
INSERT INTO public.evidence_type VALUES (43, 'CLIENT_FEEDBACK', 'Client Feedback', NULL, true);
INSERT INTO public.evidence_type VALUES (44, 'CONSULTANCY_REPORT', 'Consultancy Report', NULL, true);
INSERT INTO public.evidence_type VALUES (45, 'APPRECIATION_CERTIFICATE', 'Appreciation Certificate', NULL, true);
INSERT INTO public.evidence_type VALUES (46, 'APPOINTMENT_ORDER', 'Appointment / Order Letter', NULL, true);
INSERT INTO public.evidence_type VALUES (47, 'CITATION', 'Citation', NULL, true);
INSERT INTO public.evidence_type VALUES (48, 'AWARD_LETTER', 'Award Letter', NULL, true);
INSERT INTO public.evidence_type VALUES (49, 'MEDIA_EVIDENCE', 'Newspaper / Media Evidence', NULL, true);
INSERT INTO public.evidence_type VALUES (50, 'MEMBERSHIP_CERTIFICATE', 'Membership Certificate / Card', NULL, true);
INSERT INTO public.evidence_type VALUES (51, 'RENEWAL_DOCUMENT', 'Renewal Document', NULL, true);
INSERT INTO public.evidence_type VALUES (52, 'REVIEWER_CERTIFICATE', 'Reviewer Certificate', NULL, true);
INSERT INTO public.evidence_type VALUES (53, 'EDITORIAL_BOARD_CERTIFICATE', 'Editorial Board Certificate', NULL, true);
INSERT INTO public.evidence_type VALUES (54, 'ACKNOWLEDGEMENT_LETTER', 'Acknowledgement Letter', NULL, true);
INSERT INTO public.evidence_type VALUES (55, 'OFFICIAL_ORDER', 'Official Order', NULL, true);
INSERT INTO public.evidence_type VALUES (56, 'OTHER_SUPPORTING', 'Other Supporting Evidence', NULL, true);
INSERT INTO public.evidence_type VALUES (57, 'STUDENT_PARTICIPATION_CERTIFICATE', 'Student Participation Certificate', NULL, true);
INSERT INTO public.evidence_type VALUES (58, 'STUDENT_ACHIEVEMENT_CERTIFICATE', 'Student Achievement / Winner Certificate', NULL, true);
INSERT INTO public.evidence_type VALUES (59, 'STUDENT_MEDAL_PROOF', 'Medal / Sports Achievement Proof', NULL, true);
INSERT INTO public.evidence_type VALUES (60, 'STUDENT_SCORE_SHEET', 'Competition Score / Result Sheet', NULL, true);
INSERT INTO public.evidence_type VALUES (61, 'STUDENT_EVENT_PHOTO', 'Student Event Photograph', NULL, true);
INSERT INTO public.evidence_type VALUES (62, 'STUDENT_HACKATHON_RESULT', 'Hackathon Result / Ranking Proof', NULL, true);
INSERT INTO public.evidence_type VALUES (63, 'STUDENT_PRESENTATION_PROOF', 'Presentation / Paper Presentation Proof', NULL, true);


--
-- Data for Name: activity_evidence_requirement; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.activity_evidence_requirement VALUES (1, 15, 16, 28, true, 1, 2, '2025-06-01', NULL, true);
INSERT INTO public.activity_evidence_requirement VALUES (2, 10, 32, 28, true, 1, 5, '2025-06-01', NULL, true);
INSERT INTO public.activity_evidence_requirement VALUES (3, 5, 13, 28, true, 1, 2, '2025-06-01', NULL, true);
INSERT INTO public.activity_evidence_requirement VALUES (4, 2, 9, 28, true, 1, 3, '2025-06-01', NULL, true);
INSERT INTO public.activity_evidence_requirement VALUES (5, 1, 1, 28, true, 1, 3, '2025-06-01', NULL, true);


--
-- Data for Name: social_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.social_category VALUES (101, 'GENERAL', 'General', true);
INSERT INTO public.social_category VALUES (102, 'OBC', 'Other Backward Class', true);
INSERT INTO public.social_category VALUES (103, 'SC', 'Scheduled Caste', true);
INSERT INTO public.social_category VALUES (104, 'ST', 'Scheduled Tribe', true);
INSERT INTO public.social_category VALUES (105, 'EWS', 'Economically Weaker Section', true);


--
-- Data for Name: caste; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.caste VALUES (101, 101, 'GEN', 'General', true);
INSERT INTO public.caste VALUES (102, 102, 'OBC', 'Other Backward Class', true);
INSERT INTO public.caste VALUES (103, 103, 'SC', 'Scheduled Caste', true);
INSERT INTO public.caste VALUES (104, 104, 'ST', 'Scheduled Tribe', true);


--
-- Data for Name: country; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.country VALUES (101, 'IN', 'India', true);
INSERT INTO public.country VALUES (102, 'US', 'United States', true);
INSERT INTO public.country VALUES (103, 'GB', 'United Kingdom', true);
INSERT INTO public.country VALUES (104, 'AU', 'Australia', true);
INSERT INTO public.country VALUES (105, 'CA', 'Canada', true);
INSERT INTO public.country VALUES (106, 'SG', 'Singapore', true);
INSERT INTO public.country VALUES (107, 'AE', 'United Arab Emirates', true);


--
-- Data for Name: gender; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.gender VALUES (101, 'M', 'Male', true);
INSERT INTO public.gender VALUES (102, 'F', 'Female', true);
INSERT INTO public.gender VALUES (103, 'O', 'Other', true);


--
-- Data for Name: sub_caste; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.sub_caste VALUES (101, 101, 'BR', 'Brahmin', true);
INSERT INTO public.sub_caste VALUES (102, 102, 'MA', 'Maratha', true);
INSERT INTO public.sub_caste VALUES (103, 103, 'VK', 'Vankata', true);
INSERT INTO public.sub_caste VALUES (104, 104, 'BH', 'Bhaura', true);


--
-- Data for Name: admission_applicant; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.admission_applicant VALUES (1, 'Meera', NULL, 'Iyer', 'Meera Iyer', '2004-07-25', 102, 'meera.iyer@demo.edu', '+91-9000000003', 101, 103, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.admission_applicant VALUES (2, 'Kiran', NULL, 'Nair', 'Kiran Nair', '2004-05-18', 101, 'kiran.nair@demo.edu', '+91-9000000004', 101, 102, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: admission_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.admission_category VALUES (101, 'GENERAL', 'General', 'Open merit', true);
INSERT INTO public.admission_category VALUES (102, 'OBC', 'Other Backward Class', 'Backward class reservation', true);
INSERT INTO public.admission_category VALUES (103, 'SC', 'Scheduled Caste', 'SC reservation', true);
INSERT INTO public.admission_category VALUES (104, 'ST', 'Scheduled Tribe', 'ST reservation', true);
INSERT INTO public.admission_category VALUES (105, 'EWS', 'Economically Weaker Section', 'EWS reservation', true);
INSERT INTO public.admission_category VALUES (106, 'NRI', 'Non Resident Indian', 'NRI quota', true);
INSERT INTO public.admission_category VALUES (107, 'FOREIGN', 'Foreign Student', 'International quota', true);
INSERT INTO public.admission_category VALUES (108, 'INSTITUTIONAL', 'Institutional Quota', 'Management / institutional quota', true);


--
-- Data for Name: blood_group; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.blood_group VALUES (101, 'A+', true);
INSERT INTO public.blood_group VALUES (102, 'A-', true);
INSERT INTO public.blood_group VALUES (103, 'B+', true);
INSERT INTO public.blood_group VALUES (104, 'B-', true);
INSERT INTO public.blood_group VALUES (105, 'O+', true);
INSERT INTO public.blood_group VALUES (106, 'O-', true);
INSERT INTO public.blood_group VALUES (107, 'AB+', true);
INSERT INTO public.blood_group VALUES (108, 'AB-', true);


--
-- Data for Name: state; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.state VALUES (101, 101, 'KA', 'Karnataka', true);
INSERT INTO public.state VALUES (102, 101, 'MH', 'Maharashtra', true);
INSERT INTO public.state VALUES (103, 101, 'TN', 'Tamil Nadu', true);
INSERT INTO public.state VALUES (104, 101, 'KL', 'Kerala', true);
INSERT INTO public.state VALUES (105, 101, 'GJ', 'Gujarat', true);
INSERT INTO public.state VALUES (106, 101, 'DL', 'Delhi', true);
INSERT INTO public.state VALUES (107, 101, 'TG', 'Telangana', true);
INSERT INTO public.state VALUES (108, 101, 'AP', 'Andhra Pradesh', true);
INSERT INTO public.state VALUES (109, 101, 'WB', 'West Bengal', true);
INSERT INTO public.state VALUES (110, 101, 'UP', 'Uttar Pradesh', true);
INSERT INTO public.state VALUES (111, 101, 'RJ', 'Rajasthan', true);
INSERT INTO public.state VALUES (112, 101, 'PB', 'Punjab', true);
INSERT INTO public.state VALUES (113, 101, 'HR', 'Haryana', true);
INSERT INTO public.state VALUES (114, 101, 'OD', 'Odisha', true);
INSERT INTO public.state VALUES (115, 101, 'GA', 'Goa', true);
INSERT INTO public.state VALUES (116, 101, 'BR', 'Bihar', true);
INSERT INTO public.state VALUES (117, 101, 'MP', 'Madhya Pradesh', true);
INSERT INTO public.state VALUES (118, 101, 'JH', 'Jharkhand', true);
INSERT INTO public.state VALUES (119, 101, 'UK', 'Uttarakhand', true);
INSERT INTO public.state VALUES (120, 101, 'AS', 'Assam', true);


--
-- Data for Name: university; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.university VALUES (1, 'DEMO-UNIV', 'Demo University', 'Demo University Society', 'PRIVATE', NULL, NULL, NULL, NULL, NULL, 'Haveri', 101, NULL, true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: institution; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.institution VALUES (1, 1, 'DEMO-INST', 'Demo Institute of Technology', 'Demo Institute of Technology', NULL, 'office@demo-univ.edu', '+91-9000000000', true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: campus; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.campus VALUES (1, 1, 'DEMO-CAMPUS', 'Demo Main Campus', '1 College Road', NULL, 'Haveri', 101, NULL, NULL, NULL, true);


--
-- Data for Name: department; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.department VALUES (1, 1, 'DEMO-CSE', 'Department of Computer Science', 'ACADEMIC', true);
INSERT INTO public.department VALUES (2, 1, 'DEMO-MGT', 'Department of Management', 'ACADEMIC', true);


--
-- Data for Name: programme; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.programme VALUES (1, 1, 'DEMO-BSC-CS', 'Bachelor of Science in Computer Science', 'B.Sc.', 'UG', 6, 8, true);
INSERT INTO public.programme VALUES (2, 2, 'DEMO-MBA', 'Master of Business Administration', 'MBA', 'PG', 2, 4, true);


--
-- Data for Name: programme_specialization; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.programme_specialization VALUES (1, 1, 'DEMO-CS-DS', 'Data Science', true);


--
-- Data for Name: religion; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.religion VALUES (101, 'HIN', 'Hindu', true);
INSERT INTO public.religion VALUES (102, 'MUS', 'Muslim', true);
INSERT INTO public.religion VALUES (103, 'CHR', 'Christian', true);
INSERT INTO public.religion VALUES (104, 'SIK', 'Sikh', true);
INSERT INTO public.religion VALUES (105, 'BUD', 'Buddhist', true);
INSERT INTO public.religion VALUES (106, 'JAI', 'Jain', true);
INSERT INTO public.religion VALUES (107, 'PAR', 'Parsi', true);
INSERT INTO public.religion VALUES (108, 'OTH', 'Other', true);


--
-- Data for Name: student; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student VALUES (1, 'DEMO-S002', NULL, 'Vikram', NULL, 'Shah', 'Vikram Shah', '2003-11-02', 101, 103, 'vikram.shah@demo.edu', '+91-9000000002', 101, 101, 102, NULL, NULL, NULL, '2025-08-01', 'ACTIVE', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.student VALUES (2, 'DEMO-S001', NULL, 'Asha', NULL, 'Rao', 'Asha Rao', '2004-03-12', 102, 105, 'asha.rao@demo.edu', '+91-9000000001', 101, 101, 101, NULL, NULL, NULL, '2025-08-01', 'ACTIVE', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.student VALUES (3, 'DEMO-S003', NULL, 'Meera', NULL, 'Iyer', 'Meera Iyer', '2004-07-25', 102, 101, 'meera.iyer@demo.edu', '+91-9000000003', 101, 101, 103, NULL, NULL, NULL, '2025-08-01', 'ACTIVE', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: admission_application; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.admission_application VALUES (1, 'DEMO-APPLICATION-001', 1, 3, 1, 1, 1, 101, '2025-07-10', 'ADMITTED', 'ELIGIBLE', 'Admitted on the strength of the entrance examination score.', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.admission_application VALUES (2, 'DEMO-APPLICATION-002', 2, NULL, 1, 1, 1, 101, '2025-08-05', 'UNDER_REVIEW', 'PENDING', 'Documents are still being verified.', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: payment_mode; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.payment_mode VALUES (1, 'CASH', 'Cash', false, false, true);
INSERT INTO public.payment_mode VALUES (2, 'CARD', 'Card', true, true, true);
INSERT INTO public.payment_mode VALUES (3, 'UPI', 'UPI', true, true, true);
INSERT INTO public.payment_mode VALUES (4, 'NET_BANKING', 'Net Banking', true, true, true);
INSERT INTO public.payment_mode VALUES (5, 'BANK_TRANSFER', 'Bank Transfer', true, false, true);
INSERT INTO public.payment_mode VALUES (6, 'CHEQUE', 'Cheque', true, false, true);
INSERT INTO public.payment_mode VALUES (7, 'DEMAND_DRAFT', 'Demand Draft', true, false, true);
INSERT INTO public.payment_mode VALUES (8, 'PAYMENT_GATEWAY', 'Payment Gateway', true, true, true);
INSERT INTO public.payment_mode VALUES (9, 'SCHOLARSHIP', 'Scholarship Credit', true, false, true);
INSERT INTO public.payment_mode VALUES (10, 'SPONSOR', 'Sponsor Payment', true, false, true);
INSERT INTO public.payment_mode VALUES (11, 'ADJUSTMENT', 'Account Adjustment', true, false, true);


--
-- Data for Name: student_financial_account; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_financial_account VALUES (1, 3, 'DEMO-FIN-003', 'ACTIVE', 0.00, 0.00, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.student_financial_account VALUES (2, 2, 'DEMO-FIN-001', 'ACTIVE', 0.00, 0.00, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.student_financial_account VALUES (3, 1, 'DEMO-FIN-002', 'ACTIVE', 0.00, 0.00, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: payment_transaction; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.payment_transaction VALUES (2, 'DEMO-PAY-002', 1, 1, '2025-07-12 09:45:00+00', 3, 50000.00, 'INR', 'SUCCESS', 'DEMO-UPI', 'DEMO-UPI-TXN-0002', NULL, NULL, NULL, NULL, 'Meera Iyer', '+91-9000000003', NULL, 'Admission fee paid against DEMO-APPLICATION-001.', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.payment_transaction VALUES (1, 'DEMO-PAY-001', 1, NULL, '2025-08-20 10:30:00+00', 3, 50000.00, 'INR', 'PARTIALLY_REFUNDED', 'DEMO-UPI', 'DEMO-UPI-TXN-0001', NULL, NULL, NULL, NULL, 'Meera Iyer', '+91-9000000003', NULL, 'Part payment against DEMO-FEA-003.', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: admission_payment; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.admission_payment VALUES (1, 1, 2, '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: announcement_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.announcement_type VALUES (1, 'DEMO-GENERAL', 'Demo General', true);
INSERT INTO public.announcement_type VALUES (2, 'DEMO-ACADEMIC', 'Demo Academic', true);
INSERT INTO public.announcement_type VALUES (3, 'DEMO-EXAM', 'Demo Examination', true);


--
-- Data for Name: announcement; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.announcement VALUES (1, 2, 1, 'Mid semester study leave', 'The mid semester study leave runs from 2025-10-01 to 2025-10-07.', '2025-09-25 09:00:00+00', '2025-10-08 09:00:00+00', 'APPROVED', 'STUDENTS', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.announcement VALUES (2, 1, NULL, 'Demo University orientation', 'The orientation for the odd semester starts on 2025-08-04 in the academic block.', '2025-08-01 09:00:00+00', NULL, 'APPROVED', 'ALL', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: file_object; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.file_object VALUES (1, 'supabase-storage', 'DEMO/employee/DEMO-E001/pan/pan-card.pdf', 'pan-card.pdf', 'application/pdf', 45056, '3d3f73b71b23cb3d62499bcb2114ddcaae5d35020dbb907b57ad5983b3ac90ed', '2025-09-02 09:00:00+00', 'pan-card.pdf', NULL, 'pdf', 'HIGHLY_RESTRICTED', false, NULL, '2026-12-18 13:30:31.683619+00', NULL, NULL, 'CLEAN', '2025-09-02 09:00:00+00');
INSERT INTO public.file_object VALUES (2, 'supabase-storage', 'DEMO/student/DEMO-S003/migration-certificate.pdf', 'migration-certificate.pdf', 'application/pdf', 98304, '7442ec115f77c6248beabbc12f678b93535ca725f4a44006b40338839a0d9c4d', '2025-08-14 10:15:00+00', 'migration-certificate.pdf', NULL, 'pdf', 'INTERNAL', false, NULL, '2026-12-18 13:30:31.683619+00', NULL, NULL, 'CLEAN', '2025-08-14 10:15:00+00');
INSERT INTO public.file_object VALUES (3, 'supabase-storage', 'DEMO/employee/DEMO-E001/qualification/phd-award-certificate.pdf', 'phd-award-certificate.pdf', 'application/pdf', 245760, '729224069944ef7c51a4d8a25a23e15cd137525e3f1cdda1969deeacc0f53ee6', '2025-09-01 09:00:00+00', 'phd-award-certificate.pdf', NULL, 'pdf', 'CONFIDENTIAL', false, NULL, '2026-12-18 13:30:31.683619+00', NULL, NULL, 'CLEAN', '2025-09-01 09:00:00+00');
INSERT INTO public.file_object VALUES (4, 'supabase-storage', 'DEMO/employee/DEMO-E001/aadhaar/e-aadhaar.pdf', 'e-aadhaar.pdf', 'application/pdf', 61440, 'ca8c07baeca27678544329c151343f84917737881384db4d1427dd82bad4871c', '2025-09-02 09:05:00+00', 'e-aadhaar.pdf', NULL, 'pdf', 'HIGHLY_RESTRICTED', false, NULL, '2026-12-18 13:30:31.683619+00', NULL, NULL, 'CLEAN', '2025-09-02 09:05:00+00');
INSERT INTO public.file_object VALUES (5, 'supabase-storage', 'DEMO/employee/DEMO-E002/qualification/masters-degree-certificate.pdf', 'masters-degree-certificate.pdf', 'application/pdf', 204800, '2013281572f6d97412031543ce469af049784601faecf5b59880656d357152f1', '2025-09-01 09:05:00+00', 'masters-degree-certificate.pdf', NULL, 'pdf', 'CONFIDENTIAL', false, NULL, '2026-12-18 13:30:31.683619+00', NULL, NULL, 'CLEAN', '2025-09-01 09:05:00+00');
INSERT INTO public.file_object VALUES (6, 'supabase-storage', 'DEMO/employee/DEMO-E001/general/appointment-letter.pdf', 'appointment-letter.pdf', 'application/pdf', 53248, '2ace404bfc0ccaa5f6764a2aba7e0bd4ae066ddbdc196ed5303f279215ade4c2', '2025-09-01 09:15:00+00', 'appointment-letter.pdf', NULL, 'pdf', 'CONFIDENTIAL', false, NULL, '2026-12-18 13:30:31.683619+00', NULL, NULL, 'CLEAN', '2025-09-01 09:15:00+00');
INSERT INTO public.file_object VALUES (7, 'supabase-storage', 'DEMO/student/DEMO-S001/marks-card-sem1.pdf', 'marks-card-sem1.pdf', 'application/pdf', 184320, 'd96bf84faab25084685228fb1caafbc0d30e72ffec0d4fa5be5edd54645d12ff', '2025-08-10 09:00:00+00', 'marks-card-sem1.pdf', NULL, 'pdf', 'INTERNAL', false, NULL, '2026-12-18 13:30:31.683619+00', NULL, NULL, 'CLEAN', '2025-08-10 09:00:00+00');
INSERT INTO public.file_object VALUES (8, 'supabase-storage', 'DEMO/employee/DEMO-E002/general/staff-identity-card.pdf', 'staff-identity-card.pdf', 'application/pdf', 30720, 'd21d1198d67740f2d0b9002c6a916385e1d4cd6520636ec0e0a7d1b52667b285', '2025-09-01 09:20:00+00', 'staff-identity-card.pdf', NULL, 'pdf', 'INTERNAL', false, NULL, '2026-12-18 13:30:31.683619+00', NULL, NULL, 'CLEAN', '2025-09-01 09:20:00+00');
INSERT INTO public.file_object VALUES (9, 'supabase-storage', 'DEMO/student/DEMO-S002/consolidated-marks-sem1.pdf', 'consolidated-marks-sem1.pdf', 'application/pdf', 156800, '5a8d16b98f68f4d22c36ec82f8fe5169c8ea2450a127588b8c3e67caeadf8a4e', '2025-08-12 09:30:00+00', 'consolidated-marks-sem1.pdf', NULL, 'pdf', 'INTERNAL', false, NULL, '2026-12-18 13:30:31.683619+00', NULL, NULL, 'CLEAN', '2025-08-12 09:30:00+00');
INSERT INTO public.file_object VALUES (10, 'supabase-storage', 'DEMO/employee/DEMO-E002/bank/bank-confirmation.pdf', 'bank-confirmation.pdf', 'application/pdf', 36864, '6f6d50be5040b199c074529e3c7174052d642285ab00d8c82abef1b090c39636', '2025-09-02 09:10:00+00', 'bank-confirmation.pdf', NULL, 'pdf', 'HIGHLY_RESTRICTED', false, NULL, '2026-12-18 13:30:31.683619+00', NULL, NULL, 'CLEAN', '2025-09-02 09:10:00+00');
INSERT INTO public.file_object VALUES (11, 'supabase-storage', 'DEMO/employee/DEMO-E001/experience/relieving-letter.pdf', 'relieving-letter.pdf', 'application/pdf', 40960, '595423f7e88720156b02542022b36918f359100890fc0bf9162136f15be46e90', '2025-09-01 09:10:00+00', 'relieving-letter.pdf', NULL, 'pdf', 'CONFIDENTIAL', false, NULL, '2026-12-18 13:30:31.683619+00', NULL, NULL, 'CLEAN', '2025-09-01 09:10:00+00');
INSERT INTO public.file_object VALUES (12, 'supabase-storage', 'DEMO/certificate/DEMO-CERT-REQ-003-bonafide.pdf', 'bonafide-certificate.pdf', 'application/pdf', 65536, 'f4493f51bb6d47b4b9f5f6dc75032a5d44f97c17acad092089bc8a8f2e061d6e', '2025-09-10 12:05:00+00', 'bonafide-certificate.pdf', NULL, 'pdf', 'CONFIDENTIAL', false, NULL, '2026-12-18 13:30:31.683619+00', NULL, NULL, 'CLEAN', '2025-09-10 12:05:00+00');
INSERT INTO public.file_object VALUES (13, 'supabase-storage', 'DEMO/student/DEMO-S001/activity/athletics-participation-certificate.pdf', 'athletics-participation-certificate.pdf', 'application/pdf', 131072, 'c2e5d1f3a4b60798879a5b4c3d2e1f0a9b8c7d6e5f4a3b2c1d0e9f8a7b6c5d4e', '2025-09-28 11:00:00+00', 'athletics-participation-certificate.pdf', NULL, 'pdf', 'INTERNAL', false, 1, '2026-12-18 13:30:31.683619+00', NULL, NULL, 'CLEAN', '2025-09-28 11:00:00+00');
INSERT INTO public.file_object VALUES (14, 'supabase-storage', 'DEMO/announcement/demo-university-orientation-brochure.pdf', 'demo-university-orientation-brochure.pdf', 'application/pdf', 196608, 'd3f6e2a4b5c70899a8b6c5d4e3f2a1b0c9d8e7f6a5b4c3d2e1f0a9b8c7d6e5f4', '2025-08-01 09:30:00+00', 'demo-university-orientation-brochure.pdf', NULL, 'pdf', 'PUBLIC', false, 1, '2026-12-18 13:30:31.683619+00', NULL, NULL, 'CLEAN', '2025-08-01 09:30:00+00');
INSERT INTO public.file_object VALUES (15, 'supabase-storage', 'DEMO/employee/DEMO-E001/publication/attendance-analytics-paper.pdf', 'attendance-analytics-paper.pdf', 'application/pdf', 262144, 'b1f4c0d2e3a5968778695a4b3c2d1e0f9a8b7c6d5e4f3a2b1c0d9e8f7a6b5c4d', '2025-09-30 10:00:00+00', 'attendance-analytics-paper.pdf', NULL, 'pdf', 'CONFIDENTIAL', false, 1, '2026-12-18 13:30:31.683619+00', NULL, NULL, 'CLEAN', '2025-09-30 10:00:00+00');
INSERT INTO public.file_object VALUES (16, 'supabase-storage', 'DEMO/student/DEMO-S002/activity/hackathon-participation-certificate.pdf', 'hackathon-participation-certificate.pdf', 'application/pdf', 131072, 'a4c7e91b2d5f60831a4c7e91b2d5f60831a4c7e91b2d5f60831a4c7e91b2d5f6', '2025-09-13 11:00:00+00', 'hackathon-participation-certificate.pdf', NULL, 'pdf', 'INTERNAL', false, 1, '2026-12-18 13:30:31.683619+00', NULL, NULL, 'CLEAN', '2025-09-13 11:00:00+00');


--
-- Data for Name: announcement_attachment; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.announcement_attachment VALUES (2, 14, 1);


--
-- Data for Name: approval_status; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.approval_status VALUES (1, 'DRAFT', 'Draft', false, true);
INSERT INTO public.approval_status VALUES (2, 'SUBMITTED', 'Submitted', false, true);
INSERT INTO public.approval_status VALUES (3, 'UNDER_REVIEW', 'Under Review', false, true);
INSERT INTO public.approval_status VALUES (4, 'APPROVED', 'Approved', true, true);
INSERT INTO public.approval_status VALUES (5, 'REJECTED', 'Rejected', true, true);
INSERT INTO public.approval_status VALUES (6, 'ARCHIVED', 'Archived', true, true);


--
-- Data for Name: course_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.course_category VALUES (1, 'DEMO-CORE', 'Core', true, true, true);
INSERT INTO public.course_category VALUES (2, 'DEMO-ELECTIVE', 'Elective', true, true, true);
INSERT INTO public.course_category VALUES (3, 'DEMO-SKILL', 'Skill', false, false, true);


--
-- Data for Name: course_catalog; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.course_catalog VALUES (1, 1, 1, 'DEMO-CS101', 'Programming Fundamentals', NULL, 'THEORY', 4.0, 0.0, 0.0, 2.0, 4.0, '2025-06-01', NULL, true);
INSERT INTO public.course_catalog VALUES (2, 1, 1, 'DEMO-CS102', 'Data Structures and Algorithms', NULL, 'THEORY_LAB', 3.0, 0.0, 2.0, 1.0, 4.0, '2025-06-01', NULL, true);
INSERT INTO public.course_catalog VALUES (3, 1, 1, 'DEMO-CS103', 'Programming Laboratory', NULL, 'THEORY_LAB', 0.0, 0.0, 4.0, 0.0, 2.0, '2025-06-01', NULL, true);
INSERT INTO public.course_catalog VALUES (4, 2, 1, 'DEMO-MGT101', 'Principles of Management', NULL, 'THEORY', 3.0, 0.0, 0.0, 1.0, 3.0, '2025-06-01', NULL, true);


--
-- Data for Name: curriculum_scheme; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.curriculum_scheme VALUES (1, 1, NULL, 'DEMO-UGCS-2025', 'UG Computer Science 2025', 2025, 120.0, '2025-06-01', NULL, 'ACTIVE');


--
-- Data for Name: semester; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.semester VALUES (1, 2, 'Semester 2');
INSERT INTO public.semester VALUES (2, 5, 'Semester 5');
INSERT INTO public.semester VALUES (3, 6, 'Semester 6');
INSERT INTO public.semester VALUES (4, 4, 'Semester 4');
INSERT INTO public.semester VALUES (5, 1, 'Semester 1');
INSERT INTO public.semester VALUES (6, 3, 'Semester 3');


--
-- Data for Name: curriculum_course; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.curriculum_course VALUES (1, 1, 5, 1, 1, true, NULL, 1, 30.00, 70.00, 40.00, 120);
INSERT INTO public.curriculum_course VALUES (2, 1, 1, 2, 1, true, NULL, 3, 30.00, 70.00, 40.00, 120);
INSERT INTO public.curriculum_course VALUES (3, 1, 5, 3, 1, true, NULL, 2, 30.00, 70.00, 40.00, 120);


--
-- Data for Name: programme_term_offering; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.programme_term_offering VALUES (1, 1, 1, 1, DEFAULT, 1, 5, 'ACTIVE');


--
-- Data for Name: course_offering; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.course_offering VALUES (1, 1, 1, 1, 'DEMO-CS101', 60, 'ACTIVE');
INSERT INTO public.course_offering VALUES (2, 1, 3, 3, 'DEMO-CS103', 60, 'ACTIVE');


--
-- Data for Name: assessment_component; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.assessment_component VALUES (1, 1, 'END', 'End Semester Examination', 'OTHER', 70.00, 60.00, true);
INSERT INTO public.assessment_component VALUES (2, 1, 'IA1', 'Internal Assessment 1', 'INTERNAL_TEST', 30.00, 40.00, true);
INSERT INTO public.assessment_component VALUES (3, 2, 'END', 'End Semester Examination', 'OTHER', 70.00, 60.00, true);
INSERT INTO public.assessment_component VALUES (4, 2, 'IA1', 'Internal Assessment 1', 'INTERNAL_TEST', 30.00, 40.00, true);


--
-- Data for Name: assessment_event; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.assessment_event VALUES (1, 3, 2, 1, 'End Semester Examination', '2025-11-07', '09:00:00', '12:00:00', 70.00, NULL, 'Laboratory end semester examination.', 'PUBLISHED');
INSERT INTO public.assessment_event VALUES (2, 4, 2, 1, 'Internal Assessment 1', '2025-09-12', '10:15:00', '11:15:00', 30.00, NULL, 'Laboratory internal assessment.', 'PUBLISHED');
INSERT INTO public.assessment_event VALUES (3, 1, 1, 1, 'End Semester Examination', '2025-11-05', '09:00:00', '12:00:00', 70.00, NULL, 'End semester examination paper.', 'PUBLISHED');
INSERT INTO public.assessment_event VALUES (4, 2, 1, 1, 'Internal Assessment 1', '2025-09-10', '10:15:00', '11:15:00', 30.00, NULL, 'First internal assessment of the odd semester.', 'PUBLISHED');


--
-- Data for Name: attendance_status; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.attendance_status VALUES (101, 'PRESENT', 'Present (Default)', true, true);
INSERT INTO public.attendance_status VALUES (102, 'ABSENT', 'Absent (Default)', false, true);
INSERT INTO public.attendance_status VALUES (103, 'LATE', 'Late (Default)', true, true);
INSERT INTO public.attendance_status VALUES (104, 'EXCUSED', 'Excused', false, true);
INSERT INTO public.attendance_status VALUES (105, 'ON_LEAVE', 'On Leave', false, true);


--
-- Data for Name: land; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.land VALUES (1, 1, 'Main Campus Plot', 'DEMO-SURVEY-001', 120000.00, 'Survey 114, Demonstration Road, Bengaluru 560064', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.land VALUES (2, 1, 'Sports Ground Plot', 'DEMO-SURVEY-002', 45000.00, 'Survey 115, Demonstration Road, Bengaluru 560064', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: building; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.building VALUES (1, 1, 'DEMO-BLDG-A', 'Academic Block A', true, 1, 3, 2015);


--
-- Data for Name: floor; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.floor VALUES (1, 1, 1, 'First Floor', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.floor VALUES (2, 1, 0, 'Ground Floor', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.floor VALUES (3, 1, 2, 'Second Floor', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: room; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.room VALUES (1, 1, 'DEMO-101', 'Lecture Hall 101', 'CLASSROOM', 60, true, 2, 920.50);


--
-- Data for Name: class_section; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.class_section VALUES (1, 1, 'DEMO-A', 'Section A', 60, 1, true);


--
-- Data for Name: class_batch; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.class_batch VALUES (1, 1, 'DEMO-B1', 'Batch 1', 30, true);


--
-- Data for Name: course_offering_section; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.course_offering_section VALUES (1, 1, 1, 1, NULL, DEFAULT, 'LECTURE');
INSERT INTO public.course_offering_section VALUES (2, 2, 1, 1, 1, DEFAULT, 'PRACTICAL');


--
-- Data for Name: employment_source; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.employment_source VALUES (1, 'INSTITUTION', 'Institution Employee', false, 'Person directly engaged by the institution', true, '2026-11-03 18:30:07.667768+00', '2026-11-03 18:30:07.667768+00');
INSERT INTO public.employment_source VALUES (2, 'EXTERNAL_AGENCY', 'External Agency', true, 'Person supplied by a contracted external agency', true, '2026-11-03 18:30:07.667768+00', '2026-11-03 18:30:07.667768+00');


--
-- Data for Name: external_agency; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.external_agency VALUES (1, 1, 'DEMO-AGENCY-002', 'Demo Housekeeping Services', 'Facility management', 'Latha Iyer', '+91-9000000202', 'facilities@demo-univ.edu', '2025-07-01', '2026-06-30', '2 Campus Road, Haveri', true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.external_agency VALUES (2, 1, 'DEMO-AGENCY-001', 'Demo Placement Cell', 'Placement and recruitment', 'Kiran Nair', '+91-9000000201', 'placement@demo-univ.edu', '2025-06-01', '2026-05-31', '1 University Road, Haveri', true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: employee; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.employee VALUES (1, 1, 1, NULL, 'DEMO-E002', NULL, 'Suresh', NULL, 'Kumar', 'Suresh Kumar', '1985-09-30', 101, NULL, 'suresh.kumar@demo.edu', '+91-9000000012', NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-01', 'REGULAR', 'ACTIVE', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.employee VALUES (2, 1, 1, NULL, 'DEMO-E001', NULL, 'Anita', NULL, 'Rao', 'Anita Rao', '1978-04-22', 102, NULL, 'anita.rao@demo.edu', '+91-9000000011', NULL, NULL, NULL, NULL, NULL, NULL, '2020-06-01', 'REGULAR', 'ACTIVE', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: faculty_course_assignment; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.faculty_course_assignment VALUES (1, 1, 2, 'PRIMARY_INSTRUCTOR', 16.00, '2025-07-01', '2026-05-31', 'ACTIVE');
INSERT INTO public.faculty_course_assignment VALUES (2, 2, 1, 'LAB_INSTRUCTOR', 12.00, '2025-07-01', '2026-05-31', 'ACTIVE');


--
-- Data for Name: time_slot; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.time_slot VALUES (1, 1, 'DEMO-T1', '09:00:00', '10:00:00', false, true);
INSERT INTO public.time_slot VALUES (2, 1, 'DEMO-T2', '10:15:00', '11:15:00', false, true);
INSERT INTO public.time_slot VALUES (3, 1, 'DEMO-T3', '11:30:00', '12:30:00', false, true);
INSERT INTO public.time_slot VALUES (4, 1, 'DEMO-T4', '13:30:00', '14:30:00', false, true);
INSERT INTO public.time_slot VALUES (5, 1, 'DEMO-T5', '14:45:00', '15:45:00', false, true);


--
-- Data for Name: timetable_session; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.timetable_session VALUES (1, 1, 1, 4, 2, 1, '2025-07-01', '2026-05-31');
INSERT INTO public.timetable_session VALUES (2, 1, 1, 2, 2, 1, '2025-07-01', '2026-05-31');
INSERT INTO public.timetable_session VALUES (3, 1, 1, 5, 1, 1, '2025-07-01', '2026-05-31');
INSERT INTO public.timetable_session VALUES (4, 1, 1, 3, 1, 1, '2025-07-01', '2026-05-31');
INSERT INTO public.timetable_session VALUES (5, 1, 1, 1, 1, 1, '2025-07-01', '2026-05-31');
INSERT INTO public.timetable_session VALUES (6, 2, 2, 5, 5, 1, '2025-07-01', '2026-05-31');
INSERT INTO public.timetable_session VALUES (7, 2, 2, 4, 5, 1, '2025-07-01', '2026-05-31');
INSERT INTO public.timetable_session VALUES (8, 2, 2, 3, 5, 1, '2025-07-01', '2026-05-31');
INSERT INTO public.timetable_session VALUES (9, 2, 2, 2, 5, 1, '2025-07-01', '2026-05-31');
INSERT INTO public.timetable_session VALUES (10, 2, 2, 1, 5, 1, '2025-07-01', '2026-05-31');


--
-- Data for Name: class_session; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.class_session VALUES (1, 1, 1, NULL, '2025-08-06', '09:00:00', '10:00:00', 1, 'LECTURE', 'Control flow and functions', 'Control flow and functions', 2, 'CONDUCTED', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.class_session VALUES (2, 1, 1, NULL, '2025-08-04', '09:00:00', '10:00:00', 1, 'LECTURE', 'Introduction to programming', 'Introduction to programming', 1, 'CONDUCTED', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.class_session VALUES (3, 2, 2, NULL, '2025-08-08', '14:45:00', '15:45:00', 1, 'PRACTICAL', 'Programming laboratory 1', 'Programming laboratory 1', 1, 'CONDUCTED', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: student_programme_enrolment; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_programme_enrolment VALUES (1, 3, 1, 1, 1, 1, 101, '2025-08-01', 5, '2028-05-31', 'ACTIVE');
INSERT INTO public.student_programme_enrolment VALUES (2, 1, 1, 1, 1, 1, 101, '2025-08-01', 5, '2028-05-31', 'ACTIVE');
INSERT INTO public.student_programme_enrolment VALUES (3, 2, 1, 1, 1, 1, 101, '2025-08-01', 5, '2028-05-31', 'ACTIVE');


--
-- Data for Name: student_term_registration; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_term_registration VALUES (1, 2, 1, 1, 1, 'DEMO-R002', '2025-07-20', 'REGISTERED');
INSERT INTO public.student_term_registration VALUES (2, 3, 1, 1, 1, 'DEMO-R001', '2025-07-20', 'REGISTERED');
INSERT INTO public.student_term_registration VALUES (3, 1, 1, 1, 1, 'DEMO-R003', '2025-07-20', 'REGISTERED');


--
-- Data for Name: student_course_registration; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_course_registration VALUES (1, 1, 1, 'REGULAR', '2025-07-21', 'REGISTERED');
INSERT INTO public.student_course_registration VALUES (2, 1, 2, 'REGULAR', '2025-07-21', 'REGISTERED');
INSERT INTO public.student_course_registration VALUES (3, 2, 1, 'REGULAR', '2025-07-21', 'REGISTERED');
INSERT INTO public.student_course_registration VALUES (4, 2, 2, 'REGULAR', '2025-07-21', 'REGISTERED');
INSERT INTO public.student_course_registration VALUES (5, 3, 1, 'REGULAR', '2025-07-21', 'REGISTERED');
INSERT INTO public.student_course_registration VALUES (6, 3, 2, 'REGULAR', '2025-07-21', 'REGISTERED');


--
-- Data for Name: course_offering_section_student; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.course_offering_section_student VALUES (1, 1, 1, 1, 'ACTIVE', '2025-07-21', NULL);
INSERT INTO public.course_offering_section_student VALUES (2, 2, 2, 2, 'ACTIVE', '2025-07-21', NULL);
INSERT INTO public.course_offering_section_student VALUES (3, 1, 3, 1, 'ACTIVE', '2025-07-21', NULL);
INSERT INTO public.course_offering_section_student VALUES (4, 2, 4, 2, 'ACTIVE', '2025-07-21', NULL);
INSERT INTO public.course_offering_section_student VALUES (5, 1, 5, 1, 'ACTIVE', '2025-07-21', NULL);
INSERT INTO public.course_offering_section_student VALUES (6, 2, 6, 2, 'ACTIVE', '2025-07-21', NULL);


--
-- Data for Name: student_attendance; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_attendance VALUES (1, 5, 1, 101, '2025-08-06 10:00:00+00', NULL, NULL);
INSERT INTO public.student_attendance VALUES (1, 1, 1, 103, '2025-08-06 10:00:00+00', NULL, 'Arrived ten minutes late.');
INSERT INTO public.student_attendance VALUES (1, 3, 1, 101, '2025-08-06 10:00:00+00', NULL, NULL);
INSERT INTO public.student_attendance VALUES (2, 5, 1, 101, '2025-08-04 10:00:00+00', NULL, NULL);
INSERT INTO public.student_attendance VALUES (2, 1, 1, 101, '2025-08-04 10:00:00+00', NULL, NULL);
INSERT INTO public.student_attendance VALUES (2, 3, 1, 101, '2025-08-04 10:00:00+00', NULL, NULL);
INSERT INTO public.student_attendance VALUES (3, 6, 2, 102, '2025-08-08 15:45:00+00', NULL, 'Absent for the programming laboratory.');
INSERT INTO public.student_attendance VALUES (3, 2, 2, 101, '2025-08-08 15:45:00+00', NULL, NULL);
INSERT INTO public.student_attendance VALUES (3, 4, 2, 101, '2025-08-08 15:45:00+00', NULL, NULL);


--
-- Data for Name: attendance_correction_request; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: award_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.award_category VALUES (1, 'ACADEMIC', 'Academic Award', true);
INSERT INTO public.award_category VALUES (2, 'RESEARCH', 'Research Award', true);
INSERT INTO public.award_category VALUES (3, 'TEACHING', 'Teaching Award', true);
INSERT INTO public.award_category VALUES (4, 'PROFESSIONAL', 'Professional Award', true);
INSERT INTO public.award_category VALUES (5, 'SERVICE', 'Service Recognition', true);
INSERT INTO public.award_category VALUES (6, 'SPORTS', 'Sports Award', true);
INSERT INTO public.award_category VALUES (7, 'CULTURAL', 'Cultural Award', true);
INSERT INTO public.award_category VALUES (8, 'OTHER', 'Other Award', true);


--
-- Data for Name: awarding_body_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.awarding_body_type VALUES (1, 'BOARD', 'Board', true);
INSERT INTO public.awarding_body_type VALUES (2, 'UNIVERSITY', 'University', true);
INSERT INTO public.awarding_body_type VALUES (3, 'AUTONOMOUS_BODY', 'Autonomous Body', true);
INSERT INTO public.awarding_body_type VALUES (4, 'PROFESSIONAL_BODY', 'Professional Body', true);
INSERT INTO public.awarding_body_type VALUES (5, 'OTHER', 'Other', true);


--
-- Data for Name: awarding_body; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.awarding_body VALUES (1, 4, 'Demo Institute of Professional Studies', NULL, 'Mumbai', 101, 101, 'https://demo-prof.example', true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.awarding_body VALUES (2, 1, 'Demo State Board of Higher Education', NULL, 'Bengaluru', 101, 101, 'https://demo-board.example', true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.awarding_body VALUES (3, 2, 'Demo University', 'PRIVATE', 'Haveri', 101, 101, 'https://demo-univ.edu', true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: building_document; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.building_document VALUES (1, 1, 'FIRE_NOC', 'Fire safety NOC - Academic Block A', 'DEMO-FNOC-2026-1177', '2026-04-01', '2027-03-31', NULL, 'Renewed every year with the fire officer''s inspection', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.building_document VALUES (2, 1, 'COMPLETION_CERTIFICATE', 'Completion certificate - Academic Block A', 'DEMO-CC-2015-0431', '2015-05-20', NULL, NULL, 'Issued by the city corporation on completion', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.building_document VALUES (3, 1, 'OCCUPANCY_CERTIFICATE', 'Occupancy certificate - Academic Block A', 'DEMO-OC-2015-0388', '2015-06-30', NULL, NULL, 'Issued before the first academic year in the building', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: calendar; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.calendar VALUES (1, 'TERM', 2, 'Term Schedule - 2026-27', 'Term commencement, end of term and examination dates per course.', '2026-08-03', '2026-12-12', true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar VALUES (2, 'ACADEMIC', 2, 'Calendar of Events - Odd Semester 2026-27', 'Weekly calendar of events for the 3rd, 5th and 7th semester and the 1st semester, as published by the registrar''s office.', '2026-08-03', '2026-11-30', true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: calendar_term_schedule; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.calendar_term_schedule VALUES (1, 1, '7th Sem B.E & 3rd Sem BBA, BCA, MCA (Int.) & B.Com', '2026-08-03', '2026-11-24', '2026-11-28', '2026-12-07', '2026-12-05', '2026-12-12', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_term_schedule VALUES (2, 1, '1st Sem BBA, BCA, MCA (Int.), B.Com & B.Sc (FAD)', '2026-08-03', '2026-11-30', '2026-12-03', '2026-12-07', '2026-12-10', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: calendar_week; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.calendar_week VALUES (1, 2, 1, 'Aug', '2026-08-03', '2026-08-09', 6, 'Registration Day: 3rd Aug; Commencement of 3rd & 5th Sem: 3rd Aug; 1st Sem Student Induction Program: 3rd to 6th Aug', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (2, 2, 2, 'Aug', '2026-08-10', '2026-08-16', 6, 'Last date for the registration: 10th Aug; Independence Day: 15th Aug', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (3, 2, 3, 'Aug', '2026-08-17', '2026-08-23', 6, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (4, 2, 4, 'Aug', '2026-08-24', '2026-08-30', 5, 'Id-Milad: 26th Aug', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (5, 2, 5, 'Sept', '2026-08-31', '2026-09-06', 6, 'Class Committee Meeting-1: 31st Aug & 1st Sept; Monthly attendance report: 1st Sept', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (6, 2, 6, 'Sept', '2026-09-07', '2026-09-13', 6, 'Formative Feedback: 7th to 9th Sept', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (7, 2, 7, 'Sept', '2026-09-14', '2026-09-20', 5, 'Ganesh Chathurthi: 14th Sept', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (8, 2, 8, 'Sept', '2026-09-21', '2026-09-27', 6, 'Minor - 1: 21st & 23rd Sept; Student Counselling: 24th to 30th Sept; Last date for Remedial/Make-up minor - 1: 25th Sept; Make-Up Minor - 1: 26th Sept', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (9, 2, 9, 'Sept', '2026-09-28', '2026-10-04', 5, 'Class Committee Meeting-2: 28th & 29th Sept; Minor - 1 Marks Display: 1st Oct; Monthly attendance report: 1st Oct; Gandhi Jayanthi: 2nd Oct', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (10, 2, 10, 'Oct', '2026-10-05', '2026-10-11', 5, 'Working with Friday Time Table: 3rd Oct; Working with Saturday Time Table: 4th Oct; Last date for course (s) dropping: 6th Oct; Mahalaya Amavasya: 10th Oct', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (11, 2, 11, 'Oct', '2026-10-12', '2026-10-18', 6, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (12, 2, 12, 'Oct', '2026-10-19', '2026-10-25', 4, 'Ayudhya Pooja: 19th Oct; Maharishi Valmiki Jayanthi: 20th Oct; Vijayadashami: 21st Oct', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (13, 2, 13, 'Oct', '2026-10-26', '2026-11-01', 5, 'Summative Feedback: 26th Oct; Class Committee Meeting-3: 30th & 31st Oct; Kannada Rajyotsava: 1st Nov', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (14, 2, 14, 'Nov', '2026-11-02', '2026-11-08', 5, 'Monthly attendance report: 2nd Nov; Minor - 2: 5th, 6th & 7th Nov; Student Counselling - 2: 5th to 16th Nov', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (15, 2, 15, 'Nov', '2026-11-09', '2026-11-15', 4, 'Compensatory Holiday: 9th Nov; Deepavali: 10th Nov; Last date for applying to Make-Up minor - 2: 11th Nov; Make-Up Minor - 2: 12th & 13th Nov', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (16, 2, 16, 'Nov', '2026-11-16', '2026-11-22', 6, 'Minor - 2 Marks Display: 17th Nov; Last date for course (s) withdrawl: 21st Nov', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (17, 2, 17, 'Nov', '2026-11-23', '2026-11-29', 6, '3rd & 7th Sem Final attendance/Marks display: 24th Nov; End Term for 3rd & 5th Sem: 24th Nov', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week VALUES (18, 2, 18, 'Nov', '2026-11-30', '2026-12-06', 1, '1st Sem Final attendance/Marks Display: 30th Nov; End of Term for 1st Sem: 30th Nov', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: holiday; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.holiday VALUES (1, 2, '2026-08-15', 'Independence Day', 'GAZETTED', false, 'National holiday', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.holiday VALUES (2, 2, '2026-08-26', 'Id-Milad / Prophet''s Birthday', 'GAZETTED', false, 'National holiday', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.holiday VALUES (3, 2, '2026-09-14', 'Ganesh Chaturthi', 'GAZETTED', false, 'State holiday', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.holiday VALUES (4, 2, '2026-10-02', 'Gandhi Jayanthi', 'GAZETTED', false, 'National holiday', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.holiday VALUES (5, 2, '2026-10-10', 'Mahalaya Amavasya', 'GAZETTED', false, 'State holiday', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.holiday VALUES (6, 2, '2026-10-19', 'Ayudhya Pooja', 'GAZETTED', false, 'State holiday', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.holiday VALUES (7, 2, '2026-10-20', 'Maharishi Valmiki Jayanthi', 'GAZETTED', false, 'State holiday', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.holiday VALUES (8, 2, '2026-10-21', 'Vijayadashami', 'GAZETTED', false, 'State holiday', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.holiday VALUES (9, 2, '2026-11-01', 'Kannada Rajyotsava', 'GAZETTED', false, 'State holiday', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.holiday VALUES (10, 2, '2026-11-09', 'Compensatory Holiday', 'INSTITUTIONAL', false, 'Compensating the Deepavali week', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.holiday VALUES (11, 2, '2026-11-10', 'Deepavali', 'GAZETTED', false, 'Festival of lights', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: calendar_week_day; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.calendar_week_day VALUES (1, 1, 0, '2026-08-03', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (2, 1, 1, '2026-08-04', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (3, 1, 2, '2026-08-05', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (4, 1, 3, '2026-08-06', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (5, 1, 4, '2026-08-07', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (6, 1, 5, '2026-08-08', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (7, 1, 6, '2026-08-09', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (8, 2, 0, '2026-08-10', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (9, 2, 1, '2026-08-11', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (10, 2, 2, '2026-08-12', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (11, 2, 3, '2026-08-13', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (12, 2, 4, '2026-08-14', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (13, 2, 5, '2026-08-15', 'HOLIDAY', 1, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (14, 2, 6, '2026-08-16', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (15, 3, 0, '2026-08-17', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (16, 3, 1, '2026-08-18', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (17, 3, 2, '2026-08-19', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (18, 3, 3, '2026-08-20', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (19, 3, 4, '2026-08-21', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (20, 3, 5, '2026-08-22', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (21, 3, 6, '2026-08-23', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (22, 4, 0, '2026-08-24', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (23, 4, 1, '2026-08-25', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (24, 4, 2, '2026-08-26', 'HOLIDAY', 2, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (25, 4, 3, '2026-08-27', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (26, 4, 4, '2026-08-28', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (27, 4, 5, '2026-08-29', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (28, 4, 6, '2026-08-30', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (29, 5, 0, '2026-08-31', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (30, 5, 1, '2026-09-01', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (31, 5, 2, '2026-09-02', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (32, 5, 3, '2026-09-03', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (33, 5, 4, '2026-09-04', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (34, 5, 5, '2026-09-05', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (35, 5, 6, '2026-09-06', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (36, 6, 0, '2026-09-07', 'MARKS_DISPLAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (37, 6, 1, '2026-09-08', 'MARKS_DISPLAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (38, 6, 2, '2026-09-09', 'MARKS_DISPLAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (39, 6, 3, '2026-09-10', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (40, 6, 4, '2026-09-11', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (41, 6, 5, '2026-09-12', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (42, 6, 6, '2026-09-13', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (43, 7, 0, '2026-09-14', 'HOLIDAY', 3, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (44, 7, 1, '2026-09-15', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (45, 7, 2, '2026-09-16', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (46, 7, 3, '2026-09-17', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (47, 7, 4, '2026-09-18', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (48, 7, 5, '2026-09-19', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (49, 7, 6, '2026-09-20', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (50, 8, 0, '2026-09-21', 'REMEDIAL_CLASS', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (51, 8, 1, '2026-09-22', 'REMEDIAL_CLASS', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (52, 8, 2, '2026-09-23', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (53, 8, 3, '2026-09-24', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (54, 8, 4, '2026-09-25', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (55, 8, 5, '2026-09-26', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (56, 8, 6, '2026-09-27', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (57, 9, 0, '2026-09-28', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (58, 9, 1, '2026-09-29', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (59, 9, 2, '2026-09-30', 'MAKEUP_EXAM', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (60, 9, 3, '2026-10-01', 'MAKEUP_EXAM', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (61, 9, 4, '2026-10-02', 'HOLIDAY', 4, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (62, 9, 5, '2026-10-03', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (63, 9, 6, '2026-10-04', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (64, 10, 0, '2026-10-05', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (65, 10, 1, '2026-10-06', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (66, 10, 2, '2026-10-07', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (67, 10, 3, '2026-10-08', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (68, 10, 4, '2026-10-09', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (69, 10, 5, '2026-10-10', 'HOLIDAY', 5, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (70, 10, 6, '2026-10-11', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (71, 11, 0, '2026-10-12', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (72, 11, 1, '2026-10-13', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (73, 11, 2, '2026-10-14', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (74, 11, 3, '2026-10-15', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (75, 11, 4, '2026-10-16', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (76, 11, 5, '2026-10-17', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (77, 11, 6, '2026-10-18', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (78, 12, 0, '2026-10-19', 'HOLIDAY', 6, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (79, 12, 1, '2026-10-20', 'HOLIDAY', 7, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (80, 12, 2, '2026-10-21', 'HOLIDAY', 8, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (81, 12, 3, '2026-10-22', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (82, 12, 4, '2026-10-23', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (83, 12, 5, '2026-10-24', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (84, 12, 6, '2026-10-25', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (85, 13, 0, '2026-10-26', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (86, 13, 1, '2026-10-27', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (87, 13, 2, '2026-10-28', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (88, 13, 3, '2026-10-29', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (89, 13, 4, '2026-10-30', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (90, 13, 5, '2026-10-31', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (91, 13, 6, '2026-11-01', 'HOLIDAY', 9, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (92, 14, 0, '2026-11-02', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (93, 14, 1, '2026-11-03', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (94, 14, 2, '2026-11-04', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (95, 14, 3, '2026-11-05', 'MINOR_EXAM', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (96, 14, 4, '2026-11-06', 'MINOR_EXAM', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (97, 14, 5, '2026-11-07', 'MINOR_EXAM', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (98, 14, 6, '2026-11-08', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (99, 15, 0, '2026-11-09', 'HOLIDAY', 10, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (100, 15, 1, '2026-11-10', 'HOLIDAY', 11, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (101, 15, 2, '2026-11-11', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (102, 15, 3, '2026-11-12', 'MAKEUP_EXAM', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (103, 15, 4, '2026-11-13', 'MAKEUP_EXAM', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (104, 15, 5, '2026-11-14', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (105, 15, 6, '2026-11-15', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (106, 16, 0, '2026-11-16', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (107, 16, 1, '2026-11-17', 'MARKS_DISPLAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (108, 16, 2, '2026-11-18', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (109, 16, 3, '2026-11-19', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (110, 16, 4, '2026-11-20', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (111, 16, 5, '2026-11-21', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (112, 16, 6, '2026-11-22', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (113, 17, 0, '2026-11-23', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (114, 17, 1, '2026-11-24', 'MARKS_DISPLAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (115, 17, 2, '2026-11-25', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (116, 17, 3, '2026-11-26', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (117, 17, 4, '2026-11-27', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (118, 17, 5, '2026-11-28', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (119, 17, 6, '2026-11-29', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (120, 18, 0, '2026-11-30', 'MARKS_DISPLAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (121, 18, 1, '2026-12-01', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (122, 18, 2, '2026-12-02', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (123, 18, 3, '2026-12-03', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (124, 18, 4, '2026-12-04', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (125, 18, 5, '2026-12-05', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.calendar_week_day VALUES (126, 18, 6, '2026-12-06', 'WORKING_DAY', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: certificate_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.certificate_type VALUES (1, 'BONAFIDE', 'Bonafide certificate', true);
INSERT INTO public.certificate_type VALUES (2, 'CHARACTER', 'Character certificate', true);
INSERT INTO public.certificate_type VALUES (3, 'NO_DUES', 'No-dues certificate', true);
INSERT INTO public.certificate_type VALUES (4, 'MIGRATION', 'Migration certificate', true);
INSERT INTO public.certificate_type VALUES (5, 'STUDY', 'Study certificate', true);


--
-- Data for Name: certificate_request; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.certificate_request VALUES (1, 'DEMO-CERT-REQ-003', 3, 3, '2025-09-06 09:45:00+00', 'Applied for a no dues certificate for the transfer application.', 'ISSUED', '2025-09-10 12:00:00+00', 'DEMO-CERT-2025-0003', 12);
INSERT INTO public.certificate_request VALUES (2, 'DEMO-CERT-REQ-002', 1, 2, '2025-09-04 11:30:00+00', 'Applied for a character certificate for a passport application.', 'APPROVED', NULL, NULL, NULL);
INSERT INTO public.certificate_request VALUES (3, 'DEMO-CERT-REQ-001', 2, 1, '2025-09-02 10:00:00+00', 'Applied for a bonafide certificate for a bank loan.', 'SUBMITTED', NULL, NULL, NULL);


--
-- Data for Name: cocurricular_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.cocurricular_category VALUES (1, 'TECHNICAL_EVENT', 'Technical Event', true);
INSERT INTO public.cocurricular_category VALUES (2, 'HACKATHON', 'Hackathon', true);
INSERT INTO public.cocurricular_category VALUES (3, 'PROJECT_EXHIBITION', 'Project Exhibition', true);
INSERT INTO public.cocurricular_category VALUES (4, 'ACADEMIC_COMPETITION', 'Academic Competition', true);
INSERT INTO public.cocurricular_category VALUES (5, 'MENTORING_EVENT', 'Mentoring Event', true);
INSERT INTO public.cocurricular_category VALUES (6, 'JUDGING', 'Judging / Evaluation', true);
INSERT INTO public.cocurricular_category VALUES (7, 'COMMITTEE_ACTIVITY', 'Committee Activity', true);
INSERT INTO public.cocurricular_category VALUES (8, 'OTHER', 'Other Co-Curricular Activity', true);


--
-- Data for Name: external_organization; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.external_organization VALUES (1, 'DEMO-ORG-DEMOCONF', 'Demo Conference Association', 'Demo Conf', 'https://conf.demo-univ.edu', 'office@conf.demo-univ.edu', '+91-9000000102', '2 Conference Avenue', NULL, 'Haveri', 101, 101, '580002', true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.external_organization VALUES (2, 'DEMO-ORG-DEMOFUND', 'Demo Research Council', 'Demo Council', 'https://council.demo-univ.edu', 'grants@demo-univ.edu', '+91-9000000103', '3 Council Road', NULL, 'Haveri', 101, 101, '580003', true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.external_organization VALUES (3, 'DEMO-ORG-DEMOSPON', 'Demo Systems Private Limited', 'Demo Systems', 'https://www.demo-systems.example', 'hr@demo-systems.example', '+91-9000000104', '4 Industrial Layout', NULL, 'Bengaluru', 101, 101, '560001', true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.external_organization VALUES (4, 'DEMO-ORG-DEMOUNIV', 'Demo University Press', 'Demo Press', 'https://press.demo-univ.edu', 'press@demo-univ.edu', '+91-9000000101', '1 University Road', NULL, 'Haveri', 101, 101, '580001', true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: organizer; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.organizer VALUES (1, 1, true);


--
-- Data for Name: participation_level; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.participation_level VALUES (1, 'DEPARTMENT', 'Department', 10, true);
INSERT INTO public.participation_level VALUES (2, 'INSTITUTE', 'Institute', 20, true);
INSERT INTO public.participation_level VALUES (3, 'UNIVERSITY', 'University', 30, true);
INSERT INTO public.participation_level VALUES (4, 'REGIONAL', 'Regional', 40, true);
INSERT INTO public.participation_level VALUES (5, 'STATE', 'State', 50, true);
INSERT INTO public.participation_level VALUES (6, 'NATIONAL', 'National', 60, true);
INSERT INTO public.participation_level VALUES (7, 'INTERNATIONAL', 'International', 70, true);


--
-- Data for Name: role_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.role_type VALUES (1, 'AUTHOR', 'Author', NULL, true);
INSERT INTO public.role_type VALUES (2, 'CO_AUTHOR', 'Co-Author', NULL, true);
INSERT INTO public.role_type VALUES (3, 'CORRESPONDING_AUTHOR', 'Corresponding Author', NULL, true);
INSERT INTO public.role_type VALUES (4, 'PI', 'Principal Investigator', NULL, true);
INSERT INTO public.role_type VALUES (5, 'CO_PI', 'Co-Principal Investigator', NULL, true);
INSERT INTO public.role_type VALUES (6, 'CO_INVESTIGATOR', 'Co-Investigator', NULL, true);
INSERT INTO public.role_type VALUES (7, 'PRINCIPAL_CONSULTANT', 'Principal Consultant', NULL, true);
INSERT INTO public.role_type VALUES (8, 'TEAM_MEMBER', 'Team Member', NULL, true);
INSERT INTO public.role_type VALUES (9, 'PARTICIPANT', 'Participant', NULL, true);
INSERT INTO public.role_type VALUES (10, 'COORDINATOR', 'Coordinator', NULL, true);
INSERT INTO public.role_type VALUES (11, 'RESOURCE_PERSON', 'Resource Person', NULL, true);
INSERT INTO public.role_type VALUES (12, 'TRAINER', 'Trainer', NULL, true);
INSERT INTO public.role_type VALUES (13, 'JUDGE', 'Judge', NULL, true);
INSERT INTO public.role_type VALUES (14, 'MENTOR', 'Mentor', NULL, true);
INSERT INTO public.role_type VALUES (15, 'COMMITTEE_MEMBER', 'Committee Member', NULL, true);
INSERT INTO public.role_type VALUES (16, 'CHAIRPERSON', 'Chairperson', NULL, true);
INSERT INTO public.role_type VALUES (17, 'OFFICE_BEARER', 'Office Bearer', NULL, true);
INSERT INTO public.role_type VALUES (18, 'REVIEWER', 'Reviewer', NULL, true);
INSERT INTO public.role_type VALUES (19, 'EDITOR', 'Editor', NULL, true);
INSERT INTO public.role_type VALUES (20, 'EDITORIAL_BOARD_MEMBER', 'Editorial Board Member', NULL, true);
INSERT INTO public.role_type VALUES (21, 'SESSION_CHAIR', 'Session Chair', NULL, true);
INSERT INTO public.role_type VALUES (22, 'SUPERVISOR', 'Supervisor', NULL, true);
INSERT INTO public.role_type VALUES (23, 'CO_SUPERVISOR', 'Co-Supervisor', NULL, true);
INSERT INTO public.role_type VALUES (24, 'INVITED_SPEAKER', 'Invited Speaker', NULL, true);
INSERT INTO public.role_type VALUES (25, 'GUEST_LECTURER', 'Guest Lecturer', NULL, true);
INSERT INTO public.role_type VALUES (26, 'OTHER', 'Other', NULL, true);


--
-- Data for Name: verification_status; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.verification_status VALUES (1, 'NOT_SUBMITTED', 'Not Submitted', false, true);
INSERT INTO public.verification_status VALUES (2, 'PENDING', 'Pending Verification', false, true);
INSERT INTO public.verification_status VALUES (3, 'UNDER_VERIFICATION', 'Under Verification', false, true);
INSERT INTO public.verification_status VALUES (4, 'VERIFIED', 'Verified', true, true);
INSERT INTO public.verification_status VALUES (5, 'REJECTED', 'Rejected', true, true);
INSERT INTO public.verification_status VALUES (6, 'NEEDS_CORRECTION', 'Needs Correction', false, true);


--
-- Data for Name: staff_activity; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.staff_activity VALUES (1, 2, 1, 1, 1, 1, 1, 1, 1, 'Attendance analytics of the first year programming laboratory', '2025-07-14', '2025-09-30', 'Research record for the journal article on the laboratory attendance of the first year.', 'Manuscript prepared and submitted to a peer reviewed journal.', 'Awaiting verification and approval.', 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);
INSERT INTO public.staff_activity VALUES (2, 1, 2, 1, 1, 1, 2, 6, 9, 'Adaptive feedback in the programming laboratory', '2025-08-14', '2025-08-16', 'Conference paper presented at the demo international conference on computing.', 'Paper presented and the proceedings published.', 'Awaiting verification and approval.', 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);
INSERT INTO public.staff_activity VALUES (3, 1, 17, 1, 1, 1, 2, 6, 9, 'Ph.D. supervision of the demo research scholar', '2025-09-01', NULL, 'Supervision of the research scholar registered with the demo university.', 'The thesis is under review.', 'Awaiting verification and approval.', 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);
INSERT INTO public.staff_activity VALUES (4, 1, 10, 1, 1, 1, 2, 6, 9, 'Adaptive learning in the programming laboratory', '2025-07-01', '2026-06-30', 'Funded research project on adaptive learning techniques for the first year programming laboratory.', 'Two papers and one prototype delivered.', 'Awaiting verification and approval.', 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);
INSERT INTO public.staff_activity VALUES (5, 1, 9, 1, 1, 1, 2, 6, 4, 'Adaptive assessment in the programming laboratory', '2025-06-20', NULL, 'Proposal for an adaptive assessment model for the first year programming laboratory.', 'The proposal is with the demo research council.', 'Awaiting verification and approval.', 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);
INSERT INTO public.staff_activity VALUES (6, 1, 11, 1, 1, 1, 2, 6, 7, 'Curriculum consulting for Demo Systems', '2025-08-01', '2026-01-31', 'Consultancy assignment to review the software engineering curriculum of Demo Systems.', 'The curriculum review report was delivered.', 'Awaiting verification and approval.', 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);
INSERT INTO public.staff_activity VALUES (7, 1, 15, 1, 1, 1, 2, 3, 9, 'Best teacher award of the demo university', '2026-04-15', '2026-04-15', 'The best teacher award of the demo university for the year 2025-26.', 'The award was received at the annual day.', 'Awaiting verification and approval.', 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);
INSERT INTO public.staff_activity VALUES (8, 1, 14, 1, 1, 1, 2, 5, 9, 'Demo university cultural festival', '2025-12-05', '2025-12-06', 'Cultural festival of the demo university.', 'The department won the group dance competition.', 'Awaiting verification and approval.', 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);
INSERT INTO public.staff_activity VALUES (9, 1, 13, 1, 1, 1, 2, 1, 10, 'Demo coding club mentoring event', '2025-10-11', '2025-10-11', 'Mentoring of the first year students at the demo coding club induction event.', 'Forty students took part in the induction event.', 'Awaiting verification and approval.', 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);
INSERT INTO public.staff_activity VALUES (10, 1, 8, 1, 1, 1, 2, 6, 11, 'Industry internship with Demo Systems', '2025-06-02', '2025-07-31', 'Industry internship carried out with Demo Systems on the attendance analytics platform.', 'The prototype of the attendance dashboard was handed over to the company.', 'Awaiting verification and approval.', 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);
INSERT INTO public.staff_activity VALUES (11, 1, 5, 1, 1, 1, 2, 6, 12, 'Faculty development programme on outcome based education', '2025-07-07', '2025-07-12', 'Faculty development programme on outcome based education held at the demo university.', 'The training material was uploaded to the staff profile.', 'Awaiting verification and approval.', 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);
INSERT INTO public.staff_activity VALUES (12, 1, 16, 1, 1, 1, 2, 6, 17, 'Membership of the Demo Institute of Professional Studies', '2025-09-01', '2027-08-31', 'Professional membership of the Demo Institute of Professional Studies.', 'The membership is renewed every two years.', 'Awaiting verification and approval.', 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);


--
-- Data for Name: cocurricular_activity; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.cocurricular_activity VALUES (9, 1, 'Demo Coding Club Induction Event', 1, 4, '2025-10-11', 'Demo Innovation Centre', 'Haveri', 101, 101, 'Best mentor of the induction event.', 'Mentored forty first year students through the induction event.');


--
-- Data for Name: concession_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.concession_type VALUES (101, 'MERIT', 'Merit Scholarship', 'PERCENTAGE', 50.00, NULL, true, true);
INSERT INTO public.concession_type VALUES (102, 'SAHITY', 'Sahitya Academy', 'FIXED_AMOUNT', NULL, 5000.00, true, true);
INSERT INTO public.concession_type VALUES (103, 'GOVERNMENT', 'Government Aid', 'PERCENTAGE', 100.00, NULL, true, true);
INSERT INTO public.concession_type VALUES (104, 'STAFF_WAIVER', 'Staff / Ward Concession', 'PERCENTAGE', 25.00, NULL, false, true);


--
-- Data for Name: conference_contribution_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.conference_contribution_type VALUES (1, 'PAPER_PRESENTATION', 'Paper Presentation', true);
INSERT INTO public.conference_contribution_type VALUES (2, 'POSTER_PRESENTATION', 'Poster Presentation', true);
INSERT INTO public.conference_contribution_type VALUES (3, 'PAPER_PUBLICATION', 'Paper Publication', true);
INSERT INTO public.conference_contribution_type VALUES (4, 'PARTICIPATION', 'Participation', true);
INSERT INTO public.conference_contribution_type VALUES (5, 'INVITED_TALK', 'Invited Talk', true);
INSERT INTO public.conference_contribution_type VALUES (6, 'KEYNOTE', 'Keynote Address', true);
INSERT INTO public.conference_contribution_type VALUES (7, 'SESSION_CHAIR', 'Session Chair', true);
INSERT INTO public.conference_contribution_type VALUES (8, 'CONFERENCE_CHAIR', 'Conference Chair', true);
INSERT INTO public.conference_contribution_type VALUES (9, 'OTHER', 'Other Contribution', true);


--
-- Data for Name: event_mode; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.event_mode VALUES (1, 'ONLINE', 'Online', true);
INSERT INTO public.event_mode VALUES (2, 'OFFLINE', 'Offline', true);
INSERT INTO public.event_mode VALUES (3, 'HYBRID', 'Hybrid', true);


--
-- Data for Name: publisher; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.publisher VALUES (1, 4, true);


--
-- Data for Name: conference_event; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.conference_event VALUES (1, 'Demo International Conference on Computing', '2025 Edition', 1, 3, 1, 7, 3, 'Demo Convention Centre', 'Bengaluru', 101, 101, '2025-08-14', '2025-08-16', 'https://conf.demo-univ.edu/2025', 'https://conf.demo-univ.edu/2025/brochure.pdf', true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.conference_event VALUES (2, 'Demo National Conference on Management', 'First Edition', 1, NULL, 1, 6, 2, 'Demo Business School Auditorium', 'Haveri', 101, 101, '2026-02-05', '2026-02-06', 'https://conf.demo-univ.edu/mgmt2026', NULL, true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: publication_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.publication_type VALUES (1, 'JOURNAL_ARTICLE', 'Journal Article', 'Article or paper published in a journal', true, '2026-11-03 18:30:11.728312+00', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.publication_type VALUES (2, 'CONFERENCE_PAPER', 'Conference Paper', 'Paper published in conference proceedings', true, '2026-11-03 18:30:11.728312+00', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.publication_type VALUES (3, 'BOOK_CHAPTER', 'Book Chapter', 'Chapter published in an edited book', true, '2026-11-03 18:30:11.728312+00', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.publication_type VALUES (4, 'OTHER_PUBLICATION', 'Other Publication', 'Other scholarly publication', true, '2026-11-03 18:30:11.728312+00', '2026-11-03 18:30:11.728312+00');


--
-- Data for Name: conference_activity; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.conference_activity VALUES (2, 1, 1, 2, 'Adaptive feedback in the programming laboratory', 'A study of adaptive feedback in the first year programming laboratory.', 'Proceedings of the Demo International Conference on Computing', '1', NULL, '45', '58', NULL, NULL, '10.5555/demo.conf.2025.045', 'https://conf.demo-univ.edu/2025/proceedings', 'Adaptive feedback in the programming laboratory', NULL, NULL, NULL);


--
-- Data for Name: indexing_agency; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.indexing_agency VALUES (1, 'SCOPUS', 'Scopus', NULL, NULL, true);
INSERT INTO public.indexing_agency VALUES (2, 'WOS', 'Web of Science', NULL, NULL, true);
INSERT INTO public.indexing_agency VALUES (3, 'SCI', 'Science Citation Index', NULL, NULL, true);
INSERT INTO public.indexing_agency VALUES (4, 'SCIE', 'Science Citation Index Expanded', NULL, NULL, true);
INSERT INTO public.indexing_agency VALUES (5, 'ESCI', 'Emerging Sources Citation Index', NULL, NULL, true);
INSERT INTO public.indexing_agency VALUES (6, 'UGC_CARE', 'UGC-CARE', NULL, NULL, true);
INSERT INTO public.indexing_agency VALUES (7, 'PUBMED', 'PubMed', NULL, NULL, true);
INSERT INTO public.indexing_agency VALUES (8, 'DOAJ', 'Directory of Open Access Journals', NULL, NULL, true);
INSERT INTO public.indexing_agency VALUES (9, 'IEEE_XPLORE', 'IEEE Xplore', NULL, NULL, true);
INSERT INTO public.indexing_agency VALUES (10, 'DBLP', 'DBLP', NULL, NULL, true);


--
-- Data for Name: conference_activity_indexing; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.conference_activity_indexing VALUES (2, 1, 'VERIFIED', 'https://www.scopus.example/record/2', 'Indexed in the demo Scopus record.');
INSERT INTO public.conference_activity_indexing VALUES (2, 10, 'CLAIMED', 'https://dblp.example/claim/2', 'The DBLP claim is still under review.');


--
-- Data for Name: confidentiality_level; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.confidentiality_level VALUES (1, 'PUBLIC', 'Public', 10, true);
INSERT INTO public.confidentiality_level VALUES (2, 'INTERNAL', 'Internal', 20, true);
INSERT INTO public.confidentiality_level VALUES (3, 'RESTRICTED', 'Restricted', 30, true);
INSERT INTO public.confidentiality_level VALUES (4, 'CONFIDENTIAL', 'Confidential', 40, true);
INSERT INTO public.confidentiality_level VALUES (5, 'HIGHLY_CONFIDENTIAL', 'Highly Confidential', 50, true);


--
-- Data for Name: consultancy_project; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.consultancy_project VALUES (6, 'Curriculum consulting for Demo Systems', 3, 1, 'CONSULTANCY', 'DEMO-WO-2025-001', 'DEMO-AGR-2025-001', 'DEMO-PO-2025-001', '2025-08-01', '2026-01-31', 400000.00, 200000.00, 120000.00, 'INR', 'The curriculum review report and the revised course map.', 'ONGOING', 'The mid term review was well received and the second tranche was released.');


--
-- Data for Name: mentor_assignment; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.mentor_assignment VALUES (1, 2, 2, '2025-07-01', NULL, 'ACTIVE');
INSERT INTO public.mentor_assignment VALUES (2, 3, 2, '2025-07-01', NULL, 'ACTIVE');
INSERT INTO public.mentor_assignment VALUES (3, 1, 1, '2025-07-01', NULL, 'ACTIVE');


--
-- Data for Name: counselling_session; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.counselling_session VALUES (1, 1, '2025-08-11 10:00:00+00', 'The student is settling in well but finds the laboratory pace fast.', 'Share the laboratory handbook and arrange a study group.', '2025-09-15', 'COMPLETED', 'RESTRICTED');
INSERT INTO public.counselling_session VALUES (2, 1, '2025-09-16 10:00:00+00', 'The laboratory handbook helped and the study group is running.', 'Keep the weekly check-in until the internal assessment.', NULL, 'COMPLETED', 'NORMAL');
INSERT INTO public.counselling_session VALUES (3, 3, '2025-09-01 15:00:00+00', 'The student is worried about the hostel and the course load together.', 'Refer the hostel issue to the estate office and share the study plan.', '2025-10-01', 'FOLLOW_UP_REQUIRED', 'RESTRICTED');
INSERT INTO public.counselling_session VALUES (4, 2, '2025-10-06 11:30:00+00', 'The student is preparing for the competitive coding event.', 'Mentor the team and review the submission before the final round.', NULL, 'COMPLETED', 'HIGHLY_RESTRICTED');


--
-- Data for Name: course_prerequisite; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.course_prerequisite VALUES (2, 1, 'B');
INSERT INTO public.course_prerequisite VALUES (3, 2, 'B');


--
-- Data for Name: staff_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.staff_type VALUES (1, 'TEACHING', 'Teaching', 'Academic and teaching personnel', true, '2026-11-03 18:30:07.667768+00', '2026-11-03 18:30:07.667768+00');
INSERT INTO public.staff_type VALUES (2, 'NON_TEACHING', 'Non-Teaching', 'Administrative, technical, support and service personnel', true, '2026-11-03 18:30:07.667768+00', '2026-11-03 18:30:07.667768+00');


--
-- Data for Name: staff_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.staff_category VALUES (1, 1, 'TEACHING_STAFF', 'Teaching Staff', 'Faculty and other personnel engaged in teaching', true, '2026-11-03 18:30:07.667768+00', '2026-11-03 18:30:07.667768+00');
INSERT INTO public.staff_category VALUES (2, 2, 'OFFICE_STAFF', 'Office Staff', 'Administrative and office personnel', true, '2026-11-03 18:30:07.667768+00', '2026-11-03 18:30:07.667768+00');
INSERT INTO public.staff_category VALUES (3, 2, 'EXAM_SECTION_STAFF', 'Examination Section Staff', 'Personnel working in the examination section', true, '2026-11-03 18:30:07.667768+00', '2026-11-03 18:30:07.667768+00');
INSERT INTO public.staff_category VALUES (4, 2, 'LIBRARY_STAFF', 'Library Staff', 'Library professional and support personnel', true, '2026-11-03 18:30:07.667768+00', '2026-11-03 18:30:07.667768+00');
INSERT INTO public.staff_category VALUES (5, 2, 'MENIAL_STAFF', 'Menial Staff', 'Institutional support and menial personnel', true, '2026-11-03 18:30:07.667768+00', '2026-11-03 18:30:07.667768+00');
INSERT INTO public.staff_category VALUES (6, 2, 'INTERNAL_SECURITY', 'Internal Security Staff', 'Security personnel directly engaged by the institution', true, '2026-11-03 18:30:07.667768+00', '2026-11-03 18:30:07.667768+00');
INSERT INTO public.staff_category VALUES (7, 2, 'AGENCY_SECURITY', 'Security Staff - External Agency', 'Security personnel supplied by an external agency', true, '2026-11-03 18:30:07.667768+00', '2026-11-03 18:30:07.667768+00');
INSERT INTO public.staff_category VALUES (8, 2, 'AGENCY_HOUSEKEEPING', 'Housekeeping Staff - External Agency', 'Housekeeping personnel supplied by an external agency', true, '2026-11-03 18:30:07.667768+00', '2026-11-03 18:30:07.667768+00');


--
-- Data for Name: designation; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.designation VALUES (1, 1, 'PROFESSOR', 'Professor', NULL, true);
INSERT INTO public.designation VALUES (2, 1, 'ASSOC_PROFESSOR', 'Associate Professor', NULL, true);
INSERT INTO public.designation VALUES (3, 1, 'ASST_PROFESSOR', 'Assistant Professor', NULL, true);
INSERT INTO public.designation VALUES (4, 2, 'OFFICE_SUPERINTENDENT', 'Office Superintendent', NULL, true);
INSERT INTO public.designation VALUES (5, 2, 'OFFICE_ASSISTANT', 'Office Assistant', NULL, true);
INSERT INTO public.designation VALUES (6, 3, 'EXAM_SUPERINTENDENT', 'Examination Superintendent', NULL, true);
INSERT INTO public.designation VALUES (7, 3, 'EXAM_ASSISTANT', 'Examination Assistant', NULL, true);
INSERT INTO public.designation VALUES (8, 4, 'LIBRARIAN', 'Librarian', NULL, true);
INSERT INTO public.designation VALUES (9, 4, 'ASST_LIBRARIAN', 'Assistant Librarian', NULL, true);
INSERT INTO public.designation VALUES (10, 5, 'ATTENDER', 'Attender', NULL, true);
INSERT INTO public.designation VALUES (11, 6, 'INTERNAL_SECURITY_GUARD', 'Security Guard', NULL, true);
INSERT INTO public.designation VALUES (12, 7, 'AGENCY_SECURITY_GUARD', 'Security Guard', NULL, true);
INSERT INTO public.designation VALUES (13, 8, 'HOUSEKEEPING_STAFF', 'Housekeeping Staff', NULL, true);


--
-- Data for Name: education_institution_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.education_institution_type VALUES (1, 'SCHOOL', 'School', true);
INSERT INTO public.education_institution_type VALUES (2, 'PU_COLLEGE', 'PU / Higher Secondary College', true);
INSERT INTO public.education_institution_type VALUES (3, 'COLLEGE', 'College', true);
INSERT INTO public.education_institution_type VALUES (4, 'UNIVERSITY', 'University', true);
INSERT INTO public.education_institution_type VALUES (5, 'TRAINING_INSTITUTE', 'Training Institute', true);
INSERT INTO public.education_institution_type VALUES (6, 'OTHER', 'Other', true);


--
-- Data for Name: education_institution; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.education_institution VALUES (1, 4, 'Demo University, Haveri', 'Haveri', 101, 101, 'https://demo-univ.edu', true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: employee_aadhaar; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: employee_address; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.employee_address VALUES (1, 2, 'CURRENT', '12 Demo Campus Road', 'Academic Block A', 'Haveri', 101, 101, '581115', '2020-06-01', NULL, true, DEFAULT);
INSERT INTO public.employee_address VALUES (2, 1, 'PERMANENT', '45 Demo Layout', 'Near Demo Lake', 'Haveri', 101, 101, '581115', '2020-06-01', NULL, true, DEFAULT);


--
-- Data for Name: employee_assignment; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.employee_assignment VALUES (1, 1, 1, 1, 1, '2020-06-01', NULL, true, DEFAULT);
INSERT INTO public.employee_assignment VALUES (2, 2, 1, 1, 1, '2020-06-01', NULL, true, DEFAULT);


--
-- Data for Name: employee_bank_account; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: employee_competency; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.employee_competency VALUES (2, 1, 'ADVANCED', '2020-06-01', NULL);
INSERT INTO public.employee_competency VALUES (2, 2, 'INTERMEDIATE', '2020-06-01', NULL);
INSERT INTO public.employee_competency VALUES (1, 3, 'EXPERT', '2020-06-01', NULL);


--
-- Data for Name: employee_document_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.employee_document_category VALUES (1, 'QUALIFICATION', 'Qualification Evidence', 'CONFIDENTIAL', true, false, true);
INSERT INTO public.employee_document_category VALUES (2, 'EXPERIENCE', 'Previous Employment Evidence', 'CONFIDENTIAL', true, false, true);
INSERT INTO public.employee_document_category VALUES (3, 'BANK', 'Bank Account Evidence', 'HIGHLY_RESTRICTED', true, true, true);
INSERT INTO public.employee_document_category VALUES (4, 'PAN', 'PAN Evidence', 'HIGHLY_RESTRICTED', true, true, true);
INSERT INTO public.employee_document_category VALUES (5, 'AADHAAR', 'Aadhaar Evidence', 'HIGHLY_RESTRICTED', true, true, true);
INSERT INTO public.employee_document_category VALUES (6, 'GENERAL', 'Other Employee Document', 'CONFIDENTIAL', true, false, true);


--
-- Data for Name: employee_pan; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: previous_organization_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.previous_organization_type VALUES (1, 'ACADEMIC_INSTITUTION', 'Academic Institution', 'ACADEMIC', true);
INSERT INTO public.previous_organization_type VALUES (2, 'GOVERNMENT_DEPARTMENT', 'Government Department', 'GOVERNMENT', true);
INSERT INTO public.previous_organization_type VALUES (3, 'PRIVATE_COMPANY', 'Private Company', 'PRIVATE', true);
INSERT INTO public.previous_organization_type VALUES (4, 'PUBLIC_SECTOR', 'Public Sector Undertaking', 'PUBLIC_SECTOR', true);
INSERT INTO public.previous_organization_type VALUES (5, 'INDUSTRY', 'Industry', 'INDUSTRY', true);
INSERT INTO public.previous_organization_type VALUES (6, 'NGO', 'NGO / Non-Profit', 'NGO', true);
INSERT INTO public.previous_organization_type VALUES (7, 'SELF_EMPLOYED', 'Self Employed', 'SELF_EMPLOYED', true);
INSERT INTO public.previous_organization_type VALUES (8, 'OTHER', 'Other Organization', 'OTHER', true);


--
-- Data for Name: previous_organization; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.previous_organization VALUES (1, 3, 'Demo Polytechnic, Haveri', '18 Demo Industrial Road', NULL, 'Haveri', 101, 101, '581115', '+91-9000000021', 'office@demo-poly.edu', 'https://demo-poly.edu', true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: employee_previous_employment; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.employee_previous_employment VALUES (1, 2, 1, 'Computer Science', 'Assistant Professor', 'FULL_TIME', 'Teaching the programming fundamentals and supervising the laboratory.', '2010-07-01', '2016-12-31', 2375, 720000.00, 'INR', 'Joined the demo institute as a professor.', 'Ravi Menon', 'Principal', '+91-9000000022', 'principal@demo-poly.edu', 'Previous experience recorded for the staff profile.', NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL);


--
-- Data for Name: qualification_level; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.qualification_level VALUES (1, 'SSLC_10', 'SSLC / 10th', 10, false, NULL, true, '2026-11-03 18:30:09.487772+00', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.qualification_level VALUES (2, 'PUC_12', 'PUC / 12th', 20, false, NULL, true, '2026-11-03 18:30:09.487772+00', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.qualification_level VALUES (3, 'DIPLOMA', 'Diploma', 30, false, NULL, true, '2026-11-03 18:30:09.487772+00', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.qualification_level VALUES (4, 'UNDERGRADUATE', 'Undergraduate', 40, false, NULL, true, '2026-11-03 18:30:09.487772+00', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.qualification_level VALUES (5, 'POSTGRADUATE', 'Postgraduate', 50, false, NULL, true, '2026-11-03 18:30:09.487772+00', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.qualification_level VALUES (6, 'MPHIL', 'M.Phil.', 60, false, NULL, true, '2026-11-03 18:30:09.487772+00', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.qualification_level VALUES (7, 'PHD', 'Ph.D.', 70, true, NULL, true, '2026-11-03 18:30:09.487772+00', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.qualification_level VALUES (8, 'POSTDOCTORAL', 'Postdoctoral Qualification', 80, true, NULL, true, '2026-11-03 18:30:09.487772+00', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.qualification_level VALUES (9, 'PROFESSIONAL_CERTIFICATION', 'Professional Certification', 90, false, NULL, true, '2026-11-03 18:30:09.487772+00', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.qualification_level VALUES (10, 'OTHER', 'Other Qualification', 100, false, NULL, true, '2026-11-03 18:30:09.487772+00', '2026-11-03 18:30:09.487772+00');


--
-- Data for Name: study_mode; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.study_mode VALUES (1, 'REGULAR', 'Regular', true);
INSERT INTO public.study_mode VALUES (2, 'FULL_TIME', 'Full-time', true);
INSERT INTO public.study_mode VALUES (3, 'PART_TIME', 'Part-time', true);
INSERT INTO public.study_mode VALUES (4, 'DISTANCE', 'Distance Education', true);
INSERT INTO public.study_mode VALUES (5, 'ONLINE', 'Online', true);
INSERT INTO public.study_mode VALUES (6, 'HYBRID', 'Hybrid', true);
INSERT INTO public.study_mode VALUES (7, 'OTHER', 'Other', true);


--
-- Data for Name: employee_qualification; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.employee_qualification VALUES (1, 1, 5, 1, NULL, 1, 'Master of Technology in Computer Science', 'Data Structures', 'M.Tech. Computer Science', '2008-07-01', NULL, '2010-06-01', NULL, 2010, NULL, 'PASS', 'FIRST CLASS', 8.200, 10.000, 82.00, NULL, NULL, 'COMPLETED', true, DEFAULT, 'Master degree awarded by the demo university.', NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL);
INSERT INTO public.employee_qualification VALUES (2, 2, 7, 1, NULL, 1, 'Ph.D. in Computer Science', 'Machine Learning', 'Ph.D. Computer Science', '2012-08-01', NULL, '2016-06-15', NULL, 2016, NULL, 'PASS', 'FIRST CLASS', 8.750, 10.000, 87.50, NULL, NULL, 'COMPLETED', true, DEFAULT, 'Doctorate awarded by the demo university.', NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL);


--
-- Data for Name: employee_document; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.employee_document VALUES (1, 1, 'QUALIFICATION', 1, NULL, NULL, NULL, NULL, 1, 2, 5, 'Master Degree Certificate', 'DEMO-E002-MTECH-2010', '2010-06-01', NULL, 1, NULL, 'VERIFIED', NULL, '2025-09-01 09:35:00+00', 'Checked against the awarding body. Verified copy of the master degree certificate.', 'NOT_REQUIRED', NULL, NULL, NULL, 'CONFIDENTIAL', true, true, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL);
INSERT INTO public.employee_document VALUES (2, 2, 'QUALIFICATION', 2, NULL, NULL, NULL, NULL, 1, 9, 3, 'Ph.D. Award Certificate', 'DEMO-E001-PHD-2016', '2016-06-15', NULL, 1, NULL, 'VERIFIED', NULL, '2025-09-01 09:30:00+00', 'Checked against the awarding body. Verified copy of the doctorate certificate.', 'NOT_REQUIRED', NULL, NULL, NULL, 'CONFIDENTIAL', true, true, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL);
INSERT INTO public.employee_document VALUES (3, 2, 'PREVIOUS_EMPLOYMENT', NULL, 1, NULL, NULL, NULL, 2, 12, 11, 'Relieving Letter', 'DEMO-E001-REL-2016', '2016-12-31', NULL, 1, NULL, 'VERIFIED', NULL, '2025-09-01 09:40:00+00', 'Checked against the previous employer. Relieving letter from the previous employer.', 'NOT_REQUIRED', NULL, NULL, NULL, 'CONFIDENTIAL', true, true, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL);
INSERT INTO public.employee_document VALUES (4, 2, 'EMPLOYEE_GENERAL', NULL, NULL, NULL, NULL, NULL, 6, 13, 6, 'Appointment Letter', 'DEMO-E001-APPT-2020', '2020-06-01', NULL, 1, NULL, 'VERIFIED', NULL, '2025-09-01 09:45:00+00', 'Checked against the appointment file. Appointment letter issued by the demo institute.', 'NOT_REQUIRED', NULL, NULL, NULL, 'CONFIDENTIAL', true, true, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL);
INSERT INTO public.employee_document VALUES (5, 1, 'EMPLOYEE_GENERAL', NULL, NULL, NULL, NULL, NULL, 6, 28, 8, 'Staff Identity Card', 'DEMO-E002-ID-2020', '2020-06-01', NULL, 1, NULL, 'VERIFIED', NULL, '2025-09-01 09:50:00+00', 'Checked against the appointment file. Identity card issued by the demo institute.', 'NOT_REQUIRED', NULL, NULL, NULL, 'INTERNAL', true, true, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL);


--
-- Data for Name: role; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.role VALUES (1, NULL, 'SUPER_ADMIN', 'Super Administrator', 'SYSTEM', 'GLOBAL', 'Unrestricted platform administration and emergency access', true, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (2, NULL, 'SYSTEM_ADMIN', 'System Administrator', 'SYSTEM', 'GLOBAL', 'User, configuration and technical administration', true, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (3, NULL, 'SECURITY_ADMIN', 'Security Administrator', 'SYSTEM', 'GLOBAL', 'Security policy, roles, permissions and audit review', true, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (4, NULL, 'DATABASE_ADMIN', 'Database Administrator', 'SYSTEM', 'GLOBAL', 'Database operations, migration and recovery oversight', true, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (5, NULL, 'VICE_CHANCELLOR', 'Vice Chancellor', 'GOVERNANCE', 'INSTITUTION', 'University-wide governance dashboards and approvals', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (6, NULL, 'REGISTRAR', 'Registrar', 'GOVERNANCE', 'INSTITUTION', 'Official student records and administrative approvals', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (7, NULL, 'DEAN_ACADEMICS', 'Dean Academics', 'ACADEMIC', 'INSTITUTION', 'Curriculum, academic calendar and academic governance', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (8, NULL, 'CONTROLLER_EXAMINATIONS', 'Controller of Examinations', 'ACADEMIC', 'INSTITUTION', 'Examination, result processing and publication', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (9, NULL, 'FINANCE_OFFICER', 'Finance Officer', 'ADMINISTRATIVE', 'INSTITUTION', 'Financial review and approval', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (10, NULL, 'CAMPUS_DIRECTOR', 'Campus Director', 'GOVERNANCE', 'CAMPUS', 'Campus-level administration and monitoring', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (11, NULL, 'HEAD_DEPARTMENT', 'Head of Department', 'ACADEMIC', 'DEPARTMENT', 'Department administration and approvals', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (12, NULL, 'PROGRAMME_COORDINATOR', 'Programme Coordinator', 'ACADEMIC', 'PROGRAMME', 'Programme planning and academic coordination', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (13, NULL, 'SEMESTER_COORDINATOR', 'Semester Coordinator', 'ACADEMIC', 'PROGRAMME', 'Semester operations and coordination', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (14, NULL, 'TIMETABLE_COORDINATOR', 'Timetable Coordinator', 'ACADEMIC', 'DEPARTMENT', 'Timetable preparation and maintenance', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (15, NULL, 'COURSE_COORDINATOR', 'Course Coordinator', 'FACULTY', 'DEPARTMENT', 'Course delivery and assessment coordination', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (16, NULL, 'FACULTY', 'Faculty', 'FACULTY', 'DEPARTMENT', 'Teaching, attendance and assessment for assigned offerings', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (17, NULL, 'LAB_INSTRUCTOR', 'Laboratory Instructor', 'FACULTY', 'DEPARTMENT', 'Laboratory delivery, attendance and assessment', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (18, NULL, 'FACULTY_ADVISOR', 'Faculty Advisor', 'FACULTY', 'PROGRAMME', 'Academic advising for assigned students', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (19, NULL, 'MENTOR', 'Mentor', 'FACULTY', 'PROGRAMME', 'Mentoring and follow-up for assigned students', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (20, NULL, 'ADMISSION_OFFICER', 'Admission Officer', 'ADMINISTRATIVE', 'INSTITUTION', 'Admission processing and approval', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (21, NULL, 'DOCUMENT_VERIFIER', 'Document Verification Officer', 'ADMINISTRATIVE', 'INSTITUTION', 'Admission and student document verification', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (22, NULL, 'STUDENT_SECTION_OFFICER', 'Student Section Officer', 'ADMINISTRATIVE', 'INSTITUTION', 'Student record administration and certificates', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (23, NULL, 'EXAMINATION_OFFICER', 'Examination Officer', 'ADMINISTRATIVE', 'INSTITUTION', 'Examination operations and marks processing', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (24, NULL, 'EVALUATOR', 'Evaluator', 'FACULTY', 'DEPARTMENT', 'Assessment and examination mark entry', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (25, NULL, 'RESULT_APPROVER', 'Result Approver', 'ACADEMIC', 'INSTITUTION', 'Result verification, approval and publication', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (26, NULL, 'GRIEVANCE_OFFICER', 'Grievance Officer', 'ADMINISTRATIVE', 'INSTITUTION', 'Grievance review, assignment and closure', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (27, NULL, 'INTERNAL_AUDITOR', 'Internal Auditor', 'AUDIT', 'INSTITUTION', 'Read-only audit, compliance and controlled export', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (28, NULL, 'EXTERNAL_AUDITOR', 'External Auditor', 'AUDIT', 'INSTITUTION', 'Time-bound read-only audit access', false, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (29, NULL, 'STUDENT', 'Student', 'STUDENT', 'SELF', 'Self-service access to own academic information', true, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (30, NULL, 'APPLICANT', 'Applicant', 'STUDENT', 'SELF', 'Admission application self-service', true, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (31, NULL, 'PARENT_GUARDIAN', 'Parent or Guardian', 'PARENT', 'SELF', 'Authorized view of linked student information', true, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (32, NULL, 'ALUMNI', 'Alumni', 'STUDENT', 'SELF', 'Graduate self-service and document requests', true, true, true, '2026-11-03 18:30:08.948555+00', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role VALUES (33, NULL, 'HR_ADMIN', 'HR Administrator', 'ADMINISTRATIVE', 'INSTITUTION', 'Administers employee master, sensitive HR data and evidence subject to institutional policy.', true, true, true, '2026-11-03 18:30:09.487772+00', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role VALUES (34, NULL, 'HR_OFFICER', 'HR Officer', 'ADMINISTRATIVE', 'INSTITUTION', 'Maintains qualifications, experience and employee evidence.', true, true, true, '2026-11-03 18:30:09.487772+00', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role VALUES (35, NULL, 'PAYROLL_OFFICER', 'Payroll Officer', 'ADMINISTRATIVE', 'INSTITUTION', 'Maintains verified salary bank details and authorized payroll evidence.', true, true, true, '2026-11-03 18:30:09.487772+00', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role VALUES (37, NULL, 'ACCOUNTANT', 'Accountant', 'ADMINISTRATIVE', 'CAMPUS', 'Maintains fee assessments, allocations and reconciliation.', true, true, true, '2026-11-03 18:30:09.948365+00', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role VALUES (38, NULL, 'CASHIER', 'Cashier', 'ADMINISTRATIVE', 'CAMPUS', 'Receives payments and issues receipts.', true, true, true, '2026-11-03 18:30:09.948365+00', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role VALUES (39, NULL, 'FEE_VERIFICATION_OFFICER', 'Fee Verification Officer', 'ADMINISTRATIVE', 'CAMPUS', 'Verifies concessions, scholarships and fee records.', true, true, true, '2026-11-03 18:30:09.948365+00', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role VALUES (40, NULL, 'SCHOLARSHIP_OFFICER', 'Scholarship Officer', 'ADMINISTRATIVE', 'INSTITUTION', 'Administers scholarships and sponsorships.', true, true, true, '2026-11-03 18:30:09.948365+00', '2026-11-03 18:30:09.948365+00');


--
-- Data for Name: employee_document_access_rule; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.employee_document_access_rule VALUES (1, 4, 33, NULL, true, true, false, true, false, '2025-09-01 00:00:00+00', NULL, NULL, '2026-12-18 13:30:31.683619+00');
INSERT INTO public.employee_document_access_rule VALUES (2, 2, 11, NULL, true, true, false, false, false, '2025-09-01 00:00:00+00', NULL, NULL, '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: employee_sensitive_access_audit; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.employee_sensitive_access_audit VALUES (1, 1, 2, 'READ', 'QUALIFICATION', 1, 1, 'The qualification record was opened while the staff profile was reviewed.', true, NULL, '10.0.0.1', 'SIMS-DEMO/1.0', 'DEMO-ACCESS-001', '2025-09-05 10:00:00+00');
INSERT INTO public.employee_sensitive_access_audit VALUES (2, 1, 2, 'DOWNLOAD', 'EMPLOYEE_DOCUMENT', 4, 4, 'The appointment letter was downloaded for the annual audit.', true, NULL, '10.0.0.1', 'SIMS-DEMO/1.0', 'DEMO-ACCESS-002', '2025-09-06 11:30:00+00');


--
-- Data for Name: employee_user_account; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.employee_user_account VALUES (2, 2, '2026-12-18 13:30:32.989875+00');


--
-- Data for Name: enrolment_status_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.enrolment_status_history VALUES (1, 3, NULL, 'ACTIVE', '2025-08-01', 'Enrolment confirmed after the admission was approved.');
INSERT INTO public.enrolment_status_history VALUES (2, 2, 'PROVISIONAL', 'ACTIVE', '2025-08-05', 'Provisional admission confirmed after the documents were verified.');
INSERT INTO public.enrolment_status_history VALUES (3, 1, 'PROVISIONAL', 'ACTIVE', '2025-08-06', 'Provisional admission confirmed after the documents were verified.');


--
-- Data for Name: evidence_document; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.evidence_document VALUES (1, 1, 28, 1, 2, 'Published paper of the attendance analytics study', 'The published paper that backs the journal publication record.', 1, '2025-09-30', 'Demo Journal of Computing', 4, 'DEMO-EV-001', NULL, 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, 1, true, 1, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);


--
-- Data for Name: evidence_document_version; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.evidence_document_version VALUES (1, 1, 1, 15, 'The published paper that was uploaded with the publication record.', 1, '2025-09-30 10:00:00+00', true);


--
-- Data for Name: evidence_document_audit; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.evidence_document_audit VALUES (1, 1, 1, 'UPLOAD', 1, '2025-09-30 10:00:00+00', '10.0.0.1', 'SIMS-DEMO/1.0', NULL, '{"document_title": "Published paper of the attendance analytics study", "version_number": 1}', 'The published paper was uploaded against the publication record.');


--
-- Data for Name: evidence_tag; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.evidence_tag VALUES (1, 'VERIFIED', 'Verified', true);
INSERT INTO public.evidence_tag VALUES (2, 'ARCHIVED', 'Archived', true);
INSERT INTO public.evidence_tag VALUES (3, 'REJECTED', 'Rejected', true);
INSERT INTO public.evidence_tag VALUES (4, 'PENDING', 'Pending Verification', true);
INSERT INTO public.evidence_tag VALUES (5, 'PUBLICATION', 'Publication Evidence', true);


--
-- Data for Name: evidence_document_tag; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.evidence_document_tag VALUES (1, 4);
INSERT INTO public.evidence_document_tag VALUES (1, 5);


--
-- Data for Name: organization_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.organization_type VALUES (1, 'EDUCATIONAL_INSTITUTE', 'Educational Institute', true);
INSERT INTO public.organization_type VALUES (2, 'FUNDING_AGENCY', 'Funding Agency', true);
INSERT INTO public.organization_type VALUES (3, 'CONFERENCE_ORGANIZER', 'Conference Organizer', true);
INSERT INTO public.organization_type VALUES (4, 'PUBLISHER', 'Publisher', true);
INSERT INTO public.organization_type VALUES (5, 'PROFESSIONAL_BODY', 'Professional Body', true);
INSERT INTO public.organization_type VALUES (6, 'SPONSOR', 'Sponsoring Organization', true);


--
-- Data for Name: external_organization_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.external_organization_type VALUES (2, 2);
INSERT INTO public.external_organization_type VALUES (1, 3);
INSERT INTO public.external_organization_type VALUES (4, 4);
INSERT INTO public.external_organization_type VALUES (3, 6);


--
-- Data for Name: extracurricular_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.extracurricular_category VALUES (1, 'SPORTS', 'Sports', true);
INSERT INTO public.extracurricular_category VALUES (2, 'CULTURAL', 'Cultural Activity', true);
INSERT INTO public.extracurricular_category VALUES (3, 'SOCIAL_SERVICE', 'Social Service', true);
INSERT INTO public.extracurricular_category VALUES (4, 'NSS', 'NSS Activity', true);
INSERT INTO public.extracurricular_category VALUES (5, 'NCC', 'NCC Activity', true);
INSERT INTO public.extracurricular_category VALUES (6, 'CLUB', 'Club Activity', true);
INSERT INTO public.extracurricular_category VALUES (7, 'PROFESSIONAL_SOCIETY', 'Professional Society Activity', true);
INSERT INTO public.extracurricular_category VALUES (8, 'COMMUNITY_OUTREACH', 'Community Outreach', true);
INSERT INTO public.extracurricular_category VALUES (9, 'INSTITUTIONAL_ACTIVITY', 'Institutional Activity', true);
INSERT INTO public.extracurricular_category VALUES (10, 'COMPETITION', 'Competition', true);
INSERT INTO public.extracurricular_category VALUES (11, 'OTHER', 'Other Extra-Curricular Activity', true);


--
-- Data for Name: extracurricular_activity; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.extracurricular_activity VALUES (8, 2, 'Demo University Cultural Festival', 1, 4, '2025-12-05', 'Demo University Auditorium', 'Haveri', 101, 101, 'Winner of the group dance competition.', 'Choreographed the department entry for the group dance competition.');


--
-- Data for Name: facility_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.facility_type VALUES (1, 'CCTV', 'CCTV camera', 'BOTH', 'Surveillance camera', true);
INSERT INTO public.facility_type VALUES (2, 'AIR_CONDITIONER', 'Air conditioner', 'ROOM', 'Split or window air conditioner', true);
INSERT INTO public.facility_type VALUES (3, 'FIRE_EXTINGUISHER', 'Fire extinguisher', 'BOTH', 'Portable fire extinguisher', true);
INSERT INTO public.facility_type VALUES (4, 'PROJECTOR', 'Projector', 'ROOM', 'Ceiling mounted projector', true);
INSERT INTO public.facility_type VALUES (5, 'WATER_SPRINKLER', 'Water sprinkler', 'FLOOR', 'Ceiling sprinkler heads', true);
INSERT INTO public.facility_type VALUES (6, 'EMERGENCY_EXIT', 'Emergency exit', 'FLOOR', 'Marked emergency exit door', true);
INSERT INTO public.facility_type VALUES (7, 'WHITEBOARD', 'Whiteboard', 'ROOM', 'Wall whiteboard', true);
INSERT INTO public.facility_type VALUES (8, 'CEILING_FAN', 'Ceiling fan', 'ROOM', 'Ceiling mounted fan', true);
INSERT INTO public.facility_type VALUES (9, 'SMOKE_DETECTOR', 'Smoke detector', 'FLOOR', 'Ceiling mounted smoke detectors', true);
INSERT INTO public.facility_type VALUES (10, 'WOODEN_BENCH', 'Wooden bench', 'ROOM', 'Long wooden bench seating', true);
INSERT INTO public.facility_type VALUES (11, 'CHAIR', 'Chair', 'ROOM', 'Individual chair', true);
INSERT INTO public.facility_type VALUES (12, 'LIFT', 'Lift / elevator', 'FLOOR', 'Passenger or goods lift serving the floor', true);
INSERT INTO public.facility_type VALUES (13, 'FIRST_AID_KIT', 'First aid kit', 'BOTH', 'Wall mounted first aid box', true);
INSERT INTO public.facility_type VALUES (14, 'FIRE_ALARM', 'Fire alarm', 'FLOOR', 'Manual call points and sounders', true);


--
-- Data for Name: industry_sector; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.industry_sector VALUES (1, 'IT', 'Information Technology', 'Software, services and internet companies.', true);
INSERT INTO public.industry_sector VALUES (2, 'HLTH', 'Healthcare', 'Hospitals, diagnostics and life sciences.', true);
INSERT INTO public.industry_sector VALUES (3, 'EDU', 'Education', 'Schools, higher education and training providers.', true);
INSERT INTO public.industry_sector VALUES (4, 'MFG', 'Manufacturing', 'Industrial and manufacturing companies.', true);
INSERT INTO public.industry_sector VALUES (5, 'FIN', 'Financial Services', 'Banks, insurance and financial services.', true);


--
-- Data for Name: faculty_internship; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.faculty_internship VALUES (10, 3, 'Industry internship with Demo Systems', 'Software engineering and quality assurance', 1, 'Bengaluru', 'Anita Deshpande', 'Engineering Manager', 'anita.deshpande@example.com', 'Built the attendance analytics service and wrote the integration tests.', 'Java, PostgreSQL, Docker', 'The service was accepted by the company and the internship was extended by one month.', 'STIPEND', 25000.00, 'INR', 'Demo Systems Private Limited', 'DEMO-MOU-2025-001', 'DEMO-COLLAB-2025-001');


--
-- Data for Name: fee_activity_audit; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.fee_activity_audit VALUES (1, 1, 'BENEFIT_APPLIED', 'fee_assessment_benefit', 2, NULL, '{"amount": 5000.00, "assessment_item_id": 11}', '10.0.0.1', '2025-07-25 09:00:00+00');
INSERT INTO public.fee_activity_audit VALUES (2, 1, 'REFUND_REQUESTED', 'refund_request', 1, NULL, '{"amount": 10000.00}', '10.0.0.1', '2025-09-10 09:00:00+00');
INSERT INTO public.fee_activity_audit VALUES (3, 1, 'ADJUSTMENT_REQUESTED', 'fee_adjustment', 1, NULL, '{"type": "WAIVER", "amount": 500.00}', '10.0.0.1', '2025-08-20 09:00:00+00');
INSERT INTO public.fee_activity_audit VALUES (4, 1, 'REFUND_APPROVED', 'refund_request', 1, NULL, '{"approved_amount": 10000.00}', '10.0.0.1', '2025-09-12 10:00:00+00');
INSERT INTO public.fee_activity_audit VALUES (5, 1, 'BENEFIT_REQUESTED', 'student_scholarship', 1, NULL, '{"amount": 25000.00}', '10.0.0.1', '2025-07-15 09:00:00+00');
INSERT INTO public.fee_activity_audit VALUES (6, 1, 'REFUND_PROCESSED', 'fee_refund', 1, NULL, '{"amount": 10000.00}', '10.0.0.1', '2025-09-15 11:00:00+00');
INSERT INTO public.fee_activity_audit VALUES (7, 1, 'ADJUSTMENT_REQUESTED', 'fee_adjustment', 2, NULL, '{"type": "CREDIT", "amount": 1000.00}', '10.0.0.1', '2025-08-18 09:00:00+00');
INSERT INTO public.fee_activity_audit VALUES (8, 1, 'BENEFIT_REQUESTED', 'student_sponsorship', 1, NULL, '{"amount": 15000.00}', '10.0.0.1', '2025-07-18 09:00:00+00');
INSERT INTO public.fee_activity_audit VALUES (9, 1, 'BENEFIT_APPLIED', 'fee_assessment_benefit', 1, NULL, '{"amount": 5000.00, "assessment_item_id": 12}', '10.0.0.1', '2025-08-02 09:00:00+00');
INSERT INTO public.fee_activity_audit VALUES (10, 1, 'PENALTY_ASSESSED', 'student_fee_penalty', 1, NULL, '{"amount": 500.00}', '10.0.0.1', '2025-09-05 09:00:00+00');


--
-- Data for Name: fee_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.fee_category VALUES (1, 'ADMISSION', 'Admission Fees', NULL, 10, false, true, '2026-11-03 18:30:09.948365+00', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.fee_category VALUES (2, 'ACADEMIC', 'Academic Fees', NULL, 20, false, true, '2026-11-03 18:30:09.948365+00', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.fee_category VALUES (3, 'EXAMINATION', 'Examination Fees', NULL, 30, false, true, '2026-11-03 18:30:09.948365+00', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.fee_category VALUES (4, 'HOSTEL', 'Hostel Fees', NULL, 40, true, true, '2026-11-03 18:30:09.948365+00', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.fee_category VALUES (5, 'TRANSPORT', 'Transport Fees', NULL, 50, true, true, '2026-11-03 18:30:09.948365+00', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.fee_category VALUES (6, 'LIBRARY', 'Library Fees and Penalties', NULL, 60, false, true, '2026-11-03 18:30:09.948365+00', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.fee_category VALUES (7, 'CERTIFICATE', 'Certificate and Document Fees', NULL, 70, false, true, '2026-11-03 18:30:09.948365+00', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.fee_category VALUES (8, 'PENALTY', 'Fines and Penalties', NULL, 80, false, true, '2026-11-03 18:30:09.948365+00', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.fee_category VALUES (9, 'OTHER', 'Other Fees', NULL, 90, false, true, '2026-11-03 18:30:09.948365+00', '2026-11-03 18:30:09.948365+00');


--
-- Data for Name: fee_structure; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.fee_structure VALUES (1, 'DEMO-FS-UGCS-2025', 'UG Computer Science 2025 - Semester 1', 1, 1, 1, 1, 1, 101, 1, '2025-07-01', '2026-05-31', 'APPROVED', NULL, '2025-06-20 10:00:00+00', 'Approved by the academic council.', true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: financial_ledger_account; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.financial_ledger_account VALUES (101, NULL, 'FEE_TUITION', 'Tuition Fee Income', 'REVENUE', true);
INSERT INTO public.financial_ledger_account VALUES (102, NULL, 'FEE_ADMISSION', 'Admission Fee Income', 'REVENUE', true);
INSERT INTO public.financial_ledger_account VALUES (103, NULL, 'FEE_EXAM', 'Examination Fee Income', 'REVENUE', true);
INSERT INTO public.financial_ledger_account VALUES (104, NULL, 'FEE_HOSTEL', 'Hostel Fee Income', 'REVENUE', true);
INSERT INTO public.financial_ledger_account VALUES (105, NULL, 'FEE_LIBRARY', 'Library Fee Income', 'REVENUE', true);
INSERT INTO public.financial_ledger_account VALUES (106, NULL, 'FEE_MISC', 'Miscellaneous Fee Income', 'REVENUE', true);


--
-- Data for Name: fee_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.fee_type VALUES (104, 1, 'ADMISSION_FEE', 'Admission Fee', NULL, 'ONE_TIME', 102, true, false, false, true, '2026-12-18 13:30:18.164667+00', '2026-12-18 13:30:18.164667+00');
INSERT INTO public.fee_type VALUES (103, 2, 'LIBRARY_FEE', 'Library Fee', NULL, 'ANNUAL', 105, false, false, false, true, '2026-12-18 13:30:18.164667+00', '2026-12-18 13:30:18.164667+00');
INSERT INTO public.fee_type VALUES (102, 2, 'LAB_FEE', 'Laboratory Fee', NULL, 'ANNUAL', 101, false, false, false, true, '2026-12-18 13:30:18.164667+00', '2026-12-18 13:30:18.164667+00');
INSERT INTO public.fee_type VALUES (101, 2, 'TUITION_FEE', 'Tuition Fee', NULL, 'ANNUAL', 101, true, false, false, true, '2026-12-18 13:30:18.164667+00', '2026-12-18 13:30:18.164667+00');
INSERT INTO public.fee_type VALUES (105, 3, 'EXAM_FEE', 'Examination Fee', NULL, 'PER_EXAM', 103, true, false, false, true, '2026-12-18 13:30:18.164667+00', '2026-12-18 13:30:18.164667+00');
INSERT INTO public.fee_type VALUES (106, 4, 'HOSTEL_FEE', 'Hostel Fee', NULL, 'ANNUAL', 104, false, true, false, true, '2026-12-18 13:30:18.164667+00', '2026-12-18 13:30:18.164667+00');
INSERT INTO public.fee_type VALUES (107, 5, 'TRANSPORT_FEE', 'Transport Fee', NULL, 'ANNUAL', 106, false, true, false, true, '2026-12-18 13:30:18.164667+00', '2026-12-18 13:30:18.164667+00');
INSERT INTO public.fee_type VALUES (108, 7, 'CERTIFICATE_FEE', 'Certificate Fee', NULL, 'PER_SERVICE', 106, false, false, false, true, '2026-12-18 13:30:18.164667+00', '2026-12-18 13:30:18.164667+00');
INSERT INTO public.fee_type VALUES (109, 8, 'LATE_FINE', 'Late Payment Fine', NULL, 'OTHER', 106, false, false, false, true, '2026-12-18 13:30:18.164667+00', '2026-12-18 13:30:18.164667+00');
INSERT INTO public.fee_type VALUES (110, 9, 'MISC_FEE', 'Miscellaneous Fee', NULL, 'OTHER', 106, false, false, false, true, '2026-12-18 13:30:18.164667+00', '2026-12-18 13:30:18.164667+00');


--
-- Data for Name: late_fee_rule; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.late_fee_rule VALUES (1, 'DEMO-LATE-002', 'Demo late payment fine for the examination fee', 'PER_DAY', 3, NULL, 50.00, NULL, 1000.00, '2025-07-01', '2026-06-30', true);
INSERT INTO public.late_fee_rule VALUES (2, 'DEMO-LATE-001', 'Demo late payment fine', 'SLAB', 7, NULL, 100.00, NULL, 5000.00, '2025-07-01', '2026-06-30', true);


--
-- Data for Name: fee_structure_item; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.fee_structure_item VALUES (1, 1, 103, 5, 1, DEFAULT, DEFAULT, 5000.00, '2025-08-15', 30, true, true, NULL, 3, 'Library membership for the academic year.');
INSERT INTO public.fee_structure_item VALUES (2, 1, 102, 5, 1, DEFAULT, DEFAULT, 25000.00, '2025-08-15', 30, true, true, NULL, 2, 'Laboratory fee for the programming laboratory.');
INSERT INTO public.fee_structure_item VALUES (3, 1, 101, 5, 1, DEFAULT, DEFAULT, 120000.00, '2025-08-15', 30, true, true, NULL, 1, 'Tuition fee for the first semester.');
INSERT INTO public.fee_structure_item VALUES (4, 1, 105, 5, 1, DEFAULT, DEFAULT, 3000.00, '2025-10-01', 90, true, true, NULL, 4, 'End semester examination fee.');


--
-- Data for Name: student_fee_assessment; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_fee_assessment VALUES (1, 'DEMO-FEA-002', 3, NULL, 2, 1, 1, 1, 1, 'ACADEMIC', '2025-07-25', 153000.00, 0.00, 0.00, 0.00, 153000.00, 0.00, 153000.00, '2025-08-15', 'ASSESSED', 'Semester 1 fee assessment.', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.student_fee_assessment VALUES (2, 'DEMO-FEA-001', 2, NULL, 3, 2, 1, 1, 1, 'ACADEMIC', '2025-07-25', 153000.00, 0.00, 0.00, 0.00, 153000.00, 0.00, 153000.00, '2025-08-15', 'ASSESSED', 'Semester 1 fee assessment.', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.student_fee_assessment VALUES (3, 'DEMO-FEA-003', 1, 1, 1, 3, 1, 1, 1, 'ACADEMIC', '2025-07-25', 153000.00, 5000.00, 5000.00, 0.00, 143000.00, 50000.00, 93000.00, '2025-08-15', 'PARTIALLY_PAID', 'Semester 1 fee assessment.', NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:33.654688+00');


--
-- Data for Name: student_fee_assessment_item; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_fee_assessment_item VALUES (1, 3, 103, 1, 'Library membership for the academic year.', 5000.00, 0.00, 0.00, 0.00, 5000.00, 0.00, 5000.00, '2025-08-15', 'ASSESSED');
INSERT INTO public.student_fee_assessment_item VALUES (2, 3, 105, 4, 'End semester examination fee.', 3000.00, 0.00, 0.00, 0.00, 3000.00, 0.00, 3000.00, '2025-10-01', 'ASSESSED');
INSERT INTO public.student_fee_assessment_item VALUES (3, 2, 102, 2, 'Laboratory fee for the programming laboratory.', 25000.00, 0.00, 0.00, 0.00, 25000.00, 0.00, 25000.00, '2025-08-15', 'ASSESSED');
INSERT INTO public.student_fee_assessment_item VALUES (4, 1, 103, 1, 'Library membership for the academic year.', 5000.00, 0.00, 0.00, 0.00, 5000.00, 0.00, 5000.00, '2025-08-15', 'ASSESSED');
INSERT INTO public.student_fee_assessment_item VALUES (5, 2, 101, 3, 'Tuition fee for the first semester.', 120000.00, 0.00, 0.00, 0.00, 120000.00, 0.00, 120000.00, '2025-08-15', 'ASSESSED');
INSERT INTO public.student_fee_assessment_item VALUES (6, 1, 105, 4, 'End semester examination fee.', 3000.00, 0.00, 0.00, 0.00, 3000.00, 0.00, 3000.00, '2025-10-01', 'ASSESSED');
INSERT INTO public.student_fee_assessment_item VALUES (7, 1, 102, 2, 'Laboratory fee for the programming laboratory.', 25000.00, 0.00, 0.00, 0.00, 25000.00, 0.00, 25000.00, '2025-08-15', 'ASSESSED');
INSERT INTO public.student_fee_assessment_item VALUES (8, 2, 105, 4, 'End semester examination fee.', 3000.00, 0.00, 0.00, 0.00, 3000.00, 0.00, 3000.00, '2025-10-01', 'ASSESSED');
INSERT INTO public.student_fee_assessment_item VALUES (9, 1, 101, 3, 'Tuition fee for the first semester.', 120000.00, 0.00, 0.00, 0.00, 120000.00, 0.00, 120000.00, '2025-08-15', 'ASSESSED');
INSERT INTO public.student_fee_assessment_item VALUES (10, 2, 103, 1, 'Library membership for the academic year.', 5000.00, 0.00, 0.00, 0.00, 5000.00, 0.00, 5000.00, '2025-08-15', 'ASSESSED');
INSERT INTO public.student_fee_assessment_item VALUES (11, 3, 101, 3, 'Tuition fee for the first semester.', 120000.00, 5000.00, 0.00, 0.00, 115000.00, 50000.00, 65000.00, '2025-08-15', 'PARTIALLY_PAID');
INSERT INTO public.student_fee_assessment_item VALUES (12, 3, 102, 2, 'Laboratory fee for the programming laboratory.', 25000.00, 0.00, 5000.00, 0.00, 20000.00, 0.00, 20000.00, '2025-08-15', 'ASSESSED');


--
-- Data for Name: fee_adjustment; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.fee_adjustment VALUES (1, 'DEMO-ADJ-002', 2, 4, 'WAIVER', '2025-08-20', 500.00, 'Waiver of the late payment fine on the library fee.', 'SUBMITTED', NULL, NULL);
INSERT INTO public.fee_adjustment VALUES (2, 'DEMO-ADJ-001', 1, 11, 'CREDIT', '2025-08-18', 1000.00, 'Credit for the early payment of the tuition fee.', 'SUBMITTED', NULL, NULL);


--
-- Data for Name: scholarship_scheme; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.scholarship_scheme VALUES (101, 'GOV_MERIT', 'Government Merit Scholarship', 'State Government', 'GOVERNMENT', 50000.00, false, true);
INSERT INTO public.scholarship_scheme VALUES (102, 'INST_MERIT', 'Institutional Merit Scholarship', 'Institute', 'INSTITUTIONAL', 25000.00, false, true);
INSERT INTO public.scholarship_scheme VALUES (103, 'CSR_EDU', 'CSR Education Support', 'Demo CSR Trust', 'CSR', 40000.00, true, true);
INSERT INTO public.scholarship_scheme VALUES (104, 'PRIVATE_SAHOG', 'Private Trust Scholarship', 'Demo Trust', 'PRIVATE', 20000.00, false, true);


--
-- Data for Name: student_fee_concession; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_fee_concession VALUES (1, 3, 101, 1, 'DEMO-CONC-001', '2025-07-10', 5.00, NULL, '2025-08-01', '2026-05-31', 'APPROVED', 1, '2025-07-20 10:00:00+00', 'Merit concession of five percent on the tuition fee of the first semester.');


--
-- Data for Name: student_scholarship; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_scholarship VALUES (1, 3, 102, 1, 'DEMO-SCH-001', NULL, 25000.00, NULL, 0.00, 'SUBMITTED', NULL, NULL, 'Institutional merit scholarship of the demo university.');


--
-- Data for Name: student_sponsorship; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_sponsorship VALUES (1, 3, 1, 'Demo Systems Private Limited', 'DEMO-SPON-001', 15000.00, '2025-08-01', '2026-05-31', 'APPROVED', 1, '2025-08-06 10:00:00+00');


--
-- Data for Name: fee_assessment_benefit; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.fee_assessment_benefit VALUES (1, 12, 'SPONSORSHIP', NULL, NULL, 1, 5000.00, '2025-08-02', 1);
INSERT INTO public.fee_assessment_benefit VALUES (2, 11, 'CONCESSION', 1, NULL, NULL, 5000.00, '2025-07-25', 1);


--
-- Data for Name: fee_charge_source; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.fee_charge_source VALUES (1, 1, 'ACADEMIC', 'FEE_STRUCTURE_ITEM', 1);
INSERT INTO public.fee_charge_source VALUES (2, 2, 'ACADEMIC', 'FEE_STRUCTURE_ITEM', 4);
INSERT INTO public.fee_charge_source VALUES (3, 3, 'ACADEMIC', 'FEE_STRUCTURE_ITEM', 2);
INSERT INTO public.fee_charge_source VALUES (4, 4, 'ACADEMIC', 'FEE_STRUCTURE_ITEM', 1);
INSERT INTO public.fee_charge_source VALUES (5, 5, 'ACADEMIC', 'FEE_STRUCTURE_ITEM', 3);
INSERT INTO public.fee_charge_source VALUES (6, 6, 'ACADEMIC', 'FEE_STRUCTURE_ITEM', 4);
INSERT INTO public.fee_charge_source VALUES (7, 7, 'ACADEMIC', 'FEE_STRUCTURE_ITEM', 2);
INSERT INTO public.fee_charge_source VALUES (8, 8, 'ACADEMIC', 'FEE_STRUCTURE_ITEM', 4);
INSERT INTO public.fee_charge_source VALUES (9, 9, 'ACADEMIC', 'FEE_STRUCTURE_ITEM', 3);
INSERT INTO public.fee_charge_source VALUES (10, 10, 'ACADEMIC', 'FEE_STRUCTURE_ITEM', 1);
INSERT INTO public.fee_charge_source VALUES (11, 12, 'ACADEMIC', 'FEE_STRUCTURE_ITEM', 2);
INSERT INTO public.fee_charge_source VALUES (12, 11, 'ACADEMIC', 'FEE_STRUCTURE_ITEM', 3);


--
-- Data for Name: fee_receipt; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.fee_receipt VALUES (1, 'REC/2026-27/000001', 1, '2025-08-20 10:40:00+00', 50000.00, 'ISSUED', NULL, NULL, NULL, NULL, NULL);


--
-- Data for Name: refund_request; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.refund_request VALUES (1, 'DEMO-RF-001', 1, 1, '2025-09-10', 'Part of the tuition fee was refunded when the laboratory component of the first semester was withdrawn.', 10000.00, 10000.00, 'PROCESSED', 1, '2025-09-12 10:00:00+00');


--
-- Data for Name: fee_refund; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.fee_refund VALUES (1, 1, 'DEMO-REF-001', '2025-09-15 11:00:00+00', 10000.00, 5, 'DEMO-BANK-REF-001', 1, 'SUCCESS', 'The tuition fee was refunded to the bank account of the student.');


--
-- Data for Name: feedback_question_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.feedback_question_category VALUES (1, 'DEMO-TEACHING', 'Demo Teaching and Learning', true);
INSERT INTO public.feedback_question_category VALUES (2, 'DEMO-COURSE-CONTENT', 'Demo Course Content', true);
INSERT INTO public.feedback_question_category VALUES (3, 'DEMO-FACULTY', 'Demo Faculty Support', true);


--
-- Data for Name: feedback_question; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.feedback_question VALUES (1, 1, 'How would you rate the clarity of the lectures?', 'RATING', true);
INSERT INTO public.feedback_question VALUES (2, 3, 'How often did you receive feedback on your progress?', 'MULTIPLE_CHOICE', true);
INSERT INTO public.feedback_question VALUES (3, 2, 'What should be improved in this course?', 'TEXT', true);
INSERT INTO public.feedback_question VALUES (4, 2, 'How much of the course material was covered?', 'SINGLE_CHOICE', true);
INSERT INTO public.feedback_question VALUES (5, 3, 'How would you rate the support you received from the faculty?', 'RATING', true);


--
-- Data for Name: feedback_choice; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.feedback_choice VALUES (1, 1, 'Poor', 2.00, 4, true);
INSERT INTO public.feedback_choice VALUES (2, 1, 'Average', 3.00, 3, true);
INSERT INTO public.feedback_choice VALUES (3, 1, 'Good', 4.00, 2, true);
INSERT INTO public.feedback_choice VALUES (4, 1, 'Excellent', 5.00, 1, true);
INSERT INTO public.feedback_choice VALUES (5, 2, 'Never', 0.00, 6, true);
INSERT INTO public.feedback_choice VALUES (6, 2, 'Rarely', 1.00, 5, true);
INSERT INTO public.feedback_choice VALUES (7, 2, 'Once a month', 2.00, 4, true);
INSERT INTO public.feedback_choice VALUES (8, 2, 'Every fortnight', 3.00, 3, true);
INSERT INTO public.feedback_choice VALUES (9, 2, 'Every week', 4.00, 2, true);
INSERT INTO public.feedback_choice VALUES (10, 2, 'After every session', 5.00, 1, true);
INSERT INTO public.feedback_choice VALUES (11, 4, 'Very little', 1.00, 3, true);
INSERT INTO public.feedback_choice VALUES (12, 4, 'About half', 3.00, 2, true);
INSERT INTO public.feedback_choice VALUES (13, 4, 'Almost everything', 5.00, 1, true);
INSERT INTO public.feedback_choice VALUES (14, 5, 'Poor', 2.00, 4, true);
INSERT INTO public.feedback_choice VALUES (15, 5, 'Average', 3.00, 3, true);
INSERT INTO public.feedback_choice VALUES (16, 5, 'Good', 4.00, 2, true);
INSERT INTO public.feedback_choice VALUES (17, 5, 'Excellent', 5.00, 1, true);


--
-- Data for Name: feedback_questionnaire; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.feedback_questionnaire VALUES (1, 'DEMO-FB-COURSE-2025', 'Demo Course Feedback 2025', 'COURSE', true, 'ACTIVE');
INSERT INTO public.feedback_questionnaire VALUES (2, 'DEMO-FB-FACULTY-2025', 'Demo Faculty Feedback 2025', 'FACULTY', true, 'ACTIVE');


--
-- Data for Name: feedback_cycle; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.feedback_cycle VALUES (1, 2, 1, 'Demo Faculty Feedback - Odd Semester 2025', '2025-10-01 00:00:00+00', '2026-12-31 23:59:59+00', 'ADMIN_ONLY', 'OPEN');
INSERT INTO public.feedback_cycle VALUES (2, 1, 1, 'Demo Course Feedback - Odd Semester 2025', '2025-10-01 00:00:00+00', '2026-12-31 23:59:59+00', 'FACULTY', 'OPEN');


--
-- Data for Name: feedback_questionnaire_item; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.feedback_questionnaire_item VALUES (1, 1, 4, 30.00, 2, true);
INSERT INTO public.feedback_questionnaire_item VALUES (2, 1, 3, 30.00, 3, true);
INSERT INTO public.feedback_questionnaire_item VALUES (3, 1, 1, 40.00, 1, true);
INSERT INTO public.feedback_questionnaire_item VALUES (4, 2, 5, 60.00, 1, true);
INSERT INTO public.feedback_questionnaire_item VALUES (5, 2, 2, 40.00, 2, true);


--
-- Data for Name: feedback_response; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.feedback_response VALUES (1, 1, 3, 1, 1, '2025-10-08 12:05:00+00', 'DEMO-FB-RESP-009                    ');
INSERT INTO public.feedback_response VALUES (2, 1, 1, 1, 1, '2025-10-09 09:45:00+00', 'DEMO-FB-RESP-010                    ');
INSERT INTO public.feedback_response VALUES (3, 2, 3, 1, 1, '2025-10-07 16:30:00+00', 'DEMO-FB-RESP-006                    ');
INSERT INTO public.feedback_response VALUES (4, 1, 2, 1, 1, '2025-10-08 10:35:00+00', 'DEMO-FB-RESP-008                    ');
INSERT INTO public.feedback_response VALUES (5, 2, 1, 1, 1, '2025-10-06 09:10:00+00', 'DEMO-FB-RESP-001                    ');
INSERT INTO public.feedback_response VALUES (6, 1, 1, 1, 1, '2025-10-08 09:05:00+00', 'DEMO-FB-RESP-007                    ');
INSERT INTO public.feedback_response VALUES (7, 2, 2, 1, 1, '2025-10-07 13:15:00+00', 'DEMO-FB-RESP-005                    ');
INSERT INTO public.feedback_response VALUES (8, 2, 2, 1, 1, '2025-10-06 10:25:00+00', 'DEMO-FB-RESP-002                    ');
INSERT INTO public.feedback_response VALUES (9, 1, 2, 1, 1, '2025-10-09 11:20:00+00', 'DEMO-FB-RESP-011                    ');
INSERT INTO public.feedback_response VALUES (10, 1, 3, 1, 1, '2025-10-09 14:50:00+00', 'DEMO-FB-RESP-012                    ');
INSERT INTO public.feedback_response VALUES (11, 2, 1, 1, 1, '2025-10-07 08:55:00+00', 'DEMO-FB-RESP-004                    ');
INSERT INTO public.feedback_response VALUES (12, 2, 3, 1, 1, '2025-10-06 11:40:00+00', 'DEMO-FB-RESP-003                    ');


--
-- Data for Name: feedback_response_item; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.feedback_response_item VALUES (1, 1, 5, NULL, 4.00, NULL);
INSERT INTO public.feedback_response_item VALUES (2, 1, 2, NULL, NULL, '9');
INSERT INTO public.feedback_response_item VALUES (3, 2, 5, NULL, 5.00, NULL);
INSERT INTO public.feedback_response_item VALUES (4, 2, 2, NULL, NULL, '8,9,10');
INSERT INTO public.feedback_response_item VALUES (5, 3, 4, 11, NULL, NULL);
INSERT INTO public.feedback_response_item VALUES (6, 3, 3, NULL, NULL, 'The reference material of the laboratory is helpful.');
INSERT INTO public.feedback_response_item VALUES (7, 3, 1, NULL, 4.00, NULL);
INSERT INTO public.feedback_response_item VALUES (8, 4, 5, NULL, 5.00, NULL);
INSERT INTO public.feedback_response_item VALUES (9, 4, 2, NULL, NULL, '8,9');
INSERT INTO public.feedback_response_item VALUES (10, 5, 4, 13, NULL, NULL);
INSERT INTO public.feedback_response_item VALUES (11, 5, 3, NULL, NULL, 'The laboratory sessions could have more hands on practice.');
INSERT INTO public.feedback_response_item VALUES (12, 5, 1, NULL, 4.00, NULL);
INSERT INTO public.feedback_response_item VALUES (13, 6, 5, NULL, 4.00, NULL);
INSERT INTO public.feedback_response_item VALUES (14, 6, 2, NULL, NULL, '9,10');
INSERT INTO public.feedback_response_item VALUES (15, 7, 4, 13, NULL, NULL);
INSERT INTO public.feedback_response_item VALUES (16, 7, 3, NULL, NULL, 'The course outline should be shared at the start of the term.');
INSERT INTO public.feedback_response_item VALUES (17, 7, 1, NULL, 5.00, NULL);
INSERT INTO public.feedback_response_item VALUES (18, 8, 4, 13, NULL, NULL);
INSERT INTO public.feedback_response_item VALUES (19, 8, 3, NULL, NULL, 'The weekly notes are very clear.');
INSERT INTO public.feedback_response_item VALUES (20, 8, 1, NULL, 5.00, NULL);
INSERT INTO public.feedback_response_item VALUES (21, 9, 5, NULL, 3.00, NULL);
INSERT INTO public.feedback_response_item VALUES (22, 9, 2, NULL, NULL, '7,8');
INSERT INTO public.feedback_response_item VALUES (23, 10, 5, NULL, 4.00, NULL);
INSERT INTO public.feedback_response_item VALUES (24, 10, 2, NULL, NULL, '9,10');
INSERT INTO public.feedback_response_item VALUES (25, 11, 4, 13, NULL, NULL);
INSERT INTO public.feedback_response_item VALUES (26, 11, 3, NULL, NULL, 'The evaluation of the internal assessment was fair.');
INSERT INTO public.feedback_response_item VALUES (27, 11, 1, NULL, 4.00, NULL);
INSERT INTO public.feedback_response_item VALUES (28, 12, 4, 12, NULL, NULL);
INSERT INTO public.feedback_response_item VALUES (29, 12, 3, NULL, NULL, 'Please add one more project of a larger size.');
INSERT INTO public.feedback_response_item VALUES (30, 12, 1, NULL, 3.00, NULL);


--
-- Data for Name: floor_facility; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.floor_facility VALUES (1, 2, 3, 4, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.floor_facility VALUES (2, 2, 6, 2, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.floor_facility VALUES (3, 2, 1, 6, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.floor_facility VALUES (4, 2, 13, 1, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.floor_facility VALUES (5, 1, 3, 4, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.floor_facility VALUES (6, 1, 12, 1, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.floor_facility VALUES (7, 1, 14, 1, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.floor_facility VALUES (8, 3, 3, 4, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.floor_facility VALUES (9, 3, 12, 1, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.floor_facility VALUES (10, 3, 9, 12, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: funding_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.funding_type VALUES (1, 'INTERNAL', 'Internal Funding', false, NULL, true);
INSERT INTO public.funding_type VALUES (2, 'EXTERNAL', 'External Funding', true, NULL, true);
INSERT INTO public.funding_type VALUES (3, 'INDUSTRY', 'Industry Funding', true, NULL, true);
INSERT INTO public.funding_type VALUES (4, 'GOVERNMENT', 'Government Funding', true, NULL, true);
INSERT INTO public.funding_type VALUES (5, 'CENTRAL_GOVERNMENT', 'Central Government Funding', true, NULL, true);
INSERT INTO public.funding_type VALUES (6, 'STATE_GOVERNMENT', 'State Government Funding', true, NULL, true);
INSERT INTO public.funding_type VALUES (7, 'CSR', 'Corporate Social Responsibility Funding', true, NULL, true);
INSERT INTO public.funding_type VALUES (8, 'UNIVERSITY', 'University Funding', false, NULL, true);


--
-- Data for Name: funding_agency; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.funding_agency VALUES (1, 2, 4, 'Demo Government Research Council', true);
INSERT INTO public.funding_agency VALUES (2, 3, 3, 'Demo Industry Research Cell', true);


--
-- Data for Name: research_status; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.research_status VALUES (1, 'DRAFT', 'Draft', 10, false, true);
INSERT INTO public.research_status VALUES (2, 'SUBMITTED', 'Submitted', 20, false, true);
INSERT INTO public.research_status VALUES (3, 'UNDER_REVIEW', 'Under Review', 30, false, true);
INSERT INTO public.research_status VALUES (4, 'APPROVED', 'Approved', 40, false, true);
INSERT INTO public.research_status VALUES (5, 'SANCTIONED', 'Sanctioned', 50, false, true);
INSERT INTO public.research_status VALUES (6, 'REJECTED', 'Rejected', 60, true, true);
INSERT INTO public.research_status VALUES (7, 'ONGOING', 'Ongoing', 70, false, true);
INSERT INTO public.research_status VALUES (8, 'COMPLETED', 'Completed', 80, true, true);
INSERT INTO public.research_status VALUES (9, 'CLOSED', 'Closed', 90, true, true);


--
-- Data for Name: research_proposal; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.research_proposal VALUES (5, 'Adaptive assessment in the programming laboratory', 1, 2, '2025-06-20', 1, 4, 'Demo Research Council - Adaptive Assessment Scheme', 350000.00, 'INR', 2, 'DEMO-RP-2025-001', 'To build an adaptive assessment model for the first year programming laboratory.', 'Learning analytics', 'One journal paper, one prototype and a set of assessment guidelines.', 'The proposal was accepted for review by the demo research council.');


--
-- Data for Name: funded_research_project; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.funded_research_project VALUES (4, NULL, 'Adaptive learning in the programming laboratory', 1, 2, 1, 4, 'Demo Research Council - Adaptive Learning Scheme', 500000.00, 450000.00, 450000.00, 312500.00, 'INR', '2025-07-01', 'DEMO-SAN-2025-001', '2025-07-01', '2026-06-30', 12, 7, 'To build an adaptive feedback model for the first year programming laboratory.', 'Learning analytics', 'One journal paper and one conference paper.', 'Two papers published.', NULL, NULL, NULL, 'The funds received are reported against the utilisation certificate.', NULL);


--
-- Data for Name: grade_scale; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.grade_scale VALUES (101, 'PERCENTAGE_10_POINT', '2020-01-01', NULL, true);


--
-- Data for Name: grade_rule; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.grade_rule VALUES (1, 101, 'O', 10.00, 90.00, 100.00, 'PASS');
INSERT INTO public.grade_rule VALUES (2, 101, 'A+', 9.00, 80.00, 89.99, 'PASS');
INSERT INTO public.grade_rule VALUES (3, 101, 'A', 8.00, 70.00, 79.99, 'PASS');
INSERT INTO public.grade_rule VALUES (4, 101, 'B+', 7.00, 60.00, 69.99, 'PASS');
INSERT INTO public.grade_rule VALUES (5, 101, 'B', 6.00, 50.00, 59.99, 'PASS');
INSERT INTO public.grade_rule VALUES (6, 101, 'C', 5.00, 40.00, 49.99, 'PASS');
INSERT INTO public.grade_rule VALUES (7, 101, 'F', 0.00, 0.00, 39.99, 'FAIL');


--
-- Data for Name: grievance_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.grievance_category VALUES (1, 'DEMO-ACADEMIC', 'Demo Academic', true);
INSERT INTO public.grievance_category VALUES (2, 'DEMO-HOSTEL', 'Demo Hostel and Facilities', true);
INSERT INTO public.grievance_category VALUES (3, 'DEMO-FEES', 'Demo Fees and Payments', true);
INSERT INTO public.grievance_category VALUES (4, 'DEMO-EXAM', 'Demo Examinations', true);


--
-- Data for Name: grievance; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.grievance VALUES (1, 'DEMO-GRV-002', 1, 2, 1, '2025-09-10 08:40:00+00', 'The hostel water supply is out of order', 'There has been no water in the hostel block since the second week of September.', 'NORMAL', 'UNDER_REVIEW', NULL, NULL);
INSERT INTO public.grievance VALUES (2, 'DEMO-GRV-001', 2, 1, 1, '2025-09-05 09:15:00+00', 'The laboratory slot clashes with the theory class', 'The programming laboratory is scheduled at the same time as the theory class, so the practical cannot be attended.', 'HIGH', 'CLOSED', '2025-09-12 11:00:00+00', 'The laboratory was moved to the fifth slot of the afternoon.');
INSERT INTO public.grievance VALUES (3, 'DEMO-GRV-003', 3, 3, 1, '2025-09-15 14:05:00+00', 'The laboratory fee was charged twice', 'The laboratory fee appears on two different fee assessments for the same semester.', 'URGENT', 'SUBMITTED', NULL, NULL);


--
-- Data for Name: grievance_action; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.grievance_action VALUES (1, 2, '2025-09-12 10:45:00+00', 'RESOLVED', 'The laboratory was moved to the fifth slot of the afternoon.', 'RESOLVED');
INSERT INTO public.grievance_action VALUES (2, 2, '2025-09-06 10:00:00+00', 'ASSIGNED', 'The complaint was assigned to the head of the department.', 'ASSIGNED');
INSERT INTO public.grievance_action VALUES (3, 2, '2025-09-08 11:00:00+00', 'UNDER_REVIEW', 'The timetable of the laboratory was checked.', 'UNDER_REVIEW');
INSERT INTO public.grievance_action VALUES (4, 3, '2025-09-15 14:10:00+00', 'SUBMITTED', 'The complaint was received by the fee office.', 'SUBMITTED');
INSERT INTO public.grievance_action VALUES (5, 2, '2025-09-05 09:20:00+00', 'SUBMITTED', 'The complaint was received by the department office.', 'SUBMITTED');
INSERT INTO public.grievance_action VALUES (6, 2, '2025-09-12 11:00:00+00', 'CLOSED', 'The student was informed and the complaint was closed.', 'CLOSED');
INSERT INTO public.grievance_action VALUES (7, 1, '2025-09-10 08:45:00+00', 'SUBMITTED', 'The complaint was received by the student section office.', 'SUBMITTED');
INSERT INTO public.grievance_action VALUES (8, 1, '2025-09-11 10:30:00+00', 'ASSIGNED', 'The complaint was assigned to the estate office.', 'ASSIGNED');


--
-- Data for Name: installment_plan; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.installment_plan VALUES (101, 'ONE_TIME', 'Single Payment', 1, 100.00, false, true);
INSERT INTO public.installment_plan VALUES (102, 'TWO_SPLIT', 'Two Instalments', 2, 50.00, false, true);
INSERT INTO public.installment_plan VALUES (103, 'THREE_SPLIT', 'Three Instalments', 3, 40.00, true, true);
INSERT INTO public.installment_plan VALUES (104, 'FOUR_SPLIT', 'Four Instalments', 4, 25.00, true, true);


--
-- Data for Name: journal_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.journal_type VALUES (1, 'INTERNATIONAL', 'International', NULL, true);
INSERT INTO public.journal_type VALUES (2, 'NATIONAL', 'National', NULL, true);


--
-- Data for Name: journal; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.journal VALUES (1, 'Demo Conference Proceedings in Computing', 2, 1, '3456-7890', NULL, 'https://proc.demo-univ.edu', 101, false, true, true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.journal VALUES (2, 'Demo Journal of Computing', 1, 1, '1234-5678', '1234-5679', 'https://journal.demo-univ.edu', 101, true, false, true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.journal VALUES (3, 'Demo Journal of Management Studies', 2, 1, '2345-6789', '2345-6790', 'https://dms.demo-univ.edu', 101, true, true, true, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: metric_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.metric_type VALUES (1, 'IMPACT_FACTOR', 'Impact Factor', NULL, true);
INSERT INTO public.metric_type VALUES (2, 'CITESCORE', 'CiteScore', NULL, true);
INSERT INTO public.metric_type VALUES (3, 'SJR', 'SCImago Journal Rank', NULL, true);
INSERT INTO public.metric_type VALUES (4, 'SNIP', 'Source Normalized Impact per Paper', NULL, true);
INSERT INTO public.metric_type VALUES (5, 'H_INDEX', 'H-Index', NULL, true);


--
-- Data for Name: journal_metric; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.journal_metric VALUES (1, 2, 1, 2025, 2.4000, 'Q1', 'Demo Journal Metrics', 'https://journal.demo-univ.edu/metrics', '2026-01-15 00:00:00+00');
INSERT INTO public.journal_metric VALUES (2, 3, 2, 2025, 3.1000, 'Q2', 'Demo Journal Metrics', 'https://dms.demo-univ.edu/metrics', '2026-01-15 00:00:00+00');
INSERT INTO public.journal_metric VALUES (3, 2, 5, 2025, 18.0000, NULL, 'Demo Journal Metrics', 'https://journal.demo-univ.edu/metrics', '2026-01-15 00:00:00+00');


--
-- Data for Name: journal_publication; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.journal_publication VALUES (1, 1, 2, 'Attendance analytics of the first year programming laboratory', '12', '2', NULL, '101', '118', NULL, '2025-09-30', 2025, '10.5555/demo.2025.001', 'https://journal.demo-univ.edu/article/1', true, false, 1, true, 'Demo Institute of Technology, Haveri', 'A study of the attendance analytics of the first year programming laboratory.', 'attendance analytics, programming laboratory');


--
-- Data for Name: journal_publication_indexing; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.journal_publication_indexing VALUES (1, 1, 2025, 'VERIFIED', 'https://www.scopus.example/record/1', 'Indexed in the demo Scopus record.');
INSERT INTO public.journal_publication_indexing VALUES (1, 6, 2025, 'CLAIMED', 'https://ugccare.example/claim/1', 'The UGC-CARE claim is still under review.');


--
-- Data for Name: land_document; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.land_document VALUES (1, 1, 'SALE_DEED', 'Registered sale deed - Main Campus Plot', 'DEMO-DEED-1987-114', '1987-06-15', NULL, NULL, 'Registered before the sub-registrar, Bengaluru', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.land_document VALUES (2, 1, 'SURVEY_RECORD', 'Land survey record - Main Campus Plot', 'DEMO-SURVEY-001/PH-2', '2018-02-10', NULL, NULL, 'Latest phodhi survey of the parcel', '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: late_fee_slab; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.late_fee_slab VALUES (1, 2, 31, NULL, 1000.00);
INSERT INTO public.late_fee_slab VALUES (2, 2, 8, 30, 500.00);
INSERT INTO public.late_fee_slab VALUES (3, 2, 1, 7, 100.00);


--
-- Data for Name: login_audit; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: membership_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.membership_type VALUES (1, 'MEMBER', 'Member', true);
INSERT INTO public.membership_type VALUES (2, 'LIFE_MEMBER', 'Life Member', true);
INSERT INTO public.membership_type VALUES (3, 'FELLOW', 'Fellow', true);
INSERT INTO public.membership_type VALUES (4, 'SENIOR_MEMBER', 'Senior Member', true);
INSERT INTO public.membership_type VALUES (5, 'ASSOCIATE_MEMBER', 'Associate Member', true);
INSERT INTO public.membership_type VALUES (6, 'HONORARY_MEMBER', 'Honorary Member', true);
INSERT INTO public.membership_type VALUES (7, 'OFFICE_BEARER', 'Office Bearer', true);
INSERT INTO public.membership_type VALUES (8, 'OTHER', 'Other Membership', true);


--
-- Data for Name: password_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.password_history VALUES (1, 3, '!supabase-auth', '2025-07-01 00:00:00+00');


--
-- Data for Name: payment_allocation; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.payment_allocation VALUES (1, 1, 11, 50000.00, '2025-08-20 10:35:00+00', NULL);


--
-- Data for Name: permission; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.permission VALUES (1, 1, 1, 'IAM.ALL.CREATE', 'Create Identity and Access Management', NULL, false, true);
INSERT INTO public.permission VALUES (2, 2, 1, 'INSTITUTION.ALL.CREATE', 'Create Institution Structure', NULL, false, true);
INSERT INTO public.permission VALUES (3, 3, 1, 'ACADEMIC_CALENDAR.ALL.CREATE', 'Create Academic Calendar', NULL, false, true);
INSERT INTO public.permission VALUES (4, 4, 1, 'CURRICULUM.ALL.CREATE', 'Create Curriculum and Course Catalog', NULL, false, true);
INSERT INTO public.permission VALUES (5, 5, 1, 'STUDENT.ALL.CREATE', 'Create Student Records', NULL, false, true);
INSERT INTO public.permission VALUES (6, 6, 1, 'EMPLOYEE.ALL.CREATE', 'Create Employee Records', NULL, false, true);
INSERT INTO public.permission VALUES (7, 7, 1, 'ADMISSION.ALL.CREATE', 'Create Admissions', NULL, false, true);
INSERT INTO public.permission VALUES (8, 8, 1, 'REGISTRATION.ALL.CREATE', 'Create Registration and Enrolment', NULL, false, true);
INSERT INTO public.permission VALUES (9, 9, 1, 'TEACHING.ALL.CREATE', 'Create Course Offering and Teaching', NULL, false, true);
INSERT INTO public.permission VALUES (10, 10, 1, 'TIMETABLE.ALL.CREATE', 'Create Timetable', NULL, false, true);
INSERT INTO public.permission VALUES (11, 11, 1, 'ATTENDANCE.ALL.CREATE', 'Create Attendance', NULL, false, true);
INSERT INTO public.permission VALUES (12, 12, 1, 'ASSESSMENT.ALL.CREATE', 'Create Continuous Assessment', NULL, false, true);
INSERT INTO public.permission VALUES (13, 13, 1, 'RESULT.ALL.CREATE', 'Create Examination and Results', NULL, false, true);
INSERT INTO public.permission VALUES (14, 14, 1, 'FEEDBACK.ALL.CREATE', 'Create Feedback', NULL, false, true);
INSERT INTO public.permission VALUES (15, 15, 1, 'MENTORING.ALL.CREATE', 'Create Mentoring and Counselling', NULL, false, true);
INSERT INTO public.permission VALUES (16, 16, 1, 'GRIEVANCE.ALL.CREATE', 'Create Grievance', NULL, false, true);
INSERT INTO public.permission VALUES (17, 17, 1, 'DOCUMENT.ALL.CREATE', 'Create Documents and Certificates', NULL, false, true);
INSERT INTO public.permission VALUES (18, 18, 1, 'COMMUNICATION.ALL.CREATE', 'Create Announcements and Notifications', NULL, false, true);
INSERT INTO public.permission VALUES (19, 19, 1, 'REPORTING.ALL.CREATE', 'Create Reports and Analytics', NULL, false, true);
INSERT INTO public.permission VALUES (20, 20, 1, 'AUDIT.ALL.CREATE', 'Create Audit and Compliance', NULL, false, true);
INSERT INTO public.permission VALUES (21, 1, 2, 'IAM.ALL.READ', 'Read Identity and Access Management', NULL, false, true);
INSERT INTO public.permission VALUES (22, 2, 2, 'INSTITUTION.ALL.READ', 'Read Institution Structure', NULL, false, true);
INSERT INTO public.permission VALUES (23, 3, 2, 'ACADEMIC_CALENDAR.ALL.READ', 'Read Academic Calendar', NULL, false, true);
INSERT INTO public.permission VALUES (24, 4, 2, 'CURRICULUM.ALL.READ', 'Read Curriculum and Course Catalog', NULL, false, true);
INSERT INTO public.permission VALUES (25, 5, 2, 'STUDENT.ALL.READ', 'Read Student Records', NULL, false, true);
INSERT INTO public.permission VALUES (26, 6, 2, 'EMPLOYEE.ALL.READ', 'Read Employee Records', NULL, false, true);
INSERT INTO public.permission VALUES (27, 7, 2, 'ADMISSION.ALL.READ', 'Read Admissions', NULL, false, true);
INSERT INTO public.permission VALUES (28, 8, 2, 'REGISTRATION.ALL.READ', 'Read Registration and Enrolment', NULL, false, true);
INSERT INTO public.permission VALUES (29, 9, 2, 'TEACHING.ALL.READ', 'Read Course Offering and Teaching', NULL, false, true);
INSERT INTO public.permission VALUES (30, 10, 2, 'TIMETABLE.ALL.READ', 'Read Timetable', NULL, false, true);
INSERT INTO public.permission VALUES (31, 11, 2, 'ATTENDANCE.ALL.READ', 'Read Attendance', NULL, false, true);
INSERT INTO public.permission VALUES (32, 12, 2, 'ASSESSMENT.ALL.READ', 'Read Continuous Assessment', NULL, false, true);
INSERT INTO public.permission VALUES (33, 13, 2, 'RESULT.ALL.READ', 'Read Examination and Results', NULL, false, true);
INSERT INTO public.permission VALUES (34, 14, 2, 'FEEDBACK.ALL.READ', 'Read Feedback', NULL, false, true);
INSERT INTO public.permission VALUES (35, 15, 2, 'MENTORING.ALL.READ', 'Read Mentoring and Counselling', NULL, false, true);
INSERT INTO public.permission VALUES (36, 16, 2, 'GRIEVANCE.ALL.READ', 'Read Grievance', NULL, false, true);
INSERT INTO public.permission VALUES (37, 17, 2, 'DOCUMENT.ALL.READ', 'Read Documents and Certificates', NULL, false, true);
INSERT INTO public.permission VALUES (38, 18, 2, 'COMMUNICATION.ALL.READ', 'Read Announcements and Notifications', NULL, false, true);
INSERT INTO public.permission VALUES (39, 19, 2, 'REPORTING.ALL.READ', 'Read Reports and Analytics', NULL, false, true);
INSERT INTO public.permission VALUES (40, 20, 2, 'AUDIT.ALL.READ', 'Read Audit and Compliance', NULL, false, true);
INSERT INTO public.permission VALUES (41, 1, 3, 'IAM.ALL.UPDATE', 'Update Identity and Access Management', NULL, true, true);
INSERT INTO public.permission VALUES (42, 2, 3, 'INSTITUTION.ALL.UPDATE', 'Update Institution Structure', NULL, false, true);
INSERT INTO public.permission VALUES (43, 3, 3, 'ACADEMIC_CALENDAR.ALL.UPDATE', 'Update Academic Calendar', NULL, false, true);
INSERT INTO public.permission VALUES (44, 4, 3, 'CURRICULUM.ALL.UPDATE', 'Update Curriculum and Course Catalog', NULL, false, true);
INSERT INTO public.permission VALUES (45, 5, 3, 'STUDENT.ALL.UPDATE', 'Update Student Records', NULL, true, true);
INSERT INTO public.permission VALUES (46, 6, 3, 'EMPLOYEE.ALL.UPDATE', 'Update Employee Records', NULL, true, true);
INSERT INTO public.permission VALUES (47, 7, 3, 'ADMISSION.ALL.UPDATE', 'Update Admissions', NULL, false, true);
INSERT INTO public.permission VALUES (48, 8, 3, 'REGISTRATION.ALL.UPDATE', 'Update Registration and Enrolment', NULL, false, true);
INSERT INTO public.permission VALUES (49, 9, 3, 'TEACHING.ALL.UPDATE', 'Update Course Offering and Teaching', NULL, false, true);
INSERT INTO public.permission VALUES (50, 10, 3, 'TIMETABLE.ALL.UPDATE', 'Update Timetable', NULL, false, true);
INSERT INTO public.permission VALUES (51, 11, 3, 'ATTENDANCE.ALL.UPDATE', 'Update Attendance', NULL, false, true);
INSERT INTO public.permission VALUES (52, 12, 3, 'ASSESSMENT.ALL.UPDATE', 'Update Continuous Assessment', NULL, false, true);
INSERT INTO public.permission VALUES (53, 13, 3, 'RESULT.ALL.UPDATE', 'Update Examination and Results', NULL, true, true);
INSERT INTO public.permission VALUES (54, 14, 3, 'FEEDBACK.ALL.UPDATE', 'Update Feedback', NULL, false, true);
INSERT INTO public.permission VALUES (55, 15, 3, 'MENTORING.ALL.UPDATE', 'Update Mentoring and Counselling', NULL, false, true);
INSERT INTO public.permission VALUES (56, 16, 3, 'GRIEVANCE.ALL.UPDATE', 'Update Grievance', NULL, false, true);
INSERT INTO public.permission VALUES (57, 17, 3, 'DOCUMENT.ALL.UPDATE', 'Update Documents and Certificates', NULL, false, true);
INSERT INTO public.permission VALUES (58, 18, 3, 'COMMUNICATION.ALL.UPDATE', 'Update Announcements and Notifications', NULL, false, true);
INSERT INTO public.permission VALUES (59, 19, 3, 'REPORTING.ALL.UPDATE', 'Update Reports and Analytics', NULL, false, true);
INSERT INTO public.permission VALUES (60, 20, 3, 'AUDIT.ALL.UPDATE', 'Update Audit and Compliance', NULL, true, true);
INSERT INTO public.permission VALUES (61, 1, 4, 'IAM.ALL.DELETE', 'Delete Identity and Access Management', NULL, true, true);
INSERT INTO public.permission VALUES (62, 2, 4, 'INSTITUTION.ALL.DELETE', 'Delete Institution Structure', NULL, false, true);
INSERT INTO public.permission VALUES (63, 3, 4, 'ACADEMIC_CALENDAR.ALL.DELETE', 'Delete Academic Calendar', NULL, false, true);
INSERT INTO public.permission VALUES (64, 4, 4, 'CURRICULUM.ALL.DELETE', 'Delete Curriculum and Course Catalog', NULL, false, true);
INSERT INTO public.permission VALUES (65, 5, 4, 'STUDENT.ALL.DELETE', 'Delete Student Records', NULL, true, true);
INSERT INTO public.permission VALUES (66, 6, 4, 'EMPLOYEE.ALL.DELETE', 'Delete Employee Records', NULL, true, true);
INSERT INTO public.permission VALUES (67, 7, 4, 'ADMISSION.ALL.DELETE', 'Delete Admissions', NULL, false, true);
INSERT INTO public.permission VALUES (68, 8, 4, 'REGISTRATION.ALL.DELETE', 'Delete Registration and Enrolment', NULL, false, true);
INSERT INTO public.permission VALUES (69, 9, 4, 'TEACHING.ALL.DELETE', 'Delete Course Offering and Teaching', NULL, false, true);
INSERT INTO public.permission VALUES (70, 10, 4, 'TIMETABLE.ALL.DELETE', 'Delete Timetable', NULL, false, true);
INSERT INTO public.permission VALUES (71, 11, 4, 'ATTENDANCE.ALL.DELETE', 'Delete Attendance', NULL, false, true);
INSERT INTO public.permission VALUES (72, 12, 4, 'ASSESSMENT.ALL.DELETE', 'Delete Continuous Assessment', NULL, false, true);
INSERT INTO public.permission VALUES (73, 13, 4, 'RESULT.ALL.DELETE', 'Delete Examination and Results', NULL, true, true);
INSERT INTO public.permission VALUES (74, 14, 4, 'FEEDBACK.ALL.DELETE', 'Delete Feedback', NULL, false, true);
INSERT INTO public.permission VALUES (75, 15, 4, 'MENTORING.ALL.DELETE', 'Delete Mentoring and Counselling', NULL, false, true);
INSERT INTO public.permission VALUES (76, 16, 4, 'GRIEVANCE.ALL.DELETE', 'Delete Grievance', NULL, false, true);
INSERT INTO public.permission VALUES (77, 17, 4, 'DOCUMENT.ALL.DELETE', 'Delete Documents and Certificates', NULL, false, true);
INSERT INTO public.permission VALUES (78, 18, 4, 'COMMUNICATION.ALL.DELETE', 'Delete Announcements and Notifications', NULL, false, true);
INSERT INTO public.permission VALUES (79, 19, 4, 'REPORTING.ALL.DELETE', 'Delete Reports and Analytics', NULL, false, true);
INSERT INTO public.permission VALUES (80, 20, 4, 'AUDIT.ALL.DELETE', 'Delete Audit and Compliance', NULL, true, true);
INSERT INTO public.permission VALUES (81, 1, 5, 'IAM.ALL.APPROVE', 'Approve Identity and Access Management', NULL, true, true);
INSERT INTO public.permission VALUES (82, 2, 5, 'INSTITUTION.ALL.APPROVE', 'Approve Institution Structure', NULL, false, true);
INSERT INTO public.permission VALUES (83, 3, 5, 'ACADEMIC_CALENDAR.ALL.APPROVE', 'Approve Academic Calendar', NULL, false, true);
INSERT INTO public.permission VALUES (84, 4, 5, 'CURRICULUM.ALL.APPROVE', 'Approve Curriculum and Course Catalog', NULL, false, true);
INSERT INTO public.permission VALUES (85, 5, 5, 'STUDENT.ALL.APPROVE', 'Approve Student Records', NULL, true, true);
INSERT INTO public.permission VALUES (86, 6, 5, 'EMPLOYEE.ALL.APPROVE', 'Approve Employee Records', NULL, true, true);
INSERT INTO public.permission VALUES (87, 7, 5, 'ADMISSION.ALL.APPROVE', 'Approve Admissions', NULL, false, true);
INSERT INTO public.permission VALUES (88, 8, 5, 'REGISTRATION.ALL.APPROVE', 'Approve Registration and Enrolment', NULL, false, true);
INSERT INTO public.permission VALUES (89, 9, 5, 'TEACHING.ALL.APPROVE', 'Approve Course Offering and Teaching', NULL, false, true);
INSERT INTO public.permission VALUES (90, 10, 5, 'TIMETABLE.ALL.APPROVE', 'Approve Timetable', NULL, false, true);
INSERT INTO public.permission VALUES (91, 11, 5, 'ATTENDANCE.ALL.APPROVE', 'Approve Attendance', NULL, false, true);
INSERT INTO public.permission VALUES (92, 12, 5, 'ASSESSMENT.ALL.APPROVE', 'Approve Continuous Assessment', NULL, false, true);
INSERT INTO public.permission VALUES (93, 13, 5, 'RESULT.ALL.APPROVE', 'Approve Examination and Results', NULL, true, true);
INSERT INTO public.permission VALUES (94, 14, 5, 'FEEDBACK.ALL.APPROVE', 'Approve Feedback', NULL, false, true);
INSERT INTO public.permission VALUES (95, 15, 5, 'MENTORING.ALL.APPROVE', 'Approve Mentoring and Counselling', NULL, false, true);
INSERT INTO public.permission VALUES (96, 16, 5, 'GRIEVANCE.ALL.APPROVE', 'Approve Grievance', NULL, false, true);
INSERT INTO public.permission VALUES (97, 17, 5, 'DOCUMENT.ALL.APPROVE', 'Approve Documents and Certificates', NULL, false, true);
INSERT INTO public.permission VALUES (98, 18, 5, 'COMMUNICATION.ALL.APPROVE', 'Approve Announcements and Notifications', NULL, false, true);
INSERT INTO public.permission VALUES (99, 19, 5, 'REPORTING.ALL.APPROVE', 'Approve Reports and Analytics', NULL, false, true);
INSERT INTO public.permission VALUES (100, 20, 5, 'AUDIT.ALL.APPROVE', 'Approve Audit and Compliance', NULL, true, true);
INSERT INTO public.permission VALUES (101, 1, 6, 'IAM.ALL.PUBLISH', 'Publish Identity and Access Management', NULL, false, true);
INSERT INTO public.permission VALUES (102, 2, 6, 'INSTITUTION.ALL.PUBLISH', 'Publish Institution Structure', NULL, false, true);
INSERT INTO public.permission VALUES (103, 3, 6, 'ACADEMIC_CALENDAR.ALL.PUBLISH', 'Publish Academic Calendar', NULL, false, true);
INSERT INTO public.permission VALUES (104, 4, 6, 'CURRICULUM.ALL.PUBLISH', 'Publish Curriculum and Course Catalog', NULL, false, true);
INSERT INTO public.permission VALUES (105, 5, 6, 'STUDENT.ALL.PUBLISH', 'Publish Student Records', NULL, false, true);
INSERT INTO public.permission VALUES (106, 6, 6, 'EMPLOYEE.ALL.PUBLISH', 'Publish Employee Records', NULL, false, true);
INSERT INTO public.permission VALUES (107, 7, 6, 'ADMISSION.ALL.PUBLISH', 'Publish Admissions', NULL, false, true);
INSERT INTO public.permission VALUES (108, 8, 6, 'REGISTRATION.ALL.PUBLISH', 'Publish Registration and Enrolment', NULL, false, true);
INSERT INTO public.permission VALUES (109, 9, 6, 'TEACHING.ALL.PUBLISH', 'Publish Course Offering and Teaching', NULL, false, true);
INSERT INTO public.permission VALUES (110, 10, 6, 'TIMETABLE.ALL.PUBLISH', 'Publish Timetable', NULL, false, true);
INSERT INTO public.permission VALUES (111, 11, 6, 'ATTENDANCE.ALL.PUBLISH', 'Publish Attendance', NULL, false, true);
INSERT INTO public.permission VALUES (112, 12, 6, 'ASSESSMENT.ALL.PUBLISH', 'Publish Continuous Assessment', NULL, false, true);
INSERT INTO public.permission VALUES (113, 13, 6, 'RESULT.ALL.PUBLISH', 'Publish Examination and Results', NULL, false, true);
INSERT INTO public.permission VALUES (114, 14, 6, 'FEEDBACK.ALL.PUBLISH', 'Publish Feedback', NULL, false, true);
INSERT INTO public.permission VALUES (115, 15, 6, 'MENTORING.ALL.PUBLISH', 'Publish Mentoring and Counselling', NULL, false, true);
INSERT INTO public.permission VALUES (116, 16, 6, 'GRIEVANCE.ALL.PUBLISH', 'Publish Grievance', NULL, false, true);
INSERT INTO public.permission VALUES (117, 17, 6, 'DOCUMENT.ALL.PUBLISH', 'Publish Documents and Certificates', NULL, false, true);
INSERT INTO public.permission VALUES (118, 18, 6, 'COMMUNICATION.ALL.PUBLISH', 'Publish Announcements and Notifications', NULL, false, true);
INSERT INTO public.permission VALUES (119, 19, 6, 'REPORTING.ALL.PUBLISH', 'Publish Reports and Analytics', NULL, false, true);
INSERT INTO public.permission VALUES (120, 20, 6, 'AUDIT.ALL.PUBLISH', 'Publish Audit and Compliance', NULL, false, true);
INSERT INTO public.permission VALUES (121, 1, 7, 'IAM.ALL.EXPORT', 'Export Identity and Access Management', NULL, true, true);
INSERT INTO public.permission VALUES (122, 2, 7, 'INSTITUTION.ALL.EXPORT', 'Export Institution Structure', NULL, false, true);
INSERT INTO public.permission VALUES (123, 3, 7, 'ACADEMIC_CALENDAR.ALL.EXPORT', 'Export Academic Calendar', NULL, false, true);
INSERT INTO public.permission VALUES (124, 4, 7, 'CURRICULUM.ALL.EXPORT', 'Export Curriculum and Course Catalog', NULL, false, true);
INSERT INTO public.permission VALUES (125, 5, 7, 'STUDENT.ALL.EXPORT', 'Export Student Records', NULL, true, true);
INSERT INTO public.permission VALUES (126, 6, 7, 'EMPLOYEE.ALL.EXPORT', 'Export Employee Records', NULL, true, true);
INSERT INTO public.permission VALUES (127, 7, 7, 'ADMISSION.ALL.EXPORT', 'Export Admissions', NULL, false, true);
INSERT INTO public.permission VALUES (128, 8, 7, 'REGISTRATION.ALL.EXPORT', 'Export Registration and Enrolment', NULL, false, true);
INSERT INTO public.permission VALUES (129, 9, 7, 'TEACHING.ALL.EXPORT', 'Export Course Offering and Teaching', NULL, false, true);
INSERT INTO public.permission VALUES (130, 10, 7, 'TIMETABLE.ALL.EXPORT', 'Export Timetable', NULL, false, true);
INSERT INTO public.permission VALUES (131, 11, 7, 'ATTENDANCE.ALL.EXPORT', 'Export Attendance', NULL, false, true);
INSERT INTO public.permission VALUES (132, 12, 7, 'ASSESSMENT.ALL.EXPORT', 'Export Continuous Assessment', NULL, false, true);
INSERT INTO public.permission VALUES (133, 13, 7, 'RESULT.ALL.EXPORT', 'Export Examination and Results', NULL, true, true);
INSERT INTO public.permission VALUES (134, 14, 7, 'FEEDBACK.ALL.EXPORT', 'Export Feedback', NULL, false, true);
INSERT INTO public.permission VALUES (135, 15, 7, 'MENTORING.ALL.EXPORT', 'Export Mentoring and Counselling', NULL, false, true);
INSERT INTO public.permission VALUES (136, 16, 7, 'GRIEVANCE.ALL.EXPORT', 'Export Grievance', NULL, false, true);
INSERT INTO public.permission VALUES (137, 17, 7, 'DOCUMENT.ALL.EXPORT', 'Export Documents and Certificates', NULL, false, true);
INSERT INTO public.permission VALUES (138, 18, 7, 'COMMUNICATION.ALL.EXPORT', 'Export Announcements and Notifications', NULL, false, true);
INSERT INTO public.permission VALUES (139, 19, 7, 'REPORTING.ALL.EXPORT', 'Export Reports and Analytics', NULL, false, true);
INSERT INTO public.permission VALUES (140, 20, 7, 'AUDIT.ALL.EXPORT', 'Export Audit and Compliance', NULL, true, true);
INSERT INTO public.permission VALUES (141, 1, 8, 'IAM.ALL.ASSIGN', 'Assign Identity and Access Management', NULL, false, true);
INSERT INTO public.permission VALUES (142, 2, 8, 'INSTITUTION.ALL.ASSIGN', 'Assign Institution Structure', NULL, false, true);
INSERT INTO public.permission VALUES (143, 3, 8, 'ACADEMIC_CALENDAR.ALL.ASSIGN', 'Assign Academic Calendar', NULL, false, true);
INSERT INTO public.permission VALUES (144, 4, 8, 'CURRICULUM.ALL.ASSIGN', 'Assign Curriculum and Course Catalog', NULL, false, true);
INSERT INTO public.permission VALUES (145, 5, 8, 'STUDENT.ALL.ASSIGN', 'Assign Student Records', NULL, false, true);
INSERT INTO public.permission VALUES (146, 6, 8, 'EMPLOYEE.ALL.ASSIGN', 'Assign Employee Records', NULL, false, true);
INSERT INTO public.permission VALUES (147, 7, 8, 'ADMISSION.ALL.ASSIGN', 'Assign Admissions', NULL, false, true);
INSERT INTO public.permission VALUES (148, 8, 8, 'REGISTRATION.ALL.ASSIGN', 'Assign Registration and Enrolment', NULL, false, true);
INSERT INTO public.permission VALUES (149, 9, 8, 'TEACHING.ALL.ASSIGN', 'Assign Course Offering and Teaching', NULL, false, true);
INSERT INTO public.permission VALUES (150, 10, 8, 'TIMETABLE.ALL.ASSIGN', 'Assign Timetable', NULL, false, true);
INSERT INTO public.permission VALUES (151, 11, 8, 'ATTENDANCE.ALL.ASSIGN', 'Assign Attendance', NULL, false, true);
INSERT INTO public.permission VALUES (152, 12, 8, 'ASSESSMENT.ALL.ASSIGN', 'Assign Continuous Assessment', NULL, false, true);
INSERT INTO public.permission VALUES (153, 13, 8, 'RESULT.ALL.ASSIGN', 'Assign Examination and Results', NULL, false, true);
INSERT INTO public.permission VALUES (154, 14, 8, 'FEEDBACK.ALL.ASSIGN', 'Assign Feedback', NULL, false, true);
INSERT INTO public.permission VALUES (155, 15, 8, 'MENTORING.ALL.ASSIGN', 'Assign Mentoring and Counselling', NULL, false, true);
INSERT INTO public.permission VALUES (156, 16, 8, 'GRIEVANCE.ALL.ASSIGN', 'Assign Grievance', NULL, false, true);
INSERT INTO public.permission VALUES (157, 17, 8, 'DOCUMENT.ALL.ASSIGN', 'Assign Documents and Certificates', NULL, false, true);
INSERT INTO public.permission VALUES (158, 18, 8, 'COMMUNICATION.ALL.ASSIGN', 'Assign Announcements and Notifications', NULL, false, true);
INSERT INTO public.permission VALUES (159, 19, 8, 'REPORTING.ALL.ASSIGN', 'Assign Reports and Analytics', NULL, false, true);
INSERT INTO public.permission VALUES (160, 20, 8, 'AUDIT.ALL.ASSIGN', 'Assign Audit and Compliance', NULL, false, true);
INSERT INTO public.permission VALUES (161, 1, 9, 'IAM.ALL.VERIFY', 'Verify Identity and Access Management', NULL, false, true);
INSERT INTO public.permission VALUES (162, 2, 9, 'INSTITUTION.ALL.VERIFY', 'Verify Institution Structure', NULL, false, true);
INSERT INTO public.permission VALUES (163, 3, 9, 'ACADEMIC_CALENDAR.ALL.VERIFY', 'Verify Academic Calendar', NULL, false, true);
INSERT INTO public.permission VALUES (164, 4, 9, 'CURRICULUM.ALL.VERIFY', 'Verify Curriculum and Course Catalog', NULL, false, true);
INSERT INTO public.permission VALUES (165, 5, 9, 'STUDENT.ALL.VERIFY', 'Verify Student Records', NULL, false, true);
INSERT INTO public.permission VALUES (166, 6, 9, 'EMPLOYEE.ALL.VERIFY', 'Verify Employee Records', NULL, false, true);
INSERT INTO public.permission VALUES (167, 7, 9, 'ADMISSION.ALL.VERIFY', 'Verify Admissions', NULL, false, true);
INSERT INTO public.permission VALUES (168, 8, 9, 'REGISTRATION.ALL.VERIFY', 'Verify Registration and Enrolment', NULL, false, true);
INSERT INTO public.permission VALUES (169, 9, 9, 'TEACHING.ALL.VERIFY', 'Verify Course Offering and Teaching', NULL, false, true);
INSERT INTO public.permission VALUES (170, 10, 9, 'TIMETABLE.ALL.VERIFY', 'Verify Timetable', NULL, false, true);
INSERT INTO public.permission VALUES (171, 11, 9, 'ATTENDANCE.ALL.VERIFY', 'Verify Attendance', NULL, false, true);
INSERT INTO public.permission VALUES (172, 12, 9, 'ASSESSMENT.ALL.VERIFY', 'Verify Continuous Assessment', NULL, false, true);
INSERT INTO public.permission VALUES (173, 13, 9, 'RESULT.ALL.VERIFY', 'Verify Examination and Results', NULL, false, true);
INSERT INTO public.permission VALUES (174, 14, 9, 'FEEDBACK.ALL.VERIFY', 'Verify Feedback', NULL, false, true);
INSERT INTO public.permission VALUES (175, 15, 9, 'MENTORING.ALL.VERIFY', 'Verify Mentoring and Counselling', NULL, false, true);
INSERT INTO public.permission VALUES (176, 16, 9, 'GRIEVANCE.ALL.VERIFY', 'Verify Grievance', NULL, false, true);
INSERT INTO public.permission VALUES (177, 17, 9, 'DOCUMENT.ALL.VERIFY', 'Verify Documents and Certificates', NULL, false, true);
INSERT INTO public.permission VALUES (178, 18, 9, 'COMMUNICATION.ALL.VERIFY', 'Verify Announcements and Notifications', NULL, false, true);
INSERT INTO public.permission VALUES (179, 19, 9, 'REPORTING.ALL.VERIFY', 'Verify Reports and Analytics', NULL, false, true);
INSERT INTO public.permission VALUES (180, 20, 9, 'AUDIT.ALL.VERIFY', 'Verify Audit and Compliance', NULL, false, true);
INSERT INTO public.permission VALUES (181, 1, 10, 'IAM.ALL.CONFIGURE', 'Configure Identity and Access Management', NULL, true, true);
INSERT INTO public.permission VALUES (182, 2, 10, 'INSTITUTION.ALL.CONFIGURE', 'Configure Institution Structure', NULL, false, true);
INSERT INTO public.permission VALUES (183, 3, 10, 'ACADEMIC_CALENDAR.ALL.CONFIGURE', 'Configure Academic Calendar', NULL, false, true);
INSERT INTO public.permission VALUES (184, 4, 10, 'CURRICULUM.ALL.CONFIGURE', 'Configure Curriculum and Course Catalog', NULL, false, true);
INSERT INTO public.permission VALUES (185, 5, 10, 'STUDENT.ALL.CONFIGURE', 'Configure Student Records', NULL, true, true);
INSERT INTO public.permission VALUES (186, 6, 10, 'EMPLOYEE.ALL.CONFIGURE', 'Configure Employee Records', NULL, true, true);
INSERT INTO public.permission VALUES (187, 7, 10, 'ADMISSION.ALL.CONFIGURE', 'Configure Admissions', NULL, false, true);
INSERT INTO public.permission VALUES (188, 8, 10, 'REGISTRATION.ALL.CONFIGURE', 'Configure Registration and Enrolment', NULL, false, true);
INSERT INTO public.permission VALUES (189, 9, 10, 'TEACHING.ALL.CONFIGURE', 'Configure Course Offering and Teaching', NULL, false, true);
INSERT INTO public.permission VALUES (190, 10, 10, 'TIMETABLE.ALL.CONFIGURE', 'Configure Timetable', NULL, false, true);
INSERT INTO public.permission VALUES (191, 11, 10, 'ATTENDANCE.ALL.CONFIGURE', 'Configure Attendance', NULL, false, true);
INSERT INTO public.permission VALUES (192, 12, 10, 'ASSESSMENT.ALL.CONFIGURE', 'Configure Continuous Assessment', NULL, false, true);
INSERT INTO public.permission VALUES (193, 13, 10, 'RESULT.ALL.CONFIGURE', 'Configure Examination and Results', NULL, true, true);
INSERT INTO public.permission VALUES (194, 14, 10, 'FEEDBACK.ALL.CONFIGURE', 'Configure Feedback', NULL, false, true);
INSERT INTO public.permission VALUES (195, 15, 10, 'MENTORING.ALL.CONFIGURE', 'Configure Mentoring and Counselling', NULL, false, true);
INSERT INTO public.permission VALUES (196, 16, 10, 'GRIEVANCE.ALL.CONFIGURE', 'Configure Grievance', NULL, false, true);
INSERT INTO public.permission VALUES (197, 17, 10, 'DOCUMENT.ALL.CONFIGURE', 'Configure Documents and Certificates', NULL, false, true);
INSERT INTO public.permission VALUES (198, 18, 10, 'COMMUNICATION.ALL.CONFIGURE', 'Configure Announcements and Notifications', NULL, false, true);
INSERT INTO public.permission VALUES (199, 19, 10, 'REPORTING.ALL.CONFIGURE', 'Configure Reports and Analytics', NULL, false, true);
INSERT INTO public.permission VALUES (200, 20, 10, 'AUDIT.ALL.CONFIGURE', 'Configure Audit and Compliance', NULL, true, true);
INSERT INTO public.permission VALUES (201, 1, 11, 'IAM.ALL.IMPERSONATE', 'Impersonate Identity and Access Management', NULL, true, true);
INSERT INTO public.permission VALUES (202, 2, 11, 'INSTITUTION.ALL.IMPERSONATE', 'Impersonate Institution Structure', NULL, false, true);
INSERT INTO public.permission VALUES (203, 3, 11, 'ACADEMIC_CALENDAR.ALL.IMPERSONATE', 'Impersonate Academic Calendar', NULL, false, true);
INSERT INTO public.permission VALUES (204, 4, 11, 'CURRICULUM.ALL.IMPERSONATE', 'Impersonate Curriculum and Course Catalog', NULL, false, true);
INSERT INTO public.permission VALUES (205, 5, 11, 'STUDENT.ALL.IMPERSONATE', 'Impersonate Student Records', NULL, true, true);
INSERT INTO public.permission VALUES (206, 6, 11, 'EMPLOYEE.ALL.IMPERSONATE', 'Impersonate Employee Records', NULL, true, true);
INSERT INTO public.permission VALUES (207, 7, 11, 'ADMISSION.ALL.IMPERSONATE', 'Impersonate Admissions', NULL, false, true);
INSERT INTO public.permission VALUES (208, 8, 11, 'REGISTRATION.ALL.IMPERSONATE', 'Impersonate Registration and Enrolment', NULL, false, true);
INSERT INTO public.permission VALUES (209, 9, 11, 'TEACHING.ALL.IMPERSONATE', 'Impersonate Course Offering and Teaching', NULL, false, true);
INSERT INTO public.permission VALUES (210, 10, 11, 'TIMETABLE.ALL.IMPERSONATE', 'Impersonate Timetable', NULL, false, true);
INSERT INTO public.permission VALUES (211, 11, 11, 'ATTENDANCE.ALL.IMPERSONATE', 'Impersonate Attendance', NULL, false, true);
INSERT INTO public.permission VALUES (212, 12, 11, 'ASSESSMENT.ALL.IMPERSONATE', 'Impersonate Continuous Assessment', NULL, false, true);
INSERT INTO public.permission VALUES (213, 13, 11, 'RESULT.ALL.IMPERSONATE', 'Impersonate Examination and Results', NULL, true, true);
INSERT INTO public.permission VALUES (214, 14, 11, 'FEEDBACK.ALL.IMPERSONATE', 'Impersonate Feedback', NULL, false, true);
INSERT INTO public.permission VALUES (215, 15, 11, 'MENTORING.ALL.IMPERSONATE', 'Impersonate Mentoring and Counselling', NULL, false, true);
INSERT INTO public.permission VALUES (216, 16, 11, 'GRIEVANCE.ALL.IMPERSONATE', 'Impersonate Grievance', NULL, false, true);
INSERT INTO public.permission VALUES (217, 17, 11, 'DOCUMENT.ALL.IMPERSONATE', 'Impersonate Documents and Certificates', NULL, false, true);
INSERT INTO public.permission VALUES (218, 18, 11, 'COMMUNICATION.ALL.IMPERSONATE', 'Impersonate Announcements and Notifications', NULL, false, true);
INSERT INTO public.permission VALUES (219, 19, 11, 'REPORTING.ALL.IMPERSONATE', 'Impersonate Reports and Analytics', NULL, false, true);
INSERT INTO public.permission VALUES (220, 20, 11, 'AUDIT.ALL.IMPERSONATE', 'Impersonate Audit and Compliance', NULL, true, true);
INSERT INTO public.permission VALUES (221, 25, 1, 'EMPLOYEE.AADHAAR.CREATE', 'Create Employee Aadhaar', NULL, true, true);
INSERT INTO public.permission VALUES (222, 25, 2, 'EMPLOYEE.AADHAAR.READ', 'Read Employee Aadhaar', NULL, true, true);
INSERT INTO public.permission VALUES (223, 25, 3, 'EMPLOYEE.AADHAAR.UPDATE', 'Update Employee Aadhaar', NULL, true, true);
INSERT INTO public.permission VALUES (224, 25, 4, 'EMPLOYEE.AADHAAR.DELETE', 'Delete Employee Aadhaar', NULL, true, true);
INSERT INTO public.permission VALUES (225, 25, 5, 'EMPLOYEE.AADHAAR.APPROVE', 'Approve Employee Aadhaar', NULL, true, true);
INSERT INTO public.permission VALUES (226, 25, 7, 'EMPLOYEE.AADHAAR.EXPORT', 'Export Employee Aadhaar', NULL, true, true);
INSERT INTO public.permission VALUES (227, 25, 9, 'EMPLOYEE.AADHAAR.VERIFY', 'Verify Employee Aadhaar', NULL, true, true);
INSERT INTO public.permission VALUES (228, 25, 12, 'EMPLOYEE.AADHAAR.DOWNLOAD', 'Download Employee Aadhaar', NULL, true, true);
INSERT INTO public.permission VALUES (229, 23, 1, 'EMPLOYEE.BANK_ACCOUNT.CREATE', 'Create Employee Bank Account', NULL, true, true);
INSERT INTO public.permission VALUES (230, 23, 2, 'EMPLOYEE.BANK_ACCOUNT.READ', 'Read Employee Bank Account', NULL, true, true);
INSERT INTO public.permission VALUES (231, 23, 3, 'EMPLOYEE.BANK_ACCOUNT.UPDATE', 'Update Employee Bank Account', NULL, true, true);
INSERT INTO public.permission VALUES (232, 23, 4, 'EMPLOYEE.BANK_ACCOUNT.DELETE', 'Delete Employee Bank Account', NULL, true, true);
INSERT INTO public.permission VALUES (233, 23, 5, 'EMPLOYEE.BANK_ACCOUNT.APPROVE', 'Approve Employee Bank Account', NULL, true, true);
INSERT INTO public.permission VALUES (234, 23, 7, 'EMPLOYEE.BANK_ACCOUNT.EXPORT', 'Export Employee Bank Account', NULL, true, true);
INSERT INTO public.permission VALUES (235, 23, 9, 'EMPLOYEE.BANK_ACCOUNT.VERIFY', 'Verify Employee Bank Account', NULL, true, true);
INSERT INTO public.permission VALUES (236, 23, 12, 'EMPLOYEE.BANK_ACCOUNT.DOWNLOAD', 'Download Employee Bank Account', NULL, true, true);
INSERT INTO public.permission VALUES (237, 26, 1, 'EMPLOYEE.EMPLOYEE_DOCUMENT.CREATE', 'Create Employee Evidence Document', NULL, true, true);
INSERT INTO public.permission VALUES (238, 26, 2, 'EMPLOYEE.EMPLOYEE_DOCUMENT.READ', 'Read Employee Evidence Document', NULL, true, true);
INSERT INTO public.permission VALUES (239, 26, 3, 'EMPLOYEE.EMPLOYEE_DOCUMENT.UPDATE', 'Update Employee Evidence Document', NULL, true, true);
INSERT INTO public.permission VALUES (240, 26, 4, 'EMPLOYEE.EMPLOYEE_DOCUMENT.DELETE', 'Delete Employee Evidence Document', NULL, true, true);
INSERT INTO public.permission VALUES (241, 26, 5, 'EMPLOYEE.EMPLOYEE_DOCUMENT.APPROVE', 'Approve Employee Evidence Document', NULL, true, true);
INSERT INTO public.permission VALUES (242, 26, 7, 'EMPLOYEE.EMPLOYEE_DOCUMENT.EXPORT', 'Export Employee Evidence Document', NULL, true, true);
INSERT INTO public.permission VALUES (243, 26, 9, 'EMPLOYEE.EMPLOYEE_DOCUMENT.VERIFY', 'Verify Employee Evidence Document', NULL, true, true);
INSERT INTO public.permission VALUES (244, 26, 12, 'EMPLOYEE.EMPLOYEE_DOCUMENT.DOWNLOAD', 'Download Employee Evidence Document', NULL, true, true);
INSERT INTO public.permission VALUES (245, 22, 1, 'EMPLOYEE.EXPERIENCE.CREATE', 'Create Previous Employment Experience', NULL, false, true);
INSERT INTO public.permission VALUES (246, 22, 2, 'EMPLOYEE.EXPERIENCE.READ', 'Read Previous Employment Experience', NULL, false, true);
INSERT INTO public.permission VALUES (247, 22, 3, 'EMPLOYEE.EXPERIENCE.UPDATE', 'Update Previous Employment Experience', NULL, false, true);
INSERT INTO public.permission VALUES (248, 22, 4, 'EMPLOYEE.EXPERIENCE.DELETE', 'Delete Previous Employment Experience', NULL, true, true);
INSERT INTO public.permission VALUES (249, 22, 5, 'EMPLOYEE.EXPERIENCE.APPROVE', 'Approve Previous Employment Experience', NULL, true, true);
INSERT INTO public.permission VALUES (250, 22, 7, 'EMPLOYEE.EXPERIENCE.EXPORT', 'Export Previous Employment Experience', NULL, true, true);
INSERT INTO public.permission VALUES (251, 22, 9, 'EMPLOYEE.EXPERIENCE.VERIFY', 'Verify Previous Employment Experience', NULL, true, true);
INSERT INTO public.permission VALUES (252, 22, 12, 'EMPLOYEE.EXPERIENCE.DOWNLOAD', 'Download Previous Employment Experience', NULL, true, true);
INSERT INTO public.permission VALUES (253, 24, 1, 'EMPLOYEE.PAN.CREATE', 'Create Employee PAN', NULL, true, true);
INSERT INTO public.permission VALUES (254, 24, 2, 'EMPLOYEE.PAN.READ', 'Read Employee PAN', NULL, true, true);
INSERT INTO public.permission VALUES (255, 24, 3, 'EMPLOYEE.PAN.UPDATE', 'Update Employee PAN', NULL, true, true);
INSERT INTO public.permission VALUES (256, 24, 4, 'EMPLOYEE.PAN.DELETE', 'Delete Employee PAN', NULL, true, true);
INSERT INTO public.permission VALUES (257, 24, 5, 'EMPLOYEE.PAN.APPROVE', 'Approve Employee PAN', NULL, true, true);
INSERT INTO public.permission VALUES (258, 24, 7, 'EMPLOYEE.PAN.EXPORT', 'Export Employee PAN', NULL, true, true);
INSERT INTO public.permission VALUES (259, 24, 9, 'EMPLOYEE.PAN.VERIFY', 'Verify Employee PAN', NULL, true, true);
INSERT INTO public.permission VALUES (260, 24, 12, 'EMPLOYEE.PAN.DOWNLOAD', 'Download Employee PAN', NULL, true, true);
INSERT INTO public.permission VALUES (261, 21, 1, 'EMPLOYEE.QUALIFICATION.CREATE', 'Create Employee Qualification', NULL, false, true);
INSERT INTO public.permission VALUES (262, 21, 2, 'EMPLOYEE.QUALIFICATION.READ', 'Read Employee Qualification', NULL, false, true);
INSERT INTO public.permission VALUES (263, 21, 3, 'EMPLOYEE.QUALIFICATION.UPDATE', 'Update Employee Qualification', NULL, false, true);
INSERT INTO public.permission VALUES (264, 21, 4, 'EMPLOYEE.QUALIFICATION.DELETE', 'Delete Employee Qualification', NULL, true, true);
INSERT INTO public.permission VALUES (265, 21, 5, 'EMPLOYEE.QUALIFICATION.APPROVE', 'Approve Employee Qualification', NULL, true, true);
INSERT INTO public.permission VALUES (266, 21, 7, 'EMPLOYEE.QUALIFICATION.EXPORT', 'Export Employee Qualification', NULL, true, true);
INSERT INTO public.permission VALUES (267, 21, 9, 'EMPLOYEE.QUALIFICATION.VERIFY', 'Verify Employee Qualification', NULL, true, true);
INSERT INTO public.permission VALUES (268, 21, 12, 'EMPLOYEE.QUALIFICATION.DOWNLOAD', 'Download Employee Qualification', NULL, true, true);
INSERT INTO public.permission VALUES (269, 28, 1, 'FEES.FEE_ASSESSMENT.CREATE', 'Create Student Fee Assessment', NULL, false, true);
INSERT INTO public.permission VALUES (270, 28, 2, 'FEES.FEE_ASSESSMENT.READ', 'Read Student Fee Assessment', NULL, false, true);
INSERT INTO public.permission VALUES (271, 28, 3, 'FEES.FEE_ASSESSMENT.UPDATE', 'Update Student Fee Assessment', NULL, false, true);
INSERT INTO public.permission VALUES (272, 28, 4, 'FEES.FEE_ASSESSMENT.DELETE', 'Delete Student Fee Assessment', NULL, true, true);
INSERT INTO public.permission VALUES (273, 28, 5, 'FEES.FEE_ASSESSMENT.APPROVE', 'Approve Student Fee Assessment', NULL, true, true);
INSERT INTO public.permission VALUES (274, 28, 7, 'FEES.FEE_ASSESSMENT.EXPORT', 'Export Student Fee Assessment', NULL, true, true);
INSERT INTO public.permission VALUES (275, 28, 9, 'FEES.FEE_ASSESSMENT.VERIFY', 'Verify Student Fee Assessment', NULL, false, true);
INSERT INTO public.permission VALUES (276, 28, 10, 'FEES.FEE_ASSESSMENT.CONFIGURE', 'Configure Student Fee Assessment', NULL, true, true);
INSERT INTO public.permission VALUES (277, 30, 1, 'FEES.FEE_BENEFIT.CREATE', 'Create Concession and Scholarship', NULL, false, true);
INSERT INTO public.permission VALUES (278, 30, 2, 'FEES.FEE_BENEFIT.READ', 'Read Concession and Scholarship', NULL, false, true);
INSERT INTO public.permission VALUES (279, 30, 3, 'FEES.FEE_BENEFIT.UPDATE', 'Update Concession and Scholarship', NULL, false, true);
INSERT INTO public.permission VALUES (280, 30, 4, 'FEES.FEE_BENEFIT.DELETE', 'Delete Concession and Scholarship', NULL, true, true);
INSERT INTO public.permission VALUES (281, 30, 5, 'FEES.FEE_BENEFIT.APPROVE', 'Approve Concession and Scholarship', NULL, true, true);
INSERT INTO public.permission VALUES (282, 30, 7, 'FEES.FEE_BENEFIT.EXPORT', 'Export Concession and Scholarship', NULL, true, true);
INSERT INTO public.permission VALUES (283, 30, 9, 'FEES.FEE_BENEFIT.VERIFY', 'Verify Concession and Scholarship', NULL, false, true);
INSERT INTO public.permission VALUES (284, 30, 10, 'FEES.FEE_BENEFIT.CONFIGURE', 'Configure Concession and Scholarship', NULL, true, true);
INSERT INTO public.permission VALUES (285, 29, 1, 'FEES.FEE_PAYMENT.CREATE', 'Create Fee Payment and Receipt', NULL, false, true);
INSERT INTO public.permission VALUES (286, 29, 2, 'FEES.FEE_PAYMENT.READ', 'Read Fee Payment and Receipt', NULL, false, true);
INSERT INTO public.permission VALUES (287, 29, 3, 'FEES.FEE_PAYMENT.UPDATE', 'Update Fee Payment and Receipt', NULL, false, true);
INSERT INTO public.permission VALUES (288, 29, 4, 'FEES.FEE_PAYMENT.DELETE', 'Delete Fee Payment and Receipt', NULL, true, true);
INSERT INTO public.permission VALUES (289, 29, 5, 'FEES.FEE_PAYMENT.APPROVE', 'Approve Fee Payment and Receipt', NULL, true, true);
INSERT INTO public.permission VALUES (290, 29, 7, 'FEES.FEE_PAYMENT.EXPORT', 'Export Fee Payment and Receipt', NULL, true, true);
INSERT INTO public.permission VALUES (291, 29, 9, 'FEES.FEE_PAYMENT.VERIFY', 'Verify Fee Payment and Receipt', NULL, false, true);
INSERT INTO public.permission VALUES (292, 29, 10, 'FEES.FEE_PAYMENT.CONFIGURE', 'Configure Fee Payment and Receipt', NULL, true, true);
INSERT INTO public.permission VALUES (293, 31, 1, 'FEES.FEE_REFUND.CREATE', 'Create Refund and Adjustment', NULL, false, true);
INSERT INTO public.permission VALUES (294, 31, 2, 'FEES.FEE_REFUND.READ', 'Read Refund and Adjustment', NULL, false, true);
INSERT INTO public.permission VALUES (295, 31, 3, 'FEES.FEE_REFUND.UPDATE', 'Update Refund and Adjustment', NULL, false, true);
INSERT INTO public.permission VALUES (296, 31, 4, 'FEES.FEE_REFUND.DELETE', 'Delete Refund and Adjustment', NULL, true, true);
INSERT INTO public.permission VALUES (297, 31, 5, 'FEES.FEE_REFUND.APPROVE', 'Approve Refund and Adjustment', NULL, true, true);
INSERT INTO public.permission VALUES (298, 31, 7, 'FEES.FEE_REFUND.EXPORT', 'Export Refund and Adjustment', NULL, true, true);
INSERT INTO public.permission VALUES (299, 31, 9, 'FEES.FEE_REFUND.VERIFY', 'Verify Refund and Adjustment', NULL, false, true);
INSERT INTO public.permission VALUES (300, 31, 10, 'FEES.FEE_REFUND.CONFIGURE', 'Configure Refund and Adjustment', NULL, true, true);
INSERT INTO public.permission VALUES (301, 32, 1, 'FEES.FEE_REPORT.CREATE', 'Create Fee Reports and Audit', NULL, false, true);
INSERT INTO public.permission VALUES (302, 32, 2, 'FEES.FEE_REPORT.READ', 'Read Fee Reports and Audit', NULL, false, true);
INSERT INTO public.permission VALUES (303, 32, 3, 'FEES.FEE_REPORT.UPDATE', 'Update Fee Reports and Audit', NULL, false, true);
INSERT INTO public.permission VALUES (304, 32, 4, 'FEES.FEE_REPORT.DELETE', 'Delete Fee Reports and Audit', NULL, true, true);
INSERT INTO public.permission VALUES (305, 32, 5, 'FEES.FEE_REPORT.APPROVE', 'Approve Fee Reports and Audit', NULL, true, true);
INSERT INTO public.permission VALUES (306, 32, 7, 'FEES.FEE_REPORT.EXPORT', 'Export Fee Reports and Audit', NULL, true, true);
INSERT INTO public.permission VALUES (307, 32, 9, 'FEES.FEE_REPORT.VERIFY', 'Verify Fee Reports and Audit', NULL, false, true);
INSERT INTO public.permission VALUES (308, 32, 10, 'FEES.FEE_REPORT.CONFIGURE', 'Configure Fee Reports and Audit', NULL, true, true);
INSERT INTO public.permission VALUES (309, 27, 1, 'FEES.FEE_STRUCTURE.CREATE', 'Create Fee Structure', NULL, false, true);
INSERT INTO public.permission VALUES (310, 27, 2, 'FEES.FEE_STRUCTURE.READ', 'Read Fee Structure', NULL, false, true);
INSERT INTO public.permission VALUES (311, 27, 3, 'FEES.FEE_STRUCTURE.UPDATE', 'Update Fee Structure', NULL, false, true);
INSERT INTO public.permission VALUES (312, 27, 4, 'FEES.FEE_STRUCTURE.DELETE', 'Delete Fee Structure', NULL, true, true);
INSERT INTO public.permission VALUES (313, 27, 5, 'FEES.FEE_STRUCTURE.APPROVE', 'Approve Fee Structure', NULL, true, true);
INSERT INTO public.permission VALUES (314, 27, 7, 'FEES.FEE_STRUCTURE.EXPORT', 'Export Fee Structure', NULL, true, true);
INSERT INTO public.permission VALUES (315, 27, 9, 'FEES.FEE_STRUCTURE.VERIFY', 'Verify Fee Structure', NULL, false, true);
INSERT INTO public.permission VALUES (316, 27, 10, 'FEES.FEE_STRUCTURE.CONFIGURE', 'Configure Fee Structure', NULL, true, true);
INSERT INTO public.permission VALUES (317, 33, 1, 'STAFF_PROFILE.STAFF_ACTIVITY.CREATE', 'Create Staff Activity Records', NULL, false, true);
INSERT INTO public.permission VALUES (318, 33, 2, 'STAFF_PROFILE.STAFF_ACTIVITY.READ', 'Read Staff Activity Records', NULL, false, true);
INSERT INTO public.permission VALUES (319, 33, 3, 'STAFF_PROFILE.STAFF_ACTIVITY.UPDATE', 'Update Staff Activity Records', NULL, false, true);
INSERT INTO public.permission VALUES (320, 33, 4, 'STAFF_PROFILE.STAFF_ACTIVITY.DELETE', 'Delete Staff Activity Records', NULL, true, true);
INSERT INTO public.permission VALUES (321, 33, 5, 'STAFF_PROFILE.STAFF_ACTIVITY.APPROVE', 'Approve Staff Activity Records', NULL, true, true);
INSERT INTO public.permission VALUES (322, 33, 7, 'STAFF_PROFILE.STAFF_ACTIVITY.EXPORT', 'Export Staff Activity Records', NULL, false, true);
INSERT INTO public.permission VALUES (323, 33, 9, 'STAFF_PROFILE.STAFF_ACTIVITY.VERIFY', 'Verify Staff Activity Records', NULL, false, true);
INSERT INTO public.permission VALUES (324, 33, 10, 'STAFF_PROFILE.STAFF_ACTIVITY.CONFIGURE', 'Configure Staff Activity Records', NULL, true, true);
INSERT INTO public.permission VALUES (325, 34, 1, 'STAFF_PROFILE.STAFF_EVIDENCE.CREATE', 'Create Staff Evidence Documents', NULL, false, true);
INSERT INTO public.permission VALUES (326, 34, 2, 'STAFF_PROFILE.STAFF_EVIDENCE.READ', 'Read Staff Evidence Documents', NULL, false, true);
INSERT INTO public.permission VALUES (327, 34, 3, 'STAFF_PROFILE.STAFF_EVIDENCE.UPDATE', 'Update Staff Evidence Documents', NULL, false, true);
INSERT INTO public.permission VALUES (328, 34, 4, 'STAFF_PROFILE.STAFF_EVIDENCE.DELETE', 'Delete Staff Evidence Documents', NULL, true, true);
INSERT INTO public.permission VALUES (329, 34, 5, 'STAFF_PROFILE.STAFF_EVIDENCE.APPROVE', 'Approve Staff Evidence Documents', NULL, true, true);
INSERT INTO public.permission VALUES (330, 34, 7, 'STAFF_PROFILE.STAFF_EVIDENCE.EXPORT', 'Export Staff Evidence Documents', NULL, true, true);
INSERT INTO public.permission VALUES (331, 34, 9, 'STAFF_PROFILE.STAFF_EVIDENCE.VERIFY', 'Verify Staff Evidence Documents', NULL, true, true);
INSERT INTO public.permission VALUES (332, 34, 10, 'STAFF_PROFILE.STAFF_EVIDENCE.CONFIGURE', 'Configure Staff Evidence Documents', NULL, true, true);
INSERT INTO public.permission VALUES (333, 36, 1, 'STAFF_PROFILE.STAFF_REPORT.CREATE', 'Create Staff Profile Reports', NULL, false, true);
INSERT INTO public.permission VALUES (334, 36, 2, 'STAFF_PROFILE.STAFF_REPORT.READ', 'Read Staff Profile Reports', NULL, false, true);
INSERT INTO public.permission VALUES (335, 36, 3, 'STAFF_PROFILE.STAFF_REPORT.UPDATE', 'Update Staff Profile Reports', NULL, false, true);
INSERT INTO public.permission VALUES (336, 36, 4, 'STAFF_PROFILE.STAFF_REPORT.DELETE', 'Delete Staff Profile Reports', NULL, true, true);
INSERT INTO public.permission VALUES (337, 36, 5, 'STAFF_PROFILE.STAFF_REPORT.APPROVE', 'Approve Staff Profile Reports', NULL, true, true);
INSERT INTO public.permission VALUES (338, 36, 7, 'STAFF_PROFILE.STAFF_REPORT.EXPORT', 'Export Staff Profile Reports', NULL, false, true);
INSERT INTO public.permission VALUES (339, 36, 9, 'STAFF_PROFILE.STAFF_REPORT.VERIFY', 'Verify Staff Profile Reports', NULL, false, true);
INSERT INTO public.permission VALUES (340, 36, 10, 'STAFF_PROFILE.STAFF_REPORT.CONFIGURE', 'Configure Staff Profile Reports', NULL, true, true);
INSERT INTO public.permission VALUES (341, 35, 1, 'STAFF_PROFILE.STAFF_RESEARCH.CREATE', 'Create Staff Research and Projects', NULL, false, true);
INSERT INTO public.permission VALUES (342, 35, 2, 'STAFF_PROFILE.STAFF_RESEARCH.READ', 'Read Staff Research and Projects', NULL, false, true);
INSERT INTO public.permission VALUES (343, 35, 3, 'STAFF_PROFILE.STAFF_RESEARCH.UPDATE', 'Update Staff Research and Projects', NULL, false, true);
INSERT INTO public.permission VALUES (344, 35, 4, 'STAFF_PROFILE.STAFF_RESEARCH.DELETE', 'Delete Staff Research and Projects', NULL, true, true);
INSERT INTO public.permission VALUES (345, 35, 5, 'STAFF_PROFILE.STAFF_RESEARCH.APPROVE', 'Approve Staff Research and Projects', NULL, true, true);
INSERT INTO public.permission VALUES (346, 35, 7, 'STAFF_PROFILE.STAFF_RESEARCH.EXPORT', 'Export Staff Research and Projects', NULL, false, true);
INSERT INTO public.permission VALUES (347, 35, 9, 'STAFF_PROFILE.STAFF_RESEARCH.VERIFY', 'Verify Staff Research and Projects', NULL, false, true);
INSERT INTO public.permission VALUES (348, 35, 10, 'STAFF_PROFILE.STAFF_RESEARCH.CONFIGURE', 'Configure Staff Research and Projects', NULL, true, true);
INSERT INTO public.permission VALUES (349, 37, 1, 'STUDENT.STUDENT_ACTIVITY.CREATE', 'Create Student Activity Records', NULL, false, true);
INSERT INTO public.permission VALUES (350, 37, 2, 'STUDENT.STUDENT_ACTIVITY.READ', 'Read Student Activity Records', NULL, false, true);
INSERT INTO public.permission VALUES (351, 37, 3, 'STUDENT.STUDENT_ACTIVITY.UPDATE', 'Update Student Activity Records', NULL, false, true);
INSERT INTO public.permission VALUES (352, 37, 4, 'STUDENT.STUDENT_ACTIVITY.DELETE', 'Delete Student Activity Records', NULL, true, true);
INSERT INTO public.permission VALUES (353, 37, 5, 'STUDENT.STUDENT_ACTIVITY.APPROVE', 'Approve Student Activity Records', NULL, true, true);
INSERT INTO public.permission VALUES (354, 37, 7, 'STUDENT.STUDENT_ACTIVITY.EXPORT', 'Export Student Activity Records', NULL, false, true);
INSERT INTO public.permission VALUES (355, 37, 9, 'STUDENT.STUDENT_ACTIVITY.VERIFY', 'Verify Student Activity Records', NULL, false, true);
INSERT INTO public.permission VALUES (356, 37, 10, 'STUDENT.STUDENT_ACTIVITY.CONFIGURE', 'Configure Student Activity Records', NULL, true, true);
INSERT INTO public.permission VALUES (357, 38, 1, 'STUDENT.STUDENT_ACTIVITY_EVIDENCE.CREATE', 'Create Student Activity Evidence', NULL, false, true);
INSERT INTO public.permission VALUES (358, 38, 2, 'STUDENT.STUDENT_ACTIVITY_EVIDENCE.READ', 'Read Student Activity Evidence', NULL, false, true);
INSERT INTO public.permission VALUES (359, 38, 3, 'STUDENT.STUDENT_ACTIVITY_EVIDENCE.UPDATE', 'Update Student Activity Evidence', NULL, false, true);
INSERT INTO public.permission VALUES (360, 38, 4, 'STUDENT.STUDENT_ACTIVITY_EVIDENCE.DELETE', 'Delete Student Activity Evidence', NULL, true, true);
INSERT INTO public.permission VALUES (361, 38, 5, 'STUDENT.STUDENT_ACTIVITY_EVIDENCE.APPROVE', 'Approve Student Activity Evidence', NULL, true, true);
INSERT INTO public.permission VALUES (362, 38, 7, 'STUDENT.STUDENT_ACTIVITY_EVIDENCE.EXPORT', 'Export Student Activity Evidence', NULL, true, true);
INSERT INTO public.permission VALUES (363, 38, 9, 'STUDENT.STUDENT_ACTIVITY_EVIDENCE.VERIFY', 'Verify Student Activity Evidence', NULL, true, true);
INSERT INTO public.permission VALUES (364, 38, 10, 'STUDENT.STUDENT_ACTIVITY_EVIDENCE.CONFIGURE', 'Configure Student Activity Evidence', NULL, true, true);
INSERT INTO public.permission VALUES (365, 39, 1, 'STUDENT.STUDENT_ACTIVITY_REPORT.CREATE', 'Create Student Activity Reports', NULL, false, true);
INSERT INTO public.permission VALUES (366, 39, 2, 'STUDENT.STUDENT_ACTIVITY_REPORT.READ', 'Read Student Activity Reports', NULL, false, true);
INSERT INTO public.permission VALUES (367, 39, 3, 'STUDENT.STUDENT_ACTIVITY_REPORT.UPDATE', 'Update Student Activity Reports', NULL, false, true);
INSERT INTO public.permission VALUES (368, 39, 4, 'STUDENT.STUDENT_ACTIVITY_REPORT.DELETE', 'Delete Student Activity Reports', NULL, true, true);
INSERT INTO public.permission VALUES (369, 39, 5, 'STUDENT.STUDENT_ACTIVITY_REPORT.APPROVE', 'Approve Student Activity Reports', NULL, true, true);
INSERT INTO public.permission VALUES (370, 39, 7, 'STUDENT.STUDENT_ACTIVITY_REPORT.EXPORT', 'Export Student Activity Reports', NULL, false, true);
INSERT INTO public.permission VALUES (371, 39, 9, 'STUDENT.STUDENT_ACTIVITY_REPORT.VERIFY', 'Verify Student Activity Reports', NULL, false, true);
INSERT INTO public.permission VALUES (372, 39, 10, 'STUDENT.STUDENT_ACTIVITY_REPORT.CONFIGURE', 'Configure Student Activity Reports', NULL, true, true);
INSERT INTO public.permission VALUES (373, 40, 1, 'STAFF_PROFILE.ALL.CREATE', 'Create Staff Academic and Professional Profile', NULL, false, true);
INSERT INTO public.permission VALUES (374, 40, 2, 'STAFF_PROFILE.ALL.READ', 'Read Staff Academic and Professional Profile', NULL, false, true);
INSERT INTO public.permission VALUES (375, 40, 3, 'STAFF_PROFILE.ALL.UPDATE', 'Update Staff Academic and Professional Profile', NULL, true, true);
INSERT INTO public.permission VALUES (376, 40, 4, 'STAFF_PROFILE.ALL.DELETE', 'Delete Staff Academic and Professional Profile', NULL, true, true);
INSERT INTO public.permission VALUES (377, 40, 5, 'STAFF_PROFILE.ALL.APPROVE', 'Approve Staff Academic and Professional Profile', NULL, true, true);
INSERT INTO public.permission VALUES (378, 40, 6, 'STAFF_PROFILE.ALL.PUBLISH', 'Publish Staff Academic and Professional Profile', NULL, false, true);
INSERT INTO public.permission VALUES (379, 40, 7, 'STAFF_PROFILE.ALL.EXPORT', 'Export Staff Academic and Professional Profile', NULL, true, true);
INSERT INTO public.permission VALUES (380, 40, 8, 'STAFF_PROFILE.ALL.ASSIGN', 'Assign Staff Academic and Professional Profile', NULL, false, true);
INSERT INTO public.permission VALUES (381, 40, 9, 'STAFF_PROFILE.ALL.VERIFY', 'Verify Staff Academic and Professional Profile', NULL, false, true);
INSERT INTO public.permission VALUES (382, 40, 10, 'STAFF_PROFILE.ALL.CONFIGURE', 'Configure Staff Academic and Professional Profile', NULL, true, true);
INSERT INTO public.permission VALUES (383, 40, 11, 'STAFF_PROFILE.ALL.IMPERSONATE', 'Impersonate Staff Academic and Professional Profile', NULL, true, true);
INSERT INTO public.permission VALUES (384, 40, 12, 'STAFF_PROFILE.ALL.DOWNLOAD', 'Download Staff Academic and Professional Profile', NULL, false, true);


--
-- Data for Name: professional_contribution_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.professional_contribution_type VALUES (1, 'JOURNAL_REVIEWER', 'Journal Reviewer', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (2, 'CONFERENCE_REVIEWER', 'Conference Reviewer', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (3, 'JOURNAL_EDITOR', 'Journal Editor', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (4, 'EDITORIAL_BOARD', 'Editorial Board Member', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (5, 'CONFERENCE_CHAIR', 'Conference Chair', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (6, 'SESSION_CHAIR', 'Session Chair', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (7, 'BOARD_OF_STUDIES', 'Board of Studies Member', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (8, 'ACADEMIC_COUNCIL', 'Academic Council Member', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (9, 'EXAMINATION_DUTY', 'Examination Duty', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (10, 'QUESTION_PAPER_SETTING', 'Question Paper Setting', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (11, 'PHD_SUPERVISION', 'Ph.D. Research Supervision', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (12, 'PG_SUPERVISION', 'PG Research Supervision', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (13, 'INVITED_TALK', 'Invited Talk', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (14, 'GUEST_LECTURE', 'Guest Lecture', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (15, 'RESOURCE_PERSON', 'Resource Person Activity', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (16, 'MENTORING', 'Mentoring', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (17, 'CURRICULUM_DEVELOPMENT', 'Curriculum Development', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (18, 'INSTITUTIONAL_COMMITTEE', 'Institutional Committee', NULL, true);
INSERT INTO public.professional_contribution_type VALUES (19, 'OTHER', 'Other Professional Contribution', NULL, true);


--
-- Data for Name: training_program_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.training_program_type VALUES (1, 'WORKSHOP', 'Workshop', NULL, true);
INSERT INTO public.training_program_type VALUES (2, 'FDP', 'Faculty Development Programme', NULL, true);
INSERT INTO public.training_program_type VALUES (3, 'STTP', 'Short-Term Training Programme', NULL, true);
INSERT INTO public.training_program_type VALUES (4, 'REFRESHER', 'Refresher Course', NULL, true);
INSERT INTO public.training_program_type VALUES (5, 'ORIENTATION', 'Orientation Programme', NULL, true);
INSERT INTO public.training_program_type VALUES (6, 'CERTIFICATION', 'Certification Programme', NULL, true);
INSERT INTO public.training_program_type VALUES (7, 'INDUSTRIAL_TRAINING', 'Industrial Training', NULL, true);
INSERT INTO public.training_program_type VALUES (8, 'PROFESSIONAL_TRAINING', 'Professional Training', NULL, true);
INSERT INTO public.training_program_type VALUES (9, 'OTHER', 'Other Training Programme', NULL, true);


--
-- Data for Name: professional_development_activity; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.professional_development_activity VALUES (11, 2, 'Outcome Based Education for the First Year Programming Laboratory', 1, 4, 1, 'Demo University Academic Block', 'Haveri', 101, 101, 2, 5.00, 30.00, true, 15000.00, 'INR', 'DEMO-FDP-2025-001', 'The participants rewrote the course outcomes and the assessment map of their courses.');


--
-- Data for Name: research_project_financial_utilization; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.research_project_financial_utilization VALUES (1, 4, '2025-26', '2025-07-01', '2026-03-31', 0.00, 450000.00, 312500.00, 137500.00, 'DEMO-UC-2025-001', 'DEMO-SOE-2025-001', 'The utilisation certificate covers the first three quarters of the project.', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: staff_professional_contribution; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.staff_professional_contribution VALUES (3, 11, 4, NULL, NULL, 1, 1, 1, 'Ph.D. supervision of the demo research scholar', 'DEMO-APPT-2025-011', '2025-09-01', '2025-09-01', NULL, 0, 1, 'Supervision of the research scholar registered with the demo university.', 'The thesis is under review.');


--
-- Data for Name: research_supervision; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.research_supervision VALUES (1, 3, 'PHD', 'Vikram Shah', 1, 'DEMO-PHD-2025-002', 'Adaptive feedback for the programming laboratory', '2025-09-01', NULL, 'SUPERVISOR', 'ONGOING', 4);


--
-- Data for Name: user_role_assignment; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.user_role_assignment VALUES (1, 1, 1, 'GLOBAL', NULL, NULL, NULL, NULL, DEFAULT, '2026-12-18 13:30:30.889572+00', NULL, 'ACTIVE', false, NULL, 'Created by tools/create_test_admin.py', '2026-12-18 13:30:30.889572+00');
INSERT INTO public.user_role_assignment VALUES (2, 2, 16, 'DEPARTMENT', NULL, NULL, 1, NULL, DEFAULT, '2026-12-18 13:30:32.999312+00', NULL, 'ACTIVE', false, 1, 'test persona created by tools/create_test_personas.py', '2026-12-18 13:30:32.999312+00');
INSERT INTO public.user_role_assignment VALUES (3, 3, 29, 'SELF', NULL, NULL, NULL, NULL, DEFAULT, '2026-12-18 13:30:33.141075+00', NULL, 'ACTIVE', false, 1, 'test persona created by tools/create_test_personas.py', '2026-12-18 13:30:33.141075+00');


--
-- Data for Name: role_delegation; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.role_delegation VALUES (1, 1, 2, 1, '2025-08-01 00:00:00+00', '2025-12-31 23:59:59+00', 'ACTIVE', 'The registrar role was delegated while the registrar was on leave.', 3, '2026-12-18 13:30:33.654688+00');


--
-- Data for Name: role_permission; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.role_permission VALUES (1, 1, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 2, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 3, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 4, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 6, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 7, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 9, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 10, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 14, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 15, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 16, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 17, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 20, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 21, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 22, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 24, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 26, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 27, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 29, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 30, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 35, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 36, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 40, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 41, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 42, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 43, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 44, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 46, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 47, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 49, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 50, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 54, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 55, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 56, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 57, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 60, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 61, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 62, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 63, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 64, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 65, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 66, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 67, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 68, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 69, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 70, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 71, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 72, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 73, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 74, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 75, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 76, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 77, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 78, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 79, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 80, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 81, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 82, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 83, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 84, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 85, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 86, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 87, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 88, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 89, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 90, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 91, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 92, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 93, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 94, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 95, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 96, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 97, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 98, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 99, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 100, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 101, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 102, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 103, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 104, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 105, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 106, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 107, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 108, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 109, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 110, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 111, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 112, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 113, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 114, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 115, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 116, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 117, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 118, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 119, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 120, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 121, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 122, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 124, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 126, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 127, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 129, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 130, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 131, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 134, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 135, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 136, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 137, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 140, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 141, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 142, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 143, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 144, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 146, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 147, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 149, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 150, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 151, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 153, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 154, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 155, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 156, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 157, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 159, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 160, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 161, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 162, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 163, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 164, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 165, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 166, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 167, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 168, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 169, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 170, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 171, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 172, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 173, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 174, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 175, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 176, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 177, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 178, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 179, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 180, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 181, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 182, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 183, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 184, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 185, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 186, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 187, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 188, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 189, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 190, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 191, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 192, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 193, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 194, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 195, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 196, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 197, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 198, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 199, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 200, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 201, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 202, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 203, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 204, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 205, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 206, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 207, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 208, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 209, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 210, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 211, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 212, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 213, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 214, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 215, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 216, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 217, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 218, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 219, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 220, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 1, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 21, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 41, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 61, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 81, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 101, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 121, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 141, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 161, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 181, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 2, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 22, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 42, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 62, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 82, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 102, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 122, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 142, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 162, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 182, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 3, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 43, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 63, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 83, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 103, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 143, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 163, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 183, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 78, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 98, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 118, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 178, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 198, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 79, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 99, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 119, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 159, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 179, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 199, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 20, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 40, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 60, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 80, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 100, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 120, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 140, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 160, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 180, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (2, 200, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (3, 1, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (3, 21, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (3, 41, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (3, 81, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (3, 121, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (3, 141, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (3, 181, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (3, 20, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (3, 40, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (3, 60, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (3, 100, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (3, 140, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (3, 160, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (3, 200, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 22, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 22, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 22, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 22, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 22, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 24, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 24, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 24, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 24, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 24, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 26, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 26, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 26, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 26, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 26, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 27, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 27, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 27, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 27, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 27, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 29, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 29, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 29, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 29, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 29, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 30, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 30, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 30, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 30, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 30, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 35, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 35, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 35, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 35, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 35, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 36, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 36, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 36, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 36, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 36, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 40, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 40, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 40, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 40, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 40, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 122, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 122, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 122, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 122, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 122, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 124, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 124, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 124, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 124, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 124, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 126, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 126, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 126, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 126, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 126, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 127, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 127, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 127, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 127, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 127, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 129, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 129, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 129, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 129, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 129, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 130, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 130, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 130, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 130, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 130, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 131, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 131, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 131, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 131, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 131, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 134, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 134, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 134, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 134, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 134, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 135, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 135, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 135, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 135, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 135, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 136, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 136, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 136, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 136, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 136, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 137, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 137, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 137, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 137, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 137, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (5, 140, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 140, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 140, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 140, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 140, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 3, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 3, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 3, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 3, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 4, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 4, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 4, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 4, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 9, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 9, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 9, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 9, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 10, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 10, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 10, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 10, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 17, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 17, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 17, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 17, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 43, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 43, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 43, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 43, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 44, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 44, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 44, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 44, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 49, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 49, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 49, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 49, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 50, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 50, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 50, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 50, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 57, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 57, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 57, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 57, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 83, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 83, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 83, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 83, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 84, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 84, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 84, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 84, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 85, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 85, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 85, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 85, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 88, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 88, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 88, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 88, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 89, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 89, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 89, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 89, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 90, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 90, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 90, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 90, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 91, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 91, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 91, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 91, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 92, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 92, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 92, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 92, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 97, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 97, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 97, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 97, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 98, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 98, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 98, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 98, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 103, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 103, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 103, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 103, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 104, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 104, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 104, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 104, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 105, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 105, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 105, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 105, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 108, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 108, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 108, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 108, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 109, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 109, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 109, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 109, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 110, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 110, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 110, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 110, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 111, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 111, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 111, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 111, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 112, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 112, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 112, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 112, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 117, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 117, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 117, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 117, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 118, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 118, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 118, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 118, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 143, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 143, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 143, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 143, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 144, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 144, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 144, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 144, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 149, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 149, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 149, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 149, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 150, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 150, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 150, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 150, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 151, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 151, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 151, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 151, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 157, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 157, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 157, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 157, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (6, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (7, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (10, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (11, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 3, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 3, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 3, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 3, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 3, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 3, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 3, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 3, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 4, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 4, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 4, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 4, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 4, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 4, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 4, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 4, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 9, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 9, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 9, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 9, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 9, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 9, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 9, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 9, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 10, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 10, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 10, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 10, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 10, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 10, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 10, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 10, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 14, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 14, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 14, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 14, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 14, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 14, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 14, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 14, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 15, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 15, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 15, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 15, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 15, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 15, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 15, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 15, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 24, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 24, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 24, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 24, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 24, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 24, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 24, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 24, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 29, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 29, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 29, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 29, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 29, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 29, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 29, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 29, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 30, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 30, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 30, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 30, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 30, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 30, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 30, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 30, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 35, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 35, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 35, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 35, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 35, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 35, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 35, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 35, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 43, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 43, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 43, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 43, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 43, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 43, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 43, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 43, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 44, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 44, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 44, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 44, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 44, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 44, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 44, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 44, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 49, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 49, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 49, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 49, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 49, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 49, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 49, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 49, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 50, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 50, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 50, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 50, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 50, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 50, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 50, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 50, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 54, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 54, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 54, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 54, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 54, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 54, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 54, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 54, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 55, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 55, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 55, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 55, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 55, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 55, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 55, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 55, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 124, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 124, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 124, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 124, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 124, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 124, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 124, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 124, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 129, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 129, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 129, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 129, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 129, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 129, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 129, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 129, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 130, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 130, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 130, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 130, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 130, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 130, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 130, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 130, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 131, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 131, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 131, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 131, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 131, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 131, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 131, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 131, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 134, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 134, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 134, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 134, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 134, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 134, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 134, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 134, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 135, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 135, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 135, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 135, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 135, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 135, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 135, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 135, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 143, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 143, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 143, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 143, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 143, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 143, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 143, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 143, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 144, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 144, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 144, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 144, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 144, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 144, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 144, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 144, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 149, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 149, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 149, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 149, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 149, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 149, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 149, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 149, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 150, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 150, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 150, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 150, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 150, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 150, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 150, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 150, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 151, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 151, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 151, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 151, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 151, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 151, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 151, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 151, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 153, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 153, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 153, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 153, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 153, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 153, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 153, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 153, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 154, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 154, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 154, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 154, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 154, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 154, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 154, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 154, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 155, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 155, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 155, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 155, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 155, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 155, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 155, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 155, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (12, 159, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (13, 159, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (14, 159, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (15, 159, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (16, 159, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (17, 159, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (18, 159, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (19, 159, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 85, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 85, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 85, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 165, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 165, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 165, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 7, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 7, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 7, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 27, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 27, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 27, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 47, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 47, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 47, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 87, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 87, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 87, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 127, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 127, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 127, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 167, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 167, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 167, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 88, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 88, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 88, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 168, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 168, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 168, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 17, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 17, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 17, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 57, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 57, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 57, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 97, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 97, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 97, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 137, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 137, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 137, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 177, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 177, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 177, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 98, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 98, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 98, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 178, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 178, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 178, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 99, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 99, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 99, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (20, 179, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (21, 179, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (22, 179, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 85, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 85, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 85, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 85, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 105, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 105, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 105, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 105, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 145, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 165, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 165, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 165, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 165, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 88, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 88, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 88, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 88, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 108, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 108, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 108, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 108, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 148, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 168, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 168, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 168, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 168, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 92, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 92, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 92, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 92, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 112, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 112, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 112, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 112, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 152, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 172, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 172, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 172, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 172, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 93, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 93, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 93, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 93, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 113, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 113, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 113, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 113, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 153, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 153, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 153, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 153, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 173, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 173, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 173, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 173, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 17, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 17, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 17, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 17, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 57, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 57, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 57, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 57, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 97, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 97, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 97, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 97, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 117, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 117, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 117, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 117, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 137, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 137, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 137, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 137, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 157, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 157, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 157, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 157, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 177, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 177, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 177, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 177, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 98, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 98, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 98, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 98, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 118, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 118, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 118, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 118, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 138, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 158, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 178, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 178, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 178, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 178, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 19, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 59, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 99, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 99, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 99, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 99, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 119, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 119, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 119, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 119, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 159, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 159, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 159, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 159, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 179, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 179, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 179, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 179, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 20, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 20, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 20, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 20, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 40, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 40, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 40, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 40, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 60, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 60, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 60, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 60, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 100, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 100, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 100, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 100, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 120, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 120, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 120, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 120, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 140, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 140, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 140, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 140, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 160, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 160, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 160, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 160, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (8, 180, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (23, 180, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (24, 180, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (25, 180, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 22, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 22, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 23, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 24, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 24, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 26, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 26, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 27, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 27, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 29, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 29, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 39, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 40, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 40, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 122, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 122, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 123, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 124, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 124, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 125, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 126, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 126, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 127, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 127, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 128, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 129, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 129, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 131, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 131, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 132, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 133, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 137, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 137, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 139, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (27, 140, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (28, 140, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 5, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 7, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 7, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 7, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 7, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 8, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 11, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 12, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 13, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 14, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 14, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 14, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 14, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 17, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 17, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 17, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 17, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 18, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 25, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 27, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 27, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 27, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 27, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 28, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 31, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 32, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 33, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 34, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 37, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 38, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 45, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 47, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 47, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 47, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 47, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 48, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 51, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 52, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 53, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 54, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 54, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 54, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 54, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 57, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 57, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 57, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 57, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (29, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (30, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (31, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (32, 58, 'ALLOW', '2026-11-03 18:30:08.948555+00');
INSERT INTO public.role_permission VALUES (1, 221, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 222, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 223, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 224, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 225, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 226, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 227, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 228, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 229, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 230, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 231, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 232, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 233, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 234, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 235, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 236, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 237, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 238, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 239, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 240, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 241, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 242, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 243, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 244, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 245, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 246, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 247, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 248, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 249, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 250, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 251, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 252, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 253, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 254, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 255, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 256, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 257, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 258, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 259, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 260, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 261, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 262, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 263, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 264, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 265, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 266, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 267, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (1, 268, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 6, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 26, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 46, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 66, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 86, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 106, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 126, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 146, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 166, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 186, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 206, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 221, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 222, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 223, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 224, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 225, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 226, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 227, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 228, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 229, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 230, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 231, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 232, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 233, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 234, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 235, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 236, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 237, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 238, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 239, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 240, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 241, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 242, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 243, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 244, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 245, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 246, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 247, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 248, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 249, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 250, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 251, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 252, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 253, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 254, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 255, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 256, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 257, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 258, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 259, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 260, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 261, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 262, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 263, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 264, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 265, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 266, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 267, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (33, 268, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 261, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 262, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 263, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 265, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 267, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 268, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 245, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 246, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 247, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 249, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 251, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 252, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 237, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 238, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 239, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 241, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 243, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (34, 244, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (35, 229, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (35, 230, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (35, 231, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (35, 235, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (35, 236, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (35, 237, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (35, 238, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (35, 239, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (35, 243, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (35, 244, 'ALLOW', '2026-11-03 18:30:09.487772+00');
INSERT INTO public.role_permission VALUES (9, 269, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 270, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 271, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 272, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 273, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 274, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 275, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 276, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 277, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 278, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 279, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 280, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 281, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 282, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 283, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 284, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 285, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 286, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 287, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 288, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 289, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 290, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 291, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 292, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 293, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 294, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 295, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 296, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 297, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 298, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 299, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 300, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 301, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 302, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 303, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 304, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 305, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 306, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 307, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 308, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 309, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 310, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 311, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 312, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 313, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 314, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 315, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (9, 316, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 269, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 270, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 271, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 274, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 275, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 277, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 278, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 279, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 282, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 283, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 285, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 286, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 287, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 290, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 291, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 293, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 294, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 295, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 298, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 299, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 301, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 302, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 303, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 306, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 307, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 309, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 310, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 311, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 314, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (37, 315, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (38, 285, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (38, 286, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (38, 287, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (38, 291, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 269, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 269, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 270, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 270, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 271, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 271, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 273, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 273, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 274, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 274, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 275, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 275, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 277, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 277, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 278, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 278, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 279, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 279, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 281, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 281, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 282, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 282, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 283, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 283, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 301, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 301, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 302, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 302, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 303, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 303, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 305, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 305, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 306, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 306, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (39, 307, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (40, 307, 'ALLOW', '2026-11-03 18:30:09.948365+00');
INSERT INTO public.role_permission VALUES (16, 317, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (17, 317, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (16, 318, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (17, 318, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (16, 319, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (17, 319, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (16, 325, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (17, 325, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (16, 326, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (17, 326, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (16, 327, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (17, 327, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (16, 333, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (17, 333, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (16, 334, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (17, 334, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (16, 335, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (17, 335, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (16, 341, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (17, 341, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (16, 342, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (17, 342, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (16, 343, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (17, 343, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 317, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 317, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 318, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 318, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 319, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 319, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 321, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 321, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 322, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 322, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 323, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 323, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 325, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 325, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 326, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 326, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 327, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 327, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 329, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 329, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 330, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 330, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 331, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 331, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 333, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 333, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 334, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 334, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 335, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 335, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 337, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 337, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 338, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 338, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 339, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 339, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 341, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 341, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 342, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 342, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 343, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 343, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 345, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 345, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 346, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 346, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (7, 347, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (11, 347, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (27, 318, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (27, 322, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (27, 326, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (27, 330, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (27, 334, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (27, 338, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (27, 342, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (27, 346, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 317, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 318, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 319, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 320, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 321, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 322, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 323, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 324, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 325, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 326, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 327, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 328, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 329, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 330, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 331, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 332, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 333, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 334, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 335, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 336, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 337, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 338, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 339, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 340, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 341, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 342, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 343, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 344, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 345, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 346, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 347, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (1, 348, 'ALLOW', '2026-11-03 18:30:11.728312+00');
INSERT INTO public.role_permission VALUES (29, 349, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (29, 350, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (29, 351, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (29, 357, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (29, 358, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (29, 359, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 349, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 349, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 349, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 349, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 349, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 349, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 350, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 350, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 350, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 350, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 350, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 350, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 351, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 351, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 351, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 351, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 351, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 351, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 353, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 353, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 353, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 353, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 353, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 353, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 354, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 354, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 354, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 354, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 354, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 354, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 355, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 355, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 355, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 355, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 355, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 355, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 357, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 357, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 357, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 357, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 357, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 357, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 358, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 358, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 358, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 358, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 358, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 358, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 359, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 359, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 359, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 359, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 359, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 359, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 361, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 361, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 361, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 361, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 361, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 361, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 362, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 362, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 362, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 362, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 362, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 362, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 363, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 363, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 363, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 363, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 363, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 363, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 365, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 365, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 365, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 365, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 365, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 365, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 366, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 366, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 366, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 366, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 366, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 366, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 367, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 367, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 367, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 367, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 367, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 367, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 369, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 369, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 369, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 369, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 369, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 369, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 370, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 370, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 370, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 370, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 370, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 370, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (11, 371, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (12, 371, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (18, 371, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (19, 371, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (21, 371, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (22, 371, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (27, 350, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (27, 354, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (27, 358, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (27, 362, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (27, 366, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (27, 370, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 349, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 350, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 351, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 352, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 353, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 354, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 355, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 356, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 357, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 358, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 359, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 360, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 361, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 362, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 363, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 364, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 365, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 366, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 367, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 368, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 369, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 370, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 371, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 372, 'ALLOW', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.role_permission VALUES (1, 373, 'ALLOW', '2026-11-04 08:05:16.328703+00');
INSERT INTO public.role_permission VALUES (1, 374, 'ALLOW', '2026-11-04 08:05:16.328703+00');
INSERT INTO public.role_permission VALUES (1, 375, 'ALLOW', '2026-11-04 08:05:16.328703+00');
INSERT INTO public.role_permission VALUES (1, 376, 'ALLOW', '2026-11-04 08:05:16.328703+00');
INSERT INTO public.role_permission VALUES (1, 377, 'ALLOW', '2026-11-04 08:05:16.328703+00');
INSERT INTO public.role_permission VALUES (1, 378, 'ALLOW', '2026-11-04 08:05:16.328703+00');
INSERT INTO public.role_permission VALUES (1, 379, 'ALLOW', '2026-11-04 08:05:16.328703+00');
INSERT INTO public.role_permission VALUES (1, 380, 'ALLOW', '2026-11-04 08:05:16.328703+00');
INSERT INTO public.role_permission VALUES (1, 381, 'ALLOW', '2026-11-04 08:05:16.328703+00');
INSERT INTO public.role_permission VALUES (1, 382, 'ALLOW', '2026-11-04 08:05:16.328703+00');
INSERT INTO public.role_permission VALUES (1, 383, 'ALLOW', '2026-11-04 08:05:16.328703+00');
INSERT INTO public.role_permission VALUES (1, 384, 'ALLOW', '2026-11-04 08:05:16.328703+00');
INSERT INTO public.role_permission VALUES (29, 270, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (29, 286, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (1, 270, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (1, 274, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (1, 278, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (1, 282, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (1, 286, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (1, 290, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (1, 294, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (1, 298, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (1, 302, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (1, 306, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (1, 310, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (1, 314, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (1, 316, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (5, 270, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (5, 274, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (5, 278, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (5, 282, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (5, 286, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (5, 290, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (5, 294, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (5, 298, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (5, 302, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (5, 306, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (5, 310, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (5, 314, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (27, 270, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (27, 274, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (27, 278, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (27, 282, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (27, 286, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (27, 290, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (27, 294, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (27, 298, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (27, 302, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (27, 306, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (27, 310, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (27, 314, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (28, 270, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (28, 278, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (28, 286, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (28, 294, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (28, 302, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (28, 310, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (26, 36, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (26, 56, 'ALLOW', '2026-11-04 18:43:34.381508+00');
INSERT INTO public.role_permission VALUES (26, 136, 'ALLOW', '2026-11-04 18:43:34.381508+00');


--
-- Data for Name: room_facility; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.room_facility VALUES (1, 1, 2, 2, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.room_facility VALUES (2, 1, 4, 1, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.room_facility VALUES (3, 1, 7, 1, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.room_facility VALUES (4, 1, 8, 4, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.room_facility VALUES (5, 1, 10, 30, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: service_fee_request; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.service_fee_request VALUES (1, 'DEMO-SFR-001', 2, 3, 108, '2025-09-03', 'Certificate fee for the bonafide certificate request.', 1, 500.00, 500.00, NULL, 'SUBMITTED', NULL, NULL);
INSERT INTO public.service_fee_request VALUES (2, 'DEMO-SFR-002', 3, 1, 108, '2025-09-07', 'Certificate fee for the no dues certificate request.', 1, 500.00, 500.00, NULL, 'COMPLETED', NULL, NULL);


--
-- Data for Name: staff_activity_contributor; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.staff_activity_contributor VALUES (1, 1, NULL, 'Dr. Leela Menon', 'leela.menon@example.com', 4, 'Demo University, Haveri', 18, 3, false, 'Reviewed the methodology and the results of the study.', false, '2026-12-18 13:30:31.683619+00');
INSERT INTO public.staff_activity_contributor VALUES (2, 1, 1, NULL, NULL, NULL, 'Demo Institute of Technology, Haveri', 2, 2, false, 'Co-authored the study and wrote the data analysis section.', false, '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: staff_award; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.staff_award VALUES (7, 3, 'Best Teacher Award of the Demo University 2025-26', 4, '2026-04-15', 'Awarded for the teaching record of the first year programming laboratory.', 10000.00, 5000.00, 'INR', 'DEMO-AWD-2026-001');


--
-- Data for Name: staff_professional_membership; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.staff_professional_membership VALUES (12, 4, 1, 'DEMO-IPS-2025-0042', '2025-09-01', '2027-08-31', false, 17, 6, true, 'ACTIVE');


--
-- Data for Name: student_activity_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_activity_type VALUES (1, 'CONFERENCE_PARTICIPATION', 'Conference Participation', 'CONFERENCE', NULL, false, true, true, '2026-11-03 18:30:12.827787+00', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.student_activity_type VALUES (2, 'CONFERENCE_PRESENTATION', 'Conference Paper / Poster Presentation', 'CONFERENCE', NULL, false, true, true, '2026-11-03 18:30:12.827787+00', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.student_activity_type VALUES (3, 'WORKSHOP', 'Workshop', 'WORKSHOP', NULL, false, true, true, '2026-11-03 18:30:12.827787+00', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.student_activity_type VALUES (4, 'HACKATHON', 'Hackathon', 'HACKATHON', NULL, true, true, true, '2026-11-03 18:30:12.827787+00', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.student_activity_type VALUES (5, 'SPORTS', 'Sports', 'SPORTS', NULL, true, true, true, '2026-11-03 18:30:12.827787+00', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.student_activity_type VALUES (6, 'CULTURAL_EVENT', 'Cultural Event', 'CULTURAL', NULL, true, true, true, '2026-11-03 18:30:12.827787+00', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.student_activity_type VALUES (7, 'TECHNICAL_EVENT', 'Technical Event', 'TECHNICAL', NULL, true, true, true, '2026-11-03 18:30:12.827787+00', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.student_activity_type VALUES (8, 'COMPETITION', 'Competition', 'COMPETITION', NULL, true, true, true, '2026-11-03 18:30:12.827787+00', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.student_activity_type VALUES (9, 'CERTIFICATION', 'Certification', 'CERTIFICATION', NULL, false, true, true, '2026-11-03 18:30:12.827787+00', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.student_activity_type VALUES (10, 'CLUB_ACTIVITY', 'Club Activity', 'CLUB', NULL, true, true, true, '2026-11-03 18:30:12.827787+00', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.student_activity_type VALUES (11, 'NSS_ACTIVITY', 'NSS Activity', 'NSS', NULL, true, true, true, '2026-11-03 18:30:12.827787+00', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.student_activity_type VALUES (12, 'NCC_ACTIVITY', 'NCC Activity', 'NCC', NULL, true, true, true, '2026-11-03 18:30:12.827787+00', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.student_activity_type VALUES (13, 'COMMUNITY_SERVICE', 'Community / Social Service', 'COMMUNITY_SERVICE', NULL, true, true, true, '2026-11-03 18:30:12.827787+00', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.student_activity_type VALUES (14, 'ENTREPRENEURSHIP', 'Entrepreneurship Activity', 'ENTREPRENEURSHIP', NULL, true, true, true, '2026-11-03 18:30:12.827787+00', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.student_activity_type VALUES (15, 'INNOVATION', 'Innovation / Prototype Activity', 'INNOVATION', NULL, true, true, true, '2026-11-03 18:30:12.827787+00', '2026-11-03 18:30:12.827787+00');
INSERT INTO public.student_activity_type VALUES (16, 'OTHER', 'Other Student Activity', 'OTHER', NULL, false, true, true, '2026-11-03 18:30:12.827787+00', '2026-11-03 18:30:12.827787+00');


--
-- Data for Name: student_activity; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_activity VALUES (1, 2, 5, 1, 1, 1, 1, 1, 1, 2, NULL, NULL, 'Inter-college athletics meet', 'Demo Inter-college Athletics Meet', 'Demo Athletics Team', 'Captain', '2025-09-27', '2025-09-28', 'Demo Sports Ground', 'Haveri', NULL, NULL, 'WINNER', 1, 'Winner of the 100 metres race', NULL, NULL, 'INR', 'DEMO-CERT-S001', NULL, 'Represented the department in the inter-college athletics meet.', 'Won the 100 metres race.', 'Awaiting verification and approval.', 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);
INSERT INTO public.student_activity VALUES (2, 1, 4, 1, 1, 1, 1, 1, 1, 2, NULL, NULL, 'Smart India Hackathon', 'Smart India Hackathon 2025', 'CodeCraft', 'Developer', '2025-09-12', '2025-09-13', 'Demo Innovation Centre', 'Haveri', NULL, NULL, 'PARTICIPATION', NULL, NULL, NULL, NULL, 'INR', NULL, NULL, 'Participated in the Smart India Hackathon as a member of the CodeCraft team.', 'Built a working prototype of the attendance analytics dashboard.', 'Awaiting verification and approval.', 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);


--
-- Data for Name: student_activity_evidence; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_activity_evidence VALUES (1, 1, 28, 58, 2, 'Inter-college athletics participation certificate', 'The certificate that backs the inter-college athletics record.', 1, '2025-09-28', 'Demo University Sports Council', 4, 'DEMO-ACT-001', NULL, 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, 1, true, 1, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);
INSERT INTO public.student_activity_evidence VALUES (2, 2, 28, 58, 2, 'Smart India Hackathon participation certificate', 'The certificate that backs the hackathon record.', 1, '2025-09-13', 'Smart India Hackathon Cell', 4, 'DEMO-ACT-002', NULL, 2, NULL, NULL, NULL, 1, NULL, NULL, NULL, 1, true, 1, NULL, '2026-12-18 13:30:31.683619+00', '2026-12-18 13:30:31.683619+00', NULL, NULL, NULL);


--
-- Data for Name: student_activity_evidence_version; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_activity_evidence_version VALUES (1, 1, 1, 13, 'The certificate that was uploaded with the activity record.', 1, '2025-09-28 11:00:00+00', true, DEFAULT);
INSERT INTO public.student_activity_evidence_version VALUES (2, 2, 1, 16, 'The certificate that was uploaded with the activity record.', 1, '2025-09-13 11:00:00+00', true, DEFAULT);


--
-- Data for Name: student_activity_evidence_audit; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_activity_evidence_audit VALUES (1, 1, 1, 'UPLOAD', 1, '2025-09-28 11:00:00+00', '10.0.0.1', 'SIMS-DEMO/1.0', NULL, '{"document_title": "Inter-college athletics participation certificate", "version_number": 1}', 'The participation certificate was uploaded against the activity record.');
INSERT INTO public.student_activity_evidence_audit VALUES (2, 2, 2, 'UPLOAD', 1, '2025-09-13 11:00:00+00', '10.0.0.1', 'SIMS-DEMO/1.0', NULL, '{"document_title": "Smart India Hackathon participation certificate", "version_number": 1}', 'The participation certificate was uploaded against the activity record.');


--
-- Data for Name: student_activity_evidence_requirement; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_activity_evidence_requirement VALUES (1, 9, 8, NULL, true, 1, 2, '2025-06-01', NULL, true, DEFAULT);
INSERT INTO public.student_activity_evidence_requirement VALUES (2, 2, 11, NULL, true, 1, 2, '2025-06-01', NULL, true, DEFAULT);
INSERT INTO public.student_activity_evidence_requirement VALUES (3, 1, 12, NULL, true, 1, 2, '2025-06-01', NULL, true, DEFAULT);
INSERT INTO public.student_activity_evidence_requirement VALUES (4, 4, 57, NULL, true, 1, 3, '2025-06-01', NULL, true, DEFAULT);
INSERT INTO public.student_activity_evidence_requirement VALUES (5, 5, 59, NULL, false, 0, 2, '2025-06-01', NULL, true, DEFAULT);


--
-- Data for Name: student_activity_team_member; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_activity_team_member VALUES (1, 2, NULL, 'Kiran Nair', 'kiran.nair@demo.edu', NULL, 'Mentor', 3, false, 'External mentor from the demo industry partner.', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.student_activity_team_member VALUES (2, 2, 2, NULL, NULL, NULL, 'Developer', 2, false, 'Joined the team for the prototype build.', '2026-12-18 13:30:31.683619+00');
INSERT INTO public.student_activity_team_member VALUES (3, 1, 3, NULL, NULL, NULL, 'Participant', 2, false, 'Attended the athletics meet as a member of the demo athletics team.', '2026-12-18 13:30:31.683619+00');


--
-- Data for Name: student_address; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_address VALUES (1, 1, 'PERMANENT', '12 Demo Hostel Road', NULL, 'Haveri', 101, 101, '581115', NULL, NULL, true, DEFAULT);
INSERT INTO public.student_address VALUES (2, 2, 'PERMANENT', '12 Demo Hostel Road', NULL, 'Haveri', 101, 101, '581115', NULL, NULL, true, DEFAULT);
INSERT INTO public.student_address VALUES (3, 3, 'PERMANENT', '12 Demo Hostel Road', NULL, 'Haveri', 101, 101, '581115', NULL, NULL, true, DEFAULT);


--
-- Data for Name: student_assessment_mark; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_assessment_mark VALUES (1, 1, 4, 2, 'PRESENT', 60.00, NULL, NULL, '2025-11-07 18:00:00+00');
INSERT INTO public.student_assessment_mark VALUES (2, 1, 2, 2, 'PRESENT', 58.00, NULL, NULL, '2025-11-07 18:00:00+00');
INSERT INTO public.student_assessment_mark VALUES (3, 1, 6, 2, 'PRESENT', 50.00, NULL, NULL, '2025-11-07 18:00:00+00');
INSERT INTO public.student_assessment_mark VALUES (4, 2, 4, 2, 'PRESENT', 24.00, NULL, NULL, '2025-09-12 18:00:00+00');
INSERT INTO public.student_assessment_mark VALUES (5, 2, 2, 2, 'PRESENT', 22.00, NULL, NULL, '2025-09-12 18:00:00+00');
INSERT INTO public.student_assessment_mark VALUES (6, 2, 6, 2, 'ABSENT', NULL, NULL, 'Absent for the internal assessment.', '2025-09-12 18:00:00+00');
INSERT INTO public.student_assessment_mark VALUES (7, 3, 3, 1, 'PRESENT', 64.00, NULL, NULL, '2025-11-05 18:00:00+00');
INSERT INTO public.student_assessment_mark VALUES (8, 3, 1, 1, 'PRESENT', 55.00, NULL, NULL, '2025-11-05 18:00:00+00');
INSERT INTO public.student_assessment_mark VALUES (9, 3, 5, 1, 'PRESENT', 48.00, NULL, NULL, '2025-11-05 18:00:00+00');
INSERT INTO public.student_assessment_mark VALUES (10, 4, 3, 1, 'PRESENT', 26.00, NULL, NULL, '2025-09-10 18:00:00+00');
INSERT INTO public.student_assessment_mark VALUES (11, 4, 1, 1, 'PRESENT', 21.00, NULL, NULL, '2025-09-10 18:00:00+00');
INSERT INTO public.student_assessment_mark VALUES (12, 4, 5, 1, 'PRESENT', 18.00, NULL, NULL, '2025-09-10 18:00:00+00');


--
-- Data for Name: student_course_result; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_course_result VALUES (1, 5, 1, 18.00, 48.00, 66.00, 'B+', 7.00, 4.0, 'PASS', '2025-11-20', NULL);
INSERT INTO public.student_course_result VALUES (2, 1, 1, 21.00, 55.00, 76.00, 'A', 8.00, 4.0, 'PASS', '2025-11-20', NULL);
INSERT INTO public.student_course_result VALUES (3, 3, 1, 26.00, 64.00, 90.00, 'O', 10.00, 4.0, 'PASS', '2025-11-20', NULL);
INSERT INTO public.student_course_result VALUES (4, 6, 1, 0.00, 50.00, 50.00, 'B', 6.00, 2.0, 'PASS', '2025-11-20', 'Absent for the internal assessment.');
INSERT INTO public.student_course_result VALUES (5, 2, 1, 22.00, 58.00, 80.00, 'A+', 9.00, 2.0, 'PASS', '2025-11-20', NULL);
INSERT INTO public.student_course_result VALUES (6, 4, 1, 24.00, 60.00, 84.00, 'A+', 9.00, 2.0, 'PASS', '2025-11-20', NULL);


--
-- Data for Name: student_document; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_document VALUES (1, 2, 1, 7, 'DEMO-S001-MC-2025', '2025-08-10', NULL, 'VERIFIED', '2025-08-12 10:00:00+00', 'Verified against the examination cell record.');
INSERT INTO public.student_document VALUES (2, 1, 5, 9, 'DEMO-S002-CMC-2025', '2025-08-12', NULL, 'VERIFIED', '2025-08-14 11:00:00+00', 'Verified against the examination cell record.');
INSERT INTO public.student_document VALUES (3, 3, 7, 2, 'DEMO-S003-MIG-2025', '2025-08-14', NULL, 'VERIFIED', '2025-08-16 09:30:00+00', 'Verified against the admission record.');


--
-- Data for Name: student_entrance_exam; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_entrance_exam VALUES (1, 1, 'Demo State Entrance Test', 'DEMO-ENT-002', 2310, 64.25, 2025, '2025-06-12', 1500.00);
INSERT INTO public.student_entrance_exam VALUES (2, 3, 'Demo University Entrance Test', 'DEMO-ENT-003', 890, 82.75, 2025, '2025-06-20', 2000.00);
INSERT INTO public.student_entrance_exam VALUES (3, 2, 'Demo State Entrance Test', 'DEMO-ENT-001', 1204, 78.50, 2025, '2025-06-12', 1500.00);


--
-- Data for Name: student_exit; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_exit VALUES (1, 2, 'TRANSFER', '2026-04-30', 'Demo College of Commerce', 'DEMO-OLD-002', 'Transfer applied for and recorded; the exit stays open until the registrar closes the enrolment.');
INSERT INTO public.student_exit VALUES (2, 1, 'TRANSFER', '2026-04-30', 'Demo College of Commerce', 'DEMO-OLD-003', 'Transfer applied for and recorded; the exit stays open until the registrar closes the enrolment.');


--
-- Data for Name: student_fee_penalty; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_fee_penalty VALUES (1, 2, 6, 109, '2025-09-05', 'Late payment of the examination fee.', 500.00, 0.00, 500.00, 'ASSESSED', 1);


--
-- Data for Name: student_financial_hold; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_financial_hold VALUES (1, 3, 'CERTIFICATE', 'The examination fee of the second instalment is still outstanding.', '2025-11-20 10:00:00+00', 1, NULL, NULL, NULL, 'ACTIVE');


--
-- Data for Name: student_installment_schedule; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_installment_schedule VALUES (1, 1, 103, 1, '2026-12-01', 61200.00, 0.00, 61200.00, 'PENDING');
INSERT INTO public.student_installment_schedule VALUES (2, 1, 103, 2, '2027-01-01', 45900.00, 0.00, 45900.00, 'PENDING');
INSERT INTO public.student_installment_schedule VALUES (3, 1, 103, 3, '2027-02-01', 45900.00, 0.00, 45900.00, 'PENDING');


--
-- Data for Name: student_parent_guardian; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_parent_guardian VALUES (1, 3, 'MOTHER', 'Lakshmi Iyer', 'Nurse', 540000.00, 'lakshmi.iyer@example.com', '+91-9000000304', '8 Temple Lane', NULL, 'Haveri', 101, 101, '580003', true);
INSERT INTO public.student_parent_guardian VALUES (2, 1, 'FATHER', 'Mahesh Shah', 'Shop Owner', 620000.00, 'mahesh.shah@example.com', '+91-9000000303', '45 Station Road', NULL, 'Haveri', 101, 101, '580002', true);
INSERT INTO public.student_parent_guardian VALUES (3, 2, 'FATHER', 'Ramesh Rao', 'School Teacher', 480000.00, 'ramesh.rao@example.com', '+91-9000000301', '12 Nehru Street', NULL, 'Haveri', 101, 101, '580001', true);
INSERT INTO public.student_parent_guardian VALUES (4, 2, 'MOTHER', 'Sunita Rao', 'Homemaker', 0.00, 'sunita.rao@example.com', '+91-9000000302', '12 Nehru Street', NULL, 'Haveri', 101, 101, '580001', false);


--
-- Data for Name: student_previous_education; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_previous_education VALUES (1, 2, 'PUC_II', 'Demo State Board Higher Secondary', 'Demo Senior Secondary School', 'Demo State Board', 'DEMO-SSLC-001', 5, 2025, 'FIRST', 482.00, 600.00, 80.33);
INSERT INTO public.student_previous_education VALUES (2, 1, 'PUC_II', 'Demo State Board Higher Secondary', 'Demo Public School', 'Demo State Board', 'DEMO-SSLC-002', 5, 2025, 'FIRST', 455.00, 600.00, 75.83);
INSERT INTO public.student_previous_education VALUES (3, 3, 'PUC_II', 'Demo State Board Higher Secondary', 'Demo Model School', 'Demo State Board', 'DEMO-SSLC-003', 5, 2025, 'SECOND', 412.00, 600.00, 68.67);


--
-- Data for Name: student_residence; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_residence VALUES (1, 2, 'HOSTEL', 'Demo Boys Hostel', 'A-101', '2025-08-01', NULL, true);
INSERT INTO public.student_residence VALUES (2, 1, 'HOSTEL', 'Demo Boys Hostel', 'A-102', '2025-08-01', NULL, true);
INSERT INTO public.student_residence VALUES (3, 3, 'DAY_SCHOLAR', NULL, NULL, '2025-08-01', NULL, true);


--
-- Data for Name: student_term_result; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_term_result VALUES (1, 1, 6.0, 6.0, 8.33, 8.33, 'PASS', '2025-11-22 10:00:00+00');
INSERT INTO public.student_term_result VALUES (2, 2, 6.0, 6.0, 9.67, 9.67, 'PASS', '2025-11-22 10:00:00+00');
INSERT INTO public.student_term_result VALUES (3, 3, 6.0, 6.0, 6.67, 6.67, 'PASS', '2025-11-22 10:00:00+00');


--
-- Data for Name: student_user_account; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.student_user_account VALUES (2, 3, '2026-12-18 13:30:33.135886+00');


--
-- Data for Name: user_permission_override; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.user_permission_override VALUES (1, 1, 278, 'ALLOW', 'GLOBAL', NULL, DEFAULT, '2025-07-01 00:00:00+00', '2026-06-30 23:59:59+00', 1, 'The demo super administrator reads the fee benefit records of the whole institution.', '2026-12-18 13:30:33.654688+00');


--
-- Data for Name: announcement_author; Type: TABLE DATA; Schema: sims_private; Owner: postgres
--



--
-- Data for Name: auth_identity_map; Type: TABLE DATA; Schema: sims_private; Owner: postgres
--

INSERT INTO sims_private.auth_identity_map VALUES ('d2bdc7b9-2b82-4059-abe5-596e1043c12e', 1, '2026-12-18 13:30:30.889572+00', 'tools/create_test_admin.py');
INSERT INTO sims_private.auth_identity_map VALUES ('16e8b043-a638-4465-b566-96d605042409', 2, '2026-12-18 13:30:32.989875+00', 'provisioned by user 1');
INSERT INTO sims_private.auth_identity_map VALUES ('f42b6a36-555a-4d47-b159-21b5b2829930', 3, '2026-12-18 13:30:33.135886+00', 'provisioned by user 1');


--
-- Data for Name: feedback_submission; Type: TABLE DATA; Schema: sims_private; Owner: postgres
--



--
-- Data for Name: mfa_recovery_attempt; Type: TABLE DATA; Schema: sims_private; Owner: postgres
--



--
-- Data for Name: mfa_recovery_code; Type: TABLE DATA; Schema: sims_private; Owner: postgres
--



--
-- Data for Name: mfa_required_role; Type: TABLE DATA; Schema: sims_private; Owner: postgres
--



--
-- Data for Name: notification_dismissal; Type: TABLE DATA; Schema: sims_private; Owner: postgres
--



--
-- Data for Name: receipt_counter; Type: TABLE DATA; Schema: sims_private; Owner: postgres
--

INSERT INTO sims_private.receipt_counter VALUES ('2026-27', 1);


--
-- Data for Name: student_service_request; Type: TABLE DATA; Schema: sims_private; Owner: postgres
--

INSERT INTO sims_private.student_service_request VALUES (1, 'DEMO-SVC-002', 'HOSTEL_CHECKOUT', 1, NULL, '2025-11-25', 'Hostel checkout at the end of the odd semester.', 'APPROVED', 'Approved by the warden of the demo hostel.', NULL, NULL, 'DEMO-HOSTEL-REL-002', NULL, '2026-12-18 13:30:31.683619+00');
INSERT INTO sims_private.student_service_request VALUES (2, 'DEMO-SVC-003', 'GRADUATION', 3, NULL, '2026-05-30', 'Graduation clearance for the degree certificate.', 'COMPLETED', 'Graduation clearance issued by the student section office.', NULL, NULL, 'DEMO-GRAD-CLR-003', '2026-05-28 12:00:00+00', '2026-12-18 13:30:31.683619+00');
INSERT INTO sims_private.student_service_request VALUES (3, 'DEMO-SVC-001', 'HALL_TICKET', 2, 1, '2025-11-20', 'Hall ticket for the internal assessment of the programming laboratory.', 'SUBMITTED', NULL, NULL, NULL, NULL, NULL, '2026-12-18 13:30:31.683619+00');


--
-- Name: academic_term_academic_term_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.academic_term_academic_term_id_seq', 2, true);


--
-- Name: academic_year_academic_year_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.academic_year_academic_year_id_seq', 4, true);


--
-- Name: access_action_access_action_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.access_action_access_action_id_seq', 13, false);


--
-- Name: access_module_access_module_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.access_module_access_module_id_seq', 23, false);


--
-- Name: access_resource_access_resource_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.access_resource_access_resource_id_seq', 41, false);


--
-- Name: activity_audit_activity_audit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.activity_audit_activity_audit_id_seq', 488, true);


--
-- Name: activity_evidence_requirement_activity_evidence_requirement_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.activity_evidence_requirement_activity_evidence_requirement_seq', 5, true);


--
-- Name: activity_type_activity_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.activity_type_activity_type_id_seq', 18, false);


--
-- Name: admission_applicant_admission_applicant_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.admission_applicant_admission_applicant_id_seq', 2, true);


--
-- Name: admission_application_application_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.admission_application_application_id_seq', 2, true);


--
-- Name: admission_category_admission_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.admission_category_admission_category_id_seq', 1, false);


--
-- Name: admission_payment_admission_payment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.admission_payment_admission_payment_id_seq', 1, true);


--
-- Name: announcement_announcement_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.announcement_announcement_id_seq', 2, true);


--
-- Name: announcement_type_announcement_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.announcement_type_announcement_type_id_seq', 6, true);


--
-- Name: approval_status_approval_status_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.approval_status_approval_status_id_seq', 7, false);


--
-- Name: assessment_component_assessment_component_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.assessment_component_assessment_component_id_seq', 4, true);


--
-- Name: assessment_event_assessment_event_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.assessment_event_assessment_event_id_seq', 4, true);


--
-- Name: attendance_correction_request_attendance_correction_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.attendance_correction_request_attendance_correction_id_seq', 1, false);


--
-- Name: attendance_status_attendance_status_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.attendance_status_attendance_status_id_seq', 1, false);


--
-- Name: award_category_award_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.award_category_award_category_id_seq', 9, false);


--
-- Name: awarding_body_awarding_body_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.awarding_body_awarding_body_id_seq', 3, true);


--
-- Name: awarding_body_type_awarding_body_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.awarding_body_type_awarding_body_type_id_seq', 6, false);


--
-- Name: blood_group_blood_group_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.blood_group_blood_group_id_seq', 1, false);


--
-- Name: building_building_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.building_building_id_seq', 1, true);


--
-- Name: building_document_building_document_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.building_document_building_document_id_seq', 3, true);


--
-- Name: calendar_calendar_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.calendar_calendar_id_seq', 2, true);


--
-- Name: calendar_term_schedule_term_schedule_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.calendar_term_schedule_term_schedule_id_seq', 2, true);


--
-- Name: calendar_week_day_week_day_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.calendar_week_day_week_day_id_seq', 126, true);


--
-- Name: calendar_week_week_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.calendar_week_week_id_seq', 18, true);


--
-- Name: campus_campus_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.campus_campus_id_seq', 1, true);


--
-- Name: caste_caste_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.caste_caste_id_seq', 1, false);


--
-- Name: certificate_request_certificate_request_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.certificate_request_certificate_request_id_seq', 3, true);


--
-- Name: certificate_type_certificate_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.certificate_type_certificate_type_id_seq', 6, false);


--
-- Name: class_batch_class_batch_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.class_batch_class_batch_id_seq', 1, true);


--
-- Name: class_section_class_section_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.class_section_class_section_id_seq', 1, true);


--
-- Name: class_session_class_session_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.class_session_class_session_id_seq', 3, true);


--
-- Name: cocurricular_category_cocurricular_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cocurricular_category_cocurricular_category_id_seq', 9, false);


--
-- Name: concession_type_concession_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.concession_type_concession_type_id_seq', 1, false);


--
-- Name: conference_contribution_type_conference_contribution_type_i_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.conference_contribution_type_conference_contribution_type_i_seq', 10, false);


--
-- Name: conference_event_conference_event_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.conference_event_conference_event_id_seq', 2, true);


--
-- Name: confidentiality_level_confidentiality_level_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.confidentiality_level_confidentiality_level_id_seq', 6, false);


--
-- Name: counselling_session_counselling_session_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.counselling_session_counselling_session_id_seq', 4, true);


--
-- Name: country_country_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.country_country_id_seq', 1, false);


--
-- Name: course_catalog_course_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.course_catalog_course_id_seq', 4, true);


--
-- Name: course_category_course_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.course_category_course_category_id_seq', 6, true);


--
-- Name: course_offering_course_offering_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.course_offering_course_offering_id_seq', 2, true);


--
-- Name: course_offering_section_course_offering_section_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.course_offering_section_course_offering_section_id_seq', 2, true);


--
-- Name: course_offering_section_stude_course_offering_section_stude_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.course_offering_section_stude_course_offering_section_stude_seq', 6, true);


--
-- Name: curriculum_course_curriculum_course_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.curriculum_course_curriculum_course_id_seq', 3, true);


--
-- Name: curriculum_scheme_curriculum_scheme_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.curriculum_scheme_curriculum_scheme_id_seq', 1, true);


--
-- Name: department_department_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.department_department_id_seq', 2, true);


--
-- Name: designation_designation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.designation_designation_id_seq', 14, false);


--
-- Name: document_type_document_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.document_type_document_type_id_seq', 29, false);


--
-- Name: education_institution_education_institution_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.education_institution_education_institution_id_seq', 1, true);


--
-- Name: education_institution_type_education_institution_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.education_institution_type_education_institution_type_id_seq', 7, false);


--
-- Name: employee_aadhaar_employee_aadhaar_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employee_aadhaar_employee_aadhaar_id_seq', 1, false);


--
-- Name: employee_address_employee_address_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employee_address_employee_address_id_seq', 2, true);


--
-- Name: employee_assignment_employee_assignment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employee_assignment_employee_assignment_id_seq', 2, true);


--
-- Name: employee_bank_account_employee_bank_account_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employee_bank_account_employee_bank_account_id_seq', 1, false);


--
-- Name: employee_document_access_rule_employee_document_access_rule_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employee_document_access_rule_employee_document_access_rule_seq', 2, true);


--
-- Name: employee_document_category_employee_document_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employee_document_category_employee_document_category_id_seq', 7, false);


--
-- Name: employee_document_employee_document_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employee_document_employee_document_id_seq', 5, true);


--
-- Name: employee_employee_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employee_employee_id_seq', 2, true);


--
-- Name: employee_pan_employee_pan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employee_pan_employee_pan_id_seq', 1, false);


--
-- Name: employee_previous_employment_employee_previous_employment_i_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employee_previous_employment_employee_previous_employment_i_seq', 1, true);


--
-- Name: employee_qualification_employee_qualification_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employee_qualification_employee_qualification_id_seq', 2, true);


--
-- Name: employee_sensitive_access_aud_employee_sensitive_access_aud_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employee_sensitive_access_aud_employee_sensitive_access_aud_seq', 2, true);


--
-- Name: employment_source_employment_source_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employment_source_employment_source_id_seq', 3, false);


--
-- Name: enrolment_status_history_enrolment_status_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.enrolment_status_history_enrolment_status_history_id_seq', 3, true);


--
-- Name: event_mode_event_mode_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.event_mode_event_mode_id_seq', 4, false);


--
-- Name: evidence_document_audit_evidence_document_audit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.evidence_document_audit_evidence_document_audit_id_seq', 1, true);


--
-- Name: evidence_document_evidence_document_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.evidence_document_evidence_document_id_seq', 1, true);


--
-- Name: evidence_document_version_evidence_document_version_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.evidence_document_version_evidence_document_version_id_seq', 1, true);


--
-- Name: evidence_tag_evidence_tag_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.evidence_tag_evidence_tag_id_seq', 5, true);


--
-- Name: evidence_type_evidence_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.evidence_type_evidence_type_id_seq', 64, false);


--
-- Name: external_agency_external_agency_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.external_agency_external_agency_id_seq', 2, true);


--
-- Name: external_organization_organization_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.external_organization_organization_id_seq', 4, true);


--
-- Name: extracurricular_category_extracurricular_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.extracurricular_category_extracurricular_category_id_seq', 12, false);


--
-- Name: facility_type_facility_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.facility_type_facility_type_id_seq', 14, true);


--
-- Name: faculty_course_assignment_faculty_assignment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.faculty_course_assignment_faculty_assignment_id_seq', 2, true);


--
-- Name: fee_activity_audit_fee_audit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fee_activity_audit_fee_audit_id_seq', 10, true);


--
-- Name: fee_adjustment_fee_adjustment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fee_adjustment_fee_adjustment_id_seq', 2, true);


--
-- Name: fee_assessment_benefit_assessment_benefit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fee_assessment_benefit_assessment_benefit_id_seq', 2, true);


--
-- Name: fee_category_fee_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fee_category_fee_category_id_seq', 10, false);


--
-- Name: fee_charge_source_charge_source_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fee_charge_source_charge_source_id_seq', 12, true);


--
-- Name: fee_receipt_fee_receipt_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fee_receipt_fee_receipt_id_seq', 1, true);


--
-- Name: fee_refund_fee_refund_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fee_refund_fee_refund_id_seq', 1, true);


--
-- Name: fee_structure_fee_structure_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fee_structure_fee_structure_id_seq', 1, true);


--
-- Name: fee_structure_item_fee_structure_item_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fee_structure_item_fee_structure_item_id_seq', 4, true);


--
-- Name: fee_type_fee_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fee_type_fee_type_id_seq', 1, false);


--
-- Name: feedback_choice_feedback_choice_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.feedback_choice_feedback_choice_id_seq', 17, true);


--
-- Name: feedback_cycle_feedback_cycle_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.feedback_cycle_feedback_cycle_id_seq', 2, true);


--
-- Name: feedback_question_category_feedback_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.feedback_question_category_feedback_category_id_seq', 6, true);


--
-- Name: feedback_question_feedback_question_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.feedback_question_feedback_question_id_seq', 5, true);


--
-- Name: feedback_questionnaire_item_questionnaire_item_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.feedback_questionnaire_item_questionnaire_item_id_seq', 5, true);


--
-- Name: feedback_questionnaire_questionnaire_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.feedback_questionnaire_questionnaire_id_seq', 4, true);


--
-- Name: feedback_response_feedback_response_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.feedback_response_feedback_response_id_seq', 12, true);


--
-- Name: feedback_response_item_feedback_response_item_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.feedback_response_item_feedback_response_item_id_seq', 30, true);


--
-- Name: file_object_file_object_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.file_object_file_object_id_seq', 16, true);


--
-- Name: financial_ledger_account_ledger_account_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.financial_ledger_account_ledger_account_id_seq', 1, false);


--
-- Name: floor_facility_floor_facility_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.floor_facility_floor_facility_id_seq', 10, true);


--
-- Name: floor_floor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.floor_floor_id_seq', 3, true);


--
-- Name: funding_agency_funding_agency_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.funding_agency_funding_agency_id_seq', 2, true);


--
-- Name: funding_type_funding_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.funding_type_funding_type_id_seq', 9, false);


--
-- Name: gender_gender_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.gender_gender_id_seq', 1, false);


--
-- Name: grade_rule_grade_rule_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.grade_rule_grade_rule_id_seq', 7, true);


--
-- Name: grade_scale_grade_scale_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.grade_scale_grade_scale_id_seq', 1, false);


--
-- Name: grievance_action_grievance_action_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.grievance_action_grievance_action_id_seq', 8, true);


--
-- Name: grievance_category_grievance_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.grievance_category_grievance_category_id_seq', 8, true);


--
-- Name: grievance_grievance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.grievance_grievance_id_seq', 3, true);


--
-- Name: holiday_holiday_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.holiday_holiday_id_seq', 11, true);


--
-- Name: indexing_agency_indexing_agency_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.indexing_agency_indexing_agency_id_seq', 11, false);


--
-- Name: industry_sector_industry_sector_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.industry_sector_industry_sector_id_seq', 5, true);


--
-- Name: installment_plan_installment_plan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.installment_plan_installment_plan_id_seq', 1, false);


--
-- Name: institution_institution_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.institution_institution_id_seq', 1, true);


--
-- Name: journal_journal_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.journal_journal_id_seq', 3, true);


--
-- Name: journal_metric_journal_metric_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.journal_metric_journal_metric_id_seq', 3, true);


--
-- Name: journal_type_journal_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.journal_type_journal_type_id_seq', 3, false);


--
-- Name: land_document_land_document_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.land_document_land_document_id_seq', 2, true);


--
-- Name: land_land_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.land_land_id_seq', 2, true);


--
-- Name: late_fee_rule_late_fee_rule_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.late_fee_rule_late_fee_rule_id_seq', 2, true);


--
-- Name: late_fee_slab_late_fee_slab_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.late_fee_slab_late_fee_slab_id_seq', 3, true);


--
-- Name: login_audit_login_audit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.login_audit_login_audit_id_seq', 1, false);


--
-- Name: membership_type_membership_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.membership_type_membership_type_id_seq', 9, false);


--
-- Name: mentor_assignment_mentor_assignment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.mentor_assignment_mentor_assignment_id_seq', 3, true);


--
-- Name: metric_type_metric_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.metric_type_metric_type_id_seq', 6, false);


--
-- Name: organization_type_organization_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.organization_type_organization_type_id_seq', 6, true);


--
-- Name: organizer_organizer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.organizer_organizer_id_seq', 1, true);


--
-- Name: participation_level_participation_level_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.participation_level_participation_level_id_seq', 8, false);


--
-- Name: password_history_password_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.password_history_password_history_id_seq', 1, true);


--
-- Name: payment_allocation_payment_allocation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_allocation_payment_allocation_id_seq', 1, true);


--
-- Name: payment_mode_payment_mode_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_mode_payment_mode_id_seq', 12, false);


--
-- Name: payment_transaction_payment_transaction_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_transaction_payment_transaction_id_seq', 2, true);


--
-- Name: permission_permission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.permission_permission_id_seq', 385, false);


--
-- Name: previous_organization_previous_organization_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.previous_organization_previous_organization_id_seq', 1, true);


--
-- Name: previous_organization_type_previous_organization_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.previous_organization_type_previous_organization_type_id_seq', 9, false);


--
-- Name: professional_contribution_typ_professional_contribution_typ_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.professional_contribution_typ_professional_contribution_typ_seq', 20, false);


--
-- Name: programme_programme_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.programme_programme_id_seq', 2, true);


--
-- Name: programme_specialization_specialization_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.programme_specialization_specialization_id_seq', 1, true);


--
-- Name: programme_term_offering_programme_term_offering_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.programme_term_offering_programme_term_offering_id_seq', 1, true);


--
-- Name: publication_type_publication_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.publication_type_publication_type_id_seq', 5, false);


--
-- Name: publisher_publisher_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.publisher_publisher_id_seq', 1, true);


--
-- Name: qualification_level_qualification_level_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.qualification_level_qualification_level_id_seq', 11, false);


--
-- Name: refund_request_refund_request_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.refund_request_refund_request_id_seq', 1, true);


--
-- Name: religion_religion_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.religion_religion_id_seq', 1, false);


--
-- Name: research_project_financial_utilization_utilization_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.research_project_financial_utilization_utilization_id_seq', 1, true);


--
-- Name: research_status_research_status_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.research_status_research_status_id_seq', 10, false);


--
-- Name: research_supervision_research_supervision_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.research_supervision_research_supervision_id_seq', 1, true);


--
-- Name: role_delegation_role_delegation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.role_delegation_role_delegation_id_seq', 1, true);


--
-- Name: role_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.role_role_id_seq', 41, false);


--
-- Name: role_type_role_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.role_type_role_type_id_seq', 27, false);


--
-- Name: room_facility_room_facility_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.room_facility_room_facility_id_seq', 5, true);


--
-- Name: room_room_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.room_room_id_seq', 1, true);


--
-- Name: scholarship_scheme_scholarship_scheme_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.scholarship_scheme_scholarship_scheme_id_seq', 1, false);


--
-- Name: semester_semester_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.semester_semester_id_seq', 6, true);


--
-- Name: service_fee_request_service_fee_request_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.service_fee_request_service_fee_request_id_seq', 2, true);


--
-- Name: social_category_social_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.social_category_social_category_id_seq', 1, false);


--
-- Name: staff_activity_contributor_staff_activity_contributor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.staff_activity_contributor_staff_activity_contributor_id_seq', 2, true);


--
-- Name: staff_activity_staff_activity_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.staff_activity_staff_activity_id_seq', 12, true);


--
-- Name: staff_category_staff_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.staff_category_staff_category_id_seq', 9, false);


--
-- Name: staff_type_staff_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.staff_type_staff_type_id_seq', 3, false);


--
-- Name: state_state_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.state_state_id_seq', 1, false);


--
-- Name: student_activity_evidence_aud_student_activity_evidence_aud_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_activity_evidence_aud_student_activity_evidence_aud_seq', 2, true);


--
-- Name: student_activity_evidence_req_student_activity_evidence_req_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_activity_evidence_req_student_activity_evidence_req_seq', 5, true);


--
-- Name: student_activity_evidence_student_activity_evidence_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_activity_evidence_student_activity_evidence_id_seq', 2, true);


--
-- Name: student_activity_evidence_ver_student_activity_evidence_ver_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_activity_evidence_ver_student_activity_evidence_ver_seq', 2, true);


--
-- Name: student_activity_student_activity_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_activity_student_activity_id_seq', 2, true);


--
-- Name: student_activity_team_member_student_activity_team_member_i_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_activity_team_member_student_activity_team_member_i_seq', 3, true);


--
-- Name: student_activity_type_student_activity_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_activity_type_student_activity_type_id_seq', 17, false);


--
-- Name: student_address_student_address_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_address_student_address_id_seq', 3, true);


--
-- Name: student_assessment_mark_student_assessment_mark_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_assessment_mark_student_assessment_mark_id_seq', 12, true);


--
-- Name: student_course_registration_course_registration_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_course_registration_course_registration_id_seq', 6, true);


--
-- Name: student_course_result_student_course_result_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_course_result_student_course_result_id_seq', 6, true);


--
-- Name: student_document_student_document_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_document_student_document_id_seq', 3, true);


--
-- Name: student_entrance_exam_student_entrance_exam_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_entrance_exam_student_entrance_exam_id_seq', 3, true);


--
-- Name: student_exit_student_exit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_exit_student_exit_id_seq', 2, true);


--
-- Name: student_fee_assessment_fee_assessment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_fee_assessment_fee_assessment_id_seq', 3, true);


--
-- Name: student_fee_assessment_item_assessment_item_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_fee_assessment_item_assessment_item_id_seq', 12, true);


--
-- Name: student_fee_concession_student_concession_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_fee_concession_student_concession_id_seq', 1, true);


--
-- Name: student_fee_penalty_fee_penalty_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_fee_penalty_fee_penalty_id_seq', 1, true);


--
-- Name: student_financial_account_student_account_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_financial_account_student_account_id_seq', 3, true);


--
-- Name: student_financial_hold_financial_hold_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_financial_hold_financial_hold_id_seq', 1, true);


--
-- Name: student_installment_schedule_student_installment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_installment_schedule_student_installment_id_seq', 3, true);


--
-- Name: student_parent_guardian_student_parent_guardian_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_parent_guardian_student_parent_guardian_id_seq', 4, true);


--
-- Name: student_previous_education_previous_education_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_previous_education_previous_education_id_seq', 3, true);


--
-- Name: student_programme_enrolment_enrolment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_programme_enrolment_enrolment_id_seq', 3, true);


--
-- Name: student_residence_student_residence_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_residence_student_residence_id_seq', 3, true);


--
-- Name: student_scholarship_student_scholarship_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_scholarship_student_scholarship_id_seq', 1, true);


--
-- Name: student_sponsorship_student_sponsorship_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_sponsorship_student_sponsorship_id_seq', 1, true);


--
-- Name: student_student_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_student_id_seq', 3, true);


--
-- Name: student_term_registration_term_registration_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_term_registration_term_registration_id_seq', 3, true);


--
-- Name: student_term_result_student_term_result_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_term_result_student_term_result_id_seq', 3, true);


--
-- Name: study_mode_study_mode_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.study_mode_study_mode_id_seq', 8, false);


--
-- Name: sub_caste_sub_caste_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sub_caste_sub_caste_id_seq', 1, false);


--
-- Name: time_slot_time_slot_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.time_slot_time_slot_id_seq', 5, true);


--
-- Name: timetable_session_timetable_session_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.timetable_session_timetable_session_id_seq', 10, true);


--
-- Name: training_program_type_training_program_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.training_program_type_training_program_type_id_seq', 10, false);


--
-- Name: university_university_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.university_university_id_seq', 1, true);


--
-- Name: user_account_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_account_user_id_seq', 3, true);


--
-- Name: user_permission_override_user_permission_override_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_permission_override_user_permission_override_id_seq', 1, true);


--
-- Name: user_role_assignment_user_role_assignment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_role_assignment_user_role_assignment_id_seq', 3, true);


--
-- Name: verification_status_verification_status_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.verification_status_verification_status_id_seq', 7, false);


--
-- Name: certificate_request_seq; Type: SEQUENCE SET; Schema: sims_private; Owner: postgres
--

SELECT pg_catalog.setval('sims_private.certificate_request_seq', 1, false);


--
-- Name: fee_penalty_seq; Type: SEQUENCE SET; Schema: sims_private; Owner: postgres
--

SELECT pg_catalog.setval('sims_private.fee_penalty_seq', 1, false);


--
-- Name: fee_receipt_seq; Type: SEQUENCE SET; Schema: sims_private; Owner: postgres
--

SELECT pg_catalog.setval('sims_private.fee_receipt_seq', 1, false);


--
-- Name: grievance_seq; Type: SEQUENCE SET; Schema: sims_private; Owner: postgres
--

SELECT pg_catalog.setval('sims_private.grievance_seq', 1, false);


--
-- Name: hall_ticket_seq; Type: SEQUENCE SET; Schema: sims_private; Owner: postgres
--

SELECT pg_catalog.setval('sims_private.hall_ticket_seq', 1, false);


--
-- Name: mfa_recovery_attempt_attempt_id_seq; Type: SEQUENCE SET; Schema: sims_private; Owner: postgres
--

SELECT pg_catalog.setval('sims_private.mfa_recovery_attempt_attempt_id_seq', 1, false);


--
-- Name: mfa_recovery_code_code_id_seq; Type: SEQUENCE SET; Schema: sims_private; Owner: postgres
--

SELECT pg_catalog.setval('sims_private.mfa_recovery_code_code_id_seq', 1, false);


--
-- Name: service_request_seq; Type: SEQUENCE SET; Schema: sims_private; Owner: postgres
--

SELECT pg_catalog.setval('sims_private.service_request_seq', 1, false);


--
-- Name: student_service_request_service_request_id_seq; Type: SEQUENCE SET; Schema: sims_private; Owner: postgres
--

SELECT pg_catalog.setval('sims_private.student_service_request_service_request_id_seq', 3, true);


--
-- PostgreSQL database dump complete
--



SET session_replication_role = origin;
COMMIT;
