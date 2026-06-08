-- Seed: Journey Timeline
INSERT INTO journey (year, title, description)
VALUES
  (2023, 'Started BSCS', 'Began Bachelor of Science in Computer Science, building a strong foundation in programming fundamentals, data structures, and algorithms.'),
  (2024, 'Focused on Software Development', 'Deep dive into programming languages, software design patterns, and database management. Built first academic software projects.'),
  (2025, 'Built Real Projects', 'Developed the Payroll Management System, Student Tuition Fee System, and started the Flutter-based Task Management System using Supabase.'),
  (2026, 'Internship & Professional Growth', 'Pursuing internship opportunities and professional development, applying academic knowledge to real-world software engineering challenges.')
ON CONFLICT DO NOTHING;
