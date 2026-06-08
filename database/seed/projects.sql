-- Seed: Projects
INSERT INTO projects (title, slug, description, github_url, featured)
VALUES
  (
    'Payroll Management System',
    'payroll-management-system',
    'A desktop application for managing employee records, payroll computation, attendance tracking, and database integration. Built to automate salary workflows for small-to-medium organizations.',
    NULL,
    true
  ),
  (
    'Student Tuition Fee System',
    'student-tuition-fee-system',
    'A student billing platform featuring student records management, fee calculation, payment tracking, and report generation for academic institutions.',
    NULL,
    true
  ),
  (
    'Task Management System',
    'task-management-system',
    'A mobile productivity app for task organization, habit tracking, scheduling, and a personal productivity dashboard. Built with Flutter and Supabase.',
    NULL,
    true
  )
ON CONFLICT (slug) DO NOTHING;
