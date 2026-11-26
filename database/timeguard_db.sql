-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Nov 26, 2026 at 10:59 AM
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
-- Database: `timeguard_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `admin_id` varchar(10) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `last_login_date` datetime DEFAULT NULL,
  `created_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`admin_id`, `full_name`, `username`, `password_hash`, `email`, `phone`, `status`, `last_login_date`, `created_date`) VALUES
('A0001', 'ผู้ดูแลระบบ', 'admin', '$2y$10$9Rr0Ygj6nqX5D2bw53pRkey0vTOs.9X04lvLqFJn0pKII0VZa1dVy', 'admin@test.com', '', 'active', '2026-11-26 16:16:52', '2026-09-17');

-- --------------------------------------------------------

--
-- Table structure for table `attendance_logs`
--

CREATE TABLE `attendance_logs` (
  `attendance_id` varchar(10) NOT NULL,
  `user_id` varchar(10) NOT NULL,
  `area_id` varchar(10) NOT NULL,
  `check_type` varchar(20) NOT NULL,
  `check_datetime` datetime NOT NULL,
  `latitude` decimal(10,6) NOT NULL,
  `longitude` decimal(10,6) NOT NULL,
  `verification_method` varchar(50) NOT NULL,
  `zone_status` varchar(20) NOT NULL,
  `device_info` varchar(100) DEFAULT NULL,
  `is_late` tinyint(1) NOT NULL DEFAULT 0,
  `evidence_photo` varchar(255) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `approval_status` varchar(20) NOT NULL,
  `approved_by` varchar(10) DEFAULT NULL,
  `approved_date` datetime DEFAULT NULL,
  `offsite_request_id` varchar(10) DEFAULT NULL
) ;

--
-- Dumping data for table `attendance_logs`
--

INSERT INTO `attendance_logs` (`attendance_id`, `user_id`, `area_id`, `check_type`, `check_datetime`, `latitude`, `longitude`, `verification_method`, `zone_status`, `device_info`, `is_late`, `evidence_photo`, `reason`, `approval_status`, `approved_by`, `approved_date`, `offsite_request_id`) VALUES
('AT00001001', 'E000001001', 'G000001004', 'เข้างาน', '2026-10-11 23:20:41', 16.425839, 102.859733, 'face_recognition', 'outside', 'TimeGuard/android', 1, 'storage/ceddbeb7bc55cc4b299cd4fcf00f64ae2e556916083cd22b.jpg', NULL, 'อนุมัติ', NULL, NULL, 'OS00001001'),
('AT00001002', 'E000001003', 'G000001008', 'เข้างาน', '2026-10-12 20:48:15', 16.425831, 102.859761, 'face_recognition', 'outside', 'TimeGuard/android', 1, 'storage/af015cbc18891bcbc5e4acc916cfd3ec07015e55602ef0f0.jpg', 'ครับ', 'รออนุมัติ', NULL, NULL, 'OS00001002'),
('AT00001003', 'E000001003', 'G000001008', 'ออกงาน', '2026-10-12 20:52:57', 16.425840, 102.859746, 'face_recognition', 'outside', 'TimeGuard/android', 0, 'storage/c9198506d0084a68fa60e65bbf730e3adf6ac67e017a162f.jpg', NULL, 'อนุมัติ', NULL, NULL, 'OS00001002'),
('AT00001004', 'E000001003', 'G000001009', 'เข้างาน', '2026-10-13 20:12:30', 16.425840, 102.859737, 'face_recognition', 'inside', 'TimeGuard/android', 1, 'storage/38069869b5d1925c50ff0222a9296fa128c6b58caf452d85.jpg', 'ไม่ได้สายกูเทส', 'รออนุมัติ', NULL, NULL, NULL),
('AT00001005', 'E000001003', 'G000001009', 'ออกงาน', '2026-10-13 20:20:48', 16.425837, 102.859739, 'face_recognition', 'inside', 'TimeGuard/android', 0, 'storage/c66889cd76dd3d2a188392371dc686f85d9288334958be8a.jpg', NULL, 'อนุมัติ', NULL, NULL, NULL),
('AT00001006', 'E000001003', 'G000001004', 'เข้างาน', '2026-10-15 08:54:20', 16.428989, 102.864964, 'face_recognition', 'inside', 'TimeGuard/android', 0, 'storage/48ddd0d1a4ed559f478e7c8ee44d7aeccd5f40090afe73d8.jpg', NULL, 'อนุมัติ', NULL, NULL, NULL),
('AT00001007', 'E000001001', 'G000001004', 'เข้างาน', '2026-10-15 12:11:44', 16.428832, 102.865024, 'face_recognition', 'inside', 'TimeGuard/android', 1, 'storage/c90cfb94f19587a4fa65fb64ad2fb8edd573c736875328ce.jpg', 'ตื่นสาย', 'รออนุมัติ', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `department_id` varchar(10) NOT NULL,
  `department_name` varchar(100) NOT NULL,
  `department_code` varchar(20) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `created_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`department_id`, `department_name`, `department_code`, `description`, `status`, `created_date`) VALUES
('D000001003', 'ส่วนกลาง', 'Rmuti-kkc', 'มหาลัย', 'active', '2026-10-02'),
('D000001004', 'บริหาร', 'BIT', NULL, 'active', '2026-10-02'),
('D000001005', 'ครุศาสตร์', 'KRU', NULL, 'active', '2026-10-02'),
('D000001006', 'freedom-Khonkaen', 'FDKK', 'เทสระบบ', 'active', '2026-10-12'),
('D000001008', 'สำนักงานdemo', 'demo', NULL, 'active', '2026-11-25'),
('D0001', 'เทคโนโลยีสารสนเทศ', 'IT', 'แผนกตัวอย่าง', 'active', '2026-09-17');

-- --------------------------------------------------------

--
-- Table structure for table `department_work_areas`
--

CREATE TABLE `department_work_areas` (
  `department_area_id` varchar(10) NOT NULL,
  `department_id` varchar(10) NOT NULL,
  `area_id` varchar(10) NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `effective_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `status` varchar(20) NOT NULL
) ;

--
-- Dumping data for table `department_work_areas`
--

