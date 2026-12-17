-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 17, 2026 at 03:24 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ddcet_portal`
--

-- --------------------------------------------------------

--
-- Table structure for table `chapters`
--

CREATE TABLE `chapters` (
  `id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chapters`
--

INSERT INTO `chapters` (`id`, `subject_id`, `name`) VALUES
(1, 2, 'Units and Measurement'),
(2, 2, 'Classical Mechanics'),
(3, 2, 'Electric Current'),
(4, 2, 'Heat and Thermometry'),
(5, 2, 'Wave Motion Optics Acoustics'),
(6, 3, 'Chemical Reactions'),
(7, 3, 'Acids Bases Salts'),
(8, 3, 'Metals Non Metals'),
(9, 4, 'Computer Basics'),
(10, 4, 'Internet HTML'),
(11, 4, 'MS Office'),
(12, 5, 'Ecosystem'),
(13, 5, 'Pollution'),
(14, 5, 'Climate Change'),
(15, 5, 'Renewable Energy'),
(16, 1, 'Matrices Determinants'),
(17, 1, 'Trigonometry'),
(18, 1, 'Vectors'),
(19, 1, 'Coordinate Geometry'),
(20, 1, 'Functions Limits'),
(21, 1, 'Differentiation'),
(22, 1, 'Integration'),
(23, 1, 'Logarithm'),
(24, 1, 'Statistics'),
(25, 6, 'Reading Comprehension'),
(26, 6, 'Communication Theory'),
(27, 6, 'Business Writing'),
(28, 6, 'Grammar'),
(29, 6, 'Word Sentence Correction');

-- --------------------------------------------------------

--
-- Table structure for table `faculty_profiles`
--

CREATE TABLE `faculty_profiles` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `faculty_type` enum('institutional','tuition') NOT NULL,
  `contact_number` varchar(15) DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `qualification` varchar(100) DEFAULT NULL,
  `area_of_expertise` varchar(255) DEFAULT NULL,
  `years_of_experience` int(11) DEFAULT NULL,
  `institute_name` varchar(150) DEFAULT NULL,
  `designation` varchar(100) DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `practice_sessions`
--

CREATE TABLE `practice_sessions` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `test_type` enum('topic_wise','chapter_wise','subject_wise','full_mock') DEFAULT NULL,
  `selected_subject_ids` varchar(100) DEFAULT NULL,
  `selected_chapter_ids` varchar(100) DEFAULT NULL,
  `total_questions` int(11) DEFAULT 0,
  `correct_count` int(11) DEFAULT 0,
  `wrong_count` int(11) DEFAULT 0,
  `skipped_count` int(11) DEFAULT 0,
  `time_limit_minutes` int(11) DEFAULT 60,
  `time_taken_minutes` decimal(6,2) DEFAULT 0.00,
  `current_difficulty` enum('easy','moderate','hard','advanced','tricky') DEFAULT 'easy',
  `current_streak` int(11) DEFAULT 0,
  `session_score` decimal(6,2) DEFAULT 0.00,
  `status` enum('active','completed','abandoned') DEFAULT 'active',
  `session_start` datetime DEFAULT current_timestamp(),
  `session_end` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `practice_sessions`
--

INSERT INTO `practice_sessions` (`id`, `student_id`, `test_type`, `selected_subject_ids`, `selected_chapter_ids`, `total_questions`, `correct_count`, `wrong_count`, `skipped_count`, `time_limit_minutes`, `time_taken_minutes`, `current_difficulty`, `current_streak`, `session_score`, `status`, `session_start`, `session_end`) VALUES
(4, 1, 'subject_wise', '4', NULL, 0, 0, 0, 0, 60, 0.00, 'easy', 0, 0.00, 'active', '2026-02-20 16:22:58', NULL),
(5, 1, 'subject_wise', '5', NULL, 0, 0, 0, 0, 60, 0.00, 'easy', 0, 0.00, 'active', '2026-02-20 16:23:26', NULL),
(6, 1, 'full_mock', '5', NULL, 0, 0, 0, 0, 60, 0.00, 'easy', 0, 0.00, 'active', '2026-02-20 16:23:34', NULL),
(7, 1, 'full_mock', '5', NULL, 0, 0, 0, 0, 60, 0.00, 'easy', 0, 0.00, 'active', '2026-02-20 16:26:51', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `questions`
--

CREATE TABLE `questions` (
  `id` int(11) NOT NULL,
  `subject_id` int(11) DEFAULT NULL,
  `chapter_id` int(11) DEFAULT NULL,
  `topic_id` int(11) DEFAULT NULL,
  `question_text` text NOT NULL,
  `option_a` varchar(255) DEFAULT NULL,
  `option_b` varchar(255) DEFAULT NULL,
  `option_c` varchar(255) DEFAULT NULL,
  `option_d` varchar(255) DEFAULT NULL,
  `correct_answer` enum('A','B','C','D') DEFAULT NULL,
  `difficulty` enum('easy','moderate','hard','advanced','tricky') DEFAULT NULL,
  `marks` int(11) DEFAULT 2,
  `explanation` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `questions`
--

INSERT INTO `questions` (`id`, `subject_id`, `chapter_id`, `topic_id`, `question_text`, `option_a`, `option_b`, `option_c`, `option_d`, `correct_answer`, `difficulty`, `marks`, `explanation`) VALUES
(1, 2, 1, 1, 'SI unit of length is:', 'meter', 'centimeter', 'kilometer', 'foot', 'A', 'easy', 2, 'Meter (m) is the SI base unit of length.'),
(2, 2, 1, 1, 'A physical quantity with magnitude and direction is:', 'Scalar', 'Vector', 'Fundamental', 'Derived', 'B', 'easy', 2, 'Vector quantities have both magnitude and direction (force, velocity, displacement).'),
(3, 2, 1, 1, '1 kilometer equals how many meters?', '10', '100', '1000', '10000', 'C', 'easy', 2, '1 km = 1000 m. Kilo prefix means 1000.'),
(4, 2, 1, 1, 'SI unit of mass is:', 'gram', 'kilogram', 'pound', 'ton', 'B', 'easy', 2, 'Kilogram (kg) is the SI base unit of mass.'),
(5, 2, 1, 1, 'Dimensional formula of velocity [LT⁻¹] represents:', 'Distance', 'Speed', 'Time', 'Area', 'B', 'easy', 2, 'Velocity = distance/time has dimensions [L]/[T] = [LT⁻¹]'),
(6, 2, 1, 1, 'Which is a fundamental quantity?', 'Force', 'Velocity', 'Mass', 'Density', 'C', 'easy', 2, 'Fundamental: mass, length, time, temperature, current. Others are derived.'),
(7, 2, 1, 1, 'SI unit of force is:', 'dyne', 'Newton', 'Joule', 'Pascal', 'B', 'easy', 2, 'Newton (N) is SI unit of force. 1 N = 1 kg·m/s²'),
(8, 2, 1, 1, 'CGS unit of force is:', 'Newton', 'dyne', 'pound-force', 'kilogram-force', 'B', 'easy', 2, 'dyne is CGS unit. 1 dyne = 1 g·cm/s². 10⁵ dyne = 1 Newton.'),
(9, 2, 1, 2, 'Convert 72 km/hr to m/s:', '10 m/s', '20 m/s', '30 m/s', '40 m/s', 'B', 'moderate', 2, 'Multiply by 5/18: 72 × 5/18 = 20 m/s'),
(10, 2, 1, 2, '1 Newton equals how many dynes?', '10³', '10⁴', '10⁵', '10⁶', 'C', 'moderate', 2, '1 N = 1 kg·m/s² = 1000g × 100cm/s² = 10⁵ dyne'),
(11, 2, 1, 2, 'Least count of vernier caliper is typically:', '0.001 cm', '0.01 cm', '0.1 cm', '1 cm', 'B', 'moderate', 2, 'Standard vernier caliper least count = 0.01 cm = 0.1 mm'),
(12, 2, 1, 2, 'Zero error occurs when:', 'Reading is exactly zero', 'Instrument shows non-zero reading at zero value', 'No error present', 'Reading is negative', 'B', 'moderate', 2, 'Zero error: instrument showing non-zero value when measuring zero. Can be positive or negative.'),
(13, 2, 1, 2, 'Percentage error = (Error / True value) ×:', '1', '10', '100', '1000', 'C', 'moderate', 2, 'Percentage error = (Absolute error / True value) × 100%'),
(14, 2, 1, 2, 'Light year is a unit of:', 'Time', 'Distance', 'Speed', 'Intensity', 'B', 'moderate', 2, 'Light year is distance light travels in one year ≈ 9.46 × 10¹⁵ m'),
(15, 2, 1, 2, 'If length L = 10.0 ± 0.2 cm, percentage error is:', '0.2%', '2%', '20%', '0.02%', 'B', 'hard', 2, '% error = (0.2/10.0) × 100% = 2%'),
(16, 2, 1, 2, 'Micrometer screw gauge least count is:', '0.001 mm', '0.01 mm', '0.1 mm', '1 mm', 'B', 'hard', 2, 'Micrometer least count = 0.01 mm (more accurate than vernier)'),
(17, 2, 1, 2, 'Parallax error is due to:', 'Incorrect eye position while reading', 'Zero error', 'Temperature variation', 'Humidity', 'A', 'hard', 2, 'Parallax error occurs when eye is not perpendicular to scale while reading.'),
(18, 2, 1, 2, 'Number of significant figures in 0.00320 is:', '2', '3', '4', '5', 'B', 'advanced', 2, 'Leading zeros are not significant. 0.00320 has 3 sig figs: 3, 2, 0 (trailing zero after decimal counts)'),
(19, 2, 2, 3, 'Newton first law is law of:', 'Acceleration', 'Inertia', 'Action-reaction', 'Gravitation', 'B', 'easy', 2, 'First law: body continues in state of rest or uniform motion unless acted upon by external force (inertia).'),
(20, 2, 2, 3, 'Newton second law: F =', 'ma', 'mv', 'm/a', 'v/a', 'A', 'easy', 2, 'Force = mass × acceleration. Net force causes acceleration.'),
(21, 2, 2, 3, 'Action and reaction forces:', 'Act on same body', 'Act on different bodies', 'Are unequal', 'Cancel each other', 'B', 'easy', 2, 'Third law: action-reaction pairs act on DIFFERENT bodies, so they don\'t cancel.'),
(22, 2, 2, 3, 'Linear momentum p =', 'mv', 'ma', 'm/v', 'mv²', 'A', 'easy', 2, 'Momentum = mass × velocity. SI unit: kg·m/s'),
(23, 2, 2, 3, 'Impulse equals:', 'Change in momentum', 'Change in velocity', 'Force × distance', 'Mass × acceleration', 'A', 'easy', 2, 'Impulse J = F·Δt = Δp (impulse-momentum theorem)'),
(24, 2, 2, 3, 'Velocity is:', 'Rate of change of displacement', 'Rate of change of distance', 'Rate of change of speed', 'Rate of change of force', 'A', 'easy', 2, 'Velocity v = displacement/time. Vector quantity.'),
(25, 2, 2, 3, 'SI unit of momentum is:', 'kg·m/s', 'kg·m/s²', 'N·s', 'Both A and C', 'D', 'easy', 2, 'Momentum SI unit: kg·m/s = N·s (both are equivalent)'),
(26, 2, 2, 3, 'Inertia depends on:', 'Mass', 'Velocity', 'Force', 'Acceleration', 'A', 'easy', 2, 'Inertia is resistance to change in motion, depends only on mass.'),
(27, 2, 2, 4, 'Work formula: W =', 'F·d', 'F·t', 'm·v', 'm·a', 'A', 'moderate', 2, 'Work = Force × displacement in direction of force'),
(28, 2, 2, 4, 'Kinetic energy: KE =', '½mv²', 'mv²', 'mv', 'm²v', 'A', 'moderate', 2, 'Kinetic energy = ½ mass × velocity². Energy of motion.'),
(29, 2, 2, 4, 'Power is:', 'Work/Time', 'Work×Time', 'Force/Time', 'Energy×Mass', 'A', 'moderate', 2, 'Power = Work done per unit time = Energy/time. SI unit: Watt'),
(30, 2, 2, 4, 'Potential energy: PE =', 'mgh', '½mv²', 'mv', 'Fd', 'A', 'moderate', 2, 'Gravitational PE = mass × g × height'),
(31, 2, 2, 4, 'If F=20N acts through distance 5m, work done:', '4 J', '25 J', '100 J', '15 J', 'C', 'moderate', 2, 'W = F × d = 20 × 5 = 100 J'),
(32, 2, 2, 4, 'A 2kg ball moving at 5 m/s. Its KE is:', '5 J', '10 J', '25 J', '50 J', 'C', 'moderate', 2, 'KE = ½mv² = ½ × 2 × 25 = 25 J'),
(33, 2, 2, 3, 'Car accelerates from rest at 3 m/s² for 4s. Final velocity?', '3 m/s', '4 m/s', '7 m/s', '12 m/s', 'D', 'hard', 2, 'v = u + at = 0 + 3×4 = 12 m/s'),
(34, 2, 2, 3, 'Ball thrown up with 30 m/s. Max height (g=10 m/s²)?', '15 m', '30 m', '45 m', '90 m', 'C', 'hard', 2, 'At max height v=0. v²=u²-2gh: 0=900-20h, h=45m'),
(35, 2, 2, 4, 'Centripetal acceleration formula:', 'v²/r', 'vr', 'v/r', 'r/v', 'A', 'hard', 2, 'Centripetal acceleration = v²/r directed toward center'),
(36, 2, 2, 4, 'Angular velocity ω = 2π/T where T is:', 'Period', 'Frequency', 'Radius', 'Linear velocity', 'A', 'advanced', 2, 'ω = angular displacement/time = 2π radians/Period'),
(37, 2, 3, 5, 'Ohm law: V =', 'IR', 'I/R', 'R/I', 'I²R', 'A', 'easy', 2, 'Voltage = Current × Resistance (Ohm\'s law)'),
(38, 2, 3, 5, 'SI unit of current is:', 'Coulomb', 'Ampere', 'Volt', 'Ohm', 'B', 'easy', 2, 'Ampere (A) is SI unit of electric current.'),
(39, 2, 3, 5, 'SI unit of resistance is:', 'Ampere', 'Volt', 'Ohm', 'Watt', 'C', 'easy', 2, 'Ohm (Ω) is SI unit of electrical resistance.'),
(40, 2, 3, 5, 'SI unit of charge is:', 'Ampere', 'Coulomb', 'Volt', 'Farad', 'B', 'easy', 2, 'Coulomb (C) is SI unit of electric charge. 1C = 1A·s'),
(41, 2, 3, 6, 'Coulomb law: Force between charges ∝', 'q₁q₂/r²', 'q₁q₂×r²', '(q₁+q₂)/r', 'q₁q₂/r', 'A', 'easy', 2, 'F = k(q₁q₂)/r². Force ∝ product of charges, inversely ∝ square of distance.'),
(42, 2, 3, 6, 'Electric field E =', 'F/q', 'F×q', 'q/F', 'F+q', 'A', 'easy', 2, 'Electric field = Force per unit positive charge'),
(43, 2, 3, 5, 'Resistors in series: Total R =', 'R₁+R₂', 'R₁×R₂', '1/R₁+1/R₂', 'R₁/R₂', 'A', 'easy', 2, 'Resistances add directly in series connection.'),
(44, 2, 3, 5, 'Resistors in parallel: 1/R_total =', '1/R₁+1/R₂', 'R₁+R₂', 'R₁×R₂', 'R₁-R₂', 'A', 'easy', 2, 'Reciprocals of resistances add in parallel.'),
(45, 2, 3, 5, 'If V=15V and R=5Ω, current I=?', '2 A', '3 A', '5 A', '10 A', 'B', 'moderate', 2, 'I = V/R = 15/5 = 3 A'),
(46, 2, 3, 5, 'Two 6Ω resistors in parallel. Equivalent R=?', '3 Ω', '6 Ω', '12 Ω', '2 Ω', 'A', 'moderate', 2, '1/R = 1/6 + 1/6 = 2/6, so R = 3Ω'),
(47, 2, 3, 5, 'Three 3Ω resistors in series. Total R=?', '3 Ω', '6 Ω', '9 Ω', '1 Ω', 'C', 'moderate', 2, 'R_total = 3 + 3 + 3 = 9Ω in series'),
(48, 2, 3, 6, 'Capacitance SI unit is:', 'Farad', 'Coulomb', 'Volt', 'Ampere', 'A', 'moderate', 2, 'Farad (F) is SI unit of capacitance. C = Q/V'),
(49, 2, 3, 6, 'Capacitors in parallel: C_total =', 'C₁+C₂', '1/C₁+1/C₂', 'C₁×C₂', 'C₁/C₂', 'A', 'moderate', 2, 'Capacitances add directly in parallel (opposite of resistors).'),
(50, 2, 3, 6, 'Electric potential is measured in:', 'Volt', 'Ampere', 'Ohm', 'Coulomb', 'A', 'moderate', 2, 'Volt (V) is SI unit of electric potential. 1V = 1J/C'),
(51, 2, 3, 5, 'A 12V battery with 4Ω resistance. Power dissipated?', '3 W', '12 W', '36 W', '48 W', 'C', 'hard', 2, 'P = V²/R = 144/4 = 36 W'),
(52, 2, 3, 5, 'Current through 10Ω and 15Ω in series with 50V?', '2 A', '3 A', '4 A', '5 A', 'A', 'hard', 2, 'R_total=25Ω. I=V/R=50/25=2A (same current in series)'),
(53, 2, 3, 6, 'Electric field inside a conductor in electrostatic equilibrium:', 'Zero', 'Maximum', 'Constant non-zero', 'Variable', 'A', 'hard', 2, 'In conductor at equilibrium, charges redistribute until E=0 inside.'),
(54, 2, 3, 5, 'Conductance is reciprocal of:', 'Resistance', 'Current', 'Voltage', 'Power', 'A', 'advanced', 2, 'Conductance G = 1/R. SI unit: Siemens (S) or mho'),
(55, 2, 4, 7, 'Three modes of heat transfer are:', 'Conduction, Convection, Radiation', 'Conduction, Diffusion, Radiation', 'Convection, Diffusion, Absorption', 'Emission, Absorption, Reflection', 'A', 'easy', 2, 'Heat transfers by conduction (contact), convection (fluid motion), radiation (EM waves).'),
(56, 2, 4, 8, '0°C equals how many Kelvin?', '0 K', '100 K', '273 K', '373 K', 'C', 'easy', 2, 'T(K) = T(°C) + 273. So 0°C = 273 K'),
(57, 2, 4, 8, 'Water boils at 100°C. In Fahrenheit?', '32°F', '100°F', '180°F', '212°F', 'D', 'easy', 2, 'F = (9/5)C + 32 = (9/5)×100 + 32 = 212°F'),
(58, 2, 4, 7, 'Conduction requires:', 'Direct contact', 'Fluid medium', 'Vacuum', 'Transparent medium', 'A', 'easy', 2, 'Conduction is heat transfer through direct molecular contact.'),
(59, 2, 4, 7, 'Best conductor of heat:', 'Wood', 'Plastic', 'Metal', 'Air', 'C', 'easy', 2, 'Metals are best heat conductors due to free electrons.'),
(60, 2, 4, 8, 'SI unit of temperature is:', 'Celsius', 'Fahrenheit', 'Kelvin', 'Centigrade', 'C', 'easy', 2, 'Kelvin (K) is SI base unit of temperature.'),
(61, 2, 4, 7, 'Radiation does not require:', 'Medium', 'Energy', 'Heat source', 'Wavelength', 'A', 'easy', 2, 'Radiation can travel through vacuum (no medium needed). Sun heats Earth via radiation.'),
(62, 2, 4, 8, 'Absolute zero is:', '0°C', '0 K', '0°F', '-100°C', 'B', 'easy', 2, 'Absolute zero = 0 K = -273°C (lowest possible temperature)'),
(63, 2, 4, 8, 'Convert 27°C to Kelvin:', '27 K', '100 K', '300 K', '327 K', 'C', 'moderate', 2, 'T(K) = 27 + 273 = 300 K'),
(64, 2, 4, 7, 'Heat capacity formula: C =', 'Q/ΔT', 'Q×ΔT', 'ΔT/Q', 'Q+ΔT', 'A', 'moderate', 2, 'Heat capacity = Heat absorbed / Temperature change'),
(65, 2, 4, 7, 'Specific heat is heat needed to raise temperature of:', '1g by 1°C', '1kg by 1°C', 'any mass by 1°C', '1kg by 10°C', 'B', 'moderate', 2, 'Specific heat: heat to raise 1kg substance by 1°C or 1K.'),
(66, 2, 4, 8, 'Formula: F = (9/5)C + 32 converts:', 'Celsius to Fahrenheit', 'Fahrenheit to Celsius', 'Celsius to Kelvin', 'Kelvin to Celsius', 'A', 'moderate', 2, 'Fahrenheit = (9/5) × Celsius + 32'),
(67, 2, 4, 7, 'Linear thermal expansion: ΔL =', 'αL₀ΔT', 'αΔT', 'L₀ΔT', 'αL₀', 'A', 'moderate', 2, 'Change in length = coefficient × original length × temp change'),
(68, 2, 4, 7, 'Good absorbers of heat are:', 'Good emitters', 'Poor emitters', 'Reflectors', 'Transparent', 'A', 'moderate', 2, 'Kirchhoff law: good absorbers are also good emitters (black body).'),
(69, 2, 4, 8, 'Ice point = 32°F. Steam point in Fahrenheit?', '100°F', '180°F', '212°F', '273°F', 'C', 'hard', 2, 'Ice=32°F, Steam=212°F. Range = 180°F (vs 100°C)'),
(70, 2, 4, 7, 'Coefficient of thermal conductivity SI unit:', 'W/m·K', 'J/kg·K', 'W·m·K', 'W/m²·K', 'A', 'hard', 2, 'Thermal conductivity k in W/(m·K) from Q=kAΔT/d'),
(71, 2, 4, 8, 'At what temperature are Celsius and Fahrenheit equal?', '-40°', '-32°', '0°', '40°', 'A', 'hard', 2, 'Set C=F in F=(9/5)C+32: C=(9/5)C+32, C=-40°'),
(72, 2, 4, 7, 'Convection occurs in:', 'Fluids (liquids and gases)', 'Solids only', 'Vacuum', 'Metals only', 'A', 'advanced', 2, 'Convection requires fluid medium for bulk movement of heated material.'),
(73, 2, 5, 9, 'Transverse wave: particle motion is:', 'Perpendicular to wave direction', 'Parallel to wave direction', 'Circular', 'Random', 'A', 'easy', 2, 'Transverse: displacement ⊥ propagation (light, string waves)'),
(74, 2, 5, 9, 'Longitudinal wave: particle motion is:', 'Parallel to wave direction', 'Perpendicular to wave direction', 'Circular', 'No motion', 'A', 'easy', 2, 'Longitudinal: displacement ∥ propagation (sound, compression)'),
(75, 2, 5, 9, 'Wave equation: v =', 'fλ', 'f/λ', 'f+λ', 'f-λ', 'A', 'easy', 2, 'Wave speed = frequency × wavelength'),
(76, 2, 5, 9, 'SI unit of frequency is:', 'Second', 'Hertz', 'Meter', 'Radian', 'B', 'easy', 2, 'Hertz (Hz) = cycles per second = 1/s = s⁻¹'),
(77, 2, 5, 9, 'Sound is a:', 'Mechanical wave', 'Electromagnetic wave', 'Transverse wave', 'Stationary wave', 'A', 'easy', 2, 'Sound needs medium (mechanical). Cannot travel in vacuum.'),
(78, 2, 5, 9, 'Light is:', 'Electromagnetic wave', 'Mechanical wave', 'Longitudinal wave', 'Sound wave', 'A', 'easy', 2, 'Light is EM wave, travels in vacuum at c = 3×10⁸ m/s'),
(79, 2, 5, 10, 'Snell law: n₁sinθ₁ =', 'n₂sinθ₂', 'n₂cosθ₂', 'n₂/sinθ₂', 'n₂tanθ₂', 'A', 'easy', 2, 'Snell law of refraction: n₁sinθ₁ = n₂sinθ₂'),
(80, 2, 5, 10, 'Total internal reflection occurs when light goes from:', 'Denser to rarer medium', 'Rarer to denser', 'Same medium', 'Vacuum to medium', 'A', 'easy', 2, 'TIR: denser→rarer when angle > critical angle'),
(81, 2, 5, 9, 'If frequency = 500 Hz and wavelength = 0.68 m, speed =', '340 m/s', '500 m/s', '680 m/s', '1000 m/s', 'A', 'moderate', 2, 'v = fλ = 500 × 0.68 = 340 m/s (speed of sound in air)'),
(82, 2, 5, 9, 'Amplitude measures:', 'Maximum displacement', 'Frequency', 'Wavelength', 'Period', 'A', 'moderate', 2, 'Amplitude is maximum displacement from equilibrium position.'),
(83, 2, 5, 10, 'Refractive index n = c/v where c is:', 'Speed of light in vacuum', 'Speed of light in medium', 'Wavelength', 'Frequency', 'A', 'moderate', 2, 'n = (speed in vacuum)/(speed in medium). Always ≥ 1'),
(84, 2, 5, 10, 'Critical angle θc satisfies: sinθc =', 'n₂/n₁', 'n₁/n₂', 'n₁+n₂', 'n₁-n₂', 'A', 'moderate', 2, 'At critical angle: n₁sinθc = n₂sin90° = n₂'),
(85, 2, 5, 10, 'Optical fiber works on principle of:', 'Total internal reflection', 'Reflection', 'Refraction', 'Diffraction', 'A', 'moderate', 2, 'Light guided through fiber by repeated TIR at core-cladding interface.'),
(86, 2, 5, 9, 'Intensity ∝ Amplitude²:', 'True', 'False', 'Only for sound', 'Only for light', 'A', 'moderate', 2, 'Intensity (energy per unit area) ∝ square of amplitude'),
(87, 2, 5, 10, 'When light enters denser medium, it bends:', 'Toward normal', 'Away from normal', 'Does not bend', 'Reflects back', 'A', 'hard', 2, 'Refraction toward normal when entering denser medium (higher n).'),
(88, 2, 5, 10, 'If n(glass) = 1.5, critical angle for glass-air interface:', '41.8°', '48.6°', '60°', '90°', 'A', 'hard', 2, 'sinθc = 1/1.5 = 0.667, θc = 41.8°'),
(89, 2, 5, 9, 'Ultrasonic waves have frequency:', '< 20 Hz', '20 Hz - 20 kHz', '> 20 kHz', 'Any frequency', 'C', 'hard', 2, 'Ultrasonic > 20kHz (above human hearing). Used in SONAR, imaging.'),
(90, 2, 5, 9, 'Standing wave has:', 'Nodes and antinodes', 'Only nodes', 'Only antinodes', 'No fixed points', 'A', 'advanced', 2, 'Standing wave: interference creates fixed nodes (zero amplitude) and antinodes (max amplitude)'),
(91, 3, 6, 11, 'Balanced equation has equal:', 'Number of atoms of each element on both sides', 'Mass', 'Volume', 'Temperature', 'A', 'easy', 2, 'Law of conservation of mass: atoms balanced on both sides.'),
(92, 3, 6, 11, 'Combination reaction: A + B →', 'AB', 'A + B + energy', 'A - B', 'A/B', 'A', 'easy', 2, 'Combination: two or more substances combine to form one product.'),
(93, 3, 6, 12, 'Decomposition reaction: AB →', 'A + B', 'AB + energy', 'AB + C', 'A - B', 'A', 'easy', 2, 'Decomposition: one compound breaks into two or more simpler substances.'),
(94, 3, 6, 12, 'Displacement reaction: A + BC →', 'AC + B', 'AB + C', 'ABC', 'A + B + C', 'A', 'easy', 2, 'More reactive element displaces less reactive from compound.'),
(95, 3, 6, 11, '2H₂ + O₂ → 2H₂O is a:', 'Combination reaction', 'Decomposition', 'Displacement', 'Double displacement', 'A', 'easy', 2, 'Hydrogen and oxygen combine to form water.'),
(96, 3, 6, 12, 'CaCO₃ → CaO + CO₂ is:', 'Decomposition', 'Combination', 'Displacement', 'Oxidation', 'A', 'moderate', 2, 'Calcium carbonate decomposes into calcium oxide and carbon dioxide on heating.'),
(97, 3, 6, 12, 'Fe + CuSO₄ → FeSO₄ + Cu is:', 'Displacement', 'Combination', 'Decomposition', 'Double displacement', 'A', 'moderate', 2, 'Iron displaces copper from copper sulfate (more reactive displaces less).'),
(98, 3, 6, 12, 'AgNO₃ + NaCl → AgCl + NaNO₃ is:', 'Double displacement', 'Single displacement', 'Decomposition', 'Combination', 'A', 'moderate', 2, 'Ions exchange partners. Ag⁺ combines with Cl⁻, Na⁺ with NO₃⁻'),
(99, 3, 6, 11, 'Exothermic reaction:', 'Releases heat', 'Absorbs heat', 'No heat change', 'Requires catalyst', 'A', 'moderate', 2, 'Exothermic reactions release energy (heat) to surroundings.'),
(100, 3, 7, 13, 'Acids taste:', 'Sour', 'Bitter', 'Sweet', 'Salty', 'A', 'easy', 2, 'Acids have sour taste (citrus fruits, vinegar).'),
(101, 3, 7, 13, 'Bases taste:', 'Bitter', 'Sour', 'Sweet', 'Salty', 'A', 'easy', 2, 'Bases taste bitter and feel slippery.'),
(102, 3, 7, 14, 'pH of pure water is:', '7', '0', '14', '1', 'A', 'easy', 2, 'Neutral pH = 7. Acidic < 7, Basic > 7'),
(103, 3, 7, 13, 'Litmus paper turns red in:', 'Acid', 'Base', 'Neutral', 'Salt', 'A', 'easy', 2, 'Blue litmus → red in acid. Red litmus → blue in base.'),
(104, 3, 7, 14, 'pH scale ranges from:', '0 to 14', '1 to 10', '0 to 7', '7 to 14', 'A', 'easy', 2, 'pH scale: 0 (most acidic) to 14 (most basic)'),
(105, 3, 7, 13, 'HCl is:', 'Strong acid', 'Weak acid', 'Base', 'Salt', 'A', 'easy', 2, 'Hydrochloric acid is a strong acid (completely ionizes).'),
(106, 3, 7, 13, 'NaOH is:', 'Strong base', 'Weak base', 'Acid', 'Salt', 'A', 'easy', 2, 'Sodium hydroxide is a strong base.'),
(107, 3, 7, 13, 'Acid + Base →', 'Salt + Water', 'Gas', 'Metal', 'Oxide', 'A', 'moderate', 2, 'Neutralization reaction produces salt and water.'),
(108, 3, 7, 14, 'pH of lemon juice (acidic):', '2', '7', '10', '14', 'A', 'moderate', 2, 'Lemon juice is acidic with pH ≈ 2-3'),
(109, 3, 7, 14, 'pH of soap solution (basic):', '10', '2', '7', '0', 'A', 'moderate', 2, 'Soap is basic with pH ≈ 9-10'),
(110, 3, 7, 13, 'Indicator that remains colorless in acid and pink in base:', 'Phenolphthalein', 'Litmus', 'Methyl orange', 'Turmeric', 'A', 'hard', 2, 'Phenolphthalein: colorless in acid, pink in base'),
(111, 3, 7, 14, 'Stomach acid pH is approximately:', '2', '7', '10', '14', 'A', 'hard', 2, 'Gastric acid (HCl) has pH ≈ 1.5-2 (very acidic)'),
(112, 3, 8, 15, 'Metals are generally:', 'Good conductors of heat and electricity', 'Insulators', 'Brittle', 'Dull', 'A', 'easy', 2, 'Metals: good conductors, malleable, ductile, lustrous.'),
(113, 3, 8, 15, 'Non-metals are generally:', 'Poor conductors (insulators)', 'Good conductors', 'Malleable', 'Ductile', 'A', 'easy', 2, 'Non-metals: poor conductors, brittle in solid state.'),
(114, 3, 8, 15, 'Rusting of iron is:', 'Corrosion (oxidation)', 'Reduction', 'Decomposition', 'Combination', 'A', 'easy', 2, 'Rust = Fe₂O₃·H₂O. Iron oxidizes in presence of oxygen and moisture.'),
(115, 3, 8, 15, 'Most reactive metal:', 'Potassium', 'Gold', 'Silver', 'Copper', 'A', 'easy', 2, 'Reactivity series: K > Na > Ca > Mg > Al > Zn > Fe > Cu > Ag > Au'),
(116, 3, 8, 16, 'Galvanization prevents rusting by coating iron with:', 'Zinc', 'Tin', 'Copper', 'Chromium', 'A', 'moderate', 2, 'Zinc coating protects iron from corrosion (galvanization).'),
(117, 3, 8, 15, 'Metals form:', 'Positive ions (cations)', 'Negative ions (anions)', 'Neutral molecules', 'No ions', 'A', 'moderate', 2, 'Metals lose electrons to form positive ions (Na → Na⁺ + e⁻)'),
(118, 3, 8, 15, 'Non-metals form:', 'Negative ions (anions)', 'Positive ions', 'Neutral only', 'Cations', 'A', 'moderate', 2, 'Non-metals gain electrons to form negative ions (Cl + e⁻ → Cl⁻)'),
(119, 3, 8, 16, 'Corrosion is:', 'Gradual destruction of metal by environment', 'Melting', 'Evaporation', 'Solidification', 'A', 'moderate', 2, 'Corrosion: oxidation/deterioration of metal surface (rusting, tarnishing).'),
(120, 3, 8, 15, 'Ionic compounds are formed between:', 'Metal and non-metal', 'Two metals', 'Two non-metals', 'Noble gases', 'A', 'hard', 2, 'Ionic bond: metal loses electrons, non-metal gains (NaCl, MgO).'),
(121, 4, 9, 17, 'CPU stands for:', 'Central Processing Unit', 'Computer Personal Unit', 'Central Program Unit', 'Control Processing Unit', 'A', 'easy', 2, 'CPU is the brain of computer that executes instructions.'),
(122, 4, 9, 17, 'RAM stands for:', 'Random Access Memory', 'Read Access Memory', 'Rapid Action Memory', 'Run All Memory', 'A', 'easy', 2, 'RAM is volatile memory for temporary data storage.'),
(123, 4, 9, 17, 'ROM stands for:', 'Read Only Memory', 'Random Output Memory', 'Read Output Memory', 'Run Only Memory', 'A', 'easy', 2, 'ROM is non-volatile memory with permanent data.'),
(124, 4, 9, 18, 'Operating System is:', 'System software', 'Application software', 'Hardware', 'Firmware', 'A', 'easy', 2, 'OS manages hardware and software resources (Windows, Linux, macOS).'),
(125, 4, 9, 17, 'Hard disk is a:', 'Secondary storage', 'Primary storage', 'Input device', 'Output device', 'A', 'easy', 2, 'Hard disk: permanent secondary storage for programs and data.'),
(126, 4, 10, 19, 'HTML stands for:', 'HyperText Markup Language', 'High Text Modern Language', 'Hyper Transfer Markup Language', 'Home Tool Markup Language', 'A', 'easy', 2, 'HTML is standard language for creating web pages.'),
(127, 4, 10, 20, 'Internet uses protocol:', 'TCP/IP', 'FTP', 'SMTP', 'All of these', 'D', 'easy', 2, 'Internet uses TCP/IP as base protocol. FTP, SMTP, HTTP built on it.'),
(128, 4, 10, 19, '<p> tag in HTML is for:', 'Paragraph', 'Page', 'Picture', 'Printing', 'A', 'moderate', 2, '<p> tag defines a paragraph in HTML.'),
(129, 4, 11, 21, 'MS Word is used for:', 'Word processing', 'Spreadsheet', 'Presentation', 'Database', 'A', 'easy', 2, 'MS Word: word processing (documents, letters, reports).'),
(130, 4, 11, 22, 'MS Excel is used for:', 'Spreadsheet and calculations', 'Word processing', 'Presentations', 'Internet browsing', 'A', 'easy', 2, 'MS Excel: spreadsheets, calculations, charts, data analysis.'),
(131, 4, 11, 21, 'MS PowerPoint is for:', 'Presentations', 'Calculations', 'Documents', 'Email', 'A', 'easy', 2, 'PowerPoint: creating slide presentations.'),
(132, 4, 10, 20, 'WWW stands for:', 'World Wide Web', 'Wide World Web', 'World Web Wide', 'Web World Wide', 'A', 'moderate', 2, 'WWW is system of interlinked hypertext documents on Internet.'),
(133, 4, 9, 18, 'Which is NOT an operating system?', 'MS Word', 'Windows', 'Linux', 'macOS', 'A', 'moderate', 2, 'MS Word is application software, not OS.'),
(134, 4, 10, 19, '<img> tag is used for:', 'Inserting image', 'Creating paragraph', 'Making table', 'Formatting text', 'A', 'moderate', 2, '<img src=\"...\"> tag embeds images in HTML.'),
(135, 4, 11, 22, 'In Excel, formula starts with:', '=', '#', '@', '$', 'A', 'hard', 2, 'Excel formulas begin with = sign (e.g., =SUM(A1:A10))'),
(136, 5, 12, 23, 'Ecosystem consists of:', 'Living and non-living components', 'Only living organisms', 'Only plants', 'Only animals', 'A', 'easy', 2, 'Ecosystem: biotic (living) + abiotic (non-living) components interacting.'),
(137, 5, 12, 24, 'Producer in food chain:', 'Plants (autotrophs)', 'Herbivores', 'Carnivores', 'Decomposers', 'A', 'easy', 2, 'Producers make their own food via photosynthesis (plants, algae).'),
(138, 5, 12, 24, 'Primary consumer is:', 'Herbivore', 'Carnivore', 'Producer', 'Decomposer', 'A', 'easy', 2, 'Primary consumers eat producers (deer, rabbit, grasshopper).'),
(139, 5, 12, 24, 'Food chain shows:', 'Transfer of energy', 'Water cycle', 'Rock cycle', 'Weather pattern', 'A', 'easy', 2, 'Food chain: linear sequence showing who eats whom and energy transfer.'),
(140, 5, 13, 25, 'Air pollution is caused by:', 'Harmful gases and particles in air', 'Clean air', 'Oxygen', 'Nitrogen', 'A', 'easy', 2, 'Air pollution: contamination by harmful substances (smoke, CO, SO₂, particulates).'),
(141, 5, 13, 26, 'Water pollution is caused by:', 'Chemicals and waste in water', 'Clean water', 'Distilled water', 'Rainwater', 'A', 'easy', 2, 'Water pollution: contamination making water unsafe (sewage, chemicals, plastics).'),
(142, 5, 13, 25, 'Greenhouse gas causing global warming:', 'CO₂', 'O₂', 'N₂', 'Ar', 'A', 'easy', 2, 'Carbon dioxide is main greenhouse gas from human activities.'),
(143, 5, 14, 27, 'Global warming causes:', 'Rise in Earth average temperature', 'Cooling', 'Constant temperature', 'Ice age', 'A', 'easy', 2, 'Global warming: increase in Earth\'s average surface temperature due to greenhouse gases.'),
(144, 5, 15, 28, 'Solar energy is:', 'Renewable', 'Non-renewable', 'Fossil fuel', 'Limited', 'A', 'easy', 2, 'Solar energy from sun is renewable and unlimited.'),
(145, 5, 15, 29, 'Wind energy is converted to electricity using:', 'Wind turbine', 'Solar panel', 'Nuclear reactor', 'Hydropower', 'A', 'easy', 2, 'Wind turbines convert kinetic energy of wind to electrical energy.'),
(146, 5, 15, 28, 'Renewable energy source:', 'Solar, wind, hydro', 'Coal', 'Petroleum', 'Natural gas', 'A', 'moderate', 2, 'Renewable: sources that replenish naturally (solar, wind, hydro, biomass, geothermal).'),
(147, 5, 14, 27, 'Ozone layer protects from:', 'UV radiation', 'Visible light', 'Infrared', 'Radio waves', 'A', 'moderate', 2, 'Ozone layer in stratosphere absorbs harmful UV radiation from sun.'),
(148, 5, 13, 26, 'Eutrophication is:', 'Excessive nutrients in water', 'Air pollution', 'Soil erosion', 'Deforestation', 'A', 'hard', 2, 'Eutrophication: nutrient enrichment (from fertilizers) causing algal bloom in water.'),
(149, 5, 15, 28, 'Biomass energy comes from:', 'Organic matter', 'Minerals', 'Metals', 'Fossils', 'A', 'moderate', 2, 'Biomass: energy from organic matter (wood, crops, animal waste, bio-gas).'),
(150, 5, 14, 27, 'Acid rain is caused by:', 'SO₂ and NO₂', 'O₂ and N₂', 'CO₂ only', 'Water vapor', 'A', 'hard', 2, 'Sulfur dioxide and nitrogen oxides react with water to form acidic rain.'),
(151, 1, 16, 31, 'Determinant of [[2,3],[1,4]] is:', '5', '11', '8', '-2', 'A', 'easy', 2, 'det = 2×4 - 3×1 = 8 - 3 = 5'),
(152, 1, 16, 31, 'Matrix with same rows and columns is:', 'Square matrix', 'Rectangular', 'Row matrix', 'Column matrix', 'A', 'easy', 2, 'Square matrix: number of rows = number of columns (2×2, 3×3).'),
(153, 1, 16, 31, 'Matrix with all elements zero:', 'Null matrix', 'Identity', 'Diagonal', 'Scalar', 'A', 'easy', 2, 'Null/Zero matrix: all elements are 0.'),
(154, 1, 16, 31, 'Identity matrix has:', '1s on diagonal, 0s elsewhere', 'All 1s', 'All 0s', 'Random numbers', 'A', 'easy', 2, 'I = [[1,0],[0,1]] for 2×2. Diagonal elements = 1, others = 0.'),
(155, 1, 16, 32, 'If A is 2×3 and B is 3×4, AB is:', '2×4', '3×3', '2×3', 'Cannot multiply', 'A', 'moderate', 2, 'Matrix multiplication: (m×n)(n×p) = (m×p). So 2×3 × 3×4 = 2×4'),
(156, 1, 16, 31, 'Transpose of [[1,2],[3,4]] is:', '[[1,3],[2,4]]', '[[1,2],[3,4]]', '[[4,3],[2,1]]', '[[2,1],[4,3]]', 'A', 'moderate', 2, 'Transpose A^T: swap rows and columns. Element (i,j) → (j,i)'),
(157, 1, 16, 32, 'Determinant of [[a,b],[c,d]] is:', 'ad-bc', 'ad+bc', 'ac-bd', 'ab-cd', 'A', 'moderate', 2, 'For 2×2: det = product of diagonal - product of off-diagonal'),
(158, 1, 16, 31, 'Singular matrix has determinant:', '0', '1', '-1', 'Any non-zero', 'A', 'moderate', 2, 'Singular matrix: det=0, no inverse exists.'),
(159, 1, 16, 32, 'If det(A) = 5, det(2A) for 2×2 matrix:', '20', '10', '5', '40', 'A', 'hard', 2, 'det(kA) = k^n × det(A) for n×n matrix. det(2A) = 2² × 5 = 20'),
(160, 1, 16, 31, 'Order of AB where A is 2×3, B is 3×2:', '2×2', '3×3', '2×3', '3×2', 'A', 'hard', 2, '(2×3)(3×2) = 2×2. Inner dimensions must match.'),
(161, 1, 16, 32, 'Cofactor of element in determinant involves:', 'Minor and sign', 'Only minor', 'Only sign', 'Transpose', 'A', 'advanced', 2, 'Cofactor = (-1)^(i+j) × Minor. Sign depends on position.'),
(162, 1, 16, 31, 'Two matrices can be added if they have:', 'Same order', 'Any order', 'Square shape', 'Non-zero determinant', 'A', 'moderate', 2, 'Matrix addition requires same dimensions (conformable).'),
(163, 1, 17, 33, 'sin²θ + cos²θ =', '1', '0', '2', 'sin(2θ)', 'A', 'easy', 2, 'Fundamental Pythagorean identity: sin²θ + cos²θ = 1'),
(164, 1, 17, 33, 'sin(30°) =', '1/2', '√3/2', '1', '0', 'A', 'easy', 2, 'Standard value: sin(30°) = 1/2'),
(165, 1, 17, 33, 'cos(0°) =', '1', '0', '-1', '1/2', 'A', 'easy', 2, 'cos(0°) = 1. At zero angle, adjacent = hypotenuse.'),
(166, 1, 17, 34, '180° equals how many radians?', 'π', '2π', 'π/2', 'π/4', 'A', 'easy', 2, '180° = π radians. Conversion: rad = deg × π/180'),
(167, 1, 17, 33, 'tan(45°) =', '1', '0', '√3', '1/√3', 'A', 'easy', 2, 'tan(45°) = sin(45°)/cos(45°) = (1/√2)/(1/√2) = 1'),
(168, 1, 17, 33, 'sin(90°) =', '1', '0', '-1', '1/2', 'A', 'easy', 2, 'sin(90°) = 1 (maximum value of sine function)'),
(169, 1, 17, 33, 'Period of sin(x) and cos(x):', '2π', 'π', 'π/2', '4π', 'A', 'moderate', 2, 'sin and cos repeat every 2π radians (360°)'),
(170, 1, 17, 33, 'sin(A+B) =', 'sinA cosB + cosA sinB', 'sinA + sinB', 'sinA cosB - cosA sinB', 'cosA cosB', 'A', 'moderate', 2, 'Compound angle formula for sine addition'),
(171, 1, 17, 34, 'Complete revolution in radians:', '2π', 'π', 'π/2', '360', 'A', 'moderate', 2, 'One complete circle = 360° = 2π radians'),
(172, 1, 18, 35, 'Vector has:', 'Magnitude and direction', 'Magnitude only', 'Direction only', 'Neither', 'A', 'easy', 2, 'Vector quantity: both magnitude and direction (force, velocity, displacement)'),
(173, 1, 18, 35, 'Magnitude of vector (3,4) is:', '5', '7', '12', '1', 'A', 'easy', 2, '|v| = √(3²+4²) = √(9+16) = √25 = 5'),
(174, 1, 18, 35, 'Unit vector has magnitude:', '1', '0', 'Infinity', 'Any value', 'A', 'easy', 2, 'Unit vector: magnitude = 1, shows direction only'),
(175, 1, 18, 36, 'Dot product a·b =', '|a||b|cosθ', '|a||b|sinθ', '|a|+|b|', '|a|-|b|', 'A', 'moderate', 2, 'Scalar/Dot product: a·b = |a||b|cosθ. Result is scalar.'),
(176, 1, 18, 36, 'If a·b = 0, vectors are:', 'Perpendicular', 'Parallel', 'Equal', 'Opposite', 'A', 'moderate', 2, 'Dot product = 0 means cos(90°) = 0, so vectors perpendicular.'),
(177, 1, 18, 35, 'Zero vector has magnitude:', '0', '1', 'Infinity', 'Undefined', 'A', 'easy', 2, 'Null/Zero vector: magnitude = 0, arbitrary direction'),
(178, 1, 19, 37, 'Slope of line through (2,3) and (4,7):', '2', '4', '1/2', '-2', 'A', 'easy', 2, 'm = (y₂-y₁)/(x₂-x₁) = (7-3)/(4-2) = 4/2 = 2'),
(179, 1, 19, 37, 'Slope of horizontal line:', '0', '1', 'Infinity', 'Undefined', 'A', 'easy', 2, 'Horizontal line: y constant, Δy=0, so slope=0'),
(180, 1, 19, 37, 'Slope of vertical line:', 'Undefined', '0', '1', 'Infinity', 'A', 'easy', 2, 'Vertical line: x constant, Δx=0, division by zero → undefined slope'),
(181, 1, 19, 38, 'Equation of circle with center (0,0) and radius r:', 'x²+y²=r²', 'x+y=r', 'x²-y²=r²', 'xy=r', 'A', 'moderate', 2, 'Standard circle equation: (x-h)²+(y-k)²=r². Center (0,0): x²+y²=r²'),
(182, 1, 19, 37, 'Point-slope form of line:', 'y-y₁=m(x-x₁)', 'y=mx+c', 'ax+by+c=0', 'x=my+c', 'A', 'moderate', 2, 'Line through (x₁,y₁) with slope m: y-y₁=m(x-x₁)'),
(183, 1, 19, 37, 'Parallel lines have:', 'Equal slopes', 'Perpendicular slopes', 'Slope product = -1', 'Different slopes', 'A', 'moderate', 2, 'Parallel lines: m₁ = m₂. Perpendicular: m₁m₂ = -1'),
(184, 1, 20, 39, 'lim(x→0) sin(x)/x =', '1', '0', 'Infinity', 'Undefined', 'A', 'easy', 2, 'Standard limit: lim(x→0) sin(x)/x = 1'),
(185, 1, 20, 39, 'lim(x→∞) 1/x =', '0', '1', 'Infinity', '-1', 'A', 'easy', 2, 'As x approaches infinity, 1/x approaches 0'),
(186, 1, 20, 40, 'A function f(x) assigns:', 'One output for each input', 'Multiple outputs', 'No output', 'Random output', 'A', 'easy', 2, 'Function: each input x maps to exactly one output f(x)'),
(187, 1, 20, 39, 'lim(x→2) (x²-4)/(x-2) =', '4', '2', '0', 'Undefined', 'A', 'moderate', 2, 'Factor: (x-2)(x+2)/(x-2) = x+2. At x=2: limit = 4'),
(188, 1, 20, 39, 'lim(x→0) (1+x)^(1/x) =', 'e', '1', '0', 'Infinity', 'A', 'moderate', 2, 'This limit defines Euler number e ≈ 2.718'),
(189, 1, 20, 39, 'If lim(x→a) f(x) = L and f(a) = L, function is:', 'Continuous at a', 'Discontinuous', 'Not defined', 'Differentiable', 'A', 'moderate', 2, 'Continuity: limit exists, f(a) exists, and limit = f(a)'),
(190, 1, 20, 40, 'Domain of f(x) = 1/x is:', 'All x except 0', 'All real numbers', 'Positive numbers', 'Negative numbers', 'A', 'moderate', 2, 'Domain: set of allowed inputs. 1/x undefined at x=0.'),
(191, 1, 20, 39, 'lim(x→0) cos(x) =', '1', '0', '-1', 'Infinity', 'A', 'easy', 2, 'Cosine is continuous, so lim(x→0) cos(x) = cos(0) = 1'),
(192, 1, 20, 39, 'Vertical asymptote occurs when limit approaches:', 'Infinity', 'Zero', 'Constant', 'Does not exist', 'A', 'hard', 2, 'Vertical asymptote: function approaches ±∞ as x approaches some value'),
(193, 1, 21, 41, 'Derivative of x² is:', '2x', 'x', '2', 'x²', 'A', 'easy', 2, 'Power rule: d/dx(x²) = 2x'),
(194, 1, 21, 41, 'Derivative of constant is:', '0', '1', 'Constant', 'x', 'A', 'easy', 2, 'Derivative of constant = 0 (no change)'),
(195, 1, 21, 41, 'd/dx(x^n) =', 'nx^(n-1)', 'x^(n-1)', 'nx^n', 'x^n', 'A', 'easy', 2, 'Power rule: d/dx(x^n) = nx^(n-1)'),
(196, 1, 21, 41, 'Derivative of sin(x):', 'cos(x)', '-cos(x)', 'sin(x)', '-sin(x)', 'A', 'easy', 2, 'd/dx(sin x) = cos x'),
(197, 1, 21, 41, 'Derivative of cos(x):', '-sin(x)', 'sin(x)', 'cos(x)', '-cos(x)', 'A', 'easy', 2, 'd/dx(cos x) = -sin x'),
(198, 1, 21, 41, 'Derivative of e^x:', 'e^x', 'xe^x', 'e', 'ln(x)', 'A', 'easy', 2, 'Exponential function e^x is its own derivative'),
(199, 1, 21, 42, 'Chain rule: d/dx[f(g(x))] =', 'f\'(g(x))·g\'(x)', 'f\'(x)·g\'(x)', 'f(g\'(x))', 'f\'(g\'(x))', 'A', 'moderate', 2, 'Chain rule: derivative of outer × derivative of inner'),
(200, 1, 21, 41, 'If y = 3x² + 2x, dy/dx =', '6x+2', '3x+2', '6x²+2x', '3x²+2', 'A', 'moderate', 2, 'Differentiate term by term: 3(2x) + 2(1) = 6x + 2'),
(201, 1, 21, 42, 'Derivative of sin(2x):', '2cos(2x)', 'cos(2x)', '2sin(2x)', '-cos(2x)', 'A', 'moderate', 2, 'Chain rule: d/dx[sin(2x)] = cos(2x)×2 = 2cos(2x)'),
(202, 1, 21, 41, 'Second derivative of x³:', '6x', '3x²', 'x³', '3x', 'A', 'moderate', 2, 'First: 3x². Second: d/dx(3x²) = 6x'),
(203, 1, 21, 42, 'Derivative represents:', 'Rate of change', 'Area', 'Maximum value', 'Minimum value', 'A', 'easy', 2, 'Derivative = instantaneous rate of change at a point'),
(204, 1, 21, 41, 'If f(x) = x⁴, f\'(2) =', '32', '16', '8', '4', 'A', 'hard', 2, 'f\'(x) = 4x³. At x=2: f\'(2) = 4(8) = 32'),
(205, 1, 22, 43, '∫x dx =', 'x²/2+C', 'x²+C', '2x+C', 'x/2+C', 'A', 'easy', 2, 'Power rule: ∫x^n dx = x^(n+1)/(n+1) + C'),
(206, 1, 22, 43, '∫1 dx =', 'x+C', '1+C', '0', 'C', 'A', 'easy', 2, 'Integral of constant 1 is x + C'),
(207, 1, 22, 43, '∫e^x dx =', 'e^x+C', 'xe^x+C', 'e^(x+1)+C', 'ln(x)+C', 'A', 'easy', 2, 'Exponential function integrates to itself: ∫e^x dx = e^x + C'),
(208, 1, 22, 43, '∫cos(x) dx =', 'sin(x)+C', '-sin(x)+C', 'cos(x)+C', '-cos(x)+C', 'A', 'easy', 2, 'Antiderivative of cos(x) is sin(x) + C'),
(209, 1, 22, 43, '∫sin(x) dx =', '-cos(x)+C', 'cos(x)+C', 'sin(x)+C', '-sin(x)+C', 'A', 'easy', 2, '∫sin(x) dx = -cos(x) + C'),
(210, 1, 22, 43, 'Constant C in integration is:', 'Constant of integration', 'Initial value', 'Final value', 'Coefficient', 'A', 'easy', 2, 'Since derivative of constant = 0, we add arbitrary constant C'),
(211, 1, 22, 44, '∫(0 to π) sin(x) dx =', '2', '1', '0', 'π', 'A', 'moderate', 2, '[-cos(x)] from 0 to π = -cos(π) + cos(0) = 1 + 1 = 2'),
(212, 1, 22, 43, '∫x² dx =', 'x³/3+C', 'x²+C', '2x+C', 'x³+C', 'A', 'easy', 2, 'Power rule: x³/3 + C'),
(213, 1, 22, 44, 'Definite integral ∫(a to b) f(x)dx gives:', 'Area under curve', 'Slope', 'Derivative', 'Function value', 'A', 'moderate', 2, 'Definite integral = signed area between curve and x-axis from a to b'),
(214, 1, 22, 43, '∫(1/x) dx =', 'ln|x|+C', '1/x²+C', 'x+C', 'e^x+C', 'A', 'moderate', 2, 'Integral of 1/x is natural logarithm: ln|x| + C'),
(215, 1, 22, 44, 'If ∫(a to a) f(x)dx, result is:', '0', 'a', 'f(a)', 'Undefined', 'A', 'moderate', 2, 'When limits are same, integral = 0 (no area)'),
(216, 1, 22, 44, '∫(0 to 2) x dx =', '2', '4', '1', '0', 'A', 'hard', 2, '[x²/2] from 0 to 2 = 4/2 - 0 = 2'),
(217, 1, 23, 45, 'log(ab) =', 'log(a) + log(b)', 'log(a) × log(b)', 'log(a) - log(b)', 'log(a)/log(b)', 'A', 'easy', 2, 'Product rule: log(ab) = log(a) + log(b)'),
(218, 1, 23, 45, 'log(a/b) =', 'log(a) - log(b)', 'log(a) + log(b)', 'log(a)/log(b)', 'log(a) × log(b)', 'A', 'easy', 2, 'Quotient rule: log(a/b) = log(a) - log(b)'),
(219, 1, 23, 45, 'log(a^n) =', 'n·log(a)', 'log(a)^n', 'log(n·a)', 'n+log(a)', 'A', 'easy', 2, 'Power rule: log(a^n) = n × log(a)'),
(220, 1, 23, 45, 'log₁₀(100) =', '2', '10', '100', '1', 'A', 'moderate', 2, 'log₁₀(100) = log₁₀(10²) = 2'),
(221, 1, 23, 46, 'If log(x) = 2, then x =', '100', '2', '10', '4', 'A', 'moderate', 2, 'log₁₀(x) = 2 means x = 10² = 100'),
(222, 1, 23, 45, 'ln(e) =', '1', 'e', '0', '2', 'A', 'moderate', 2, 'Natural log: ln(e) = log_e(e) = 1'),
(223, 1, 24, 47, 'Mean of 2, 4, 6, 8, 10 is:', '6', '5', '7', '8', 'A', 'easy', 2, 'Mean = sum/count = (2+4+6+8+10)/5 = 30/5 = 6'),
(224, 1, 24, 47, 'Median of 3, 1, 4, 2, 5 (arranged) is:', '3', '2', '4', '5', 'A', 'easy', 2, 'Arrange: 1,2,3,4,5. Median (middle value) = 3'),
(225, 1, 24, 47, 'Mode of 2, 3, 3, 5, 5, 5, 7 is:', '5', '3', '7', '2', 'A', 'easy', 2, 'Mode = most frequently occurring value = 5 (appears 3 times)'),
(226, 6, 25, 49, 'Reading comprehension tests:', 'Understanding of passage', 'Grammar only', 'Vocabulary only', 'Spelling', 'A', 'easy', 2, 'Comprehension: ability to read, understand, and interpret text'),
(227, 6, 25, 49, 'Main idea of passage is:', 'Central theme or message', 'First sentence', 'Last sentence', 'Title only', 'A', 'easy', 2, 'Main idea: overall point or central message of passage'),
(228, 6, 25, 50, 'Inference means:', 'Logical conclusion from given information', 'Direct statement', 'Quote', 'Summary', 'A', 'easy', 2, 'Inference: conclusion drawn from evidence and reasoning'),
(229, 6, 25, 49, 'Context clues help determine:', 'Word meaning', 'Spelling', 'Pronunciation', 'Grammar', 'A', 'easy', 2, 'Context clues: surrounding words/sentences that hint at meaning'),
(230, 6, 25, 50, 'Fact is:', 'Verifiable statement', 'Opinion', 'Belief', 'Assumption', 'A', 'moderate', 2, 'Fact: statement that can be proven true or false'),
(231, 6, 25, 50, 'Opinion is:', 'Personal belief or judgment', 'Proven fact', 'Universal truth', 'Data', 'A', 'moderate', 2, 'Opinion: personal view that cannot be proven'),
(232, 6, 25, 49, 'Topic sentence:', 'States main idea of paragraph', 'Last sentence', 'Example sentence', 'Question', 'A', 'moderate', 2, 'Topic sentence: introduces main point of paragraph (usually first)'),
(233, 6, 25, 50, 'Conclusion in passage:', 'Ending that summarizes main points', 'Beginning', 'Middle', 'Introduction', 'A', 'moderate', 2, 'Conclusion: final part wrapping up main ideas'),
(234, 6, 25, 49, 'Supporting details:', 'Evidence backing main idea', 'Main idea', 'Introduction', 'Conclusion', 'A', 'moderate', 2, 'Supporting details: facts, examples, reasons that support main point'),
(235, 6, 25, 50, 'Author\'s purpose can be:', 'To inform, persuade, or entertain', 'Only to inform', 'Only to entertain', 'Only to persuade', 'A', 'moderate', 2, 'Authors write to inform (teach), persuade (convince), or entertain (amuse)'),
(236, 6, 25, 50, 'Tone of passage refers to:', 'Author\'s attitude', 'Length', 'Difficulty', 'Topic', 'A', 'hard', 2, 'Tone: author\'s attitude/feeling conveyed through word choice'),
(237, 6, 25, 50, 'Sequence means:', 'Order of events', 'List of words', 'Type of sentence', 'Paragraph length', 'A', 'moderate', 2, 'Sequence: chronological order or progression of events'),
(238, 6, 25, 49, 'Summarizing involves:', 'Restating main points briefly', 'Copying entire text', 'Changing meaning', 'Adding opinions', 'A', 'moderate', 2, 'Summary: brief restatement of main ideas in own words'),
(239, 6, 25, 50, 'Cause and effect relationship shows:', 'Why something happened and result', 'Only cause', 'Only effect', 'No relationship', 'A', 'hard', 2, 'Cause: reason something happened. Effect: result or consequence.'),
(240, 6, 25, 49, 'Skimming is:', 'Quick reading for main ideas', 'Detailed reading', 'Word-by-word reading', 'Reading backwards', 'A', 'moderate', 2, 'Skimming: rapid reading to get general idea or overview'),
(241, 6, 26, 51, 'Communication is:', 'Exchange of information', 'Speaking only', 'Writing only', 'Listening only', 'A', 'easy', 2, 'Communication: process of sending and receiving information/ideas'),
(242, 6, 26, 51, 'Sender in communication is:', 'Person transmitting message', 'Person receiving', 'Medium', 'Feedback', 'A', 'easy', 2, 'Sender/Source: initiator who encodes and sends message'),
(243, 6, 26, 51, 'Receiver is:', 'Person getting message', 'Person sending', 'Channel', 'Noise', 'A', 'easy', 2, 'Receiver: person who receives and decodes message'),
(244, 6, 26, 51, 'Verbal communication uses:', 'Words (spoken/written)', 'Gestures', 'Facial expressions', 'Body language', 'A', 'easy', 2, 'Verbal: communication using words - oral or written'),
(245, 6, 26, 51, 'Non-verbal communication includes:', 'Body language, gestures, expressions', 'Only words', 'Only writing', 'Only speaking', 'A', 'easy', 2, 'Non-verbal: communication without words (gestures, posture, eye contact)'),
(246, 6, 26, 51, 'Feedback in communication is:', 'Receiver\'s response to sender', 'Initial message', 'Channel', 'Barrier', 'A', 'easy', 2, 'Feedback: receiver\'s reaction/response to message (completes communication loop)'),
(247, 6, 26, 52, 'Barrier to communication is:', 'Obstacle preventing effective communication', 'Channel', 'Message', 'Receiver', 'A', 'easy', 2, 'Barrier: anything that hinders/distorts effective communication'),
(248, 6, 26, 52, 'Noise in communication means:', 'Any interference or disturbance', 'Only sound', 'Loud music', 'Silence', 'A', 'moderate', 2, 'Noise: any interference (physical, psychological, semantic) that distorts message'),
(249, 6, 26, 52, 'Language barrier occurs due to:', 'Different languages or jargon', 'Noise', 'Distance', 'Time', 'A', 'moderate', 2, 'Language barrier: sender and receiver don\'t share common language/terminology'),
(250, 6, 26, 51, 'Channel in communication is:', 'Medium of transmission', 'Message', 'Sender', 'Receiver', 'A', 'moderate', 2, 'Channel/Medium: path message travels (air, email, phone, letter)'),
(251, 6, 26, 52, 'Physical barrier example:', 'Noise, distance, technical problems', 'Language', 'Emotions', 'Culture', 'A', 'moderate', 2, 'Physical barriers: environmental factors (noise, poor connection, distance)'),
(252, 6, 26, 52, 'Psychological barrier:', 'Emotions, prejudices, perception', 'Noise', 'Distance', 'Language', 'A', 'hard', 2, 'Psychological: mental/emotional factors (stress, bias, assumptions) affecting communication'),
(253, 6, 26, 51, 'Two-way communication involves:', 'Message and feedback', 'Only sending', 'Only receiving', 'No feedback', 'A', 'moderate', 2, 'Two-way: interactive communication with feedback (e.g., conversation)'),
(254, 6, 26, 52, 'Semantic barrier relates to:', 'Meaning of words/symbols', 'Physical distance', 'Emotions', 'Culture', 'A', 'hard', 2, 'Semantic: confusion from words with multiple meanings or unclear symbols'),
(255, 6, 26, 51, 'Effective communication requires:', 'Clear message, proper channel, feedback', 'Only sender', 'Only receiver', 'Only message', 'A', 'moderate', 2, 'Effective communication: message understood as intended - needs clarity, appropriate channel, feedback'),
(256, 6, 27, 53, 'Formal letter starts with:', 'Sender\'s address', 'Receiver name', 'Date', 'Subject', 'A', 'easy', 2, 'Format: Sender address → Date → Receiver address → Subject → Salutation → Body'),
(257, 6, 27, 53, 'Business letter salutation:', 'Dear Sir/Madam', 'Hi', 'Hello', 'Hey', 'A', 'easy', 2, 'Formal salutation: Dear Sir/Madam, Dear Mr./Ms. Name'),
(258, 6, 27, 53, 'Subject in letter indicates:', 'Purpose/topic of letter', 'Sender name', 'Date', 'Address', 'A', 'easy', 2, 'Subject: brief line stating what letter is about'),
(259, 6, 27, 54, 'Email subject line should be:', 'Clear and concise', 'Long and detailed', 'Blank', 'Creative', 'A', 'easy', 2, 'Subject: specific, brief description of email content'),
(260, 6, 27, 53, 'Complimentary close in formal letter:', 'Yours sincerely/faithfully', 'Thanks', 'Bye', 'See you', 'A', 'easy', 2, 'Formal closing: Yours sincerely (known person), Yours faithfully (Dear Sir)'),
(261, 6, 27, 53, 'Business letter is written in:', 'Formal language', 'Casual language', 'Slang', 'Abbreviations', 'A', 'easy', 2, 'Business communication: professional, formal, polite, and clear'),
(262, 6, 27, 54, 'CC in email means:', 'Carbon Copy', 'Creative Copy', 'Central Copy', 'Complete Copy', 'A', 'moderate', 2, 'CC: send copy to additional recipients (visible to all)'),
(263, 6, 27, 54, 'BCC in email means:', 'Blind Carbon Copy', 'Back Carbon Copy', 'Basic Copy', 'Bold Copy', 'A', 'moderate', 2, 'BCC: secret copy - recipients don\'t see others in BCC'),
(264, 6, 27, 53, 'Inquiry letter purpose:', 'Request information', 'Place order', 'Make complaint', 'Apply for job', 'A', 'moderate', 2, 'Inquiry/Enquiry letter: requests information about product/service'),
(265, 6, 27, 53, 'Order letter is for:', 'Placing purchase order', 'Requesting info', 'Complaining', 'Replying', 'A', 'moderate', 2, 'Order letter: requests purchase of goods/services with details'),
(266, 6, 27, 53, 'Complaint letter:', 'Reports problem and seeks solution', 'Praises product', 'Places order', 'Requests info', 'A', 'moderate', 2, 'Complaint letter: expresses dissatisfaction and requests remedy'),
(267, 6, 27, 53, 'Reply letter is:', 'Response to received letter', 'First communication', 'Order', 'Complaint', 'A', 'moderate', 2, 'Reply: answers inquiry, acknowledges order, or responds to complaint'),
(268, 6, 27, 54, 'Professional email should avoid:', 'ALL CAPS, emojis, slang', 'Greetings', 'Subject', 'Signature', 'A', 'hard', 2, 'Professional email: proper grammar, no slang/emojis, clear subject, formal tone'),
(269, 6, 27, 53, 'Body of letter contains:', 'Main message/content', 'Sender address', 'Date', 'Signature', 'A', 'easy', 2, 'Body: main content organized in paragraphs (purpose, details, action)'),
(270, 6, 27, 54, 'Email signature typically includes:', 'Name, designation, contact', 'Message', 'Subject', 'Date', 'A', 'moderate', 2, 'Signature: name, title/position, organization, phone, email'),
(271, 6, 28, 55, 'Noun is:', 'Name of person, place, or thing', 'Action word', 'Describing word', 'Joining word', 'A', 'easy', 2, 'Noun: names a person (John), place (Delhi), thing (book), or idea (love)'),
(272, 6, 28, 55, 'Verb is:', 'Action or state word', 'Name word', 'Describing word', 'Position word', 'A', 'easy', 2, 'Verb: shows action (run, write) or state of being (is, am, are)'),
(273, 6, 28, 55, 'Adjective:', 'Describes noun', 'Describes verb', 'Shows action', 'Joins clauses', 'A', 'easy', 2, 'Adjective: describes/modifies noun (big house, red car, happy person)'),
(274, 6, 28, 55, 'Adverb:', 'Describes verb, adjective, or adverb', 'Describes noun', 'Names person', 'Joins words', 'A', 'easy', 2, 'Adverb: modifies verb (quickly), adjective (very tall), adverb (too slowly)'),
(275, 6, 28, 55, 'Pronoun:', 'Replaces noun', 'Names person', 'Shows action', 'Describes noun', 'A', 'easy', 2, 'Pronoun: replaces noun (I, you, he, she, it, they, this, that)'),
(276, 6, 28, 55, 'Preposition:', 'Shows relationship/position', 'Shows action', 'Names thing', 'Describes noun', 'A', 'easy', 2, 'Preposition: position/relationship word (in, on, at, by, with, from, to)'),
(277, 6, 28, 56, 'Present tense indicates:', 'Current action/habit', 'Past action', 'Future action', 'Completed action', 'A', 'easy', 2, 'Present: happening now or regular habit (I write, He plays)'),
(278, 6, 28, 56, 'Past tense indicates:', 'Completed action', 'Current action', 'Future action', 'Continuing action', 'A', 'easy', 2, 'Past: action completed in past (I wrote, He played)'),
(279, 6, 28, 56, 'Future tense indicates:', 'Action yet to happen', 'Current action', 'Past action', 'Completed action', 'A', 'easy', 2, 'Future: will happen later (I will write, He will play)'),
(280, 6, 28, 56, 'Subject-verb agreement: Singular subject takes:', 'Singular verb', 'Plural verb', 'No verb', 'Any verb', 'A', 'moderate', 2, 'Singular subject (He, It) + singular verb (is, has, runs). Plural (They) + plural (are, have, run)'),
(281, 6, 28, 55, 'Article \"a/an\" is used with:', 'Singular countable noun', 'Plural noun', 'Uncountable noun', 'Proper noun', 'A', 'moderate', 2, 'A/An: indefinite articles for singular countable nouns (a book, an apple)'),
(282, 6, 28, 55, 'Conjunction:', 'Joins words/clauses', 'Shows action', 'Names thing', 'Describes noun', 'A', 'easy', 2, 'Conjunction: connects words/phrases/clauses (and, but, or, because, if)'),
(283, 6, 28, 56, '\"He have a car\" is:', 'Incorrect (should be \"has\")', 'Correct', 'Past tense', 'Future tense', 'A', 'moderate', 2, 'Singular subject \"He\" requires singular verb \"has\" not plural \"have\"'),
(284, 6, 28, 55, 'Interjection:', 'Expresses emotion', 'Names person', 'Shows action', 'Joins words', 'A', 'moderate', 2, 'Interjection: sudden emotion (Oh!, Wow!, Alas!, Hurray!)'),
(285, 6, 28, 56, 'Perfect tense uses:', 'Has/have/had + past participle', 'Only base verb', 'Only present form', 'Only future form', 'A', 'hard', 2, 'Perfect: has/have/had + past participle (has written, have seen, had gone)');
INSERT INTO `questions` (`id`, `subject_id`, `chapter_id`, `topic_id`, `question_text`, `option_a`, `option_b`, `option_c`, `option_d`, `correct_answer`, `difficulty`, `marks`, `explanation`) VALUES
(286, 6, 29, 57, 'Correct spelling:', 'Receive', 'Recieve', 'Recive', 'Receve', 'A', 'easy', 2, 'Correct: Receive (i before e except after c)'),
(287, 6, 29, 57, 'Correct spelling:', 'Necessary', 'Neccessary', 'Necesary', 'Neccesary', 'A', 'easy', 2, 'Correct: Necessary (one c, double s)'),
(288, 6, 29, 57, 'Correct spelling:', 'Accommodation', 'Accomodation', 'Acommodation', 'Acomodation', 'A', 'easy', 2, 'Correct: Accommodation (double c, double m)'),
(289, 6, 29, 57, 'Correct spelling:', 'Separate', 'Seperate', 'Seprate', 'Separete', 'A', 'easy', 2, 'Correct: Separate (a-r-a-t-e)'),
(290, 6, 29, 57, 'Correct spelling:', 'Grammar', 'Grammer', 'Gramor', 'Gramer', 'A', 'easy', 2, 'Correct: Grammar (a-r)'),
(291, 6, 29, 58, 'Correct sentence:', 'She is taller than me.', 'She is more taller than me.', 'She is tallest than me.', 'She is tall than me.', 'A', 'moderate', 2, 'Comparative: taller than (not more taller). Superlative: tallest of all.'),
(292, 6, 29, 58, 'Correct sentence:', 'Each student has a book.', 'Each student have a book.', 'Each students has a book.', 'Each students have books.', 'A', 'moderate', 2, '\"Each\" is singular, takes singular verb \"has\" and singular \"student\"'),
(293, 6, 29, 58, 'Correct sentence:', 'Neither of them is coming.', 'Neither of them are coming.', 'Neither of they is coming.', 'Neither they are coming.', 'A', 'moderate', 2, '\"Neither\" is singular subject, takes singular verb \"is\"'),
(294, 6, 29, 58, 'Correct sentence:', 'He has been working since morning.', 'He have been working since morning.', 'He is been working since morning.', 'He was been working since morning.', 'A', 'moderate', 2, 'Present perfect continuous: has/have been + verb-ing'),
(295, 6, 29, 57, 'Correct spelling:', 'Definitely', 'Definately', 'Definitly', 'Defenitely', 'A', 'easy', 2, 'Correct: Definitely (finite-ly)'),
(296, 6, 29, 58, 'Correct sentence:', 'The committee has decided.', 'The committee have decided.', 'The committee is decided.', 'The committee are decided.', 'A', 'hard', 2, 'Collective noun as single unit takes singular verb'),
(297, 6, 29, 58, 'Correct sentence:', 'One of the students is absent.', 'One of the students are absent.', 'One of the student is absent.', 'One of student are absent.', 'A', 'hard', 2, '\"One\" is singular subject (of the students is prepositional phrase)'),
(298, 6, 29, 57, 'Correct spelling:', 'Occurrence', 'Occurence', 'Occurance', 'Occurrance', 'A', 'moderate', 2, 'Correct: Occurrence (double c, double r)'),
(299, 6, 29, 58, 'Correct sentence:', 'I have finished my work.', 'I have finish my work.', 'I has finished my work.', 'I am finished my work.', 'A', 'moderate', 2, 'Present perfect: have/has + past participle (finished)'),
(300, 6, 29, 58, 'Which is grammatically correct?', 'She writes well.', 'She writes good.', 'She write well.', 'She writing well.', 'A', 'moderate', 2, 'Adverb \"well\" modifies verb \"writes\". \"Good\" is adjective.');

-- --------------------------------------------------------

--
-- Table structure for table `session_responses`
--

CREATE TABLE `session_responses` (
  `id` int(11) NOT NULL,
  `session_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `question_id` int(11) NOT NULL,
  `selected_answer` enum('A','B','C','D') DEFAULT NULL,
  `correct_answer` enum('A','B','C','D') NOT NULL,
  `is_correct` tinyint(1) DEFAULT 0,
  `is_skipped` tinyint(1) DEFAULT 0,
  `time_taken_seconds` int(11) DEFAULT 0,
  `difficulty_at_attempt` enum('easy','moderate','hard','advanced','tricky') NOT NULL,
  `performance_score` decimal(4,2) DEFAULT 0.00,
  `question_order` int(11) NOT NULL,
  `answered_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_profiles`
