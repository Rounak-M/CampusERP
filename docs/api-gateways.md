# API Gateways

Live catalogue of every HTTP gateway and PostgreSQL RPC exposed by SIMS / Campus ERP.
Generated from the deployed Supabase project (`dgrgrtimuepofewuzbqu`) and the Next.js App Router source.

Live URL (admin / `IAM` access): **`/docs/api-gateways`**

## 1. Platform & Next.js Gateways

| Gateway | Method | Path / Template | Auth | Purpose |
|---|---|---|---|---|
| Next.js Auth Callback | `GET` | `/auth/callback?code=...&next=...` | Public (PKCE code) | Exchanges OAuth/magic-link code for session cookies (`src/app/auth/callback/route.ts`) |
| Next.js Sign Out | `POST` | `/auth/signout` | Session cookie | Records logout via `auth_logout_record` and clears session (`src/app/auth/signout/route.ts`) |
| Supabase Auth (GoTrue) | `POST` | `<SUPABASE_URL>/auth/v1/token?grant_type=password` | `apikey` (publishable) | Password sign-in issuing JWT access/refresh tokens |
| Supabase Auth Admin | `GET/POST` | `<SUPABASE_URL>/auth/v1/admin/users` | `apikey` (secret key only) | Server-side user management |
| Supabase PostgREST Tables | `GET/POST/PATCH/DELETE` | `<SUPABASE_URL>/rest/v1/<table>` | JWT + RLS | Direct table & view access (225 tables, 10 views, 643 RLS policies) |
| Supabase PostgREST RPC | `POST` | `<SUPABASE_URL>/rest/v1/rpc/<function>` | JWT (`anon` only where noted) | Business logic & guarded reads/writes (240 functions) |
| Supabase Storage | `GET/POST/DELETE` | `<SUPABASE_URL>/storage/v1/object/<bucket>/<key>` | JWT + Storage policies | Document and attachment uploads/downloads |

## 2. Exposed RPC Gateways (240)

### Admin Table Editor (5)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `admin_lookup_options` | `POST /rest/v1/rpc/admin_lookup_options` | `p_table text` | `INVOKER` | `authenticated` |
| `admin_table_delete` | `POST /rest/v1/rpc/admin_table_delete` | `p_table text, p_key jsonb` | `DEFINER` | `authenticated` |
| `admin_table_list` | `POST /rest/v1/rpc/admin_table_list` | — | `DEFINER` | `authenticated` |
| `admin_table_save` | `POST /rest/v1/rpc/admin_table_save` | `p_table text, p_key jsonb, p jsonb` | `DEFINER` | `authenticated` |
| `admin_table_schema` | `POST /rest/v1/rpc/admin_table_schema` | `p_table text` | `DEFINER` | `authenticated` |

### Admissions (5)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `admission_admit` | `POST /rest/v1/rpc/admission_admit` | `p_application_id bigint, p_student jsonb, p_enrolment jsonb` | `DEFINER` | `authenticated` |
| `admission_apply` | `POST /rest/v1/rpc/admission_apply` | `p_applicant jsonb, p_application jsonb` | `DEFINER` | `authenticated` |
| `admission_set_status` | `POST /rest/v1/rpc/admission_set_status` | `p_application_id bigint, p_new_status text, p_remarks text` | `DEFINER` | `authenticated` |
| `admission_update_applicant` | `POST /rest/v1/rpc/admission_update_applicant` | `p_applicant_id bigint, p jsonb` | `DEFINER` | `authenticated` |
| `admission_update_application` | `POST /rest/v1/rpc/admission_update_application` | `p_application_id bigint, p jsonb` | `DEFINER` | `authenticated` |

### Assessment (4)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `assessment_enter_marks` | `POST /rest/v1/rpc/assessment_enter_marks` | `p_event_id bigint, p_marks jsonb` | `DEFINER` | `authenticated` |
| `assessment_offering_info` | `POST /rest/v1/rpc/assessment_offering_info` | `p_course_offering_id bigint` | `DEFINER` | `authenticated` |
| `assessment_offerings` | `POST /rest/v1/rpc/assessment_offerings` | `p_term bigint, p_programme integer, p_limit integer, p_offset integer` | `DEFINER` | `authenticated` |
| `assessment_sheet` | `POST /rest/v1/rpc/assessment_sheet` | `p_event_id bigint` | `DEFINER` | `authenticated` |

### Attendance (5)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `attendance_decide_correction` | `POST /rest/v1/rpc/attendance_decide_correction` | `p_correction_id bigint, p_approve boolean` | `DEFINER` | `authenticated` |
| `attendance_mark` | `POST /rest/v1/rpc/attendance_mark` | `p_session_id bigint, p_marks jsonb` | `DEFINER` | `authenticated` |
| `attendance_request_correction` | `POST /rest/v1/rpc/attendance_request_correction` | `p_session_id bigint, p_roster_id bigint, p_requested_status_id integer, p_reason text` | `DEFINER` | `authenticated` |
| `attendance_sheet` | `POST /rest/v1/rpc/attendance_sheet` | `p_session_id bigint` | `DEFINER` | `authenticated` |
| `attendance_summary` | `POST /rest/v1/rpc/attendance_summary` | `p_cos_id bigint` | `DEFINER` | `authenticated` |

### Audit (4)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `audit_get` | `POST /rest/v1/rpc/audit_get` | `p_id bigint` | `DEFINER` | `authenticated` |
| `audit_list` | `POST /rest/v1/rpc/audit_list` | `p_module text, p_action text, p_search text, p_from timestamp with time zone, p_to timestamp with time zone, p_limit integer, p_offset integer` | `DEFINER` | `authenticated` |
| `audit_modules` | `POST /rest/v1/rpc/audit_modules` | — | `DEFINER` | `authenticated` |
| `login_audit_list` | `POST /rest/v1/rpc/login_audit_list` | `p_search text, p_success boolean, p_from timestamp with time zone, p_to timestamp with time zone, p_limit integer, p_offset integer` | `DEFINER` | `authenticated` |