INSERT INTO `department_work_areas` (`department_area_id`, `department_id`, `area_id`, `is_primary`, `effective_date`, `end_date`, `status`) VALUES
('DA00001001', 'D0001', 'G000001004', 1, '2026-10-02', NULL, 'active'),
('DA00001002', 'D000001004', 'G000001005', 1, '2026-10-02', NULL, 'active'),
('DA00001003', 'D000001005', 'G000001006', 1, '2026-10-02', NULL, 'active'),
('DA00001004', 'D000001006', 'G000001008', 0, '2026-10-12', NULL, 'active'),
('DA00001006', 'D000001008', 'G000001010', 0, '2026-11-25', NULL, 'active');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `employee_id` varchar(10) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `google_uid` varchar(50) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `department_id` varchar(10) NOT NULL,
  `status` varchar(20) NOT NULL,
  `created_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`employee_id`, `full_name`, `email`, `google_uid`, `phone`, `department_id`, `status`, `created_date`) VALUES
('E000001001', 'iyor', 'testoauth987@gmail.com', '102667219758210119303', '0984344434', 'D0001', 'active', '2026-09-24'),
('E000001002', 'สมศักดิ์ ทดสอบระบบ', 'somsak.test@example.com', NULL, '0812345678', 'D0001', 'active', '2026-10-01'),
('E000001003', 'ฟรีด้อม1', 'freedomkktest@gmail.com', '111894723194271748362', '0985421369', 'D000001006', 'active', '2026-10-12'),
('E000001004', 'demo1', 'oauth3new@gmail.com', '107671181185976702338', '098', 'D000001008', 'active', '2026-11-25'),
('E0001', 'พนักงานตัวอย่าง', 'employee@test.com', NULL, '', 'D0001', 'active', '2026-09-17');

-- --------------------------------------------------------

--
-- Table structure for table `employee_work_areas_legacy`
--

CREATE TABLE `employee_work_areas_legacy` (
  `employee_area_id` varchar(10) NOT NULL,
  `employee_id` varchar(10) NOT NULL,
  `area_id` varchar(10) NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `effective_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `status` varchar(20) NOT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `face_biometrics`
--

