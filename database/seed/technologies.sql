-- Seed: Technologies
INSERT INTO technologies (name, category)
VALUES
  ('Java',              'Programming'),
  ('Python',            'Programming'),
  ('C++',               'Programming'),
  ('C#',                'Programming'),
  ('HTML',              'Programming'),
  ('CSS',               'Programming'),
  ('Flutter',           'Programming'),
  ('MySQL',             'Backend'),
  ('Supabase',          'Backend'),
  ('Laragon',           'Backend'),
  ('Git',               'Tools'),
  ('GitHub',            'Tools'),
  ('VS Code',           'Tools'),
  ('Microsoft Word',    'Tools'),
  ('Microsoft Excel',   'Tools'),
  ('Microsoft PowerPoint', 'Tools'),
  ('Microsoft Access',  'Tools'),
  ('Team Collaboration','Soft Skills'),
  ('Communication',     'Soft Skills'),
  ('Adaptability',      'Soft Skills'),
  ('Problem Solving',   'Soft Skills'),
  ('Debugging',         'Soft Skills')
ON CONFLICT DO NOTHING;