### Authentication (3)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `auth_failure_record` | `POST /rest/v1/rpc/auth_failure_record` | `p_username text, p_reason text` | `DEFINER` | `anon`, `authenticated` |
| `auth_login_record` | `POST /rest/v1/rpc/auth_login_record` | — | `DEFINER` | `authenticated` |
| `auth_logout_record` | `POST /rest/v1/rpc/auth_logout_record` | — | `DEFINER` | `authenticated` |

### Certificates (6)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `cert_request_cancel` | `POST /rest/v1/rpc/cert_request_cancel` | `p_id bigint` | `DEFINER` | `authenticated` |
| `cert_request_create` | `POST /rest/v1/rpc/cert_request_create` | `p_type_id integer, p_purpose text, p_student_id bigint` | `DEFINER` | `authenticated` |
| `cert_request_decide` | `POST /rest/v1/rpc/cert_request_decide` | `p_id bigint, p_approve boolean, p_remarks text` | `DEFINER` | `authenticated` |
| `cert_request_download_info` | `POST /rest/v1/rpc/cert_request_download_info` | `p_id bigint` | `DEFINER` | `authenticated` |
| `cert_request_issue` | `POST /rest/v1/rpc/cert_request_issue` | `p_id bigint, p_certificate_number text, p_storage_key text, p_file_name text, p_size bigint, p_checksum text` | `DEFINER` | `authenticated` |
| `cert_request_list` | `POST /rest/v1/rpc/cert_request_list` | `p_student_id bigint, p_status text` | `DEFINER` | `authenticated` |

### Communication & Announcements (13)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `announcement_archive` | `POST /rest/v1/rpc/announcement_archive` | `p_id bigint` | `DEFINER` | `authenticated` |
| `announcement_attachment_download_info` | `POST /rest/v1/rpc/announcement_attachment_download_info` | `p_id bigint, p_file_id bigint` | `DEFINER` | `authenticated` |
| `announcement_attachment_list` | `POST /rest/v1/rpc/announcement_attachment_list` | `p_id bigint` | `DEFINER` | `authenticated` |
| `announcement_attachment_register` | `POST /rest/v1/rpc/announcement_attachment_register` | `p_id bigint, p_storage_key text, p_file_name text, p_mime_type text, p_size bigint, p_checksum text` | `DEFINER` | `authenticated` |
| `announcement_attachment_remove` | `POST /rest/v1/rpc/announcement_attachment_remove` | `p_id bigint, p_file_id bigint` | `DEFINER` | `authenticated` |
| `announcement_can_post_global` | `POST /rest/v1/rpc/announcement_can_post_global` | — | `DEFINER` | `authenticated` |
| `announcement_decide` | `POST /rest/v1/rpc/announcement_decide` | `p_id bigint, p_approve boolean` | `DEFINER` | `authenticated` |
| `announcement_detail` | `POST /rest/v1/rpc/announcement_detail` | `p_id bigint` | `DEFINER` | `authenticated` |
| `announcement_save` | `POST /rest/v1/rpc/announcement_save` | `p_id bigint, p_type_id integer, p_department_id integer, p_title text, p_description text, p_publish_from timestamp with time zone, p_publish_to timestamp with time zone, p_audience text` | `DEFINER` | `authenticated` |
| `announcement_submit` | `POST /rest/v1/rpc/announcement_submit` | `p_id bigint` | `DEFINER` | `authenticated` |
| `announcement_targets` | `POST /rest/v1/rpc/announcement_targets` | — | `DEFINER` | `authenticated` |
| `announcements_feed` | `POST /rest/v1/rpc/announcements_feed` | `p_limit integer` | `DEFINER` | `authenticated` |
| `announcements_manage` | `POST /rest/v1/rpc/announcements_manage` | `p_status text, p_search text, p_limit integer, p_offset integer` | `DEFINER` | `authenticated` |

### Dashboard Metrics (8)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `dash_applications` | `POST /rest/v1/rpc/dash_applications` | — | `INVOKER` | `authenticated` |
| `dash_employees` | `POST /rest/v1/rpc/dash_employees` | — | `INVOKER` | `authenticated` |
| `dash_enrolments` | `POST /rest/v1/rpc/dash_enrolments` | — | `INVOKER` | `authenticated` |
| `dash_fee_collection` | `POST /rest/v1/rpc/dash_fee_collection` | `p_months integer` | `INVOKER` | `authenticated` |
| `dash_fee_outstanding` | `POST /rest/v1/rpc/dash_fee_outstanding` | — | `INVOKER` | `authenticated` |
| `dash_registrations` | `POST /rest/v1/rpc/dash_registrations` | — | `INVOKER` | `authenticated` |
| `dash_sessions` | `POST /rest/v1/rpc/dash_sessions` | `p_days integer` | `INVOKER` | `authenticated` |
| `dash_term_results` | `POST /rest/v1/rpc/dash_term_results` | — | `INVOKER` | `authenticated` |

