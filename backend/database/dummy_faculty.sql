-- 50 Dummy Faculty Records
-- Schools: SOICT, SOM, SOE, SOLGJ, SOHSS, SOVSAS
-- Departments match frontend SCHOOL_DEPT mapping exactly
-- Designations: Professor, Associate Professor, Assistant Professor, Lecturer, Lab Instructor
-- Import via phpMyAdmin: select exam_manager DB → Import → choose this file

USE exam_manager;

INSERT INTO faculty (name, school, department, designation, email, phone, status, is_available, total_duties) VALUES

-- ══════════════════════════════════════════════
-- SOICT | Computer Science (15 faculty)
-- ══════════════════════════════════════════════
('Dr. Ramesh Kumar',       'SOICT', 'Computer Science',       'Professor',             'ramesh.kumar@gbu.ac.in',       '9876543201', 'available', 1, 0),
('Dr. Sunita Agarwal',     'SOICT', 'Computer Science',       'Professor',             'sunita.agarwal@gbu.ac.in',     '9876543202', 'available', 1, 0),
('Dr. Vikash Pandey',      'SOICT', 'Computer Science',       'Associate Professor',   'vikash.pandey@gbu.ac.in',      '9876543203', 'available', 1, 0),
('Dr. Priya Mishra',       'SOICT', 'Computer Science',       'Associate Professor',   'priya.mishra@gbu.ac.in',       '9876543204', 'available', 1, 0),
('Dr. Ankit Sharma',       'SOICT', 'Computer Science',       'Assistant Professor',   'ankit.sharma@gbu.ac.in',       '9876543205', 'available', 1, 0),
('Dr. Neha Singh',         'SOICT', 'Computer Science',       'Assistant Professor',   'neha.singh@gbu.ac.in',         '9876543206', 'available', 1, 0),
('Dr. Rohit Gupta',        'SOICT', 'Computer Science',       'Assistant Professor',   'rohit.gupta@gbu.ac.in',        '9876543207', 'available', 1, 0),
('Mr. Saurabh Verma',      'SOICT', 'Computer Science',       'Assistant Professor',   'saurabh.verma@gbu.ac.in',      '9876543208', 'available', 1, 0),
('Ms. Kavita Yadav',       'SOICT', 'Computer Science',       'Assistant Professor',   'kavita.yadav@gbu.ac.in',       '9876543209', 'available', 1, 0),
('Mr. Deepak Saxena',      'SOICT', 'Computer Science',       'Lecturer',              'deepak.saxena@gbu.ac.in',      '9876543210', 'available', 1, 0),
('Ms. Ritu Tiwari',        'SOICT', 'Computer Science',       'Lecturer',              'ritu.tiwari@gbu.ac.in',        '9876543211', 'available', 1, 0),
('Mr. Mohit Dubey',        'SOICT', 'Computer Science',       'Lecturer',              'mohit.dubey@gbu.ac.in',        '9876543212', 'available', 1, 0),
('Mr. Rajesh Pillai',      'SOICT', 'Computer Science',       'Lab Instructor',        'rajesh.pillai@gbu.ac.in',      '9876543213', 'available', 1, 0),
('Ms. Pooja Rawat',        'SOICT', 'Computer Science',       'Lab Instructor',        'pooja.rawat@gbu.ac.in',        '9876543214', 'available', 1, 0),
('Mr. Vishal Rana',        'SOICT', 'Computer Science',       'Lab Instructor',        'vishal.rana@gbu.ac.in',        '9876543215', 'on_leave',  0, 0),

-- ══════════════════════════════════════════════
-- SOICT | Information Technology (5 faculty)
-- ══════════════════════════════════════════════
('Dr. Anita Sharma',       'SOICT', 'Information Technology', 'Professor',             'anita.sharma@gbu.ac.in',       '9876543216', 'available', 1, 0),
('Dr. Suresh Nair',        'SOICT', 'Information Technology', 'Associate Professor',   'suresh.nair@gbu.ac.in',        '9876543217', 'available', 1, 0),
('Ms. Gauri Mehta',        'SOICT', 'Information Technology', 'Assistant Professor',   'gauri.mehta@gbu.ac.in',        '9876543218', 'available', 1, 0),
('Mr. Karan Bajaj',        'SOICT', 'Information Technology', 'Lecturer',              'karan.bajaj@gbu.ac.in',        '9876543219', 'available', 1, 0),
('Ms. Nidhi Chauhan',      'SOICT', 'Information Technology', 'Lab Instructor',        'nidhi.chauhan@gbu.ac.in',      '9876543220', 'available', 1, 0),

-- ══════════════════════════════════════════════
-- SOICT | Electronics (4 faculty)
-- ══════════════════════════════════════════════
('Dr. Prakash Joshi',      'SOICT', 'Electronics',            'Professor',             'prakash.joshi@gbu.ac.in',      '9876543221', 'available', 1, 0),
('Dr. Meenakshi Garg',     'SOICT', 'Electronics',            'Associate Professor',   'meenakshi.garg@gbu.ac.in',     '9876543222', 'available', 1, 0),
('Mr. Ashish Tripathi',    'SOICT', 'Electronics',            'Assistant Professor',   'ashish.tripathi@gbu.ac.in',    '9876543223', 'available', 1, 0),
('Ms. Swati Srivastava',   'SOICT', 'Electronics',            'Lab Instructor',        'swati.srivastava@gbu.ac.in',   '9876543224', 'available', 1, 0),

