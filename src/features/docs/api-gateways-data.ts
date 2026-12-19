export type GatewayEntry = {
  gateway: string;
  method: string;
  path: string;
  auth: string;
  purpose: string;
};

export type RpcGateway = {
  name: string;
  args: string;
  returns: string;
  security: 'DEFINER' | 'INVOKER';
  anon: boolean;
  group: string;
};

export const PLATFORM_GATEWAYS: GatewayEntry[] = [
  { gateway: 'Next.js Auth Callback', method: 'GET', path: '/auth/callback?code=...&next=...', auth: 'Public (PKCE code)', purpose: 'Exchanges OAuth or magic-link code for session cookies.' },
  { gateway: 'Next.js Sign Out', method: 'POST', path: '/auth/signout', auth: 'Session cookie', purpose: 'Records logout in audit log and signs out the current session.' },
  { gateway: 'Supabase Auth (GoTrue)', method: 'POST', path: '/auth/v1/token?grant_type=password', auth: 'Publishable apikey', purpose: 'Password sign-in issuing JWT access and refresh tokens.' },
  { gateway: 'Supabase Auth Health', method: 'GET', path: '/auth/v1/health', auth: 'Public', purpose: 'GoTrue service health check.' },
  { gateway: 'Supabase PostgREST Tables', method: 'GET / POST / PATCH / DELETE', path: '/rest/v1/<table>', auth: 'JWT + RLS', purpose: 'RLS-enforced reads and writes across 225 tables and 10 views.' },
  { gateway: 'Supabase PostgREST RPC', method: 'POST', path: '/rest/v1/rpc/<function>', auth: 'JWT (1 anon)', purpose: 'Guarded business operations across 240 exposed PostgreSQL functions.' },
  { gateway: 'Supabase Storage', method: 'GET / POST / DELETE', path: '/storage/v1/object/<bucket>/<key>', auth: 'JWT + Storage policy', purpose: 'Document, evidence, and announcement attachment storage.' },
];