### Employee & HR (20)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `emp_aadhaar_save` | `POST /rest/v1/rpc/emp_aadhaar_save` | `p_employee_id bigint, p_aadhaar text, p_name text, p_purpose text, p_remarks text` | `DEFINER` | `authenticated` |
| `emp_bank_save` | `POST /rest/v1/rpc/emp_bank_save` | `p_employee_id bigint, p_account_id bigint, p_holder text, p_bank text, p_branch text, p_account_number text, p_account_confirm text, p_ifsc text, p_type text, p_upi text, p_is_primary boolean, p_is_salary boolean` | `DEFINER` | `authenticated` |
| `emp_competency_delete` | `POST /rest/v1/rpc/emp_competency_delete` | `p_employee_id bigint, p_course_id bigint` | `DEFINER` | `authenticated` |
| `emp_competency_list` | `POST /rest/v1/rpc/emp_competency_list` | `p_employee_id bigint` | `DEFINER` | `authenticated` |
| `emp_competency_save` | `POST /rest/v1/rpc/emp_competency_save` | `p_employee_id bigint, p_course_id bigint, p_level text, p_valid_from date, p_valid_to date` | `DEFINER` | `authenticated` |
| `emp_doc_rule_end` | `POST /rest/v1/rpc/emp_doc_rule_end` | `p_rule_id bigint` | `DEFINER` | `authenticated` |
| `emp_doc_rule_list` | `POST /rest/v1/rpc/emp_doc_rule_list` | `p_document_id bigint` | `DEFINER` | `authenticated` |
| `emp_doc_rule_set` | `POST /rest/v1/rpc/emp_doc_rule_set` | `p_document_id bigint, p_role_code text, p_username text, p_can_view boolean, p_can_download boolean, p_valid_to timestamp with time zone` | `DEFINER` | `authenticated` |
| `emp_pan_save` | `POST /rest/v1/rpc/emp_pan_save` | `p_employee_id bigint, p_pan text, p_name text, p_issue_date date, p_remarks text` | `DEFINER` | `authenticated` |
| `emp_sensitive_delete` | `POST /rest/v1/rpc/emp_sensitive_delete` | `p_kind text, p_id bigint` | `DEFINER` | `authenticated` |
| `emp_sensitive_list` | `POST /rest/v1/rpc/emp_sensitive_list` | `p_employee_id bigint` | `DEFINER` | `authenticated` |
| `emp_sensitive_reveal` | `POST /rest/v1/rpc/emp_sensitive_reveal` | `p_kind text, p_id bigint, p_purpose text` | `DEFINER` | `authenticated` |
| `emp_sensitive_review` | `POST /rest/v1/rpc/emp_sensitive_review` | `p_kind text, p_id bigint, p_decision text, p_remarks text` | `DEFINER` | `authenticated` |
| `employee_assign` | `POST /rest/v1/rpc/employee_assign` | `p_employee_id bigint, p_campus_id integer, p_department_id integer, p_designation_id integer, p_start_date date, p_is_primary boolean, p_end_current boolean` | `DEFINER` | `authenticated` |
| `employee_document_delete` | `POST /rest/v1/rpc/employee_document_delete` | `p_id bigint` | `DEFINER` | `authenticated` |
| `employee_document_download_info` | `POST /rest/v1/rpc/employee_document_download_info` | `p_id bigint` | `DEFINER` | `authenticated` |
| `employee_document_list` | `POST /rest/v1/rpc/employee_document_list` | `p_employee_id bigint` | `DEFINER` | `authenticated` |
| `employee_document_register` | `POST /rest/v1/rpc/employee_document_register` | `p_employee_id bigint, p_category_id integer, p_document_type_id integer, p_title text, p_storage_key text, p_file_name text, p_mime_type text, p_size bigint, p_checksum text, p_document_number text, p_issue_date date, p_expiry_date date` | `DEFINER` | `authenticated` |
| `employee_document_review` | `POST /rest/v1/rpc/employee_document_review` | `p_id bigint, p_decision text, p_remarks text` | `DEFINER` | `authenticated` |
| `employee_register` | `POST /rest/v1/rpc/employee_register` | `p_employee jsonb, p_assignment jsonb` | `DEFINER` | `authenticated` |

### Feedback (5)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `feedback_cycle_offerings` | `POST /rest/v1/rpc/feedback_cycle_offerings` | `p_cycle_id bigint` | `DEFINER` | `authenticated` |
| `feedback_form` | `POST /rest/v1/rpc/feedback_form` | `p_cycle_id bigint` | `INVOKER` | `authenticated` |
| `feedback_my_tasks` | `POST /rest/v1/rpc/feedback_my_tasks` | — | `DEFINER` | `authenticated` |
| `feedback_results` | `POST /rest/v1/rpc/feedback_results` | `p_cycle_id bigint, p_course_offering_id bigint` | `DEFINER` | `authenticated` |
| `feedback_submit` | `POST /rest/v1/rpc/feedback_submit` | `p_cycle_id bigint, p_course_offering_id bigint, p_faculty_assignment_id bigint, p_answers jsonb` | `DEFINER` | `authenticated` |