-- ══════════════════════════════════════════════
-- SOM | Management (5 faculty)
-- ══════════════════════════════════════════════
('Prof. Ashok Kapoor',     'SOM',   'Management',             'Professor',             'ashok.kapoor@gbu.ac.in',       '9876543225', 'available', 1, 0),
('Dr. Shalini Patel',      'SOM',   'Management',             'Associate Professor',   'shalini.patel@gbu.ac.in',      '9876543226', 'available', 1, 0),
('Dr. Vivek Yadav',        'SOM',   'Management',             'Assistant Professor',   'vivek.yadav@gbu.ac.in',        '9876543227', 'available', 1, 0),
('Ms. Rekha Mishra',       'SOM',   'Management',             'Assistant Professor',   'rekha.mishra@gbu.ac.in',       '9876543228', 'available', 1, 0),
('Mr. Tarun Kumar',        'SOM',   'Management',             'Lecturer',              'tarun.kumar@gbu.ac.in',        '9876543229', 'available', 1, 0),

-- ══════════════════════════════════════════════
-- SOM | Business Administration (4 faculty)
-- ══════════════════════════════════════════════
('Dr. Vandana Rawat',      'SOM',   'Business Administration','Professor',             'vandana.rawat@gbu.ac.in',      '9876543230', 'available', 1, 0),
('Dr. Manish Dubey',       'SOM',   'Business Administration','Associate Professor',   'manish.dubey@gbu.ac.in',       '9876543231', 'available', 1, 0),
('Ms. Shruti Pillai',      'SOM',   'Business Administration','Assistant Professor',   'shruti.pillai@gbu.ac.in',      '9876543232', 'available', 1, 0),
('Mr. Nitin Sharma',       'SOM',   'Business Administration','Lecturer',              'nitin.sharma@gbu.ac.in',       '9876543233', 'on_leave',  0, 0),

-- ══════════════════════════════════════════════
-- SOE | Mechanical Engineering (4 faculty)
-- ══════════════════════════════════════════════
('Dr. Ramakant Verma',     'SOE',   'Mechanical Engineering', 'Professor',             'ramakant.verma@gbu.ac.in',     '9876543234', 'available', 1, 0),
('Dr. Sunanda Singh',      'SOE',   'Mechanical Engineering', 'Associate Professor',   'sunanda.singh@gbu.ac.in',      '9876543235', 'available', 1, 0),
('Mr. Arun Gupta',         'SOE',   'Mechanical Engineering', 'Assistant Professor',   'arun.gupta@gbu.ac.in',         '9876543236', 'available', 1, 0),
('Ms. Priti Saxena',       'SOE',   'Mechanical Engineering', 'Lab Instructor',        'priti.saxena@gbu.ac.in',       '9876543237', 'available', 1, 0),

-- ══════════════════════════════════════════════
-- SOE | Civil Engineering (3 faculty)
-- ══════════════════════════════════════════════
('Dr. Harish Tiwari',      'SOE',   'Civil Engineering',      'Professor',             'harish.tiwari@gbu.ac.in',      '9876543238', 'available', 1, 0),
('Dr. Kaveri Pandey',      'SOE',   'Civil Engineering',      'Associate Professor',   'kaveri.pandey@gbu.ac.in',      '9876543239', 'available', 1, 0),
('Mr. Santosh Agarwal',    'SOE',   'Civil Engineering',      'Assistant Professor',   'santosh.agarwal@gbu.ac.in',    '9876543240', 'available', 1, 0),

-- ══════════════════════════════════════════════
-- SOE | Chemical Engineering (3 faculty)
-- ══════════════════════════════════════════════
('Dr. Pushpa Chauhan',     'SOE',   'Chemical Engineering',   'Professor',             'pushpa.chauhan@gbu.ac.in',     '9876543241', 'available', 1, 0),
('Dr. Devika Rana',        'SOE',   'Chemical Engineering',   'Associate Professor',   'devika.rana@gbu.ac.in',        '9876543242', 'available', 1, 0),
('Mr. Gaurav Nair',        'SOE',   'Chemical Engineering',   'Assistant Professor',   'gaurav.nair@gbu.ac.in',        '9876543243', 'available', 1, 0),

-- ══════════════════════════════════════════════
-- SOLGJ | Law (3 faculty)
-- ══════════════════════════════════════════════
('Dr. Deepa Iyer',         'SOLGJ', 'Law',                    'Professor',             'deepa.iyer@gbu.ac.in',         '9876543244', 'available', 1, 0),
('Dr. Sunil Mehta',        'SOLGJ', 'Law',                    'Associate Professor',   'sunil.mehta@gbu.ac.in',        '9876543245', 'available', 1, 0),
('Ms. Archana Bajaj',      'SOLGJ', 'Law',                    'Assistant Professor',   'archana.bajaj@gbu.ac.in',      '9876543246', 'available', 1, 0),

-- ══════════════════════════════════════════════
-- SOHSS | Humanities (2 faculty)
-- ══════════════════════════════════════════════
('Dr. Lalita Garg',        'SOHSS', 'Humanities',             'Professor',             'lalita.garg@gbu.ac.in',        '9876543247', 'available', 1, 0),
('Mr. Pankaj Tripathi',    'SOHSS', 'Humanities',             'Assistant Professor',   'pankaj.tripathi@gbu.ac.in',    '9876543248', 'available', 1, 0),

-- ══════════════════════════════════════════════
-- SOHSS | Social Sciences (1 faculty)
-- ══════════════════════════════════════════════
('Dr. Amita Srivastava',   'SOHSS', 'Social Sciences',        'Associate Professor',   'amita.srivastava@gbu.ac.in',   '9876543249', 'available', 1, 0),

-- ══════════════════════════════════════════════
-- SOVSAS | Visual Arts (1 faculty)
-- ══════════════════════════════════════════════
('Dr. Ranjit Shukla',      'SOVSAS','Visual Arts',            'Associate Professor',   'ranjit.shukla@gbu.ac.in',      '9876543250', 'available', 1, 0);