export const RPC_GATEWAYS: RpcGateway[] = [
  {
    "name": "admin_lookup_options",
    "args": "p_table text",
    "returns": "TABLE(id bigint, label text)",
    "security": "INVOKER",
    "anon": false,
    "group": "Admin Table Editor"
  },
  {
    "name": "admin_table_delete",
    "args": "p_table text, p_key jsonb",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Admin Table Editor"
  },
  {
    "name": "admin_table_list",
    "args": "",
    "returns": "TABLE(tbl text, label text, module_codes text[])",
    "security": "DEFINER",
    "anon": false,
    "group": "Admin Table Editor"
  },
  {
    "name": "admin_table_save",
    "args": "p_table text, p_key jsonb, p jsonb",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Admin Table Editor"
  },
  {
    "name": "admin_table_schema",
    "args": "p_table text",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Admin Table Editor"
  },
  {
    "name": "admission_admit",
    "args": "p_application_id bigint, p_student jsonb, p_enrolment jsonb",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Admissions"
  },
  {
    "name": "admission_apply",
    "args": "p_applicant jsonb, p_application jsonb",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Admissions"
  },
  {
    "name": "admission_set_status",
    "args": "p_application_id bigint, p_new_status text, p_remarks text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Admissions"
  },
  {
    "name": "admission_update_applicant",
    "args": "p_applicant_id bigint, p jsonb",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Admissions"
  },
  {
    "name": "admission_update_application",
    "args": "p_application_id bigint, p jsonb",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Admissions"
  },
  {
    "name": "announcement_archive",
    "args": "p_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Communication & Announcements"
  },
  {
    "name": "announcement_attachment_download_info",
    "args": "p_id bigint, p_file_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Communication & Announcements"
  },
  {
    "name": "announcement_attachment_list",
    "args": "p_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Communication & Announcements"
  },
  {
    "name": "announcement_attachment_register",
    "args": "p_id bigint, p_storage_key text, p_file_name text, p_mime_type text, p_size bigint, p_checksum text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Communication & Announcements"
  },
  {
    "name": "announcement_attachment_remove",
    "args": "p_id bigint, p_file_id bigint",
    "returns": "text",
    "security": "DEFINER",
    "anon": false,
    "group": "Communication & Announcements"
  },
  {
    "name": "announcement_can_post_global",
    "args": "",
    "returns": "boolean",
    "security": "DEFINER",
    "anon": false,
    "group": "Communication & Announcements"
  },
  {
    "name": "announcement_decide",
    "args": "p_id bigint, p_approve boolean",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Communication & Announcements"
  },
  {
    "name": "announcement_detail",
    "args": "p_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Communication & Announcements"
  },
  {
    "name": "announcement_save",
    "args": "p_id bigint, p_type_id integer, p_department_id integer, p_title text, p_description text, p_publish_from timestamp with time zone, p_publish_to timestamp with time zone, p_audience text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Communication & Announcements"
  },
  {
    "name": "announcement_submit",
    "args": "p_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Communication & Announcements"
  },
  {
    "name": "announcement_targets",
    "args": "",
    "returns": "TABLE(department_id integer, department_name text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Communication & Announcements"
  },
  {
    "name": "announcements_feed",
    "args": "p_limit integer",
    "returns": "TABLE(announcement_id bigint, title text, description text, type_name text, department_name text, publish_from timestamp with time zone, publish_to timestamp with time zone)",
    "security": "DEFINER",
    "anon": false,
    "group": "Communication & Announcements"
  },
  {
    "name": "announcements_manage",
    "args": "p_status text, p_search text, p_limit integer, p_offset integer",
    "returns": "TABLE(announcement_id bigint, title text, type_name text, department_name text, audience_type text, approval_status text, publish_from timestamp with time zone, publish_to timestamp with time zone, is_mine boolean, total_count bigint)",
    "security": "DEFINER",
    "anon": false,
    "group": "Communication & Announcements"
  },
  {
    "name": "assessment_enter_marks",
    "args": "p_event_id bigint, p_marks jsonb",
    "returns": "integer",
    "security": "DEFINER",
    "anon": false,
    "group": "Assessment"
  },
  {
    "name": "assessment_offering_info",
    "args": "p_course_offering_id bigint",
    "returns": "TABLE(course_offering_id bigint, programme_term_offering_id bigint, programme_id integer, offering_code text, course_code text, course_title text, credits numeric, term_name text, programme_name text, semester_name text, internal_max_marks numeric, external_max_marks numeric, passing_marks numeric)",
    "security": "DEFINER",
    "anon": false,
    "group": "Assessment"
  },
  {
    "name": "assessment_offerings",
    "args": "p_term bigint, p_programme integer, p_limit integer, p_offset integer",
    "returns": "TABLE(course_offering_id bigint, programme_term_offering_id bigint, offering_code text, course_code text, course_title text, term_name text, programme_name text, semester_name text, total_count bigint)",
    "security": "DEFINER",
    "anon": false,
    "group": "Assessment"
  },
  {
    "name": "assessment_sheet",
    "args": "p_event_id bigint",
    "returns": "TABLE(course_registration_id bigint, student_id bigint, student_number text, display_name text, attendance_status text, marks_obtained numeric, reduced_marks numeric, remarks text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Assessment"
  },
  {
    "name": "attendance_decide_correction",
    "args": "p_correction_id bigint, p_approve boolean",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Attendance"
  },
  {
    "name": "attendance_mark",
    "args": "p_session_id bigint, p_marks jsonb",
    "returns": "integer",
    "security": "DEFINER",
    "anon": false,
    "group": "Attendance"
  },
  {
    "name": "attendance_request_correction",
    "args": "p_session_id bigint, p_roster_id bigint, p_requested_status_id integer, p_reason text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Attendance"
  },
  {
    "name": "attendance_sheet",
    "args": "p_session_id bigint",
    "returns": "TABLE(roster_id bigint, student_id bigint, student_number text, display_name text, attendance_status_id integer, remarks text, marked_at timestamp with time zone)",
    "security": "DEFINER",
    "anon": false,
    "group": "Attendance"
  },
  {
    "name": "attendance_summary",
    "args": "p_cos_id bigint",
    "returns": "TABLE(roster_id bigint, student_id bigint, student_number text, display_name text, conducted_sessions integer, present_sessions integer, percentage numeric)",
    "security": "DEFINER",
    "anon": false,
    "group": "Attendance"
  },
  {
    "name": "audit_get",
    "args": "p_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Audit"
  },
  {
    "name": "audit_list",
    "args": "p_module text, p_action text, p_search text, p_from timestamp with time zone, p_to timestamp with time zone, p_limit integer, p_offset integer",
    "returns": "TABLE(activity_audit_id bigint, activity_at timestamp with time zone, username text, module_code text, action_code text, entity_name text, entity_id text, total_count bigint)",
    "security": "DEFINER",
    "anon": false,
    "group": "Audit"
  },
  {
    "name": "audit_modules",
    "args": "",
    "returns": "TABLE(module_code text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Audit"
  },
  {
    "name": "auth_failure_record",
    "args": "p_username text, p_reason text",
    "returns": "void",
    "security": "DEFINER",
    "anon": true,
    "group": "Authentication"
  },
  {
    "name": "auth_login_record",
    "args": "",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Authentication"
  },
  {
    "name": "auth_logout_record",
    "args": "",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Authentication"
  },
  {
    "name": "building_document_download_info",
    "args": "p_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Institution & Property"
  },
  {
    "name": "building_document_register",
    "args": "p_building_id bigint, p_storage_key text, p_file_name text, p_mime_type text, p_size bigint, p_checksum text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Institution & Property"
  },
  {
    "name": "cert_request_cancel",
    "args": "p_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Certificates"
  },
  {
    "name": "cert_request_create",
    "args": "p_type_id integer, p_purpose text, p_student_id bigint",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Certificates"
  },
  {
    "name": "cert_request_decide",
    "args": "p_id bigint, p_approve boolean, p_remarks text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Certificates"
  },
  {
    "name": "cert_request_download_info",
    "args": "p_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Certificates"
  },
  {
    "name": "cert_request_issue",
    "args": "p_id bigint, p_certificate_number text, p_storage_key text, p_file_name text, p_size bigint, p_checksum text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Certificates"
  },
  {
    "name": "cert_request_list",
    "args": "p_student_id bigint, p_status text",
    "returns": "TABLE(certificate_request_id bigint, request_number text, student_id bigint, student_number text, student_name text, certificate_name text, purpose text, request_status text, requested_at timestamp with time zone, issued_at timestamp with time zone, certificate_number text, has_file boolean, can_approve boolean, can_issue boolean, can_cancel boolean)",
    "security": "DEFINER",
    "anon": false,
    "group": "Certificates"
  },
  {
    "name": "dash_applications",
    "args": "",
    "returns": "TABLE(application_status text, n bigint)",
    "security": "INVOKER",
    "anon": false,
    "group": "Dashboard Metrics"
  },
  {
    "name": "dash_employees",
    "args": "",
    "returns": "TABLE(employment_type text, employment_status text, n bigint)",
    "security": "INVOKER",
    "anon": false,
    "group": "Dashboard Metrics"
  },
  {
    "name": "dash_enrolments",
    "args": "",
    "returns": "TABLE(programme_id integer, label text, enrolment_status text, n bigint)",
    "security": "INVOKER",
    "anon": false,
    "group": "Dashboard Metrics"
  },
  {
    "name": "dash_fee_collection",
    "args": "p_months integer",
    "returns": "TABLE(month date, collected numeric, payments bigint)",
    "security": "INVOKER",
    "anon": false,
    "group": "Dashboard Metrics"
  },
  {
    "name": "dash_fee_outstanding",
    "args": "",
    "returns": "TABLE(payable numeric, paid numeric, balance numeric, overdue_assessments bigint)",
    "security": "INVOKER",
    "anon": false,
    "group": "Dashboard Metrics"
  },
  {
    "name": "dash_registrations",
    "args": "",
    "returns": "TABLE(registration_status text, n bigint)",
    "security": "INVOKER",
    "anon": false,
    "group": "Dashboard Metrics"
  },
  {
    "name": "dash_sessions",
    "args": "p_days integer",
    "returns": "TABLE(session_status text, n bigint)",
    "security": "INVOKER",
    "anon": false,
    "group": "Dashboard Metrics"
  },
  {
    "name": "dash_term_results",
    "args": "",
    "returns": "TABLE(result_status text, published boolean, n bigint)",
    "security": "INVOKER",
    "anon": false,
    "group": "Dashboard Metrics"
  },
  {
    "name": "emp_aadhaar_save",
    "args": "p_employee_id bigint, p_aadhaar text, p_name text, p_purpose text, p_remarks text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "emp_bank_save",
    "args": "p_employee_id bigint, p_account_id bigint, p_holder text, p_bank text, p_branch text, p_account_number text, p_account_confirm text, p_ifsc text, p_type text, p_upi text, p_is_primary boolean, p_is_salary boolean",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "emp_competency_delete",
    "args": "p_employee_id bigint, p_course_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "emp_competency_list",
    "args": "p_employee_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "emp_competency_save",
    "args": "p_employee_id bigint, p_course_id bigint, p_level text, p_valid_from date, p_valid_to date",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "emp_doc_rule_end",
    "args": "p_rule_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "emp_doc_rule_list",
    "args": "p_document_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "emp_doc_rule_set",
    "args": "p_document_id bigint, p_role_code text, p_username text, p_can_view boolean, p_can_download boolean, p_valid_to timestamp with time zone",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "emp_pan_save",
    "args": "p_employee_id bigint, p_pan text, p_name text, p_issue_date date, p_remarks text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "emp_sensitive_delete",
    "args": "p_kind text, p_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "emp_sensitive_list",
    "args": "p_employee_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "emp_sensitive_reveal",
    "args": "p_kind text, p_id bigint, p_purpose text",
    "returns": "text",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "emp_sensitive_review",
    "args": "p_kind text, p_id bigint, p_decision text, p_remarks text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "employee_assign",
    "args": "p_employee_id bigint, p_campus_id integer, p_department_id integer, p_designation_id integer, p_start_date date, p_is_primary boolean, p_end_current boolean",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "employee_document_delete",
    "args": "p_id bigint",
    "returns": "text",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "employee_document_download_info",
    "args": "p_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "employee_document_list",
    "args": "p_employee_id bigint",
    "returns": "TABLE(employee_document_id bigint, category text, document_title text, original_file_name text, mime_type text, file_size_bytes bigint, document_number text, issue_date date, expiry_date date, verification_status text, effective_status text, approval_status text, verification_remarks text, uploaded_at timestamp with time zone, confidentiality_level text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "employee_document_register",
    "args": "p_employee_id bigint, p_category_id integer, p_document_type_id integer, p_title text, p_storage_key text, p_file_name text, p_mime_type text, p_size bigint, p_checksum text, p_document_number text, p_issue_date date, p_expiry_date date",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "employee_document_review",
    "args": "p_id bigint, p_decision text, p_remarks text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "employee_register",
    "args": "p_employee jsonb, p_assignment jsonb",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Employee & HR"
  },
  {
    "name": "feedback_cycle_offerings",
    "args": "p_cycle_id bigint",
    "returns": "TABLE(course_offering_id bigint, course_label text, programme_name text, responses bigint)",
    "security": "DEFINER",
    "anon": false,
    "group": "Feedback"
  },
  {
    "name": "feedback_form",
    "args": "p_cycle_id bigint",
    "returns": "TABLE(questionnaire_item_id bigint, display_order integer, is_required boolean, question_text text, response_type text, category_name text, choices jsonb)",
    "security": "INVOKER",
    "anon": false,
    "group": "Feedback"
  },
  {
    "name": "feedback_my_tasks",
    "args": "",
    "returns": "TABLE(feedback_cycle_id bigint, cycle_name text, questionnaire_type text, is_anonymous boolean, end_at timestamp with time zone, course_offering_id bigint, course_label text, faculty_assignment_id bigint, instructor_name text, submitted boolean)",
    "security": "DEFINER",
    "anon": false,
    "group": "Feedback"
  },
  {
    "name": "feedback_results",
    "args": "p_cycle_id bigint, p_course_offering_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Feedback"
  },
  {
    "name": "feedback_submit",
    "args": "p_cycle_id bigint, p_course_offering_id bigint, p_faculty_assignment_id bigint, p_answers jsonb",
    "returns": "text",
    "security": "DEFINER",
    "anon": false,
    "group": "Feedback"
  },
  {
    "name": "fin_academic_years",
    "args": "",
    "returns": "TABLE(academic_year_id integer, year_code text, status text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_account_extras",
    "args": "p_student_account_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_account_info",
    "args": "p_student_account_id bigint",
    "returns": "TABLE(student_account_id bigint, student_id bigint, account_number text, account_status text, student_number text, display_name text, opening_balance numeric, credit_balance numeric, total_payable numeric, total_paid numeric, total_balance numeric)",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_accounts",
    "args": "p_search text, p_status text, p_limit integer, p_offset integer",
    "returns": "TABLE(student_account_id bigint, student_id bigint, account_number text, account_status text, student_number text, display_name text, total_payable numeric, total_paid numeric, total_balance numeric, total_count bigint)",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_adjustment_create",
    "args": "p_number text, p_student_account_id bigint, p_assessment_item_id bigint, p_type text, p_amount numeric, p_reason text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_adjustment_decide",
    "args": "p_adjustment_id bigint, p_approve boolean, p_remarks text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_allocate_payment",
    "args": "p_payment_transaction_id bigint, p_assessment_item_id bigint, p_amount numeric",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_benefit_apply",
    "args": "p_kind text, p_benefit_id bigint, p_assessment_item_id bigint, p_amount numeric",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_benefit_create",
    "args": "p_kind text, p_student_id bigint, p_academic_year_id integer, p_type_id bigint, p_amount numeric, p_percentage numeric, p_reference text, p_authority text, p_remarks text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_benefit_decide",
    "args": "p_kind text, p_id bigint, p_approve boolean, p_amount numeric, p_percentage numeric, p_remarks text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_cancel_receipt",
    "args": "p_receipt_id bigint, p_reason text, p_replace boolean",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_create_fee_assessment",
    "args": "p_assessment_number text, p_student_account_id bigint, p_academic_year_id integer, p_assessment_type text, p_assessment_date date, p_due_date date, p_items jsonb",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_decide_refund",
    "args": "p_refund_request_id bigint, p_approve boolean, p_approved_amount numeric",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_hold_place",
    "args": "p_student_account_id bigint, p_hold_type text, p_reason text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_hold_release",
    "args": "p_hold_id bigint, p_reason text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_holds",
    "args": "p_student_account_id bigint",
    "returns": "TABLE(financial_hold_id bigint, hold_type text, hold_reason text, hold_status text, placed_at timestamp with time zone, released_at timestamp with time zone, release_reason text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_instalment_apply",
    "args": "p_assessment_id bigint, p_plan_id integer, p_first_due date",
    "returns": "integer",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_instalment_cancel",
    "args": "p_assessment_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_instalment_refresh",
    "args": "p_assessment_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_issue_receipt",
    "args": "p_payment_transaction_id bigint",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_late_fee_suggest",
    "args": "p_assessment_id bigint, p_rule_id bigint, p_as_of date",
    "returns": "numeric",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_open_account",
    "args": "p_student_number text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_payment_receipts",
    "args": "p_student_account_id bigint",
    "returns": "TABLE(payment_transaction_id bigint, transaction_number text, transaction_date timestamp with time zone, amount numeric, payment_status text, mode_name text, fee_receipt_id bigint, receipt_number text, receipt_status text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_penalty_assess",
    "args": "p_student_account_id bigint, p_fee_type_id bigint, p_amount numeric, p_reason text, p_academic_year_id integer, p_due_date date",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_penalty_waive",
    "args": "p_penalty_id bigint, p_amount numeric, p_reason text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_process_refund",
    "args": "p_refund_transaction_number text, p_refund_request_id bigint, p_refund_mode_id integer, p_amount numeric, p_bank_reference text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_receipt_get",
    "args": "p_receipt_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_record_payment",
    "args": "p_transaction_number text, p_student_account_id bigint, p_payment_mode_id integer, p_amount numeric, p_bank_reference text, p_payer_name text, p_remarks text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_request_refund",
    "args": "p_request_number text, p_student_account_id bigint, p_payment_transaction_id bigint, p_amount numeric, p_reason text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_structure_decide",
    "args": "p_id bigint, p_approve boolean, p_remarks text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_structure_delete",
    "args": "p_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_structure_get",
    "args": "p_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_structure_item_delete",
    "args": "p_structure_id bigint, p_item_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_structure_item_save",
    "args": "p_structure_id bigint, p_item_id bigint, p jsonb",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_structure_list",
    "args": "p_search text, p_status text, p_limit integer, p_offset integer",
    "returns": "TABLE(fee_structure_id bigint, structure_code text, structure_name text, institution_name text, programme_name text, year_code text, version_number integer, approval_status text, effective_from date, effective_to date, item_count bigint, total_amount numeric, total_count bigint)",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_structure_new_version",
    "args": "p_id bigint",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_structure_save",
    "args": "p_id bigint, p jsonb",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "fin_structure_submit",
    "args": "p_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Fees & Finance"
  },
  {
    "name": "global_search",
    "args": "p_q text, p_limit integer",
    "returns": "TABLE(kind text, id bigint, title text, subtitle text)",
    "security": "INVOKER",
    "anon": false,
    "group": "General & Lookups"
  },
  {
    "name": "grievance_act",
    "args": "p_grievance_id bigint, p_action_type text, p_notes text, p_new_status text, p_resolution text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Grievances"
  },
  {
    "name": "grievance_detail",
    "args": "p_grievance_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Grievances"
  },
  {
    "name": "grievance_list",
    "args": "p_search text, p_status text, p_priority text, p_limit integer, p_offset integer",
    "returns": "TABLE(grievance_id bigint, grievance_number text, student_number text, student_name text, category_name text, subject text, priority text, status text, submitted_at timestamp with time zone, total_count bigint)",
    "security": "DEFINER",
    "anon": false,
    "group": "Grievances"
  },
  {
    "name": "grievance_my",
    "args": "",
    "returns": "TABLE(grievance_id bigint, grievance_number text, category_name text, subject text, priority text, status text, submitted_at timestamp with time zone, resolved_at timestamp with time zone)",
    "security": "DEFINER",
    "anon": false,
    "group": "Grievances"
  },
  {
    "name": "grievance_student_respond",
    "args": "p_grievance_id bigint, p_response text, p_notes text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Grievances"
  },
  {
    "name": "grievance_submit",
    "args": "p_category_id integer, p_department_id integer, p_subject text, p_description text, p_priority text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Grievances"
  },
  {
    "name": "iam_assign_role",
    "args": "p_user_id bigint, p_role_id integer, p_scope_type text, p_scope_entity_id integer, p_reason text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "iam_can_provision",
    "args": "",
    "returns": "boolean",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "iam_link_auth_user",
    "args": "p_email text, p_student_number text, p_employee_number text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "iam_link_person",
    "args": "p_user_id bigint, p_student_number text, p_employee_number text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "iam_mfa_policy_gaps",
    "args": "",
    "returns": "TABLE(user_id bigint, username text, role_code text)",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "iam_mfa_policy_list",
    "args": "",
    "returns": "TABLE(role_code text, role_name text, required boolean)",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "iam_mfa_policy_set",
    "args": "p_role_code text, p_required boolean",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "iam_override_end",
    "args": "p_override_id bigint, p_reason text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "iam_override_list",
    "args": "p_user_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "iam_override_set",
    "args": "p_user_id bigint, p_permission_code text, p_effect text, p_scope_type text, p_scope_entity_id integer, p_justification text, p_valid_to timestamp with time zone",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "iam_permission_options",
    "args": "p_search text",
    "returns": "TABLE(permission_code text, permission_name text, is_sensitive boolean)",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "iam_revoke_role",
    "args": "p_assignment_id bigint, p_reason text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "iam_roles",
    "args": "",
    "returns": "TABLE(role_id integer, role_code text, role_name text, role_level text)",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "iam_set_account_status",
    "args": "p_user_id bigint, p_status text, p_reason text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "iam_user_detail",
    "args": "p_user_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "iam_user_list",
    "args": "p_search text, p_status text, p_limit integer, p_offset integer",
    "returns": "TABLE(user_id bigint, username text, email text, account_status text, last_login_at timestamp with time zone, roles text, linked_to text, total_count bigint)",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "institution_create",
    "args": "p jsonb",
    "returns": "integer",
    "security": "DEFINER",
    "anon": false,
    "group": "Institution & Property"
  },
  {
    "name": "institution_update",
    "args": "p_id integer, p jsonb",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Institution & Property"
  },
  {
    "name": "land_document_download_info",
    "args": "p_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Institution & Property"
  },
  {
    "name": "land_document_register",
    "args": "p_land_id bigint, p_storage_key text, p_file_name text, p_mime_type text, p_size bigint, p_checksum text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Institution & Property"
  },
  {
    "name": "login_audit_list",
    "args": "p_search text, p_success boolean, p_from timestamp with time zone, p_to timestamp with time zone, p_limit integer, p_offset integer",
    "returns": "TABLE(login_audit_id bigint, login_at timestamp with time zone, logout_at timestamp with time zone, username_attempted text, username text, was_successful boolean, failure_reason text, ip_address text, total_count bigint)",
    "security": "DEFINER",
    "anon": false,
    "group": "Audit"
  },
  {
    "name": "mentoring_assign",
    "args": "p_student_number text, p_employee_number text, p_start date",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Mentoring"
  },
  {
    "name": "mentoring_assignment_info",
    "args": "p_assignment_id bigint",
    "returns": "TABLE(mentor_assignment_id bigint, student_id bigint, student_number text, student_name text, employee_id bigint, mentor_name text, start_date date, end_date date, assignment_status text, is_mine boolean, can_assign boolean)",
    "security": "DEFINER",
    "anon": false,
    "group": "Mentoring"
  },
  {
    "name": "mentoring_assignments",
    "args": "p_search text, p_status text, p_limit integer, p_offset integer",
    "returns": "TABLE(mentor_assignment_id bigint, student_id bigint, student_number text, student_name text, employee_id bigint, mentor_name text, start_date date, end_date date, assignment_status text, session_count bigint, is_mine boolean, total_count bigint)",
    "security": "DEFINER",
    "anon": false,
    "group": "Mentoring"
  },
  {
    "name": "mentoring_end_assignment",
    "args": "p_assignment_id bigint, p_status text, p_end_date date",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Mentoring"
  },
  {
    "name": "mentoring_record_session",
    "args": "p_assignment_id bigint, p_date timestamp with time zone, p_observations text, p_action_plan text, p_follow_up date, p_status text, p_level text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Mentoring"
  },
  {
    "name": "mentoring_sessions",
    "args": "p_assignment_id bigint",
    "returns": "TABLE(counselling_session_id bigint, session_date timestamp with time zone, session_status text, confidentiality_level text, follow_up_date date, observations text, action_plan text, redacted boolean)",
    "security": "DEFINER",
    "anon": false,
    "group": "Mentoring"
  },
  {
    "name": "mentoring_update_session",
    "args": "p_session_id bigint, p_date timestamp with time zone, p_observations text, p_action_plan text, p_follow_up date, p_status text, p_level text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Mentoring"
  },
  {
    "name": "mfa_recovery_generate",
    "args": "",
    "returns": "text[]",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "mfa_recovery_status",
    "args": "",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "mfa_recovery_use",
    "args": "p_code text",
    "returns": "boolean",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "mfa_sync",
    "args": "",
    "returns": "boolean",
    "security": "DEFINER",
    "anon": false,
    "group": "IAM & MFA"
  },
  {
    "name": "my_context",
    "args": "",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Self-Service (Me)"
  },
  {
    "name": "my_dashboard",
    "args": "",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Self-Service (Me)"
  },
  {
    "name": "my_notification_count",
    "args": "",
    "returns": "integer",
    "security": "DEFINER",
    "anon": false,
    "group": "Self-Service (Me)"
  },
  {
    "name": "my_notifications",
    "args": "p_limit integer",
    "returns": "TABLE(notif_key text, kind text, title text, body text, href text, at timestamp with time zone)",
    "security": "DEFINER",
    "anon": false,
    "group": "Self-Service (Me)"
  },
  {
    "name": "my_profile",
    "args": "",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Self-Service (Me)"
  },
  {
    "name": "my_profile_update",
    "args": "p jsonb",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Self-Service (Me)"
  },
  {
    "name": "my_recent_logins",
    "args": "p_limit integer",
    "returns": "TABLE(login_at timestamp with time zone, logout_at timestamp with time zone, was_successful boolean, failure_reason text, ip_address text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Self-Service (Me)"
  },
  {
    "name": "my_results",
    "args": "",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Self-Service (Me)"
  },
  {
    "name": "notification_dismiss",
    "args": "p_key text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "General & Lookups"
  },
  {
    "name": "notification_dismiss_all",
    "args": "",
    "returns": "integer",
    "security": "DEFINER",
    "anon": false,
    "group": "General & Lookups"
  },
  {
    "name": "offering_generate_courses",
    "args": "p_programme_term_offering_id bigint",
    "returns": "integer",
    "security": "DEFINER",
    "anon": false,
    "group": "General & Lookups"
  },
  {
    "name": "record_sections",
    "args": "p_kind text",
    "returns": "TABLE(section text, label text)",
    "security": "INVOKER",
    "anon": false,
    "group": "General & Lookups"
  },
  {
    "name": "ref_delete",
    "args": "p_table text, p_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Reference Data"
  },
  {
    "name": "ref_list",
    "args": "",
    "returns": "TABLE(tbl text, label text, module_code text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Reference Data"
  },
  {
    "name": "ref_rows",
    "args": "p_table text",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Reference Data"
  },
  {
    "name": "ref_save",
    "args": "p_table text, p_id bigint, p jsonb",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Reference Data"
  },
  {
    "name": "ref_schema",
    "args": "p_table text",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Reference Data"
  },
  {
    "name": "registration_candidates",
    "args": "p_offering_id bigint, p_q text",
    "returns": "TABLE(enrolment_id bigint, student_id bigint, student_number text, display_name text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Registration"
  },
  {
    "name": "registration_roster",
    "args": "p_offering_id bigint",
    "returns": "TABLE(term_registration_id bigint, enrolment_id bigint, student_id bigint, student_number text, display_name text, roll_number text, class_section_id bigint, class_batch_id bigint, registration_date date, registration_status text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Registration"
  },
  {
    "name": "registration_term_info",
    "args": "p_term_registration_id bigint",
    "returns": "TABLE(term_registration_id bigint, enrolment_id bigint, student_id bigint, student_number text, display_name text, programme_term_offering_id bigint, class_section_id bigint, class_batch_id bigint, roll_number text, registration_date date, registration_status text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Registration"
  },
  {
    "name": "result_compute_term",
    "args": "p_term_registration_id bigint",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Results"
  },
  {
    "name": "result_course_sheet",
    "args": "p_course_offering_id bigint",
    "returns": "TABLE(course_registration_id bigint, student_id bigint, student_number text, display_name text, internal_marks numeric, external_marks numeric, total_marks numeric, grade_letter text, grade_point numeric, result_status text, attempt_number integer, published boolean)",
    "security": "DEFINER",
    "anon": false,
    "group": "Results"
  },
  {
    "name": "result_publish_term",
    "args": "p_term_registration_id bigint, p_publish boolean",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Results"
  },
  {
    "name": "result_record_course",
    "args": "p_course_registration_id bigint, p_internal numeric, p_external numeric, p_attempt integer, p_status text, p_remarks text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Results"
  },
  {
    "name": "result_term_sheet",
    "args": "p_offering_id bigint",
    "returns": "TABLE(term_registration_id bigint, student_id bigint, student_number text, display_name text, credits_registered numeric, credits_earned numeric, sgpa numeric, cgpa numeric, result_status text, published_at timestamp with time zone)",
    "security": "DEFINER",
    "anon": false,
    "group": "Results"
  },
  {
    "name": "schema_indexes",
    "args": "p_scope text",
    "returns": "TABLE(index_name text, table_name text, index_columns text[], is_unique boolean, is_primary boolean, definition text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Schema & Indexes"
  },
  {
    "name": "section_delete",
    "args": "p_kind text, p_parent_id bigint, p_section text, p_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "General & Lookups"
  },
  {
    "name": "section_lookup_options",
    "args": "p_table text",
    "returns": "TABLE(id bigint, label text)",
    "security": "DEFINER",
    "anon": false,
    "group": "General & Lookups"
  },
  {
    "name": "section_rows",
    "args": "p_kind text, p_parent_id bigint, p_section text",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "General & Lookups"
  },
  {
    "name": "section_save",
    "args": "p_kind text, p_parent_id bigint, p_section text, p_id bigint, p jsonb",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "General & Lookups"
  },
  {
    "name": "section_schema",
    "args": "p_kind text, p_section text",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "General & Lookups"
  },
  {
    "name": "staff_activity_delete",
    "args": "p_activity_id bigint, p_reason text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_activity_get",
    "args": "p_activity_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_activity_list",
    "args": "p_employee_id bigint, p_search text, p_approval text, p_group text, p_limit integer, p_offset integer",
    "returns": "TABLE(staff_activity_id bigint, employee_id bigint, employee_number text, staff_name text, type_name text, activity_group text, activity_title text, start_date date, verification_status text, approval_status text, evidence_count bigint, total_count bigint)",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_activity_report",
    "args": "p_year integer",
    "returns": "TABLE(activity_group text, approval_status text, records bigint, employees bigint)",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_activity_review",
    "args": "p_activity_id bigint, p_step text, p_decision text, p_remarks text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_activity_save",
    "args": "p_activity_id bigint, p_employee_id bigint, p jsonb, p_detail jsonb",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_activity_submit",
    "args": "p_activity_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_contributor_add",
    "args": "p_activity_id bigint, p_employee_id bigint, p_external_name text, p_external_email text, p_affiliation text, p_role_type_id integer, p_is_corresponding boolean, p_details text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_contributor_remove",
    "args": "p_contributor_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_detail_schema",
    "args": "p_activity_type_id integer",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_evidence_add",
    "args": "p_activity_id bigint, p_document_type_id integer, p_evidence_type_id integer, p_title text, p_issue_date date, p_issuing_authority text, p_certificate_number text, p_storage_key text, p_file_name text, p_mime text, p_size bigint, p_checksum text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_evidence_delete",
    "args": "p_evidence_id bigint, p_reason text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_evidence_download_info",
    "args": "p_evidence_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_evidence_replace",
    "args": "p_evidence_id bigint, p_reason text, p_storage_key text, p_file_name text, p_mime text, p_size bigint, p_checksum text",
    "returns": "integer",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_indexing_delete",
    "args": "p_activity_id bigint, p_agency_id integer",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_indexing_list",
    "args": "p_activity_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_indexing_save",
    "args": "p_activity_id bigint, p_agency_id integer, p_status text, p_year integer, p_url text, p_remarks text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_lookup_add",
    "args": "p_table text, p jsonb",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_lookup_options",
    "args": "p_table text",
    "returns": "TABLE(id bigint, label text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "staff_lookup_schema",
    "args": "p_table text",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Staff Profile & Research"
  },
  {
    "name": "student_activity_delete",
    "args": "p_activity_id bigint, p_reason text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_activity_evidence_add",
    "args": "p_activity_id bigint, p_document_type_id integer, p_evidence_type_id integer, p_title text, p_issue_date date, p_issuing_authority text, p_certificate_number text, p_storage_key text, p_file_name text, p_mime text, p_size bigint, p_checksum text",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_activity_evidence_delete",
    "args": "p_evidence_id bigint, p_reason text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_activity_evidence_download_info",
    "args": "p_evidence_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_activity_evidence_replace",
    "args": "p_evidence_id bigint, p_reason text, p_storage_key text, p_file_name text, p_mime text, p_size bigint, p_checksum text",
    "returns": "integer",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_activity_get",
    "args": "p_activity_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_activity_list",
    "args": "p_student_id bigint, p_search text, p_approval text, p_limit integer, p_offset integer",
    "returns": "TABLE(student_activity_id bigint, student_id bigint, student_number text, student_name text, type_name text, activity_title text, achievement_type text, start_date date, verification_status text, approval_status text, evidence_count bigint, total_count bigint)",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_activity_report",
    "args": "p_year integer",
    "returns": "TABLE(type_name text, approval_status text, activities bigint, winners bigint)",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_activity_review",
    "args": "p_activity_id bigint, p_step text, p_decision text, p_remarks text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_activity_save",
    "args": "p_activity_id bigint, p_student_id bigint, p jsonb",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_activity_submit",
    "args": "p_activity_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_activity_team_add",
    "args": "p_activity_id bigint, p_student_id bigint, p_external_name text, p_external_email text, p_role text, p_is_lead boolean",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_activity_team_remove",
    "args": "p_member_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_document_delete",
    "args": "p_id bigint",
    "returns": "text",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_document_download_info",
    "args": "p_id bigint",
    "returns": "jsonb",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_document_list",
    "args": "p_student_id bigint",
    "returns": "TABLE(student_document_id bigint, document_type text, requires_verification boolean, original_file_name text, mime_type text, file_size_bytes bigint, document_number text, issue_date date, expiry_date date, verification_status text, effective_status text, verified_at timestamp with time zone, remarks text, uploaded_at timestamp with time zone)",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_document_register",
    "args": "p_student_id bigint, p_document_type_id integer, p_storage_key text, p_file_name text, p_mime_type text, p_size bigint, p_checksum text, p_document_number text, p_issue_date date, p_expiry_date date",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_document_review",
    "args": "p_id bigint, p_decision text, p_remarks text",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "student_register",
    "args": "p_student jsonb, p_enrolment jsonb",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Student Records & Activities"
  },
  {
    "name": "svc_my_terms",
    "args": "",
    "returns": "TABLE(academic_term_id bigint, term_name text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Service Requests"
  },
  {
    "name": "svc_request_cancel",
    "args": "p_id bigint",
    "returns": "void",
    "security": "DEFINER",
    "anon": false,
    "group": "Service Requests"
  },
  {
    "name": "svc_request_create",
    "args": "p_kind text, p_term_id bigint, p_planned_date date, p_detail text, p_student_id bigint",
    "returns": "bigint",
    "security": "DEFINER",
    "anon": false,
    "group": "Service Requests"
  },
  {
    "name": "svc_request_decide",
    "args": "p_id bigint, p_action text, p_remarks text",
    "returns": "text",
    "security": "DEFINER",
    "anon": false,
    "group": "Service Requests"
  },
  {
    "name": "svc_request_list",
    "args": "p_kind text, p_status text",
    "returns": "TABLE(service_request_id bigint, request_number text, request_kind text, student_id bigint, student_number text, student_name text, term_name text, planned_date date, detail text, request_status text, decision_remarks text, reference_number text, created_at timestamp with time zone, can_decide boolean, can_cancel boolean, hold_blocked boolean)",
    "security": "DEFINER",
    "anon": false,
    "group": "Service Requests"
  },
  {
    "name": "teaching_populate_roster",
    "args": "p_cos_id bigint",
    "returns": "integer",
    "security": "DEFINER",
    "anon": false,
    "group": "General & Lookups"
  },
  {
    "name": "timetable_assignments",
    "args": "p_cos_id bigint",
    "returns": "TABLE(faculty_assignment_id bigint, employee_name text, assignment_role text, assignment_status text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Timetable"
  },
  {
    "name": "timetable_entries",
    "args": "p_pto bigint",
    "returns": "TABLE(timetable_session_id bigint, course_offering_section_id bigint, course_label text, section_code text, batch_code text, session_type text, instructor_name text, day_of_week integer, time_slot_id integer, slot_code text, start_time time without time zone, end_time time without time zone, room_id bigint, room_label text, effective_from date, effective_to date)",
    "security": "DEFINER",
    "anon": false,
    "group": "Timetable"
  },
  {
    "name": "timetable_generate_sessions",
    "args": "p_cos_id bigint, p_from date, p_to date",
    "returns": "integer",
    "security": "DEFINER",
    "anon": false,
    "group": "Timetable"
  },
  {
    "name": "timetable_offering_info",
    "args": "p_pto bigint",
    "returns": "TABLE(programme_term_offering_id bigint, term_name text, programme_name text, semester_name text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Timetable"
  },
  {
    "name": "timetable_offerings",
    "args": "p_term bigint, p_programme integer, p_limit integer, p_offset integer",
    "returns": "TABLE(programme_term_offering_id bigint, term_name text, programme_name text, semester_name text, section_count bigint, entry_count bigint, total_count bigint)",
    "security": "DEFINER",
    "anon": false,
    "group": "Timetable"
  },
  {
    "name": "timetable_rooms",
    "args": "",
    "returns": "TABLE(room_id bigint, campus_id integer, campus_name text, room_label text, room_type text, capacity integer, is_active boolean)",
    "security": "DEFINER",
    "anon": false,
    "group": "Timetable"
  },
  {
    "name": "timetable_sections",
    "args": "p_pto bigint",
    "returns": "TABLE(course_offering_section_id bigint, course_label text, section_code text, batch_code text, session_type text)",
    "security": "DEFINER",
    "anon": false,
    "group": "Timetable"
  },
  {
    "name": "timetable_slots",
    "args": "",
    "returns": "TABLE(time_slot_id integer, campus_id integer, campus_name text, slot_code text, start_time time without time zone, end_time time without time zone, is_break boolean, is_active boolean)",
    "security": "DEFINER",
    "anon": false,
    "group": "Timetable"
  }
];

export const RPC_GROUPS: string[] = ["Admin Table Editor","Admissions","Assessment","Attendance","Audit","Authentication","Certificates","Communication & Announcements","Dashboard Metrics","Employee & HR","Feedback","Fees & Finance","General & Lookups","Grievances","IAM & MFA","Institution & Property","Mentoring","Reference Data","Registration","Results","Schema & Indexes","Self-Service (Me)","Service Requests","Staff Profile & Research","Student Records & Activities","Timetable"];