### Fees & Finance (38)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `fin_academic_years` | `POST /rest/v1/rpc/fin_academic_years` | — | `DEFINER` | `authenticated` |
| `fin_account_extras` | `POST /rest/v1/rpc/fin_account_extras` | `p_student_account_id bigint` | `DEFINER` | `authenticated` |
| `fin_account_info` | `POST /rest/v1/rpc/fin_account_info` | `p_student_account_id bigint` | `DEFINER` | `authenticated` |
| `fin_accounts` | `POST /rest/v1/rpc/fin_accounts` | `p_search text, p_status text, p_limit integer, p_offset integer` | `DEFINER` | `authenticated` |
| `fin_adjustment_create` | `POST /rest/v1/rpc/fin_adjustment_create` | `p_number text, p_student_account_id bigint, p_assessment_item_id bigint, p_type text, p_amount numeric, p_reason text` | `DEFINER` | `authenticated` |
| `fin_adjustment_decide` | `POST /rest/v1/rpc/fin_adjustment_decide` | `p_adjustment_id bigint, p_approve boolean, p_remarks text` | `DEFINER` | `authenticated` |
| `fin_allocate_payment` | `POST /rest/v1/rpc/fin_allocate_payment` | `p_payment_transaction_id bigint, p_assessment_item_id bigint, p_amount numeric` | `DEFINER` | `authenticated` |
| `fin_benefit_apply` | `POST /rest/v1/rpc/fin_benefit_apply` | `p_kind text, p_benefit_id bigint, p_assessment_item_id bigint, p_amount numeric` | `DEFINER` | `authenticated` |
| `fin_benefit_create` | `POST /rest/v1/rpc/fin_benefit_create` | `p_kind text, p_student_id bigint, p_academic_year_id integer, p_type_id bigint, p_amount numeric, p_percentage numeric, p_reference text, p_authority text, p_remarks text` | `DEFINER` | `authenticated` |
| `fin_benefit_decide` | `POST /rest/v1/rpc/fin_benefit_decide` | `p_kind text, p_id bigint, p_approve boolean, p_amount numeric, p_percentage numeric, p_remarks text` | `DEFINER` | `authenticated` |
| `fin_cancel_receipt` | `POST /rest/v1/rpc/fin_cancel_receipt` | `p_receipt_id bigint, p_reason text, p_replace boolean` | `DEFINER` | `authenticated` |
| `fin_create_fee_assessment` | `POST /rest/v1/rpc/fin_create_fee_assessment` | `p_assessment_number text, p_student_account_id bigint, p_academic_year_id integer, p_assessment_type text, p_assessment_date date, p_due_date date, p_items jsonb` | `DEFINER` | `authenticated` |
| `fin_decide_refund` | `POST /rest/v1/rpc/fin_decide_refund` | `p_refund_request_id bigint, p_approve boolean, p_approved_amount numeric` | `DEFINER` | `authenticated` |
| `fin_hold_place` | `POST /rest/v1/rpc/fin_hold_place` | `p_student_account_id bigint, p_hold_type text, p_reason text` | `DEFINER` | `authenticated` |
| `fin_hold_release` | `POST /rest/v1/rpc/fin_hold_release` | `p_hold_id bigint, p_reason text` | `DEFINER` | `authenticated` |
| `fin_holds` | `POST /rest/v1/rpc/fin_holds` | `p_student_account_id bigint` | `DEFINER` | `authenticated` |
| `fin_instalment_apply` | `POST /rest/v1/rpc/fin_instalment_apply` | `p_assessment_id bigint, p_plan_id integer, p_first_due date` | `DEFINER` | `authenticated` |
| `fin_instalment_cancel` | `POST /rest/v1/rpc/fin_instalment_cancel` | `p_assessment_id bigint` | `DEFINER` | `authenticated` |
| `fin_instalment_refresh` | `POST /rest/v1/rpc/fin_instalment_refresh` | `p_assessment_id bigint` | `DEFINER` | `authenticated` |
| `fin_issue_receipt` | `POST /rest/v1/rpc/fin_issue_receipt` | `p_payment_transaction_id bigint` | `DEFINER` | `authenticated` |
| `fin_late_fee_suggest` | `POST /rest/v1/rpc/fin_late_fee_suggest` | `p_assessment_id bigint, p_rule_id bigint, p_as_of date` | `DEFINER` | `authenticated` |
| `fin_open_account` | `POST /rest/v1/rpc/fin_open_account` | `p_student_number text` | `DEFINER` | `authenticated` |
| `fin_payment_receipts` | `POST /rest/v1/rpc/fin_payment_receipts` | `p_student_account_id bigint` | `DEFINER` | `authenticated` |
| `fin_penalty_assess` | `POST /rest/v1/rpc/fin_penalty_assess` | `p_student_account_id bigint, p_fee_type_id bigint, p_amount numeric, p_reason text, p_academic_year_id integer, p_due_date date` | `DEFINER` | `authenticated` |
| `fin_penalty_waive` | `POST /rest/v1/rpc/fin_penalty_waive` | `p_penalty_id bigint, p_amount numeric, p_reason text` | `DEFINER` | `authenticated` |
| `fin_process_refund` | `POST /rest/v1/rpc/fin_process_refund` | `p_refund_transaction_number text, p_refund_request_id bigint, p_refund_mode_id integer, p_amount numeric, p_bank_reference text` | `DEFINER` | `authenticated` |
| `fin_receipt_get` | `POST /rest/v1/rpc/fin_receipt_get` | `p_receipt_id bigint` | `DEFINER` | `authenticated` |
| `fin_record_payment` | `POST /rest/v1/rpc/fin_record_payment` | `p_transaction_number text, p_student_account_id bigint, p_payment_mode_id integer, p_amount numeric, p_bank_reference text, p_payer_name text, p_remarks text` | `DEFINER` | `authenticated` |
| `fin_request_refund` | `POST /rest/v1/rpc/fin_request_refund` | `p_request_number text, p_student_account_id bigint, p_payment_transaction_id bigint, p_amount numeric, p_reason text` | `DEFINER` | `authenticated` |
| `fin_structure_decide` | `POST /rest/v1/rpc/fin_structure_decide` | `p_id bigint, p_approve boolean, p_remarks text` | `DEFINER` | `authenticated` |
| `fin_structure_delete` | `POST /rest/v1/rpc/fin_structure_delete` | `p_id bigint` | `DEFINER` | `authenticated` |
| `fin_structure_get` | `POST /rest/v1/rpc/fin_structure_get` | `p_id bigint` | `DEFINER` | `authenticated` |
| `fin_structure_item_delete` | `POST /rest/v1/rpc/fin_structure_item_delete` | `p_structure_id bigint, p_item_id bigint` | `DEFINER` | `authenticated` |
| `fin_structure_item_save` | `POST /rest/v1/rpc/fin_structure_item_save` | `p_structure_id bigint, p_item_id bigint, p jsonb` | `DEFINER` | `authenticated` |
| `fin_structure_list` | `POST /rest/v1/rpc/fin_structure_list` | `p_search text, p_status text, p_limit integer, p_offset integer` | `DEFINER` | `authenticated` |
| `fin_structure_new_version` | `POST /rest/v1/rpc/fin_structure_new_version` | `p_id bigint` | `DEFINER` | `authenticated` |
| `fin_structure_save` | `POST /rest/v1/rpc/fin_structure_save` | `p_id bigint, p jsonb` | `DEFINER` | `authenticated` |
| `fin_structure_submit` | `POST /rest/v1/rpc/fin_structure_submit` | `p_id bigint` | `DEFINER` | `authenticated` |

