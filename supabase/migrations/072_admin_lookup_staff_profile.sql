-- =============================================================================================
-- 072 - the staff-profile lookups the Manage panel was missing
-- =============================================================================================
-- `admin_table_schema` names a foreign key's target table as `ref_table`, and the Manage
-- panel asks `admin_lookup_options(ref_table)` for the dropdown.  Five targets used by the
-- staff-profile link tables had no entry in `sims_private.admin_lookup_def`, so the call
-- raised "Unknown lookup table" (HTTP 400) on every staff-profile screen and the dropdowns
-- of these columns stayed empty:
--
--     conference_activity   <- conference_activity_indexing
--     evidence_document     <- evidence_document_tag
--     evidence_tag          <- evidence_document_tag
--     indexing_agency       <- conference_activity_indexing, journal_publication_indexing
--     journal_publication   <- journal_publication_indexing
--
-- The function is redefined exactly as migration 068 left it, plus those five rows.
-- `admin_lookup_options` is SECURITY INVOKER, so the rows a caller sees are still decided
-- by each table's own row level policies.
-- =============================================================================================

DROP FUNCTION IF EXISTS sims_private.admin_lookup_def(text);
CREATE FUNCTION sims_private.admin_lookup_def(p_table text)
RETURNS TABLE(
    tbl text,
    pk_col text,
    label_sql text
)
LANGUAGE sql
IMMUTABLE
SECURITY DEFINER
SET search_path TO 'public', 'pg_temp'
AS $function$
    SELECT v.tbl, v.pk_col, v.label_sql
      FROM (VALUES
                ('academic_term', 'academic_term_id', 'term_name'),
                ('academic_year', 'academic_year_id', 'year_code'),
                ('activity_type', 'activity_type_id', 'activity_type_name'),
                ('admission_category', 'admission_category_id', 'category_name'),
                ('awarding_body', 'awarding_body_id', 'awarding_body_name'),
                ('awarding_body_type', 'awarding_body_type_id', 'type_name'),
                ('blood_group', 'blood_group_id', 'blood_group_code'),
                ('building', 'building_id', 'building_name'),
                ('calendar', 'calendar_id', 'title'),
                ('campus', 'campus_id', 'campus_name'),
                ('caste', 'caste_id', 'caste_name'),
                ('certificate_type', 'certificate_type_id', 'certificate_code'),
                ('class_section', 'class_section_id', 'section_code'),
                ('conference_activity', 'staff_activity_id', 'COALESCE(paper_title, presentation_title, ''Conference activity '' || staff_activity_id)'),
                ('country', 'country_id', 'country_name'),
                ('course_catalog', 'course_id', 'course_title'),
                ('course_category', 'course_category_id', 'category_name'),
                ('course_offering', 'course_offering_id', 'offering_code'),
                ('course_offering_section', 'course_offering_section_id', '(SELECT co.offering_code || '' / '' || COALESCE(cs.section_code, ''-'') FROM public.course_offering co LEFT JOIN public.class_section cs ON cs.class_section_id = t.class_section_id WHERE co.course_offering_id = t.course_offering_id)'),
                ('curriculum_course', 'curriculum_course_id', '(SELECT c.course_code || '' - '' || c.course_title FROM public.course_catalog c WHERE c.course_id = t.course_id)'),
                ('curriculum_scheme', 'curriculum_scheme_id', 'scheme_name'),
                ('department', 'department_id', 'department_name'),
                ('designation', 'designation_id', 'description'),
                ('document_type', 'document_type_id', 'document_code'),
                ('education_institution', 'education_institution_id', 'institution_name'),
                ('education_institution_type', 'education_institution_type_id', 'type_name'),
                ('employee', 'employee_id', 'display_name'),
                ('employee_document', 'employee_document_id', 'document_title'),
                ('employee_document_category', 'employee_document_category_id', 'category_name'),
                ('employment_source', 'employment_source_id', 'description'),
                ('event_mode', 'event_mode_id', 'mode_code'),
                ('evidence_document', 'evidence_document_id', 'document_title'),
                ('evidence_tag', 'evidence_tag_id', 'tag_name'),
                ('evidence_type', 'evidence_type_id', 'evidence_type_name'),
                ('external_agency', 'external_agency_id', 'agency_code'),
                ('external_organization', 'organization_id', 'organization_name'),
                ('facility_type', 'facility_type_id', 'facility_name'),
                ('faculty_course_assignment', 'faculty_assignment_id', '(SELECT e.display_name || '' - '' || COALESCE(t.assignment_role, ''-'') FROM public.employee e WHERE e.employee_id = t.employee_id)'),
                ('feedback_question', 'feedback_question_id', 'question_text'),
                ('feedback_question_category', 'feedback_category_id', 'category_name'),
                ('feedback_questionnaire', 'questionnaire_id', 'questionnaire_name'),
                ('file_object', 'file_object_id', 'original_file_name'),
                ('floor', 'floor_id', '(SELECT b.building_name || '' - '' || COALESCE(t.floor_name, ''Floor '' || t.floor_number) FROM public.building b WHERE b.building_id = t.building_id)'),
                ('funded_research_project', 'staff_activity_id', 'project_title'),
                ('funding_type', 'funding_type_id', 'description'),
                ('gender', 'gender_id', 'gender_name'),
                ('grade_scale', 'grade_scale_id', 'scale_name'),
                ('holiday', 'holiday_id', 'holiday_name'),
                ('indexing_agency', 'indexing_agency_id', 'agency_name'),
                ('institution', 'institution_id', 'institution_code'),
                ('journal', 'journal_id', 'journal_name'),
                ('journal_publication', 'staff_activity_id', 'paper_title'),
                ('journal_type', 'journal_type_id', 'description'),
                ('land', 'land_id', 'land_name'),
                ('metric_type', 'metric_type_id', 'description'),
                ('organizer', 'organizer_id', '(SELECT o.organization_name FROM public.external_organization o WHERE o.organization_id = t.organization_id)'),
                ('participation_level', 'participation_level_id', 'level_code'),
                ('previous_organization', 'previous_organization_id', 'organization_name'),
                ('previous_organization_type', 'previous_organization_type_id', 'type_name'),
                ('programme', 'programme_id', 'programme_name'),
                ('programme_term_offering', 'programme_term_offering_id', '(SELECT p.programme_name || '' - '' || a.term_name FROM public.programme p JOIN public.academic_term a ON a.academic_term_id = t.academic_term_id WHERE p.programme_id = t.programme_id)'),
                ('publisher', 'publisher_id', '(SELECT o.organization_name FROM public.external_organization o WHERE o.organization_id = t.organization_id)'),
                ('qualification_level', 'qualification_level_id', 'description'),
                ('religion', 'religion_id', 'religion_name'),
                ('role', 'role_id', 'role_name'),
                ('room', 'room_id', 'room_name'),
                ('semester', 'semester_id', 'semester_name'),
                ('social_category', 'social_category_id', 'category_name'),
                ('staff_category', 'staff_category_id', 'category_name'),
                ('staff_professional_contribution', 'staff_activity_id', 'title_topic'),
                ('staff_type', 'staff_type_id', 'description'),
                ('state', 'state_id', 'state_code'),
                ('student', 'student_id', 'display_name'),
                ('student_activity_type', 'student_activity_type_id', 'description'),
                ('student_programme_enrolment', 'enrolment_id', '(SELECT s.display_name FROM public.student s WHERE s.student_id = t.student_id)'),
                ('student_term_registration', 'term_registration_id', '(SELECT COALESCE(t.roll_number, ''-'') || '' - '' || s.display_name FROM public.student_programme_enrolment e JOIN public.student s ON s.student_id = e.student_id WHERE e.enrolment_id = t.enrolment_id)'),
                ('study_mode', 'study_mode_id', 'mode_code'),
                ('sub_caste', 'sub_caste_id', 'sub_caste_name'),
                ('time_slot', 'time_slot_id', 'slot_code'),
                ('timetable_session', 'timetable_session_id', '(SELECT ts.slot_code || '' / day '' || t.day_of_week || '' / '' || COALESCE(r.room_name, ''-'') FROM public.time_slot ts LEFT JOIN public.room r ON r.room_id = t.room_id WHERE ts.time_slot_id = t.time_slot_id)')
      ) AS v(tbl, pk_col, label_sql)
     WHERE p_table IS NULL OR v.tbl = p_table
$function$;

GRANT EXECUTE ON FUNCTION sims_private.admin_lookup_def(text) TO authenticated;