--

CREATE TABLE `student_profiles` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `contact_number` varchar(15) NOT NULL,
  `gender` enum('male','female','other') NOT NULL,
  `dob` date NOT NULL,
  `diploma_branch` varchar(100) NOT NULL,
  `diploma_college_name` varchar(200) NOT NULL,
  `diploma_passing_year` year(4) NOT NULL,
  `diploma_percentage` decimal(5,2) NOT NULL,
  `preparation_level` enum('beginner','intermediate','advanced') NOT NULL DEFAULT 'beginner',
  `target_college` varchar(200) DEFAULT NULL,
  `target_score` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_profiles`
--

INSERT INTO `student_profiles` (`id`, `user_id`, `contact_number`, `gender`, `dob`, `diploma_branch`, `diploma_college_name`, `diploma_passing_year`, `diploma_percentage`, `preparation_level`, `target_college`, `target_score`, `created_at`, `updated_at`) VALUES
(2, 1, '9876543210', 'male', '2005-05-15', 'Computer Engineering', 'Government Polytechnic', '2026', 82.50, 'beginner', NULL, 85, '2026-02-20 10:52:48', '2026-02-20 10:52:48');

-- --------------------------------------------------------

--
-- Table structure for table `student_progress`
--

CREATE TABLE `student_progress` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `total_sessions` int(11) DEFAULT 0,
  `total_questions_attempted` int(11) DEFAULT 0,
  `total_correct` int(11) DEFAULT 0,
  `total_wrong` int(11) DEFAULT 0,
  `overall_accuracy` decimal(5,2) DEFAULT 0.00,
  `avg_time_per_question` decimal(6,2) DEFAULT 0.00,
  `avg_difficulty_reached` enum('easy','moderate','hard','advanced','tricky') DEFAULT 'easy',
  `highest_streak` int(11) DEFAULT 0,
  `overconfidence_count` int(11) DEFAULT 0,
  `last_session_date` date DEFAULT NULL,
  `last_session_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_topic_heatmap`
--

CREATE TABLE `student_topic_heatmap` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `chapter_id` int(11) NOT NULL,
  `topic_id` int(11) NOT NULL,
  `total_attempts` int(11) DEFAULT 0,
  `correct_attempts` int(11) DEFAULT 0,
  `wrong_attempts` int(11) DEFAULT 0,
  `accuracy_percent` decimal(5,2) DEFAULT 0.00,
  `avg_time_seconds` decimal(6,2) DEFAULT 0.00,
  `heat_level` enum('cold','warm','hot','mastered') DEFAULT 'cold',
  `last_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`id`, `name`) VALUES