### General & Lookups (11)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `global_search` | `POST /rest/v1/rpc/global_search` | `p_q text, p_limit integer` | `INVOKER` | `authenticated` |
| `notification_dismiss` | `POST /rest/v1/rpc/notification_dismiss` | `p_key text` | `DEFINER` | `authenticated` |
| `notification_dismiss_all` | `POST /rest/v1/rpc/notification_dismiss_all` | — | `DEFINER` | `authenticated` |
| `offering_generate_courses` | `POST /rest/v1/rpc/offering_generate_courses` | `p_programme_term_offering_id bigint` | `DEFINER` | `authenticated` |
| `record_sections` | `POST /rest/v1/rpc/record_sections` | `p_kind text` | `INVOKER` | `authenticated` |
| `section_delete` | `POST /rest/v1/rpc/section_delete` | `p_kind text, p_parent_id bigint, p_section text, p_id bigint` | `DEFINER` | `authenticated` |
| `section_lookup_options` | `POST /rest/v1/rpc/section_lookup_options` | `p_table text` | `DEFINER` | `authenticated` |
| `section_rows` | `POST /rest/v1/rpc/section_rows` | `p_kind text, p_parent_id bigint, p_section text` | `DEFINER` | `authenticated` |
| `section_save` | `POST /rest/v1/rpc/section_save` | `p_kind text, p_parent_id bigint, p_section text, p_id bigint, p jsonb` | `DEFINER` | `authenticated` |
| `section_schema` | `POST /rest/v1/rpc/section_schema` | `p_kind text, p_section text` | `DEFINER` | `authenticated` |
| `teaching_populate_roster` | `POST /rest/v1/rpc/teaching_populate_roster` | `p_cos_id bigint` | `DEFINER` | `authenticated` |

### Grievances (6)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `grievance_act` | `POST /rest/v1/rpc/grievance_act` | `p_grievance_id bigint, p_action_type text, p_notes text, p_new_status text, p_resolution text` | `DEFINER` | `authenticated` |
| `grievance_detail` | `POST /rest/v1/rpc/grievance_detail` | `p_grievance_id bigint` | `DEFINER` | `authenticated` |
| `grievance_list` | `POST /rest/v1/rpc/grievance_list` | `p_search text, p_status text, p_priority text, p_limit integer, p_offset integer` | `DEFINER` | `authenticated` |
| `grievance_my` | `POST /rest/v1/rpc/grievance_my` | — | `DEFINER` | `authenticated` |
| `grievance_student_respond` | `POST /rest/v1/rpc/grievance_student_respond` | `p_grievance_id bigint, p_response text, p_notes text` | `DEFINER` | `authenticated` |
| `grievance_submit` | `POST /rest/v1/rpc/grievance_submit` | `p_category_id integer, p_department_id integer, p_subject text, p_description text, p_priority text` | `DEFINER` | `authenticated` |

### IAM & MFA (20)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `iam_assign_role` | `POST /rest/v1/rpc/iam_assign_role` | `p_user_id bigint, p_role_id integer, p_scope_type text, p_scope_entity_id integer, p_reason text` | `DEFINER` | `authenticated` |
| `iam_can_provision` | `POST /rest/v1/rpc/iam_can_provision` | — | `DEFINER` | `authenticated` |
| `iam_link_auth_user` | `POST /rest/v1/rpc/iam_link_auth_user` | `p_email text, p_student_number text, p_employee_number text` | `DEFINER` | `authenticated` |
| `iam_link_person` | `POST /rest/v1/rpc/iam_link_person` | `p_user_id bigint, p_student_number text, p_employee_number text` | `DEFINER` | `authenticated` |
| `iam_mfa_policy_gaps` | `POST /rest/v1/rpc/iam_mfa_policy_gaps` | — | `DEFINER` | `authenticated` |
| `iam_mfa_policy_list` | `POST /rest/v1/rpc/iam_mfa_policy_list` | — | `DEFINER` | `authenticated` |
| `iam_mfa_policy_set` | `POST /rest/v1/rpc/iam_mfa_policy_set` | `p_role_code text, p_required boolean` | `DEFINER` | `authenticated` |
| `iam_override_end` | `POST /rest/v1/rpc/iam_override_end` | `p_override_id bigint, p_reason text` | `DEFINER` | `authenticated` |
| `iam_override_list` | `POST /rest/v1/rpc/iam_override_list` | `p_user_id bigint` | `DEFINER` | `authenticated` |
| `iam_override_set` | `POST /rest/v1/rpc/iam_override_set` | `p_user_id bigint, p_permission_code text, p_effect text, p_scope_type text, p_scope_entity_id integer, p_justification text, p_valid_to timestamp with time zone` | `DEFINER` | `authenticated` |
| `iam_permission_options` | `POST /rest/v1/rpc/iam_permission_options` | `p_search text` | `DEFINER` | `authenticated` |
| `iam_revoke_role` | `POST /rest/v1/rpc/iam_revoke_role` | `p_assignment_id bigint, p_reason text` | `DEFINER` | `authenticated` |
| `iam_roles` | `POST /rest/v1/rpc/iam_roles` | — | `DEFINER` | `authenticated` |
| `iam_set_account_status` | `POST /rest/v1/rpc/iam_set_account_status` | `p_user_id bigint, p_status text, p_reason text` | `DEFINER` | `authenticated` |
| `iam_user_detail` | `POST /rest/v1/rpc/iam_user_detail` | `p_user_id bigint` | `DEFINER` | `authenticated` |
| `iam_user_list` | `POST /rest/v1/rpc/iam_user_list` | `p_search text, p_status text, p_limit integer, p_offset integer` | `DEFINER` | `authenticated` |
| `mfa_recovery_generate` | `POST /rest/v1/rpc/mfa_recovery_generate` | — | `DEFINER` | `authenticated` |
| `mfa_recovery_status` | `POST /rest/v1/rpc/mfa_recovery_status` | — | `DEFINER` | `authenticated` |
| `mfa_recovery_use` | `POST /rest/v1/rpc/mfa_recovery_use` | `p_code text` | `DEFINER` | `authenticated` |
| `mfa_sync` | `POST /rest/v1/rpc/mfa_sync` | — | `DEFINER` | `authenticated` |