CREATE TABLE `face_biometrics` (
  `biometric_id` varchar(10) NOT NULL,
  `user_id` varchar(10) NOT NULL,
  `face_image` varchar(255) NOT NULL,
  `face_encoding` text NOT NULL,
  `registration_date` datetime NOT NULL,
  `approval_status` varchar(20) NOT NULL,
  `approved_by` varchar(10) DEFAULT NULL,
  `approved_date` datetime DEFAULT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `face_biometrics`
--

INSERT INTO `face_biometrics` (`biometric_id`, `user_id`, `face_image`, `face_encoding`, `registration_date`, `approval_status`, `approved_by`, `approved_date`, `status`) VALUES
('F000001001', 'E000001001', 'storage/776b7866a839fd95edd0ffa3b379699db3193b82da99bb9e.jpg', '[-0.08739835023880005,0.12873685359954834,0.05640637129545212,-0.11124372482299805,-0.13336871564388275,-0.008984383195638657,-0.054540619254112244,-0.0795820951461792,0.1664450466632843,-0.07539694011211395,0.29747724533081055,0.012840993702411652,-0.2245132029056549,-0.09034368395805359,-0.07838191092014313,0.2172800600528717,-0.21307191252708435,-0.1548684686422348,-0.050306156277656555,0.043729666620492935,0.08321023732423782,0.02961859107017517,0.004692661575973034,0.06292727589607239,-0.1235865131020546,-0.3476186692714691,-0.08825016766786575,-0.0430852472782135,-0.05161228030920029,-0.04707133769989014,-0.0565059594810009,-0.019265923649072647,-0.1807640790939331,-0.029851645231246948,0.0702088475227356,0.08262094110250473,-0.01665063016116619,-0.11887404322624207,0.14042654633522034,0.008967388421297073,-0.29756224155426025,0.09593944251537323,0.08309586346149445,0.2636246681213379,0.21060866117477417,0.003957133274525404,0.021659621968865395,-0.19283445179462433,0.17168647050857544,-0.1298442780971527,0.04527221992611885,0.17881722748279572,0.05188017711043358,0.02724248170852661,0.014282921329140663,-0.10331141948699951,-0.0184892937541008,0.20812898874282837,-0.13965120911598206,-0.03810643404722214,0.06403429806232452,-0.06203863024711609,-0.021413635462522507,-0.19993934035301208,0.18448323011398315,0.12286921590566635,-0.17411136627197266,-0.2412514090538025,0.1155269593000412,-0.13547100126743317,-0.1331118941307068,0.04561486840248108,-0.1994682103395462,-0.17785727977752686,-0.30876624584198,-0.005393626168370247,0.34833183884620667,0.09996115416288376,-0.2222072035074234,0.05369475483894348,-0.04712005704641342,0.04318084195256233,0.09103783965110779,0.21803675591945648,0.03926810622215271,0.05807565152645111,-0.11291147023439407,-0.026618871837854385,0.2622178792953491,-0.07074031233787537,-0.006012986414134502,0.24716408550739288,-0.02004823461174965,0.04180419445037842,0.028325002640485764,0.04032738134264946,-0.11130847036838531,0.04671507328748703,-0.16430158913135529,-0.024701088666915894,-0.025805478915572166,-0.016348283737897873,-0.021896421909332275,0.09465707838535309,-0.1360415816307068,0.08626914024353027,0.024349499493837357,0.08485421538352966,0.020540371537208557,-0.02675696462392807,-0.04126692935824394,-0.0922287255525589,0.10612332820892334,-0.21481825411319733,0.2725834250450134,0.1277303397655487,0.08293604850769043,0.09615682065486908,0.14606913924217224,0.08633404970169067,-0.04642699658870697,-0.042214300483465195,-0.1823686957359314,-0.01180348452180624,0.07242852449417114,-0.04315865784883499,0.14784783124923706,-0.0260712131857872]', '2026-10-11 23:14:48', 'approved', 'H0001', '2026-10-11 23:15:42', 'active'),
('F000001002', 'E000001003', 'storage/8267b9dc3d04eb2e803248b52493c9f415ab16026cdb4ab6.jpg', '[-0.10699015110731125,0.12104922533035278,0.07208315283060074,0.013874286785721779,-0.0013419381575658917,0.018604833632707596,-0.03219970688223839,-0.18603849411010742,0.1299172341823578,-0.0918983519077301,0.21048666536808014,0.0014502927660942078,-0.24337390065193176,-0.08335284888744354,-0.017871668562293053,0.14598827064037323,-0.18930430710315704,-0.13997790217399597,-0.038642119616270065,0.009606493636965752,0.07854761183261871,0.0014156270772218704,0.04018578678369522,0.06194465607404709,-0.10628856718540192,-0.2734779715538025,-0.12680137157440186,-0.08409902453422546,0.000745926983654499,-0.09932468831539154,-0.014858357608318329,-0.08187997341156006,-0.15476153790950775,0.0069931671023368835,-0.00850996095687151,0.13682834804058075,-0.011800212785601616,-0.07256916165351868,0.20643551647663116,0.027578622102737427,-0.2184390425682068,0.009328318759799004,0.034494295716285706,0.24787646532058716,0.17147953808307648,0.06660178303718567,0.014093655161559582,-0.14044378697872162,0.13063287734985352,-0.22506773471832275,0.058085180819034576,0.12258419394493103,0.08347667753696442,0.08170829713344574,-0.02050495333969593,-0.154023677110672,0.011218220926821232,0.07822845131158829,-0.16156005859375,0.07328520715236664,0.11048077791929245,-0.1429966688156128,-0.0028648385778069496,-0.01260372158139944,0.18496033549308777,0.14683087170124054,-0.1455661654472351,-0.16212362051010132,0.07838474214076996,-0.21232300996780396,-0.14421232044696808,0.08269645273685455,-0.09114363044500351,-0.15626899898052216,-0.3642582297325134,-0.018839024007320404,0.4919391870498657,0.0932643711566925,-0.17752458155155182,-0.03072647750377655,-0.06978896260261536,0.002023434266448021,0.13019771873950958,0.20090515911579132,-0.031056102365255356,0.037859030067920685,-0.13196809589862823,0.017804261296987534,0.2472190260887146,-0.023561835289001465,-0.06337718665599823,0.1728333830833435,-0.009076088666915894,0.12771658599376678,0.015433961525559425,0.10681336373090744,-0.041087016463279724,0.01716899313032627,-0.09434781968593597,-0.012789716012775898,-0.005343933589756489,-0.0026788990944623947,0.032963208854198456,0.07727818936109543,-0.14990167319774628,0.18105988204479218,0.03502039983868599,-0.01979708857834339,0.026858022436499596,0.002765701152384281,-0.12180599570274353,0.012767373584210873,0.1633060723543167,-0.280892014503479,0.21270355582237244,0.20236697793006897,0.0064211031422019005,0.09944826364517212,0.09433744102716446,0.1455652415752411,-0.047106239944696426,-0.021626561880111694,-0.1872955709695816,-0.06239373981952667,0.013990391045808792,0.00216581579297781,0.14337387681007385,-0.0024927230551838875]', '2026-10-12 20:37:10', 'approved', 'H0001', '2026-10-12 20:37:29', 'active'),
('F000001003', 'E000001004', 'storage/e236cb082f6090198632078572dfd398dd576f63369b62e7.jpg', '[-0.16599881649017334,0.08356113731861115,0.03804859146475792,-0.049318768084049225,-0.04020242393016815,-0.06841300427913666,0.02099328115582466,-0.12649859488010406,0.11392169445753098,-0.09810363501310349,0.2852831184864044,-0.099016934633255,-0.20054218173027039,-0.14335207641124725,-0.025505807250738144,0.13669726252555847,-0.18526019155979156,-0.12149220705032349,-0.06918596476316452,0.012112467549741268,0.05062731355428696,-0.06405059248209,0.0037090096157044172,0.08758465945720673,-0.10168308019638062,-0.33119553327560425,-0.05862313508987427,-0.12539181113243103,-0.045831650495529175,-0.005789905320852995,-0.04063679277896881,0.052533045411109924,-0.21088539063930511,-0.0821240022778511,-0.022783931344747543,0.0580449104309082,-0.0020890298765152693,0.06801439821720123,0.16561514139175415,-0.010235412046313286,-0.18612265586853027,0.004017328843474388,0.02126627042889595,0.2769050598144531,0.1905105710029602,0.06875935941934586,-0.005307428538799286,-0.1105787381529808,0.06972293555736542,-0.2249515801668167,-0.02474123239517212,0.1259651780128479,0.12575273215770721,0.01933801919221878,-0.018470345064997673,-0.14202477037906647,0.008725788444280624,0.06670480221509933,-0.143563374876976,0.020075159147381783,0.04963017255067825,-0.09699135273694992,-0.04327786713838577,-0.08282143622636795,0.3100660443305969,0.05236348509788513,-0.1839551031589508,-0.09832814335823059,0.09231099486351013,-0.1493133306503296,-0.04951145127415657,0.045248277485370636,-0.11630275845527649,-0.20850208401679993,-0.3620084822177887,0.07469139248132706,0.35135138034820557,0.12621696293354034,-0.2339162975549698,0.009790108539164066,-0.1388605535030365,0.0256018228828907,0.10483139008283615,0.13925430178642273,-0.05900336056947708,0.0521540641784668,-0.11048067361116409,-0.04567442089319229,0.13947314023971558,-0.063637875020504,0.0015729786828160286,0.23448634147644043,-0.011081688106060028,0.08133947104215622,-0.0022712135687470436,-0.026535499840974808,-0.07584735751152039,0.014885477721691132,-0.15059849619865417,0.032908517867326736,-0.01972287893295288,-0.024655252695083618,0.011320282705128193,0.08775019645690918,-0.16255344450473785,0.08034511655569077,-0.025957025587558746,-0.002444968093186617,-0.019237415865063667,-0.021487750113010406,-0.08460201323032379,-0.11557567864656448,0.09252839535474777,-0.2464272379875183,0.13206173479557037,0.2076045423746109,0.08023770898580551,0.14227403700351715,0.15197090804576874,0.03760141506791115,-0.0349329449236393,0.060208700597286224,-0.18012025952339172,0.029267719015479088,0.14105837047100067,-0.06160958856344223,0.07820076495409012,-0.025704434141516685]', '2026-11-25 10:33:22', 'approved', 'H0001', '2026-11-25 10:33:59', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `geofence_areas`
--

CREATE TABLE `geofence_areas` (
  `area_id` varchar(10) NOT NULL,
  `area_name` varchar(100) NOT NULL,
  `polygon_coordinates` text NOT NULL,
  `center_latitude` decimal(10,6) NOT NULL,
  `center_longitude` decimal(10,6) NOT NULL,
  `status` varchar(20) NOT NULL,
  `created_date` datetime NOT NULL
) ;

--
-- Dumping data for table `geofence_areas`
--

INSERT INTO `geofence_areas` (`area_id`, `area_name`, `polygon_coordinates`, `center_latitude`, `center_longitude`, `status`, `created_date`) VALUES
('G000001003', 'rmuti-kkc', '[{\"lat\":16.428150019691625,\"lng\":102.86150336265565},{\"lat\":16.427812994623693,\"lng\":102.86531478166583},{\"lat\":16.429509881085146,\"lng\":102.86552895571643},{\"lat\":16.429746568440013,\"lng\":102.86429245736055},{\"lat\":16.430474637517516,\"lng\":102.86438365246708},{\"lat\":16.43056982655921,\"lng\":102.86406715180333},{\"lat\":16.43325420573978,\"lng\":102.86523431539537},{\"lat\":16.433485743257993,\"lng\":102.8638529777527},{\"lat\":16.431872692812064,\"lng\":102.8626647591591},{\"lat\":16.43202447962903,\"lng\":102.86222487688067}]', 16.430690, 102.863907, 'active', '2026-10-02 13:01:39'),
('G000001004', 'ตึกสาขา', '[{\"lat\":16.429111124824498,\"lng\":102.86465764045717},{\"lat\":16.429039089337532,\"lng\":102.8652048110962},{\"lat\":16.428596585045977,\"lng\":102.86513507366182},{\"lat\":16.428653184488304,\"lng\":102.86462545394899}]', 16.428850, 102.864906, 'active', '2026-10-02 13:22:50'),
('G000001005', 'BIT', '[{\"lat\":16.430150491021134,\"lng\":102.86315560340883},{\"lat\":16.430150491021134,\"lng\":102.86378324031831},{\"lat\":16.429857205083188,\"lng\":102.86372959613801},{\"lat\":16.429857205083188,\"lng\":102.86312878131868}]', 16.430004, 102.863449, 'active', '2026-10-02 15:03:36'),
('G000001006', 'KRU main', '[{\"lat\":16.430146431007742,\"lng\":102.86316096782686},{\"lat\":16.430146431007742,\"lng\":102.8637805581093},{\"lat\":16.42985829043493,\"lng\":102.863726913929},{\"lat\":16.42986343580604,\"lng\":102.8631314635277}]', 16.430004, 102.863450, 'active', '2026-10-02 15:04:45'),
('G000001008', 'freedomna', '[{\"lat\":16.42789286929606,\"lng\":102.85913228988649},{\"lat\":16.42729599928457,\"lng\":102.86584854125977},{\"lat\":16.423323679754258,\"lng\":102.8654193878174},{\"lat\":16.424579188484312,\"lng\":102.85724401474}]', 16.425773, 102.861911, 'active', '2026-10-12 20:39:40'),
('G000001009', 'sub freedomm', '[{\"lat\":16.427728215682887,\"lng\":102.85919666290283},{\"lat\":16.42702843627054,\"lng\":102.86563396453859},{\"lat\":16.423611830015894,\"lng\":102.86518335342407},{\"lat\":16.424723262737906,\"lng\":102.85752296447754}]', 16.425773, 102.861884, 'active', '2026-10-13 19:59:22'),
('G000001010', 'demo', '[{\"lat\":16.430631179927488,\"lng\":102.86561338938553},{\"lat\":16.430569435709053,\"lng\":102.86641791199999},{\"lat\":16.429879957270195,\"lng\":102.86643936593636},{\"lat\":16.429921120230745,\"lng\":102.86554902757636}]', 16.430250, 102.866005, 'active', '2026-11-25 10:29:07');

-- --------------------------------------------------------

--
-- Table structure for table `human_resources`
--

CREATE TABLE `human_resources` (
  `hr_id` varchar(10) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `last_login_date` datetime DEFAULT NULL,
  `created_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `human_resources`
--

INSERT INTO `human_resources` (`hr_id`, `full_name`, `username`, `password_hash`, `email`, `phone`, `status`, `last_login_date`, `created_date`) VALUES
('H0001', 'เจ้าหน้าที่บุคคล', 'hr', '$2y$10$9Rr0Ygj6nqX5D2bw53pRkey0vTOs.9X04lvLqFJn0pKII0VZa1dVy', 'hr@test.com', '', 'active', '2026-11-25 15:33:25', '2026-09-17');

-- --------------------------------------------------------

--
-- Table structure for table `offsite_work_requests`
--

CREATE TABLE `offsite_work_requests` (
  `offsite_request_id` varchar(10) NOT NULL,
  `employee_id` varchar(10) NOT NULL,
  `request_date` datetime NOT NULL,
  `work_date_start` date NOT NULL,
  `work_date_end` date NOT NULL,
  `location_description` varchar(255) NOT NULL,
  `reason` varchar(255) NOT NULL,
  `approval_status` varchar(20) NOT NULL,
  `approved_by` varchar(10) DEFAULT NULL,
  `approved_date` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `offsite_work_requests`
--

INSERT INTO `offsite_work_requests` (`offsite_request_id`, `employee_id`, `request_date`, `work_date_start`, `work_date_end`, `location_description`, `reason`, `approval_status`, `approved_by`, `approved_date`) VALUES
('OS00001001', 'E000001001', '2026-10-11 23:17:40', '2026-10-11', '2026-10-11', 'บ้าน', 'อยากนอน', 'อนุมัติ', 'S0001', '2026-10-11 23:19:22'),
('OS00001002', 'E000001003', '2026-10-12 20:46:46', '2026-10-12', '2026-10-12', 'ไปไสก็ได้', 'ไปพบแพทย์นะ\nเวลาออก 20:00 น. • เวลากลับ 22:00 น.', 'อนุมัติ', 'S000001001', '2026-10-12 20:46:55'),
('OS00001003', 'E000001003', '2026-11-08 10:10:23', '2026-11-08', '2026-11-08', 'ไปไหนก็ได้', 'ไปเฉยๆหนิ\nเวลาออก 13:00 น. • เวลากลับ 16:30 น.', 'อนุมัติ', 'S0001', '2026-11-08 10:11:06'),
('OS00001004', 'E000001004', '2026-11-25 10:37:51', '2026-11-25', '2026-11-30', 'ไปพบลูกค้า', 'ไปเสนอโปรเจ็ค\nเวลาออก 13:00 น. • เวลากลับ 16:30 น.', 'อนุมัติ', 'S000001002', '2026-11-25 10:40:14');

-- --------------------------------------------------------

--
-- Table structure for table `supervisors`
--

CREATE TABLE `supervisors` (
  `supervisor_id` varchar(10) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `department_id` varchar(10) NOT NULL,
  `status` varchar(20) NOT NULL,
  `last_login_date` datetime DEFAULT NULL,
  `created_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `supervisors`
--

INSERT INTO `supervisors` (`supervisor_id`, `full_name`, `username`, `password_hash`, `email`, `phone`, `department_id`, `status`, `last_login_date`, `created_date`) VALUES
('S000001001', 'freedom lead1', 'freedom1', '$2y$10$QiG.pncCKYkrfnnmzL4YFucah/rFh1WuFXeskE9Sa.mA3C6NwJPFS', 'freedomlead1@gmail.com', '0988883676', 'D000001006', 'active', '2026-11-24 10:40:50', '2026-10-12'),
('S000001002', 'leaderdemo', 'leaderdem', '$2y$10$O8/Ld413Rs8L4Z31VpML0.x4Ehs3jmjGmvv00rnJk0jmM6Llyfs3a', 'leader@demo.com', '098', 'D000001008', 'active', '2026-11-25 15:43:52', '2026-11-25'),
('S0001', 'หัวหน้างาน', 'supervisor', '$2y$10$9Rr0Ygj6nqX5D2bw53pRkey0vTOs.9X04lvLqFJn0pKII0VZa1dVy', 'supervisor@test.com', '', 'D0001', 'active', '2026-11-25 15:39:41', '2026-09-17');

-- --------------------------------------------------------

--
-- Table structure for table `system_configurations`
--

CREATE TABLE `system_configurations` (
  `config_id` varchar(10) NOT NULL,
  `config_name` varchar(100) NOT NULL,
  `start_time` time DEFAULT NULL,
  `start_late` time DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `updated_date` datetime NOT NULL,
  `config_type` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `system_configurations`
--

INSERT INTO `system_configurations` (`config_id`, `config_name`, `start_time`, `start_late`, `description`, `updated_date`, `config_type`) VALUES
('CFG0001', 'เวลาปฏิบัติงาน', '09:00:00', '09:15:00', 'ค่าเริ่มต้น', '2026-10-13 14:34:26', 'attendance');

-- --------------------------------------------------------

--
-- Table structure for table `tech_auth_tokens`
--

CREATE TABLE `tech_auth_tokens` (
  `token_hash` char(64) NOT NULL,
  `employee_id` varchar(10) DEFAULT NULL,
  `admin_id` varchar(10) DEFAULT NULL,
  `hr_id` varchar(10) DEFAULT NULL,
  `supervisor_id` varchar(10) DEFAULT NULL,
  `expires_at` datetime NOT NULL
) ;

--
-- Dumping data for table `tech_auth_tokens`
--

INSERT INTO `tech_auth_tokens` (`token_hash`, `employee_id`, `admin_id`, `hr_id`, `supervisor_id`, `expires_at`) VALUES
('1c3f40df74c1f0ee571b3ee53a626af663fe4e0cb7e4cbed7919ef7a647e941e', 'E000001001', NULL, NULL, NULL, '2026-10-22 12:10:11'),
('6907fe3817538081f9cf46f5b1316a4edb3a25ee4eb86c6e8d88eae9b45be61b', 'E000001001', NULL, NULL, NULL, '2026-12-02 10:47:39'),
('91eb8969f2dee42e96d334c3a6cad07d2bdcdb407d761ef1b29645f1a91b82b5', 'E000001001', NULL, NULL, NULL, '2026-10-18 23:42:16'),
('bf5e0a4d98f80d1727cba10844160e5bcc244059ce1865544298a3ab4af8845f', 'E000001003', NULL, NULL, NULL, '2026-11-15 10:09:51');

-- --------------------------------------------------------

--
-- Table structure for table `tech_id_sequences`
--

CREATE TABLE `tech_id_sequences` (
  `prefix` varchar(3) NOT NULL,
  `next_value` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tech_id_sequences`
--

INSERT INTO `tech_id_sequences` (`prefix`, `next_value`) VALUES
('AT', 1007),
('CFG', 1000),
('D', 1008),
('DA', 1006),
('E', 1004),
('F', 1003),
('G', 1010),
('OS', 1004),
('S', 1002);

-- --------------------------------------------------------

--
-- Table structure for table `tech_login_attempts`
--

CREATE TABLE `tech_login_attempts` (
  `attempt_key` char(64) NOT NULL,
  `attempts` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `window_start` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tech_login_attempts`
--

INSERT INTO `tech_login_attempts` (`attempt_key`, `attempts`, `window_start`) VALUES
('04942410b4de95d0e503c205acc0fc014817085e8c59bdd5be19b1184f9c0966', 1, '2026-10-02 12:59:38'),
('238a413e52964697d82f559814f3c249fdbfc82607de017ae8081b3732efde46', 1, '2026-10-11 23:42:15'),
('760ebf4d624bf0f0ff1b8c632df37e0e01153206edfc20c78a53fa2878ac979e', 1, '2026-10-15 12:10:10'),
('81473a890707bfd8c063cb04da028f012d148f99be7695890361c127b2ac09a5', 2, '2026-11-25 10:32:58'),
('ae13340f3be80f7c19d6905597ca0fae3d5eb6af9a734d8cc5aad34e9fd7fc87', 1, '2026-10-12 20:36:16'),
('d912738e15c3af4c4129eb53f69a68b44a8edfb47e98387ff9d7de66d21007a9', 2, '2026-11-08 10:09:18');

-- --------------------------------------------------------

--
-- Table structure for table `tech_notifications`
--

CREATE TABLE `tech_notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` varchar(10) NOT NULL,
  `title` varchar(200) NOT NULL,
  `body` text NOT NULL,
  `read_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tech_notifications`
--

INSERT INTO `tech_notifications` (`id`, `employee_id`, `title`, `body`, `read_at`, `created_at`) VALUES
(1, 'E000001001', 'ส่งภาพใบหน้าเพื่อลงทะเบียนแล้ว', 'กรุณารอ HR ตรวจสอบและอนุมัติ', NULL, '2026-10-11 23:14:48'),
(2, 'E000001001', 'แจ้งผลการอนุมัติ', 'approved', NULL, '2026-10-11 23:15:42'),
(3, 'E000001001', 'ส่งคำขอนอกพื้นที่แล้ว', 'บ้าน', NULL, '2026-10-11 23:17:40'),
(4, 'E000001001', 'แจ้งผลการอนุมัติ', 'อนุมัติ', NULL, '2026-10-11 23:19:22'),
(5, 'E000001001', 'ลงเวลาเข้างานสำเร็จ', '11/10/2026 23:20:41', NULL, '2026-10-11 23:20:41'),
(6, 'E000001003', 'ส่งภาพใบหน้าเพื่อลงทะเบียนแล้ว', 'กรุณารอ HR ตรวจสอบและอนุมัติ', '2026-11-08 11:59:05', '2026-10-12 20:37:10'),
(7, 'E000001003', 'แจ้งผลการอนุมัติ', 'approved', '2026-10-12 20:45:16', '2026-10-12 20:37:29'),
(8, 'E000001003', 'ส่งคำขอนอกพื้นที่แล้ว', 'ไปไสก็ได้', '2026-10-12 20:47:17', '2026-10-12 20:46:46'),
(9, 'E000001003', 'แจ้งผลการอนุมัติ', 'อนุมัติ', '2026-10-12 20:47:15', '2026-10-12 20:46:55'),
(10, 'E000001003', 'ลงเวลาเข้างานสำเร็จ', '12/10/2026 20:48:15', '2026-11-08 11:57:41', '2026-10-12 20:48:15'),
(11, 'E000001003', 'ลงเวลาออกงานสำเร็จ', '12/10/2026 20:52:57', '2026-11-08 11:57:25', '2026-10-12 20:52:57'),
(12, 'E000001003', 'ลงเวลาเข้างานสำเร็จ', '13/10/2026 20:12:30', '2026-11-08 11:57:20', '2026-10-13 20:12:30'),
(13, 'E000001003', 'ลงเวลาออกงานสำเร็จ', '13/10/2026 20:20:48', '2026-11-08 11:57:07', '2026-10-13 20:20:48'),
(14, 'E000001003', 'ลงเวลาเข้างานสำเร็จ', '15/10/2026 08:54:20', '2026-11-08 10:16:32', '2026-10-15 08:54:20'),
(15, 'E000001001', 'ลงเวลาเข้างานสำเร็จ', '15/10/2026 12:11:44', NULL, '2026-10-15 12:11:44'),
(16, 'E000001003', 'ส่งคำขอนอกพื้นที่แล้ว', 'ไปไหนก็ได้', '2026-11-08 10:11:15', '2026-11-08 10:10:23'),
(17, 'E000001003', 'แจ้งผลการอนุมัติ', 'อนุมัติ', '2026-11-08 10:11:12', '2026-11-08 10:11:06'),
(18, 'E000001004', 'ส่งภาพใบหน้าเพื่อลงทะเบียนแล้ว', 'กรุณารอ HR ตรวจสอบและอนุมัติ', NULL, '2026-11-25 10:33:22'),
(19, 'E000001004', 'แจ้งผลการอนุมัติ', 'approved', NULL, '2026-11-25 10:33:59'),
(20, 'E000001004', 'ส่งคำขอนอกพื้นที่แล้ว', 'ไปพบลูกค้า', NULL, '2026-11-25 10:37:51'),
(21, 'E000001004', 'แจ้งผลการอนุมัติ', 'อนุมัติ', '2026-11-25 10:40:27', '2026-11-25 10:40:14');

-- --------------------------------------------------------

--
-- Table structure for table `tech_web_audit_logs`
--

CREATE TABLE `tech_web_audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `actor_id` varchar(10) NOT NULL,
  `actor_role` varchar(20) NOT NULL,
  `action` varchar(30) NOT NULL,
  `entity` varchar(40) NOT NULL,
  `record_id` varchar(10) NOT NULL,
  `changed_fields` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tech_web_audit_logs`
--

INSERT INTO `tech_web_audit_logs` (`id`, `actor_id`, `actor_role`, `action`, `entity`, `record_id`, `changed_fields`, `created_at`) VALUES
(1, 'A0001', 'admin', 'create', 'departments', 'D000001001', '[\"department_id\",\"department_name\",\"department_code\",\"description\",\"status\",\"created_date\"]', '2026-10-01 23:53:57'),
(2, 'A0001', 'admin', 'update', 'settings', 'CFG0001', '[\"config_name\",\"config_type\",\"start_time\",\"start_late\",\"description\",\"updated_date\"]', '2026-10-01 23:53:57'),
(3, 'H0001', 'hr', 'create', 'employees', 'E000001002', '[\"employee_id\",\"full_name\",\"email\",\"phone\",\"google_uid\",\"department_id\",\"status\",\"created_date\"]', '2026-10-01 23:53:57'),
(4, 'A0001', 'admin', 'link', 'employees', 'E0001', '[\"google_uid\"]', '2026-10-01 23:54:30'),
(5, 'A0001', 'admin', 'create', 'departments', 'D000001002', '[\"department_id\",\"department_name\",\"department_code\",\"description\",\"status\",\"created_date\"]', '2026-10-01 23:54:30'),
(6, 'A0001', 'admin', 'update', 'settings', 'CFG0001', '[\"config_name\",\"config_type\",\"start_time\",\"start_late\",\"description\",\"updated_date\"]', '2026-10-01 23:54:31'),
(8, 'H0001', 'hr', 'create', 'geofences', 'G000001002', '[\"area_id\",\"area_name\",\"department_id\",\"status\",\"center_latitude\",\"center_longitude\",\"polygon_coordinates\",\"created_date\"]', '2026-10-02 09:27:14'),
(9, 'H0001', 'hr', 'create', 'departments', 'D000001003', '[\"department_id\",\"department_name\",\"department_code\",\"description\",\"status\",\"created_date\"]', '2026-10-02 10:01:20'),
(10, 'H0001', 'hr', 'update', 'geofences', 'G000001002', '[\"area_name\",\"department_id\",\"status\",\"center_latitude\",\"center_longitude\",\"polygon_coordinates\"]', '2026-10-02 10:01:40'),
(11, 'H0001', 'hr', 'update', 'geofences', 'G000001002', '[\"area_name\",\"department_id\",\"status\",\"center_latitude\",\"center_longitude\",\"polygon_coordinates\"]', '2026-10-02 12:28:06'),
(12, 'H0001', 'hr', 'update', 'geofences', 'G0001', '[\"area_name\",\"department_id\",\"status\",\"center_latitude\",\"center_longitude\",\"polygon_coordinates\"]', '2026-10-02 12:30:25'),
(13, 'H0001', 'hr', 'update', 'geofences', 'G0001', '[\"area_name\",\"department_id\",\"status\",\"center_latitude\",\"center_longitude\",\"polygon_coordinates\"]', '2026-10-02 12:42:14'),
(14, 'H0001', 'hr', 'delete', 'work_areas', 'DA00000001', '[]', '2026-10-02 12:44:47'),
(15, 'H0001', 'hr', 'delete', 'geofences', 'G0001', '[]', '2026-10-02 12:57:11'),
(16, 'H0001', 'hr', 'delete', 'geofences', 'G000001002', '[]', '2026-10-02 13:00:17'),
(17, 'H0001', 'hr', 'create', 'geofences', 'G000001003', '[\"area_id\",\"area_name\",\"department_id\",\"status\",\"center_latitude\",\"center_longitude\",\"polygon_coordinates\",\"created_date\"]', '2026-10-02 13:01:39'),
(18, 'H0001', 'hr', 'update', 'map_layers', 'G000001003', '[\"campus_area_id\"]', '2026-10-02 13:08:27'),
(19, 'H0001', 'hr', 'create', 'geofences', 'G000001004', '[\"area_name\",\"department_id\",\"polygon_coordinates\",\"status\"]', '2026-10-02 13:22:50'),
(20, 'H0001', 'hr', 'create', 'work_areas', 'DA00001001', '[\"department_id\",\"area_id\",\"is_primary\",\"effective_date\",\"end_date\",\"status\"]', '2026-10-02 13:22:50'),
(21, 'H0001', 'hr', 'create', 'departments', 'D000001004', '[\"department_id\",\"department_name\",\"department_code\",\"description\",\"status\",\"created_date\"]', '2026-10-02 15:02:06'),
(22, 'H0001', 'hr', 'create', 'geofences', 'G000001005', '[\"area_name\",\"department_id\",\"polygon_coordinates\",\"status\"]', '2026-10-02 15:03:36'),
(23, 'H0001', 'hr', 'create', 'work_areas', 'DA00001002', '[\"department_id\",\"area_id\",\"is_primary\",\"effective_date\",\"end_date\",\"status\"]', '2026-10-02 15:03:36'),
(24, 'H0001', 'hr', 'create', 'departments', 'D000001005', '[\"department_id\",\"department_name\",\"department_code\",\"description\",\"status\",\"created_date\"]', '2026-10-02 15:04:09'),
(25, 'H0001', 'hr', 'create', 'geofences', 'G000001006', '[\"area_name\",\"department_id\",\"polygon_coordinates\",\"status\"]', '2026-10-02 15:04:45'),
(26, 'H0001', 'hr', 'create', 'work_areas', 'DA00001003', '[\"department_id\",\"area_id\",\"is_primary\",\"effective_date\",\"end_date\",\"status\"]', '2026-10-02 15:04:45'),
(27, 'H0001', 'hr', 'approve', 'biometrics', 'F000001001', '[\"approval_status\",\"approved_by\",\"approved_date\"]', '2026-10-11 23:15:42'),
(28, 'S0001', 'supervisor', 'approve', 'offsite', 'OS00001001', '[\"approval_status\",\"approved_by\",\"approved_date\"]', '2026-10-11 23:19:22'),
(29, 'H0001', 'hr', 'create', 'departments', 'D000001006', '[\"department_id\",\"department_name\",\"department_code\",\"description\",\"status\",\"created_date\"]', '2026-10-12 20:20:45'),
(30, 'H0001', 'hr', 'create', 'employees', 'E000001003', '[\"employee_id\",\"full_name\",\"email\",\"phone\",\"google_uid\",\"department_id\",\"status\",\"created_date\"]', '2026-10-12 20:24:46'),
(31, 'A0001', 'admin', 'create', 'supervisors', 'S000001001', '[\"supervisor_id\",\"full_name\",\"email\",\"phone\",\"username\",\"password_hash\",\"status\",\"department_id\",\"created_date\"]', '2026-10-12 20:26:32'),
(32, 'H0001', 'hr', 'create', 'geofences', 'G000001007', '[\"area_id\",\"area_name\",\"department_id\",\"status\",\"center_latitude\",\"center_longitude\",\"polygon_coordinates\",\"created_date\"]', '2026-10-12 20:35:36'),
(33, 'H0001', 'hr', 'approve', 'biometrics', 'F000001002', '[\"approval_status\",\"approved_by\",\"approved_date\"]', '2026-10-12 20:37:29'),
(34, 'H0001', 'hr', 'create', 'geofences', 'G000001008', '[\"area_name\",\"department_id\",\"polygon_coordinates\",\"status\"]', '2026-10-12 20:39:40'),
(35, 'H0001', 'hr', 'create', 'work_areas', 'DA00001004', '[\"department_id\",\"area_id\",\"is_primary\",\"effective_date\",\"end_date\",\"status\"]', '2026-10-12 20:39:40'),
(36, 'H0001', 'hr', 'delete', 'geofences', 'G000001007', '[]', '2026-10-12 20:40:44'),
(37, 'S000001001', 'supervisor', 'approve', 'offsite', 'OS00001002', '[\"approval_status\",\"approved_by\",\"approved_date\"]', '2026-10-12 20:46:55'),
(38, 'A0001', 'admin', 'update', 'settings', 'CFG0001', '[\"config_name\",\"config_type\",\"start_time\",\"start_late\",\"description\",\"updated_date\"]', '2026-10-13 14:34:26'),
(39, 'H0001', 'hr', 'update', 'map_layers', 'G000001008', '[\"campus_area_id\"]', '2026-10-13 19:55:56'),
(40, 'H0001', 'hr', 'update', 'map_layers', 'G000001003', '[\"campus_area_id\"]', '2026-10-13 19:57:55'),
(41, 'H0001', 'hr', 'update', 'map_layers', 'G000001008', '[\"campus_area_id\"]', '2026-10-13 19:58:10'),
(42, 'H0001', 'hr', 'create', 'geofences', 'G000001009', '[\"area_name\",\"department_id\",\"polygon_coordinates\",\"status\"]', '2026-10-13 19:59:22'),
(43, 'H0001', 'hr', 'create', 'work_areas', 'DA00001005', '[\"department_id\",\"area_id\",\"is_primary\",\"effective_date\",\"end_date\",\"status\"]', '2026-10-13 19:59:22'),
(44, 'H0001', 'hr', 'update', 'map_layers', 'G000001003', '[\"campus_area_id\"]', '2026-10-15 08:47:12'),
(45, 'H0001', 'hr', 'update', 'employees', 'E000001003', '[\"full_name\",\"email\",\"phone\",\"google_uid\",\"department_id\",\"status\"]', '2026-10-15 08:47:30'),
(46, 'H0001', 'hr', 'update', 'employees', 'E000001003', '[\"full_name\",\"email\",\"phone\",\"google_uid\",\"department_id\",\"status\"]', '2026-10-15 08:48:03'),
(47, 'S0001', 'supervisor', 'approve', 'offsite', 'OS00001003', '[\"approval_status\",\"approved_by\",\"approved_date\"]', '2026-11-08 10:11:06'),
(48, 'H0001', 'hr', 'create', 'departments', 'D000001007', '[\"department_id\",\"department_name\",\"department_code\",\"description\",\"status\",\"created_date\"]', '2026-11-24 10:39:05'),
(49, 'H0001', 'hr', 'update', 'employees', 'E000001003', '[\"full_name\",\"email\",\"phone\",\"google_uid\",\"department_id\",\"status\"]', '2026-11-24 10:40:07'),
(50, 'H0001', 'hr', 'update', 'map_layers', 'G000001006', '[\"campus_area_id\"]', '2026-11-24 11:08:57'),
(51, 'H0001', 'hr', 'update', 'map_layers', 'G000001003', '[\"campus_area_id\"]', '2026-11-24 11:09:16'),
(52, 'H0001', 'hr', 'update', 'map_layers', 'G000001008', '[\"campus_area_id\"]', '2026-11-24 11:18:20'),
(53, 'H0001', 'hr', 'update', 'map_layers', 'G000001003', '[\"campus_area_id\"]', '2026-11-24 11:18:37'),
(54, 'A0001', 'admin', 'update', 'geofences', 'G000001009', '[\"area_name\",\"status\",\"center_latitude\",\"center_longitude\",\"polygon_coordinates\"]', '2026-11-25 10:03:49'),
(55, 'A0001', 'admin', 'create', 'geofences', 'G000001010', '[\"area_id\",\"area_name\",\"status\",\"center_latitude\",\"center_longitude\",\"polygon_coordinates\",\"created_date\"]', '2026-11-25 10:29:07'),
(56, 'A0001', 'admin', 'create', 'departments', 'D000001008', '[\"department_id\",\"department_name\",\"department_code\",\"description\",\"status\",\"created_date\"]', '2026-11-25 10:29:26'),
(57, 'A0001', 'admin', 'create', 'employees', 'E000001004', '[\"employee_id\",\"full_name\",\"email\",\"phone\",\"google_uid\",\"department_id\",\"status\",\"created_date\"]', '2026-11-25 10:32:40'),
(58, 'H0001', 'hr', 'approve', 'biometrics', 'F000001003', '[\"approval_status\",\"approved_by\",\"approved_date\"]', '2026-11-25 10:33:59'),
(59, 'A0001', 'admin', 'create', 'supervisors', 'S000001002', '[\"supervisor_id\",\"full_name\",\"email\",\"phone\",\"username\",\"password_hash\",\"status\",\"department_id\",\"created_date\"]', '2026-11-25 10:39:25'),
(60, 'S000001002', 'supervisor', 'approve', 'offsite', 'OS00001004', '[\"approval_status\",\"approved_by\",\"approved_date\"]', '2026-11-25 10:40:14'),
(61, 'A0001', 'admin', 'delete', 'work_areas', 'DA00001005', '[]', '2026-11-25 15:04:14'),
(62, 'A0001', 'admin', 'create', 'work_areas', 'DA00001006', '[\"department_area_id\",\"department_id\",\"area_id\",\"is_primary\",\"effective_date\",\"end_date\",\"status\"]', '2026-11-25 15:07:04'),
(63, 'A0001', 'admin', 'update', 'supervisors', 'S000001002', '[\"full_name\",\"email\",\"phone\",\"username\",\"password_hash\",\"status\",\"department_id\"]', '2026-11-25 15:43:24');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `attendance_logs`
--
ALTER TABLE `attendance_logs`
  ADD PRIMARY KEY (`attendance_id`),
  ADD KEY `area_id` (`area_id`),
  ADD KEY `approved_by` (`approved_by`),
  ADD KEY `offsite_request_id` (`offsite_request_id`),
  ADD KEY `attendance_lookup` (`user_id`,`check_datetime`,`check_type`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`department_id`),
  ADD UNIQUE KEY `department_code` (`department_code`);

--
-- Indexes for table `department_work_areas`
--
ALTER TABLE `department_work_areas`
  ADD PRIMARY KEY (`department_area_id`),
  ADD KEY `department_area_geofence_fk` (`area_id`),
  ADD KEY `department_assignment_lookup` (`department_id`,`status`,`effective_date`,`end_date`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`employee_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `google_uid` (`google_uid`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `employee_work_areas_legacy`
--
ALTER TABLE `employee_work_areas_legacy`
  ADD PRIMARY KEY (`employee_area_id`),
  ADD KEY `area_id` (`area_id`),
  ADD KEY `assignment_lookup` (`employee_id`,`status`,`effective_date`,`end_date`);

--
-- Indexes for table `face_biometrics`
--
ALTER TABLE `face_biometrics`
  ADD PRIMARY KEY (`biometric_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `approved_by` (`approved_by`);

--
-- Indexes for table `geofence_areas`
--
ALTER TABLE `geofence_areas`
  ADD PRIMARY KEY (`area_id`);

--
-- Indexes for table `human_resources`
--
ALTER TABLE `human_resources`
  ADD PRIMARY KEY (`hr_id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `offsite_work_requests`
--
ALTER TABLE `offsite_work_requests`
  ADD PRIMARY KEY (`offsite_request_id`),
  ADD KEY `approved_by` (`approved_by`),
  ADD KEY `offsite_lookup` (`employee_id`,`approval_status`,`work_date_start`,`work_date_end`);

--
-- Indexes for table `supervisors`
--
ALTER TABLE `supervisors`
  ADD PRIMARY KEY (`supervisor_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `system_configurations`
--
ALTER TABLE `system_configurations`
  ADD PRIMARY KEY (`config_id`);

--
-- Indexes for table `tech_auth_tokens`
--
ALTER TABLE `tech_auth_tokens`
  ADD PRIMARY KEY (`token_hash`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `admin_id` (`admin_id`),
  ADD KEY `hr_id` (`hr_id`),
  ADD KEY `supervisor_id` (`supervisor_id`);

--
-- Indexes for table `tech_id_sequences`
--
ALTER TABLE `tech_id_sequences`
  ADD PRIMARY KEY (`prefix`);

--
-- Indexes for table `tech_login_attempts`
--
ALTER TABLE `tech_login_attempts`
  ADD PRIMARY KEY (`attempt_key`);

--
-- Indexes for table `tech_notifications`
--
ALTER TABLE `tech_notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notice_lookup` (`employee_id`,`id`);

--
-- Indexes for table `tech_web_audit_logs`
--
ALTER TABLE `tech_web_audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `audit_record` (`entity`,`record_id`,`created_at`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tech_notifications`
--
ALTER TABLE `tech_notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `tech_web_audit_logs`
--
ALTER TABLE `tech_web_audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attendance_logs`
--
ALTER TABLE `attendance_logs`
  ADD CONSTRAINT `attendance_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `employees` (`employee_id`),
  ADD CONSTRAINT `attendance_logs_ibfk_2` FOREIGN KEY (`area_id`) REFERENCES `geofence_areas` (`area_id`),
  ADD CONSTRAINT `attendance_logs_ibfk_3` FOREIGN KEY (`approved_by`) REFERENCES `supervisors` (`supervisor_id`),
  ADD CONSTRAINT `attendance_logs_ibfk_4` FOREIGN KEY (`offsite_request_id`) REFERENCES `offsite_work_requests` (`offsite_request_id`);

--
-- Constraints for table `department_work_areas`
--
ALTER TABLE `department_work_areas`
  ADD CONSTRAINT `department_area_department_fk` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  ADD CONSTRAINT `department_area_geofence_fk` FOREIGN KEY (`area_id`) REFERENCES `geofence_areas` (`area_id`);

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`);

--
-- Constraints for table `employee_work_areas_legacy`
--
ALTER TABLE `employee_work_areas_legacy`
  ADD CONSTRAINT `employee_work_areas_legacy_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`),
  ADD CONSTRAINT `employee_work_areas_legacy_ibfk_2` FOREIGN KEY (`area_id`) REFERENCES `geofence_areas` (`area_id`);

--
-- Constraints for table `face_biometrics`
--
ALTER TABLE `face_biometrics`
  ADD CONSTRAINT `face_biometrics_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `employees` (`employee_id`),
  ADD CONSTRAINT `face_biometrics_ibfk_2` FOREIGN KEY (`approved_by`) REFERENCES `human_resources` (`hr_id`);

--
-- Constraints for table `offsite_work_requests`
--
ALTER TABLE `offsite_work_requests`
  ADD CONSTRAINT `offsite_work_requests_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`),
  ADD CONSTRAINT `offsite_work_requests_ibfk_2` FOREIGN KEY (`approved_by`) REFERENCES `supervisors` (`supervisor_id`);

--
-- Constraints for table `supervisors`
--
ALTER TABLE `supervisors`
  ADD CONSTRAINT `supervisors_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`);

--
-- Constraints for table `tech_auth_tokens`
--
ALTER TABLE `tech_auth_tokens`
  ADD CONSTRAINT `tech_auth_tokens_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`),
  ADD CONSTRAINT `tech_auth_tokens_ibfk_2` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`admin_id`),
  ADD CONSTRAINT `tech_auth_tokens_ibfk_3` FOREIGN KEY (`hr_id`) REFERENCES `human_resources` (`hr_id`),
  ADD CONSTRAINT `tech_auth_tokens_ibfk_4` FOREIGN KEY (`supervisor_id`) REFERENCES `supervisors` (`supervisor_id`);

--
-- Constraints for table `tech_notifications`
--
ALTER TABLE `tech_notifications`
  ADD CONSTRAINT `tech_notifications_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
