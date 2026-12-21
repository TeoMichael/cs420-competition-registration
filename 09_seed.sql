-- 09_seed.sql: sample data (run after 09_schema.sql)

USE competition_db;

-- organizer (4)
INSERT INTO organizer (organizer_id, name, phone) VALUES
('O01', 'IT Student Club',          '0901000001'),
('O02', 'Business Faculty Union',   '0901000002'),
('O03', 'Math Olympiad Team',       '0901000003'),
('O04', 'English Speaking Club',    '0901000004');

-- venue (4)
INSERT INTO venue (venue_id, name, seat_capacity) VALUES
('V01', 'Main Hall A',        200),
('V02', 'Computer Lab B1',     40),
('V03', 'Room C305',           30),
('V04', 'Seminar Room D2',     12);

-- student (22)
INSERT INTO student (student_id, name, email, dept_name) VALUES
('S01', 'Nguyen Van An',     'an.nguyen@uni.edu.vn',     'Computer Science'),
('S02', 'Tran Thi Binh',     'binh.tran@uni.edu.vn',     'Computer Science'),
('S03', 'Le Hoang Cuong',    'cuong.le@uni.edu.vn',      'Mathematics'),
('S04', 'Pham Minh Duc',     'duc.pham@uni.edu.vn',      'Computer Science'),
('S05', 'Hoang Thu Ha',      'ha.hoang@uni.edu.vn',      'Business'),
('S06', 'Vo Quoc Huy',       'huy.vo@uni.edu.vn',        'Electrical Engineering'),
('S07', 'Dang Thi Lan',      'lan.dang@uni.edu.vn',      'Business'),
('S08', 'Bui Van Long',      'long.bui@uni.edu.vn',      'Computer Science'),
('S09', 'Do Thanh Mai',      'mai.do@uni.edu.vn',        'Mathematics'),
('S10', 'Ngo Duc Nam',       'nam.ngo@uni.edu.vn',       'Electrical Engineering'),
('S11', 'Duong Thi Oanh',    'oanh.duong@uni.edu.vn',    'English'),
('S12', 'Ly Van Phuc',       'phuc.ly@uni.edu.vn',       'Business'),
('S13', 'Trinh Thi Quynh',   'quynh.trinh@uni.edu.vn',   'English'),
('S14', 'Mai Van Son',       'son.mai@uni.edu.vn',       'Business'),
('S15', 'Cao Thi Tam',       'tam.cao@uni.edu.vn',       'Mathematics'),
('S16', 'Ha Minh Tuan',      'tuan.ha@uni.edu.vn',       'Computer Science'),
('S17', 'Kieu Thi Uyen',     'uyen.kieu@uni.edu.vn',     'English'),
('S18', 'Lam Van Vinh',      'vinh.lam@uni.edu.vn',      'Business'),
('S19', 'Phan Thi Xuan',     'xuan.phan@uni.edu.vn',     'English'),
('S20', 'Truong Van Yen',    'yen.truong@uni.edu.vn',    'Mathematics'),
('S21', 'Vu Thi Hanh',       'hanh.vu@uni.edu.vn',       'Electrical Engineering'),
('S22', 'Chu Van Khoa',      'khoa.chu@uni.edu.vn',      'Computer Science');

-- event (10)
INSERT INTO event (event_id, title, start_time, end_time, capacity, division, organizer_id, venue_id) VALUES
('E01', 'Freshman Coding Quiz',             '2026-09-10 08:00:00', '2026-09-10 10:00:00',  30, 'novice',   'O01', 'V02'),
('E02', 'Open Algorithm Contest',           '2026-09-17 13:00:00', '2026-09-17 17:00:00',  40, 'open',     'O01', 'V02'),
('E03', 'Business Case Challenge',          '2026-09-20 08:00:00', '2026-09-20 12:00:00', 100, 'open',     'O02', 'V01'),
('E04', 'Math Quiz for Beginners',          '2026-09-24 09:00:00', '2026-09-24 11:00:00',  30, 'novice',   'O03', 'V03'),
('E05', 'Advanced Data Structures Contest', '2026-10-01 13:00:00', '2026-10-01 17:00:00',  10, 'advanced', 'O01', 'V04'),
('E06', 'English Debate Mini Cup',          '2026-10-05 14:00:00', '2026-10-05 16:00:00',   3, 'open',     'O04', 'V04'),
('E07', 'Advanced Calculus Challenge',      '2026-10-08 08:00:00', '2026-10-08 11:00:00',  20, 'advanced', 'O03', 'V03'),
('E08', 'Startup Pitch Case',               '2026-10-15 13:00:00', '2026-10-15 17:00:00', 150, 'open',     'O02', 'V01'),
('E09', 'Spelling Bee for Beginners',       '2026-10-20 09:00:00', '2026-10-20 11:00:00',  25, 'novice',   'O04', 'V03'),
('E10', 'Advanced Marketing Case',          '2026-11-02 08:00:00', '2026-11-02 12:00:00', 120, 'advanced', 'O02', 'V01');