### Institution & Property (6)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `building_document_download_info` | `POST /rest/v1/rpc/building_document_download_info` | `p_id bigint` | `DEFINER` | `authenticated` |
| `building_document_register` | `POST /rest/v1/rpc/building_document_register` | `p_building_id bigint, p_storage_key text, p_file_name text, p_mime_type text, p_size bigint, p_checksum text` | `DEFINER` | `authenticated` |
| `institution_create` | `POST /rest/v1/rpc/institution_create` | `p jsonb` | `DEFINER` | `authenticated` |
| `institution_update` | `POST /rest/v1/rpc/institution_update` | `p_id integer, p jsonb` | `DEFINER` | `authenticated` |
| `land_document_download_info` | `POST /rest/v1/rpc/land_document_download_info` | `p_id bigint` | `DEFINER` | `authenticated` |
| `land_document_register` | `POST /rest/v1/rpc/land_document_register` | `p_land_id bigint, p_storage_key text, p_file_name text, p_mime_type text, p_size bigint, p_checksum text` | `DEFINER` | `authenticated` |

### Mentoring (7)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `mentoring_assign` | `POST /rest/v1/rpc/mentoring_assign` | `p_student_number text, p_employee_number text, p_start date` | `DEFINER` | `authenticated` |
| `mentoring_assignment_info` | `POST /rest/v1/rpc/mentoring_assignment_info` | `p_assignment_id bigint` | `DEFINER` | `authenticated` |
| `mentoring_assignments` | `POST /rest/v1/rpc/mentoring_assignments` | `p_search text, p_status text, p_limit integer, p_offset integer` | `DEFINER` | `authenticated` |
| `mentoring_end_assignment` | `POST /rest/v1/rpc/mentoring_end_assignment` | `p_assignment_id bigint, p_status text, p_end_date date` | `DEFINER` | `authenticated` |
| `mentoring_record_session` | `POST /rest/v1/rpc/mentoring_record_session` | `p_assignment_id bigint, p_date timestamp with time zone, p_observations text, p_action_plan text, p_follow_up date, p_status text, p_level text` | `DEFINER` | `authenticated` |
| `mentoring_sessions` | `POST /rest/v1/rpc/mentoring_sessions` | `p_assignment_id bigint` | `DEFINER` | `authenticated` |
| `mentoring_update_session` | `POST /rest/v1/rpc/mentoring_update_session` | `p_session_id bigint, p_date timestamp with time zone, p_observations text, p_action_plan text, p_follow_up date, p_status text, p_level text` | `DEFINER` | `authenticated` |

### Reference Data (5)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `ref_delete` | `POST /rest/v1/rpc/ref_delete` | `p_table text, p_id bigint` | `DEFINER` | `authenticated` |
| `ref_list` | `POST /rest/v1/rpc/ref_list` | — | `DEFINER` | `authenticated` |
| `ref_rows` | `POST /rest/v1/rpc/ref_rows` | `p_table text` | `DEFINER` | `authenticated` |
| `ref_save` | `POST /rest/v1/rpc/ref_save` | `p_table text, p_id bigint, p jsonb` | `DEFINER` | `authenticated` |
| `ref_schema` | `POST /rest/v1/rpc/ref_schema` | `p_table text` | `DEFINER` | `authenticated` |

### Registration (3)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `registration_candidates` | `POST /rest/v1/rpc/registration_candidates` | `p_offering_id bigint, p_q text` | `DEFINER` | `authenticated` |
| `registration_roster` | `POST /rest/v1/rpc/registration_roster` | `p_offering_id bigint` | `DEFINER` | `authenticated` |
| `registration_term_info` | `POST /rest/v1/rpc/registration_term_info` | `p_term_registration_id bigint` | `DEFINER` | `authenticated` |

### Results (5)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `result_compute_term` | `POST /rest/v1/rpc/result_compute_term` | `p_term_registration_id bigint` | `DEFINER` | `authenticated` |
| `result_course_sheet` | `POST /rest/v1/rpc/result_course_sheet` | `p_course_offering_id bigint` | `DEFINER` | `authenticated` |
| `result_publish_term` | `POST /rest/v1/rpc/result_publish_term` | `p_term_registration_id bigint, p_publish boolean` | `DEFINER` | `authenticated` |
| `result_record_course` | `POST /rest/v1/rpc/result_record_course` | `p_course_registration_id bigint, p_internal numeric, p_external numeric, p_attempt integer, p_status text, p_remarks text` | `DEFINER` | `authenticated` |
| `result_term_sheet` | `POST /rest/v1/rpc/result_term_sheet` | `p_offering_id bigint` | `DEFINER` | `authenticated` |