(1, 'Mathematics'),
(2, 'Physics'),
(3, 'Chemistry'),
(4, 'Computer Fundamentals'),
(5, 'Environmental Science'),
(6, 'English Communication');

-- --------------------------------------------------------

--
-- Table structure for table `topics`
--

CREATE TABLE `topics` (
  `id` int(11) NOT NULL,
  `chapter_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `topics`
--

INSERT INTO `topics` (`id`, `chapter_id`, `name`) VALUES
(1, 1, 'Physical quantities'),
(2, 1, 'Measurement errors'),
(3, 2, 'Newton laws'),
(4, 2, 'Work energy'),
(5, 3, 'Ohms law'),
(6, 3, 'Electric field'),
(7, 4, 'Heat transfer'),
(8, 4, 'Temperature scale'),
(9, 5, 'Wave properties'),
(10, 5, 'Optics laws'),
(11, 6, 'Chemical equations'),
(12, 6, 'Reaction types'),
(13, 7, 'Acid properties'),
(14, 7, 'pH scale'),
(15, 8, 'Metal properties'),
(16, 8, 'Corrosion'),
(17, 9, 'Computer components'),
(18, 9, 'Operating systems'),
(19, 10, 'HTML tags'),
(20, 10, 'Internet basics'),
(21, 11, 'MS Word'),
(22, 11, 'MS Excel'),
(23, 12, 'Ecosystem types'),
(24, 12, 'Food chain'),
(25, 13, 'Air pollution'),
(26, 13, 'Water pollution'),
(27, 14, 'Global warming'),
(28, 14, 'Climate impact'),
(29, 15, 'Solar energy'),
(30, 15, 'Wind energy'),
(31, 16, 'Matrix types'),
(32, 16, 'Determinants'),
(33, 17, 'Trig identities'),
(34, 17, 'Angle measure'),
(35, 18, 'Vector magnitude'),
(36, 18, 'Dot product'),
(37, 19, 'Slope of line'),
(38, 19, 'Equation of circle'),
(39, 20, 'Limit laws'),
(40, 20, 'Function definition'),
(41, 21, 'Derivative rules'),
(42, 21, 'Chain rule'),
(43, 22, 'Integration rules'),
(44, 22, 'Definite integral'),
(45, 23, 'Log laws'),
(46, 23, 'Log equations'),
(47, 24, 'Mean median mode'),
(48, 24, 'Data representation'),
(49, 25, 'Passage comprehension'),
(50, 25, 'Inference'),
(51, 26, 'Verbal communication'),
(52, 26, 'Barriers'),
(53, 27, 'Formal letter'),
(54, 27, 'Email format'),
(55, 28, 'Parts of speech'),
(56, 28, 'Tenses'),
(57, 29, 'Word correction'),
(58, 29, 'Sentence correction');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('student','faculty') NOT NULL,
  `otp_code` varchar(6) DEFAULT NULL,
  `otp_expiry` datetime DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `password`, `role`, `otp_code`, `otp_expiry`, `is_active`, `created_at`) VALUES
(1, 'Rahul Sharma', 'student@ddcet.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'student', NULL, NULL, 1, '2026-02-20 10:52:34');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `chapters`
--
ALTER TABLE `chapters`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subject_id` (`subject_id`);

--
-- Indexes for table `faculty_profiles`
--
ALTER TABLE `faculty_profiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id_faculty` (`user_id`);

--
-- Indexes for table `practice_sessions`
--
ALTER TABLE `practice_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_student_id` (`student_id`),
  ADD KEY `idx_test_type` (`test_type`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subject_id` (`subject_id`),
  ADD KEY `chapter_id` (`chapter_id`),
  ADD KEY `topic_id` (`topic_id`),
  ADD KEY `difficulty` (`difficulty`);

--
-- Indexes for table `session_responses`
--
ALTER TABLE `session_responses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_session_id` (`session_id`),
  ADD KEY `idx_student_id` (`student_id`),
  ADD KEY `idx_is_correct` (`is_correct`),
  ADD KEY `idx_question_id` (`question_id`);

--
-- Indexes for table `student_profiles`
--
ALTER TABLE `student_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user` (`user_id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_diploma_branch` (`diploma_branch`),
  ADD KEY `idx_preparation_level` (`preparation_level`);

--
-- Indexes for table `student_progress`
--
ALTER TABLE `student_progress`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_student_subject` (`student_id`,`subject_id`),
  ADD KEY `subject_id` (`subject_id`),
  ADD KEY `idx_student_id` (`student_id`);

--
-- Indexes for table `student_topic_heatmap`
--
ALTER TABLE `student_topic_heatmap`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_student_topic` (`student_id`,`topic_id`),
  ADD KEY `chapter_id` (`chapter_id`),
  ADD KEY `topic_id` (`topic_id`),
  ADD KEY `idx_student_id` (`student_id`),
  ADD KEY `idx_heat_level` (`heat_level`),
  ADD KEY `idx_subject_id` (`subject_id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `topics`
--
ALTER TABLE `topics`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chapter_id` (`chapter_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `chapters`
--
ALTER TABLE `chapters`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `faculty_profiles`
--
ALTER TABLE `faculty_profiles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `practice_sessions`
--
ALTER TABLE `practice_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=301;

--
-- AUTO_INCREMENT for table `session_responses`
--
ALTER TABLE `session_responses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_profiles`
--
ALTER TABLE `student_profiles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `student_progress`
--
ALTER TABLE `student_progress`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_topic_heatmap`
--
ALTER TABLE `student_topic_heatmap`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `topics`
--
ALTER TABLE `topics`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `chapters`
--
ALTER TABLE `chapters`
  ADD CONSTRAINT `chapters_ibfk_1` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`);

--
-- Constraints for table `faculty_profiles`
--
ALTER TABLE `faculty_profiles`
  ADD CONSTRAINT `faculty_profiles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `practice_sessions`
--
ALTER TABLE `practice_sessions`
  ADD CONSTRAINT `practice_sessions_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `questions_ibfk_1` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`),
  ADD CONSTRAINT `questions_ibfk_2` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`),
  ADD CONSTRAINT `questions_ibfk_3` FOREIGN KEY (`topic_id`) REFERENCES `topics` (`id`);

--
-- Constraints for table `session_responses`
--
ALTER TABLE `session_responses`
  ADD CONSTRAINT `session_responses_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `practice_sessions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `session_responses_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `session_responses_ibfk_3` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`);

--
-- Constraints for table `student_profiles`
--
ALTER TABLE `student_profiles`
  ADD CONSTRAINT `student_profiles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_progress`
--
ALTER TABLE `student_progress`
  ADD CONSTRAINT `student_progress_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_progress_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`);

--
-- Constraints for table `student_topic_heatmap`
--
ALTER TABLE `student_topic_heatmap`
  ADD CONSTRAINT `student_topic_heatmap_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_topic_heatmap_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`),
  ADD CONSTRAINT `student_topic_heatmap_ibfk_3` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`),
  ADD CONSTRAINT `student_topic_heatmap_ibfk_4` FOREIGN KEY (`topic_id`) REFERENCES `topics` (`id`);

--
-- Constraints for table `topics`
--
ALTER TABLE `topics`
  ADD CONSTRAINT `topics_ibfk_1` FOREIGN KEY (`chapter_id`) REFERENCES `chapters` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