-- registration (46: 38 registered, 8 cancelled)
INSERT INTO registration (student_id, event_id, reg_time, status) VALUES
('S01', 'E01', '2026-08-20 09:00:00', 'registered'),
('S02', 'E01', '2026-08-20 09:15:00', 'registered'),
('S03', 'E01', '2026-08-21 10:00:00', 'registered'),
('S04', 'E01', '2026-08-21 10:30:00', 'registered'),
('S05', 'E01', '2026-08-22 08:00:00', 'registered'),
('S06', 'E01', '2026-08-22 14:00:00', 'registered'),
('S07', 'E01', '2026-08-23 09:00:00', 'cancelled'),
('S16', 'E01', '2026-08-25 16:00:00', 'registered'),
('S01', 'E02', '2026-08-28 09:00:00', 'registered'),
('S02', 'E02', '2026-08-28 09:30:00', 'registered'),
('S08', 'E02', '2026-08-29 10:00:00', 'registered'),
('S09', 'E02', '2026-08-30 11:00:00', 'registered'),
('S10', 'E02', '2026-09-01 15:00:00', 'registered'),
('S11', 'E02', '2026-09-02 08:00:00', 'cancelled'),
('S01', 'E03', '2026-09-01 09:00:00', 'registered'),
('S02', 'E03', '2026-09-01 09:10:00', 'cancelled'),
('S03', 'E03', '2026-09-02 10:00:00', 'registered'),
('S05', 'E03', '2026-09-02 13:00:00', 'registered'),
('S12', 'E03', '2026-09-03 08:30:00', 'registered'),
('S13', 'E03', '2026-09-04 09:45:00', 'registered'),
('S14', 'E03', '2026-09-05 14:20:00', 'registered'),
('S01', 'E04', '2026-09-10 09:00:00', 'registered'),
('S04', 'E04', '2026-09-10 10:00:00', 'registered'),
('S06', 'E04', '2026-09-11 11:00:00', 'registered'),
('S15', 'E04', '2026-09-12 08:00:00', 'registered'),
('S16', 'E04', '2026-09-12 09:00:00', 'cancelled'),
('S02', 'E06', '2026-09-15 09:00:00', 'registered'),
('S17', 'E06', '2026-09-15 10:00:00', 'registered'),
('S19', 'E06', '2026-09-16 08:00:00', 'cancelled'),
('S18', 'E06', '2026-09-18 15:00:00', 'registered'),
('S03', 'E07', '2026-09-20 09:00:00', 'cancelled'),
('S08', 'E07', '2026-09-21 10:00:00', 'cancelled'),
('S01', 'E08', '2026-09-25 09:00:00', 'registered'),
('S09', 'E08', '2026-09-25 10:00:00', 'registered'),
('S12', 'E08', '2026-09-26 11:00:00', 'registered'),
('S14', 'E08', '2026-09-27 08:00:00', 'registered'),
('S15', 'E08', '2026-09-28 09:00:00', 'cancelled'),
('S17', 'E08', '2026-09-29 14:00:00', 'registered'),
('S18', 'E08', '2026-09-30 15:00:00', 'registered'),
('S03', 'E09', '2026-10-01 09:00:00', 'registered'),
('S05', 'E09', '2026-10-01 10:00:00', 'registered'),
('S10', 'E09', '2026-10-02 08:00:00', 'registered'),
('S13', 'E09', '2026-10-02 09:30:00', 'registered'),
('S15', 'E09', '2026-10-03 11:00:00', 'registered'),
('S16', 'E09', '2026-10-04 13:00:00', 'registered'),
('S19', 'E09', '2026-10-05 16:00:00', 'registered');