### Schema & Indexes (1)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `schema_indexes` | `POST /rest/v1/rpc/schema_indexes` | `p_scope text` | `DEFINER` | `authenticated` |

### Self-Service (Me) (8)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `my_context` | `POST /rest/v1/rpc/my_context` | — | `DEFINER` | `authenticated` |
| `my_dashboard` | `POST /rest/v1/rpc/my_dashboard` | — | `DEFINER` | `authenticated` |
| `my_notification_count` | `POST /rest/v1/rpc/my_notification_count` | — | `DEFINER` | `authenticated` |
| `my_notifications` | `POST /rest/v1/rpc/my_notifications` | `p_limit integer` | `DEFINER` | `authenticated` |
| `my_profile` | `POST /rest/v1/rpc/my_profile` | — | `DEFINER` | `authenticated` |
| `my_profile_update` | `POST /rest/v1/rpc/my_profile_update` | `p jsonb` | `DEFINER` | `authenticated` |
| `my_recent_logins` | `POST /rest/v1/rpc/my_recent_logins` | `p_limit integer` | `DEFINER` | `authenticated` |
| `my_results` | `POST /rest/v1/rpc/my_results` | — | `DEFINER` | `authenticated` |

### Service Requests (5)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `svc_my_terms` | `POST /rest/v1/rpc/svc_my_terms` | — | `DEFINER` | `authenticated` |
| `svc_request_cancel` | `POST /rest/v1/rpc/svc_request_cancel` | `p_id bigint` | `DEFINER` | `authenticated` |
| `svc_request_create` | `POST /rest/v1/rpc/svc_request_create` | `p_kind text, p_term_id bigint, p_planned_date date, p_detail text, p_student_id bigint` | `DEFINER` | `authenticated` |
| `svc_request_decide` | `POST /rest/v1/rpc/svc_request_decide` | `p_id bigint, p_action text, p_remarks text` | `DEFINER` | `authenticated` |
| `svc_request_list` | `POST /rest/v1/rpc/svc_request_list` | `p_kind text, p_status text` | `DEFINER` | `authenticated` |

### Staff Profile & Research (20)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `staff_activity_delete` | `POST /rest/v1/rpc/staff_activity_delete` | `p_activity_id bigint, p_reason text` | `DEFINER` | `authenticated` |
| `staff_activity_get` | `POST /rest/v1/rpc/staff_activity_get` | `p_activity_id bigint` | `DEFINER` | `authenticated` |
| `staff_activity_list` | `POST /rest/v1/rpc/staff_activity_list` | `p_employee_id bigint, p_search text, p_approval text, p_group text, p_limit integer, p_offset integer` | `DEFINER` | `authenticated` |
| `staff_activity_report` | `POST /rest/v1/rpc/staff_activity_report` | `p_year integer` | `DEFINER` | `authenticated` |
| `staff_activity_review` | `POST /rest/v1/rpc/staff_activity_review` | `p_activity_id bigint, p_step text, p_decision text, p_remarks text` | `DEFINER` | `authenticated` |
| `staff_activity_save` | `POST /rest/v1/rpc/staff_activity_save` | `p_activity_id bigint, p_employee_id bigint, p jsonb, p_detail jsonb` | `DEFINER` | `authenticated` |
| `staff_activity_submit` | `POST /rest/v1/rpc/staff_activity_submit` | `p_activity_id bigint` | `DEFINER` | `authenticated` |
| `staff_contributor_add` | `POST /rest/v1/rpc/staff_contributor_add` | `p_activity_id bigint, p_employee_id bigint, p_external_name text, p_external_email text, p_affiliation text, p_role_type_id integer, p_is_corresponding boolean, p_details text` | `DEFINER` | `authenticated` |
| `staff_contributor_remove` | `POST /rest/v1/rpc/staff_contributor_remove` | `p_contributor_id bigint` | `DEFINER` | `authenticated` |
| `staff_detail_schema` | `POST /rest/v1/rpc/staff_detail_schema` | `p_activity_type_id integer` | `DEFINER` | `authenticated` |
| `staff_evidence_add` | `POST /rest/v1/rpc/staff_evidence_add` | `p_activity_id bigint, p_document_type_id integer, p_evidence_type_id integer, p_title text, p_issue_date date, p_issuing_authority text, p_certificate_number text, p_storage_key text, p_file_name text, p_mime text, p_size bigint, p_checksum text` | `DEFINER` | `authenticated` |
| `staff_evidence_delete` | `POST /rest/v1/rpc/staff_evidence_delete` | `p_evidence_id bigint, p_reason text` | `DEFINER` | `authenticated` |
| `staff_evidence_download_info` | `POST /rest/v1/rpc/staff_evidence_download_info` | `p_evidence_id bigint` | `DEFINER` | `authenticated` |
| `staff_evidence_replace` | `POST /rest/v1/rpc/staff_evidence_replace` | `p_evidence_id bigint, p_reason text, p_storage_key text, p_file_name text, p_mime text, p_size bigint, p_checksum text` | `DEFINER` | `authenticated` |
| `staff_indexing_delete` | `POST /rest/v1/rpc/staff_indexing_delete` | `p_activity_id bigint, p_agency_id integer` | `DEFINER` | `authenticated` |
| `staff_indexing_list` | `POST /rest/v1/rpc/staff_indexing_list` | `p_activity_id bigint` | `DEFINER` | `authenticated` |
| `staff_indexing_save` | `POST /rest/v1/rpc/staff_indexing_save` | `p_activity_id bigint, p_agency_id integer, p_status text, p_year integer, p_url text, p_remarks text` | `DEFINER` | `authenticated` |
| `staff_lookup_add` | `POST /rest/v1/rpc/staff_lookup_add` | `p_table text, p jsonb` | `DEFINER` | `authenticated` |
| `staff_lookup_options` | `POST /rest/v1/rpc/staff_lookup_options` | `p_table text` | `DEFINER` | `authenticated` |
| `staff_lookup_schema` | `POST /rest/v1/rpc/staff_lookup_schema` | `p_table text` | `DEFINER` | `authenticated` |

### Student Records & Activities (19)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `student_activity_delete` | `POST /rest/v1/rpc/student_activity_delete` | `p_activity_id bigint, p_reason text` | `DEFINER` | `authenticated` |
| `student_activity_evidence_add` | `POST /rest/v1/rpc/student_activity_evidence_add` | `p_activity_id bigint, p_document_type_id integer, p_evidence_type_id integer, p_title text, p_issue_date date, p_issuing_authority text, p_certificate_number text, p_storage_key text, p_file_name text, p_mime text, p_size bigint, p_checksum text` | `DEFINER` | `authenticated` |
| `student_activity_evidence_delete` | `POST /rest/v1/rpc/student_activity_evidence_delete` | `p_evidence_id bigint, p_reason text` | `DEFINER` | `authenticated` |
| `student_activity_evidence_download_info` | `POST /rest/v1/rpc/student_activity_evidence_download_info` | `p_evidence_id bigint` | `DEFINER` | `authenticated` |
| `student_activity_evidence_replace` | `POST /rest/v1/rpc/student_activity_evidence_replace` | `p_evidence_id bigint, p_reason text, p_storage_key text, p_file_name text, p_mime text, p_size bigint, p_checksum text` | `DEFINER` | `authenticated` |
| `student_activity_get` | `POST /rest/v1/rpc/student_activity_get` | `p_activity_id bigint` | `DEFINER` | `authenticated` |
| `student_activity_list` | `POST /rest/v1/rpc/student_activity_list` | `p_student_id bigint, p_search text, p_approval text, p_limit integer, p_offset integer` | `DEFINER` | `authenticated` |
| `student_activity_report` | `POST /rest/v1/rpc/student_activity_report` | `p_year integer` | `DEFINER` | `authenticated` |
| `student_activity_review` | `POST /rest/v1/rpc/student_activity_review` | `p_activity_id bigint, p_step text, p_decision text, p_remarks text` | `DEFINER` | `authenticated` |
| `student_activity_save` | `POST /rest/v1/rpc/student_activity_save` | `p_activity_id bigint, p_student_id bigint, p jsonb` | `DEFINER` | `authenticated` |
| `student_activity_submit` | `POST /rest/v1/rpc/student_activity_submit` | `p_activity_id bigint` | `DEFINER` | `authenticated` |
| `student_activity_team_add` | `POST /rest/v1/rpc/student_activity_team_add` | `p_activity_id bigint, p_student_id bigint, p_external_name text, p_external_email text, p_role text, p_is_lead boolean` | `DEFINER` | `authenticated` |
| `student_activity_team_remove` | `POST /rest/v1/rpc/student_activity_team_remove` | `p_member_id bigint` | `DEFINER` | `authenticated` |
| `student_document_delete` | `POST /rest/v1/rpc/student_document_delete` | `p_id bigint` | `DEFINER` | `authenticated` |
| `student_document_download_info` | `POST /rest/v1/rpc/student_document_download_info` | `p_id bigint` | `DEFINER` | `authenticated` |
| `student_document_list` | `POST /rest/v1/rpc/student_document_list` | `p_student_id bigint` | `DEFINER` | `authenticated` |
| `student_document_register` | `POST /rest/v1/rpc/student_document_register` | `p_student_id bigint, p_document_type_id integer, p_storage_key text, p_file_name text, p_mime_type text, p_size bigint, p_checksum text, p_document_number text, p_issue_date date, p_expiry_date date` | `DEFINER` | `authenticated` |
| `student_document_review` | `POST /rest/v1/rpc/student_document_review` | `p_id bigint, p_decision text, p_remarks text` | `DEFINER` | `authenticated` |
| `student_register` | `POST /rest/v1/rpc/student_register` | `p_student jsonb, p_enrolment jsonb` | `DEFINER` | `authenticated` |

### Timetable (8)

| Function | Endpoint | Args | Security | Access |
|---|---|---|---|---|
| `timetable_assignments` | `POST /rest/v1/rpc/timetable_assignments` | `p_cos_id bigint` | `DEFINER` | `authenticated` |
| `timetable_entries` | `POST /rest/v1/rpc/timetable_entries` | `p_pto bigint` | `DEFINER` | `authenticated` |
| `timetable_generate_sessions` | `POST /rest/v1/rpc/timetable_generate_sessions` | `p_cos_id bigint, p_from date, p_to date` | `DEFINER` | `authenticated` |
| `timetable_offering_info` | `POST /rest/v1/rpc/timetable_offering_info` | `p_pto bigint` | `DEFINER` | `authenticated` |
| `timetable_offerings` | `POST /rest/v1/rpc/timetable_offerings` | `p_term bigint, p_programme integer, p_limit integer, p_offset integer` | `DEFINER` | `authenticated` |
| `timetable_rooms` | `POST /rest/v1/rpc/timetable_rooms` | — | `DEFINER` | `authenticated` |
| `timetable_sections` | `POST /rest/v1/rpc/timetable_sections` | `p_pto bigint` | `DEFINER` | `authenticated` |
| `timetable_slots` | `POST /rest/v1/rpc/timetable_slots` | — | `DEFINER` | `authenticated` |
