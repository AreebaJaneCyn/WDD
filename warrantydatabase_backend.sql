-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 05, 2025 at 10:07 PM
-- Server version: 10.5.29-MariaDB
-- PHP Version: 8.3.23

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `warrantydatabase_backend`
--

-- --------------------------------------------------------

--
-- Table structure for table `claim_requests`
--

CREATE TABLE `claim_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL,
  `user_product_id` int(11) NOT NULL,
  `status` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `delete_account_requests`
--

CREATE TABLE `delete_account_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `item_warranty_histories`
--

CREATE TABLE `item_warranty_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_product_id` bigint(20) NOT NULL,
  `manufacturer_id` bigint(20) NOT NULL,
  `expiry_date` varchar(255) NOT NULL,
  `new_expiry_date` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `item_warranty_histories`
--

INSERT INTO `item_warranty_histories` (`id`, `user_product_id`, `manufacturer_id`, `expiry_date`, `new_expiry_date`, `created_at`, `updated_at`) VALUES
(1, 17, 8, '2027-10-30', '2027-10-30', '2024-08-08 11:12:45', '2024-08-08 11:12:45'),
(2, 14, 9, '2024-08-31', '2024-08-31', '2024-08-08 11:15:37', '2024-08-08 11:15:37');

-- --------------------------------------------------------

--
-- Table structure for table `manufacturers`
--

CREATE TABLE `manufacturers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `is_affiliated` tinyint(4) NOT NULL DEFAULT 0,
  `web_url` text DEFAULT NULL,
  `warranty_claim_url` text DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `manufacturers`
--

INSERT INTO `manufacturers` (`id`, `name`, `is_affiliated`, `web_url`, `warranty_claim_url`, `logo`, `created_at`, `updated_at`) VALUES
(2, 'HP', 1, 'https://www.hp.com/us-en/privacy/limited_warranty.html', 'https://www.hp.com/us-en/privacy/limited_warranty.html', '', '2023-10-20 05:50:29', '2024-05-09 10:41:37'),
(3, 'Dell', 1, 'https://www.dell.com/support/home/en-us', 'https://www.dell.com/support/home/en-us', '', '2023-12-18 20:10:01', '2024-05-09 10:46:23'),
(4, 'Whirlpool Corporation', 0, 'https://www.whirlpool.com/repair-or-replace.html', 'https://www.whirlpool.com/repair-or-replace.html', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(5, 'Haier', 1, 'https://www.haierappliances.com/support/support-content/34904', 'https://www.haierappliances.com/support/support-content/34904', '', '2024-04-18 14:52:28', '2024-05-09 10:46:35'),
(6, 'Electrolux', 0, 'https://www.electrolux.com/en/warranty-info', 'https://www.electrolux.com/en/warranty-info', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(7, 'Roper', 0, 'https://www.roperappliances.com/content/roperappliances/en_us/owner-support.html', 'https://www.roperappliances.com/content/roperappliances/en_us/owner-support.html', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(8, 'LG', 1, 'https://www.lg.com/us/support/warranty-information#subcat=consumer&cat=none', 'https://www.lg.com/us/support/warranty-information#subcat=consumer&cat=none', '', '2024-04-18 14:52:28', '2024-05-09 10:46:38'),
(9, 'Spectrum Brands', 0, 'https://www.spectrumbrands.com/contact-us.html', 'https://www.spectrumbrands.com/contact-us.html', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(10, 'Dacor', 0, 'https://www.dacor.com/us/owner/product-information/warranty/', 'https://www.dacor.com/us/owner/product-information/warranty/', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(11, 'Hussmann', 0, 'https://www.hussmann.com/en/services/warranty', 'https://www.hussmann.com/en/services/warranty', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(12, 'Montague', 0, 'https://www.montaguecompany.com/warranty/', 'https://www.montaguecompany.com/warranty/', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(13, 'Sub-Zero Group', 0, 'https://www.subzero-wolf.com/warranty', 'https://www.subzero-wolf.com/warranty', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(14, 'gree electric appliances', 0, 'https://www.greecomfort.com/warranty-program/', 'https://www.greecomfort.com/warranty-program/', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(15, 'Midea Group', 0, 'https://www.midea.com/sg/support/faq/warranty', 'https://www.midea.com/sg/support/faq/warranty', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(16, 'Hisense', 0, 'https://global.hisense.com/support/customer-center/', 'https://global.hisense.com/support/customer-center/', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(17, 'meiling', 0, 'https://global.meiling.com/home/Case/after_sale.html', 'https://global.meiling.com/home/Case/after_sale.html', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(18, 'BSH Hausgeräte', 0, 'https://www.bsh-group.com/products-brands/customer-care', 'https://www.bsh-group.com/products-brands/customer-care', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(19, 'AGA', 0, 'https://www.agaliving.com/register-your-warranty/warranty-repair', 'https://www.agaliving.com/register-your-warranty/warranty-repair', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(20, 'Samsung', 1, 'https://www.samsung.com/us/support/warranty/', 'https://www.samsung.com/us/support/warranty/', '', '2024-04-18 14:52:28', '2024-05-10 15:33:54'),
(21, 'GE Appliances', 0, 'https://www.geappliances.com/ge/service-and-support/service.htm', 'https://www.geappliances.com/ge/service-and-support/service.htm', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(22, 'Skullcandy', 0, 'https://info.skullcandy.com/Support?Dest=hc%2Fen-us%2Farticles%2F360008551494-Warranty-Policy', 'https://info.skullcandy.com/Support?Dest=hc%2Fen-us%2Farticles%2F360008551494-Warranty-Policy', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(23, 'Osprey', 0, 'https://www.osprey.com/customer-support/all-mighty-guarantee', 'https://www.osprey.com/customer-support/all-mighty-guarantee', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(24, 'Timbuk2', 0, 'https://www.timbuk2.com/pages/warranty-repairs', 'https://www.timbuk2.com/pages/warranty-repairs', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(25, 'Kryptonite Lock', 0, 'https://www.kryptonitelock.com/en/customer-service/warranty.html', 'https://www.kryptonitelock.com/en/customer-service/warranty.html', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(26, 'XIKAR', 0, 'https://www.xikar.com/xi-warranty', 'https://www.xikar.com/xi-warranty', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(27, 'Kingston Technology', 0, 'https://www.kingston.com/unitedstates/us/company/warranty#duration', 'https://www.kingston.com/unitedstates/us/company/warranty#duration', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(28, 'Le Creuset', 0, 'https://www.lecreuset.com/warranty.html', 'https://www.lecreuset.com/warranty.html', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(29, 'Calphalon', 0, 'https://www.calphalon.com/warranty-information.html', 'https://www.calphalon.com/warranty-information.html', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(30, 'Tervis', 0, 'https://www.tervis.com/guarantee', 'https://www.tervis.com/guarantee', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(31, 'Hydro Flask', 0, 'https://www.hydroflask.com/warranty/', 'https://www.hydroflask.com/warranty/', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(32, 'Polar Bottle', 0, 'https://polarbottle.com/pages/warranty', 'https://polarbottle.com/pages/warranty', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(33, 'Apple', 0, 'https://support.apple.com/', 'https://support.apple.com/', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(34, 'AMD', 0, 'https://www.amd.com/en/registration/warranty-services-portal.html', 'https://www.amd.com/en/registration/warranty-services-portal.html', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(35, 'Nvidia', 0, 'https://www.nvidia.com/en-us/support/warranty/#:~:text=NVIDIA.COM%2FWARRANTY.', 'https://www.nvidia.com/en-us/support/warranty/#:~:text=NVIDIA.COM%2FWARRANTY.', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(36, 'Corning Inc.', 0, 'https://www.corning.com/in/en/products/life-sciences/resources/webforms/equipment-warranty-registration.html', 'https://www.corning.com/in/en/products/life-sciences/resources/webforms/equipment-warranty-registration.html', '', '2024-04-18 14:52:28', '2024-04-18 14:52:28'),
(37, 'Caterpillar Inc.', 0, 'https://www.cat.com/en_IN/by-industry/oem-solutions/warranty.html', 'https://www.cat.com/en_IN/by-industry/oem-solutions/warranty.html', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(38, 'Honeywell International', 0, 'https://aerospace.honeywell.com/us/en/products-and-services/product/services/maintenance-and-service-plans/warranty-claims-and-support', 'https://aerospace.honeywell.com/us/en/products-and-services/product/services/maintenance-and-service-plans/warranty-claims-and-support', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(39, 'Vertiv', 0, 'https://www.vertiv.com/en-us/support/WarrantyInfo/', 'https://www.vertiv.com/en-us/support/WarrantyInfo/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(40, 'acuity brands', 0, 'https://www.acuitybrands.com/support', 'https://www.acuitybrands.com/support', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(41, 'Amphenol', 0, 'https://amphenol-ns.com/Support-Center/Quality-and-Warranty', 'https://amphenol-ns.com/Support-Center/Quality-and-Warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(42, 'Xiaomi', 0, 'https://www.mi.com/global/support/warranty/', 'https://www.mi.com/global/support/warranty/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(43, 'Mitsubishi Electric', 0, 'https://www.mitsubishicomfort.com/warranties', 'https://www.mitsubishicomfort.com/warranties', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(44, 'Canon', 0, 'https://www.usa.canon.com/support/service-and-repair/advanced-warranty-exchange', 'https://www.usa.canon.com/support/service-and-repair/advanced-warranty-exchange', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(45, 'Delta Electronic', 0, 'https://www.deltafaucet.com/warranty', 'https://www.deltafaucet.com/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(46, 'Hubbell', 0, 'https://www.hubbell.com/chancefoundationsolutions/en/resources/warranty', 'https://www.hubbell.com/chancefoundationsolutions/en/resources/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(47, 'Western Digital', 0, 'https://www.westerndigital.com/support/store/warranty-policy', 'https://www.westerndigital.com/support/store/warranty-policy', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(48, 'Best Buy', 0, 'https://www.bestbuy.com/site/help-topics/manufacturer-warranty-information/pcmcat204400050042.c?id=pcmcat204400050042&intl=nosplash', 'https://www.bestbuy.com/site/help-topics/manufacturer-warranty-information/pcmcat204400050042.c?id=pcmcat204400050042&intl=nosplash', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(49, 'Enphase Energy', 0, 'https://enphase.com/warranty/us', 'https://enphase.com/warranty/us', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(50, 'Life Fitness', 0, 'https://www.lifefitness.com/en-us/customer-support/service/warranties', 'https://www.lifefitness.com/en-us/customer-support/service/warranties', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(51, 'Precor', 0, 'https://precorathome.com/pages/warranty-amp-service', 'https://precorathome.com/pages/warranty-amp-service', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(52, 'Johnson Health', 0, 'https://www.jhta.com.au/spare-parts-enquiry/', 'https://www.jhta.com.au/spare-parts-enquiry/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(53, 'Rogue Fitness', 0, 'https://www.roguefitness.com/warranty', 'https://www.roguefitness.com/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(54, 'REP Fitness', 0, 'https://repfitness.com/pages/warranty-information', 'https://repfitness.com/pages/warranty-information', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(55, 'TRUE Fitness', 0, 'https://truefitness.com/support/warranty-registration/', 'https://truefitness.com/support/warranty-registration/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(56, 'Matrix Fitness USA', 0, 'https://matrixhomefitness.com/pages/terms-conditions#warranty', 'https://matrixhomefitness.com/pages/terms-conditions#warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(57, 'Keiser Corporation', 0, 'https://www.keiser.com/support-categories/warranty-details', 'https://www.keiser.com/support-categories/warranty-details', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(58, 'Spirit Commercial Fitness', 0, 'https://support.spiritfitness.com/hc/en-us/articles/4407480507028-How-do-I-submit-a-warranty-claim', 'https://support.spiritfitness.com/hc/en-us/articles/4407480507028-How-do-I-submit-a-warranty-claim', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(59, 'HOIST Fitness', 0, 'https://www.hoistfitness.com/pages/hoist-product-warranty#:~:text=WARRANTY%20CLAIMS%3A&text=COMPLETE%20WARRANTY%20REGISTRATION%20ONLINE%3A%20Visit,the%20Support%2FWarranty%20Registration%20link.', 'https://www.hoistfitness.com/pages/hoist-product-warranty#:~:text=WARRANTY%20CLAIMS%3A&text=COMPLETE%20WARRANTY%20REGISTRATION%20ONLINE%3A%20Visit,the%20Support%2FWarranty%20Registration%20link.', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(60, 'Peloton ', 0, 'https://support.onepeloton.com/s/article/4404036415764-Peloton-Warranties-Protection-Plans?language=en_US', 'https://support.onepeloton.com/s/article/4404036415764-Peloton-Warranties-Protection-Plans?language=en_US', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(61, 'Nordictrack', 0, 'https://www.nordictrack.com/warranty', 'https://www.nordictrack.com/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(62, 'Oxefit ', 0, 'https://www.oxefit.com/terms-policies/limited-warranty', 'https://www.oxefit.com/terms-policies/limited-warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(63, 'Bowflex ', 0, 'https://www.bowflex.com/product-details/product-info/bowflex-protection-plan-info-t22.html#:~:text=Initial%20purchase%20includes%20a%20standard,5%20Years%20%2D%20Mechanical%20Parts', 'https://www.bowflex.com/product-details/product-info/bowflex-protection-plan-info-t22.html#:~:text=Initial%20purchase%20includes%20a%20standard,5%20Years%20%2D%20Mechanical%20Parts', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(64, 'Tupperware', 0, 'https://www.tupperware.com/pages/warranty', 'https://www.tupperware.com/pages/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(65, 'Rainbow Sandals', 0, 'https://www.rainbowsandals.com/customer-service/rainbow-guarantee', 'https://www.rainbowsandals.com/customer-service/rainbow-guarantee', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(66, 'Chaco', 0, 'https://www.chacos.com/US/en/warranty/', 'https://www.chacos.com/US/en/warranty/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(67, 'Ashley', 0, 'https://www.ashleyfurniture.com/warranty-information/', 'https://www.ashleyfurniture.com/warranty-information/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(68, 'Vaughan Bassett', 0, 'https://www.vaughanbassett.com/policies', 'https://www.vaughanbassett.com/policies', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(69, 'CENTURY', 0, 'https://www.centuryfurniture.com/documents/Knowledge-and-Info/CenturyFurniture_Warranty.pdf', 'https://www.centuryfurniture.com/documents/Knowledge-and-Info/CenturyFurniture_Warranty.pdf', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(70, 'la-z-boy', 0, 'https://www.la-z-boy.com/content/CustomerCare/parts-warranty', 'https://www.la-z-boy.com/content/CustomerCare/parts-warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(71, 'American Signature', 0, 'https://www.americansignaturefurniture.com/policies-disclaimers', 'https://www.americansignaturefurniture.com/policies-disclaimers', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(72, 'Floyd', 0, 'https://floydhome.com/pages/warranty', 'https://floydhome.com/pages/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(73, 'autonomous', 0, 'https://www.autonomous.ai/help-center/policies/warranty-policy', 'https://www.autonomous.ai/help-center/policies/warranty-policy', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(74, 'vermont woods studios', 0, 'https://vermontwoodsstudios.com/pages/lifetime-guarantee', 'https://vermontwoodsstudios.com/pages/lifetime-guarantee', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(75, 'Casara Modern', 0, 'https://www.casaramodern.com/warranty', 'https://www.casaramodern.com/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(76, 'loll designs', 0, 'https://lolldesigns.com/pages/warranty', 'https://lolldesigns.com/pages/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(77, 'Sony', 0, 'https://www.sony.co.in/electronics/support/articles/00244607', 'https://www.sony.co.in/electronics/support/articles/00244607', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(78, 'Huawei', 0, 'https://consumer.huawei.com/in/support/warranty-policy/', 'https://consumer.huawei.com/in/support/warranty-policy/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(79, 'Google', 0, 'https://support.google.com/product-documentation/answer/11061156?hl=en', 'https://support.google.com/product-documentation/answer/11061156?hl=en', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(80, 'Panasonic', 0, 'https://www.panasonic.com/my/support.html', 'https://www.panasonic.com/my/support.html', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(81, 'Intel', 0, 'https://supporttickets.intel.com/s/warrantyinfo?language=en_US', 'https://supporttickets.intel.com/s/warrantyinfo?language=en_US', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(82, 'IBM', 0, 'https://www.ibm.com/docs/sr/mft/7.6.2?topic=application-warranty-claim-processes', 'https://www.ibm.com/docs/sr/mft/7.6.2?topic=application-warranty-claim-processes', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(83, 'Cisco', 0, 'https://www.cisco.com/c/en/us/products/warranty-listing.html', 'https://www.cisco.com/c/en/us/products/warranty-listing.html', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(84, 'SimpliSafe', 0, 'https://support.simplisafe.com/articles/orders-warranty/simplisafe-product-warranty/634479f78e3e4c348d43ebe2', 'https://support.simplisafe.com/articles/orders-warranty/simplisafe-product-warranty/634479f78e3e4c348d43ebe2', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(85, 'Oracle', 0, 'https://docs.oracle.com/en/applications/jd-edwards/customer-relationship/9.2/eoasm/warranty-claim.html#u30158963', 'https://docs.oracle.com/en/applications/jd-edwards/customer-relationship/9.2/eoasm/warranty-claim.html#u30158963', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(86, 'Ray-Ban', 0, 'https://www.ray-ban.com/usa/c/warranty', 'https://www.ray-ban.com/usa/c/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(87, 'Shady Spex', 0, 'https://protect.shadyrays.com/', 'https://protect.shadyrays.com/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(88, 'Oakley', 0, 'https://www.oakleysi.com/en-us/support/warranty#:~:text=For%20Oakley%20eyewear%20products%20please,to%20get%20your%20claim%20started.', 'https://www.oakleysi.com/en-us/support/warranty#:~:text=For%20Oakley%20eyewear%20products%20please,to%20get%20your%20claim%20started.', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(89, 'Oliver Peoples', 0, 'https://www.oliverpeoples.com/usa/warranty-policy', 'https://www.oliverpeoples.com/usa/warranty-policy', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(90, 'Jacques Marie Mage', 0, 'https://www.jacquesmariemage.com/warranty', 'https://www.jacquesmariemage.com/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(91, 'Jostens', 0, 'https://www.jostens.com/help/orders/warranty/high-school-warranty', 'https://www.jostens.com/help/orders/warranty/high-school-warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(92, 'Tilley', 0, 'https://www.tilley.com/pages/register-my-hat', 'https://www.tilley.com/pages/register-my-hat', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(93, 'Intellihot', 0, 'https://www.intellihot.com/warranty/', 'https://www.intellihot.com/warranty/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(94, 'Trinitywarranty', 0, 'https://www.trinitywarranty.com/claims', 'https://www.trinitywarranty.com/claims', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(95, 'Sensio Air Inc.', 0, 'https://sensiohome.com/pages/warranty-registration', 'https://sensiohome.com/pages/warranty-registration', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(96, 'Rheem Manufacturing', 0, 'https://www.rheem.com/warranties/', 'https://www.rheem.com/warranties/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(97, 'A.O. Smith Corporation', 0, 'https://www.hotwater.com/support/warranty-verification.html', 'https://www.hotwater.com/support/warranty-verification.html', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(98, 'Bradford White Corporation', 0, 'https://warrantycenter.bradfordwhite.com/', 'https://warrantycenter.bradfordwhite.com/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(99, 'Rinnai Corporation', 0, 'https://www.rinnai.us/support/warranty', 'https://www.rinnai.us/support/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(100, 'Navien, Inc', 0, 'https://www.navieninc.com/series/npe-a/warranty', 'https://www.navieninc.com/series/npe-a/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(101, 'Bosch Thermotechnology', 0, 'https://www.bosch-homecomfort.com/us/en/residential/service-support/product-warranty-registration-information/', 'https://www.bosch-homecomfort.com/us/en/residential/service-support/product-warranty-registration-information/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(102, 'Ecosmart, Inc.', 0, 'https://www.ecosmartus.com/support/warranty', 'https://www.ecosmartus.com/support/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(103, 'CamelBak', 0, 'https://www.camelbak.com/customer-service/warranty/warranty.html', 'https://www.camelbak.com/customer-service/warranty/warranty.html', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(104, 'Asurion ', 0, 'https://www.asurion.com/claims', 'https://www.asurion.com/claims', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(105, 'Missoma', 0, 'https://us.missoma.com/pages/help-and-faqs', 'https://us.missoma.com/pages/help-and-faqs', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(106, 'Monica Vinader', 0, 'https://help.monicavinader.com/en/support/solutions/articles/27000051916-how-do-i-make-a-claim-on-my-warranty-', 'https://help.monicavinader.com/en/support/solutions/articles/27000051916-how-do-i-make-a-claim-on-my-warranty-', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(107, 'Maria Black', 0, 'https://www.maria-black.com/us/services/repair', 'https://www.maria-black.com/us/services/repair', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(108, 'Mejuri', 0, 'https://mejuri.kustomer.help/contact/-HJcT0CET_', 'https://mejuri.kustomer.help/contact/-HJcT0CET_', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(109, 'Astrid & Miyu', 0, 'https://www.astridandmiyu.com/pages/refund-policy', 'https://www.astridandmiyu.com/pages/refund-policy', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(110, 'Pandora A/S', 0, 'https://help.pandora.net/s/article/Online-Warranty-Claim?language=en_US', 'https://help.pandora.net/s/article/Online-Warranty-Claim?language=en_US', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(111, 'The RealReal Inc', 0, 'https://www.therealreal.com/terms', 'https://www.therealreal.com/terms', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(112, 'The Michaels Group', 0, 'https://www.michaelkors.global/en_IN/info/warranty-repair/eus580012', 'https://www.michaelkors.global/en_IN/info/warranty-repair/eus580012', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(113, 'The Diamond Shoppe', 0, 'https://diamondshoppeinc.com/pages/customer-service', 'https://diamondshoppeinc.com/pages/customer-service', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(114, 'hyde park design', 0, 'https://hydeparkdesign.com/pages/lifetime-manufacturers-warranty', 'https://hydeparkdesign.com/pages/lifetime-manufacturers-warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(115, 'Cutco', 0, 'https://www.cutco.com/products/the-forever-guarantee.jsp', 'https://www.cutco.com/products/the-forever-guarantee.jsp', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(116, 'Wüsthof', 0, 'https://www.wusthof.com/support/warranty', 'https://www.wusthof.com/support/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(117, 'Zippo', 0, 'https://www.zippo.com/customercare/repairs.aspx', 'https://www.zippo.com/customercare/repairs.aspx', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(118, 'Red Oxx', 0, 'https://help.redoxx.com/article/83-red-oxx-no-bull-warranty', 'https://help.redoxx.com/article/83-red-oxx-no-bull-warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(119, 'Away', 0, 'https://www.awaytravel.com/warranty', 'https://www.awaytravel.com/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(120, 'Briggs & Riley', 0, 'https://www.briggs-riley.com/pages/lifetime-guarantee', 'https://www.briggs-riley.com/pages/lifetime-guarantee', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(121, 'Gibson', 0, 'https://www.gibson.com/Support/Warranty/Gibson', 'https://www.gibson.com/Support/Warranty/Gibson', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(122, 'Steelcase', 0, 'https://www.steelcase.com/warranty/', 'https://www.steelcase.com/warranty/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(123, 'Herman Miller', 0, 'https://www.hermanmiller.com/customer-service/warranty-and-service/', 'https://www.hermanmiller.com/customer-service/warranty-and-service/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(124, 'Knoll Inc', 0, 'https://www.knoll.com/help/warranty', 'https://www.knoll.com/help/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(125, 'KI', 0, 'https://www.ki.com/customer-service/rights-warranties/', 'https://www.ki.com/customer-service/rights-warranties/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(126, 'Flexsteel Furniture', 0, 'https://www.flexsteel.com/warranty.inc', 'https://www.flexsteel.com/warranty.inc', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(127, 'sitonit', 0, 'https://www.sitonit.net/contact/warranty_service.html', 'https://www.sitonit.net/contact/warranty_service.html', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(128, 'Bush Furniture', 0, 'https://bushfurniture.com/help-warranty-returns/', 'https://bushfurniture.com/help-warranty-returns/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(129, 'Vitra', 0, 'https://www.vitra.com/en-as/warranty', 'https://www.vitra.com/en-as/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(130, 'NowyStyl Group', 0, 'https://www.nowystyl.com/en/warranty/', 'https://www.nowystyl.com/en/warranty/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(131, 'USM', 0, 'https://us.usm.com/pages/product-warranty', 'https://us.usm.com/pages/product-warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(132, 'Leupold', 0, 'https://www.leupold.com/support/lifetime-guarantee', 'https://www.leupold.com/support/lifetime-guarantee', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(133, 'Vortex Optics', 0, 'https://vortexoptics.com/', 'https://vortexoptics.com/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(134, 'Eddie Bauer', 0, 'https://www.eddiebauer.com/content/help?a=Eddie%27s-Product-Guarantee---id--AsfJvJpaSm2gN04Czrh_VQ', 'https://www.eddiebauer.com/content/help?a=Eddie%27s-Product-Guarantee---id--AsfJvJpaSm2gN04Czrh_VQ', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(135, 'Columbia', 0, 'https://www.columbia.com/warranty_outerwear.html', 'https://www.columbia.com/warranty_outerwear.html', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(136, 'Patagonia', 0, 'https://help.patagonia.com/s/article/Ironclad-Guarantee', 'https://help.patagonia.com/s/article/Ironclad-Guarantee', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(137, 'Filson', 0, 'https://www.filson.com/customer-service/support-repairs.html', 'https://www.filson.com/customer-service/support-repairs.html', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(138, 'The North Face', 0, 'https://www.thenorthface.com/help/returns-warranty.html', 'https://www.thenorthface.com/help/returns-warranty.html', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(139, 'Uswhpro', 0, 'https://www.uswhpro.com/warranty-service', 'https://www.uswhpro.com/warranty-service', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(140, 'Airthereal', 0, 'https://airthereal.com/pages/register', 'https://airthereal.com/pages/register', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(141, 'Sunpower', 0, 'https://us.sunpower.com/home-solar-system-warranty', 'https://us.sunpower.com/home-solar-system-warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(142, 'Recgroup', 0, 'https://www.recgroup.com/en/claims', 'https://www.recgroup.com/en/claims', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(143, 'Sharpcalculators', 0, 'https://sharpcalculators.com/pages/warranty-claim', 'https://sharpcalculators.com/pages/warranty-claim', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(144, 'Solarwatt', 0, 'https://solarwatt.my.site.com/forms/s/fullcoverage?language=en_US', 'https://solarwatt.my.site.com/forms/s/fullcoverage?language=en_US', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(145, 'Burgonandball', 0, 'https://www.burgonandball.com/pages/corona-warranty-information', 'https://www.burgonandball.com/pages/corona-warranty-information', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(146, 'Gardena', 0, 'https://www.gardena.com/int/c/warranty', 'https://www.gardena.com/int/c/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(147, 'Felco', 0, 'https://felco.com/warranty', 'https://felco.com/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(148, 'Greenworks', 0, 'https://www.greenworkstools.com/pages/warranty', 'https://www.greenworkstools.com/pages/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(149, 'Big Green Egg', 0, 'https://biggreenegg.com/warranty/', 'https://biggreenegg.com/warranty/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(150, 'JanSport', 0, 'https://www.jansport.com/customer-service/warranty.html', 'https://www.jansport.com/customer-service/warranty.html', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(151, 'L.L. Bean', 0, 'http://www.llbean.com/llb/shop/513705?page=our-guarantee', 'http://www.llbean.com/llb/shop/513705?page=our-guarantee', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(152, 'Orvis', 0, 'https://www.orvis.com/returns-exchanges.html', 'https://www.orvis.com/returns-exchanges.html', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(153, 'Mountain Equipment Company (MEC)', 0, 'https://www.mec.ca/en/explore/returns-and-guarantee', 'https://www.mec.ca/en/explore/returns-and-guarantee', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(154, 'REI', 0, 'https://www.rei.com/legal/terms-of-use#9._REI-branded_Products_Limited_Warranty;_No_Warranty_on_Used_Gear, https://www.rei.com/help/returns', 'https://www.rei.com/legal/terms-of-use#9._REI-branded_Products_Limited_Warranty;_No_Warranty_on_Used_Gear, https://www.rei.com/help/returns', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(155, 'Dakine', 0, 'https://www.dakine.com/pages/warranty', 'https://www.dakine.com/pages/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(156, 'Lupine Pet', 0, 'https://www.lupinepet.com/guarantee/', 'https://www.lupinepet.com/guarantee/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(157, 'Nordstrom', 0, 'http://shop.nordstrom.com/c/return-policy', 'http://shop.nordstrom.com/c/return-policy', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(158, 'Walmart ', 0, 'https://www.walmart.com/cp/product-care-plan/6993429', 'https://www.walmart.com/cp/product-care-plan/6993429', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(159, 'Feetures', 0, 'https://feetures.com/pages/lifetime-guarantee', 'https://feetures.com/pages/lifetime-guarantee', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(160, 'Darn Tough Socks', 0, 'https://darntough.com/about-us/our-guarantee', 'https://darntough.com/about-us/our-guarantee', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(161, 'Adidas', 0, 'https://www.adidas.com/us/help/us-products/what-is-the-warranty-on-my-products', 'https://www.adidas.com/us/help/us-products/what-is-the-warranty-on-my-products', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(162, 'Milwaukee', 0, 'https://www.milwaukeetool.com/Support/Registration-and-Warranty', 'https://www.milwaukeetool.com/Support/Registration-and-Warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(163, 'Dewalt', 0, 'https://www.dewalt.com/support/warranty', 'https://www.dewalt.com/support/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(164, 'channel lock', 0, 'https://channellock.com/warranty/', 'https://channellock.com/warranty/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(165, 'lowell corp', 0, 'https://lowellcorp.com/warranty-information/', 'https://lowellcorp.com/warranty-information/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(166, 'cs unitec', 0, 'https://www.csunitec.com/product-registration-and-warranties', 'https://www.csunitec.com/product-registration-and-warranties', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(167, 'makitauk', 0, 'https://www.makitauk.com/3-year-warranty', 'https://www.makitauk.com/3-year-warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(168, 'toolstop', 0, 'https://www.toolstop.co.uk/manufacturer-warranty-information/', 'https://www.toolstop.co.uk/manufacturer-warranty-information/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(169, 'its.co.uk', 0, 'https://its.co.uk/warranties', 'https://its.co.uk/warranties', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(170, 'Klein Tools:', 0, 'https://www.service.kleintools.com/cgi-bin/lansaweb?PROCFUN+CIWEB+HOMEWRA+PRD+ENG+FUNCPARMS+LW3WCSTAT(A0010):CONSUMER+LW3HCNTRY(A0030):USA+ZZNOMENU(A0010):Y', 'https://www.service.kleintools.com/cgi-bin/lansaweb?PROCFUN+CIWEB+HOMEWRA+PRD+ENG+FUNCPARMS+LW3WCSTAT(A0010):CONSUMER+LW3HCNTRY(A0030):USA+ZZNOMENU(A0010):Y', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(171, 'Leatherman', 0, 'https://www.leatherman.com/int/stores.html', 'https://www.leatherman.com/int/stores.html', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(172, 'Estwing', 0, 'https://www.estwing.com/resources/warranty/', 'https://www.estwing.com/resources/warranty/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(173, 'Bully Tools', 0, 'https://bullytools.com/warranty/', 'https://bullytools.com/warranty/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(174, 'Craftsman', 0, 'https://www.craftsman.com/support/warranty', 'https://www.craftsman.com/support/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(175, 'Stanley Tools', 0, 'https://www.stanleytools.com/support/warranty', 'https://www.stanleytools.com/support/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(176, 'Fiskars', 0, 'https://www.fiskars.com/en-us/customer-service/faqs', 'https://www.fiskars.com/en-us/customer-service/faqs', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(177, 'mgae', 0, 'https://www.mgae.com/customer-care/warranty', 'https://www.mgae.com/customer-care/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(178, 'leapfrog', 0, 'https://www.leapfrog.com/en-us/legal/warranty', 'https://www.leapfrog.com/en-us/legal/warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(179, 'jakks', 0, 'https://www.jakks.com/warranty/', 'https://www.jakks.com/warranty/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(180, 'melissaanddoug', 0, 'https://www.melissaanddoug.com/pages/faq', 'https://www.melissaanddoug.com/pages/faq', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(181, 'lukestoyfactory', 0, 'https://lukestoyfactory.com/policies/refund-policy', 'https://lukestoyfactory.com/policies/refund-policy', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(182, 'hamleys', 0, 'https://www.hamleys.in/cms/term-and-condition', 'https://www.hamleys.in/cms/term-and-condition', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(183, 'Vermont Teddy Bear', 0, 'https://redirect.viglink.com/?format=go&jsonp=vglnk_171144671951130&key=2508a3f68320af4cc0f282fdaa75a5ec&libId=lu86ir700102vho0000UL1xrmcw6t7jhyj&loc=https%3A%2F%2Fwww.thepennyhoarder.com%2Fsave-money%2Fcompanies-with-lifetime-warranties%2F&ccpaConsent=1YNY&v=1&out=https%3A%2F%2Fwww.vermontteddybear.com%2Flifetime-guarantee.html&title=51%20Companies%20With%20Lifetime%20Warranties%3A%20If%20It%20Breaks%2C%20They%E2%80%99ll%20Fix%20It&txt=%3Cb%3EVermont%20Teddy%20Bear%3C%2Fb%3E', 'https://redirect.viglink.com/?format=go&jsonp=vglnk_171144671951130&key=2508a3f68320af4cc0f282fdaa75a5ec&libId=lu86ir700102vho0000UL1xrmcw6t7jhyj&loc=https%3A%2F%2Fwww.thepennyhoarder.com%2Fsave-money%2Fcompanies-with-lifetime-warranties%2F&ccpaConsent=1YNY&v=1&out=https%3A%2F%2Fwww.vermontteddybear.com%2Flifetime-guarantee.html&title=51%20Companies%20With%20Lifetime%20Warranties%3A%20If%20It%20Breaks%2C%20They%E2%80%99ll%20Fix%20It&txt=%3Cb%3EVermont%20Teddy%20Bear%3C%2Fb%3E', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(184, 'Davek', 0, 'https://redirect.viglink.com/?format=go&jsonp=vglnk_171144673923836&key=2508a3f68320af4cc0f282fdaa75a5ec&libId=lu86ir700102vho0000UL1xrmcw6t7jhyj&loc=https%3A%2F%2Fwww.thepennyhoarder.com%2Fsave-money%2Fcompanies-with-lifetime-warranties%2F&ccpaConsent=1YNY&v=1&out=http%3A%2F%2Fdavekny.com%2Fpages%2Flifetime-guarantee&title=51%20Companies%20With%20Lifetime%20Warranties%3A%20If%20It%20Breaks%2C%20They%E2%80%99ll%20Fix%20It&txt=%3Cb%3Eunconditional%20lifetime%20guarantee%3C%2Fb%3E', 'https://redirect.viglink.com/?format=go&jsonp=vglnk_171144673923836&key=2508a3f68320af4cc0f282fdaa75a5ec&libId=lu86ir700102vho0000UL1xrmcw6t7jhyj&loc=https%3A%2F%2Fwww.thepennyhoarder.com%2Fsave-money%2Fcompanies-with-lifetime-warranties%2F&ccpaConsent=1YNY&v=1&out=http%3A%2F%2Fdavekny.com%2Fpages%2Flifetime-guarantee&title=51%20Companies%20With%20Lifetime%20Warranties%3A%20If%20It%20Breaks%2C%20They%E2%80%99ll%20Fix%20It&txt=%3Cb%3Eunconditional%20lifetime%20guarantee%3C%2Fb%3E', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(185, 'Duluth Trading Company', 0, 'https://redirect.viglink.com/?format=go&jsonp=vglnk_171144672878433&key=2508a3f68320af4cc0f282fdaa75a5ec&libId=lu86ir700102vho0000UL1xrmcw6t7jhyj&loc=https%3A%2F%2Fwww.thepennyhoarder.com%2Fsave-money%2Fcompanies-with-lifetime-warranties%2F&ccpaConsent=1YNY&v=1&out=https%3A%2F%2Fwww.duluthtrading.com%2Fno-bull-guarantee.html&title=51%20Companies%20With%20Lifetime%20Warranties%3A%20If%20It%20Breaks%2C%20They%E2%80%99ll%20Fix%20It&txt=%3Cb%3ENo%20Bull%20Guarantee%3C%2Fb%3E', 'https://redirect.viglink.com/?format=go&jsonp=vglnk_171144672878433&key=2508a3f68320af4cc0f282fdaa75a5ec&libId=lu86ir700102vho0000UL1xrmcw6t7jhyj&loc=https%3A%2F%2Fwww.thepennyhoarder.com%2Fsave-money%2Fcompanies-with-lifetime-warranties%2F&ccpaConsent=1YNY&v=1&out=https%3A%2F%2Fwww.duluthtrading.com%2Fno-bull-guarantee.html&title=51%20Companies%20With%20Lifetime%20Warranties%3A%20If%20It%20Breaks%2C%20They%E2%80%99ll%20Fix%20It&txt=%3Cb%3ENo%20Bull%20Guarantee%3C%2Fb%3E', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(186, 'Cross', 0, 'https://www.cross.com/cr_en_us/lifetime-warranty', 'https://www.cross.com/cr_en_us/lifetime-warranty', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(187, 'Manduka', 0, 'https://www.manduka.com/lifetime-guarantee', 'https://www.manduka.com/lifetime-guarantee', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(188, 'Frigidaire', 0, 'https://support.frigidaire.com/Owner-Center/Service--Repair/', 'https://support.frigidaire.com/Owner-Center/Service--Repair/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(189, 'KitchenAid', 0, 'https://www.kitchenaid.com/pinch-of-help/major-appliances/check-appliance-warranty.html', 'https://www.kitchenaid.com/pinch-of-help/major-appliances/check-appliance-warranty.html', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(190, 'Kenmore', 0, 'https://www.kenmore.com/warranty-information/', 'https://www.kenmore.com/warranty-information/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(191, 'Viking', 0, 'https://www.vikingmudflaps.com/warranty-claim/', 'https://www.vikingmudflaps.com/warranty-claim/', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(192, 'Target Cat & Jack', 0, 'https://www.target.com/b/cat-jack/-/N-qqqgm', 'https://www.target.com/b/cat-jack/-/N-qqqgm', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29'),
(193, 'Target Cat & Jack product warranty https://www.target.com/b/cat-jack/-/N-qqqgm', 0, '', '', '', '2024-04-18 14:52:29', '2024-04-18 14:52:29');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2023_02_09_110502_create_settings_table', 1),
(6, '2023_09_14_115403_create_roles_table', 1),
(7, '2023_10_05_073712_create_user_products_table', 1),
(9, '2023_10_05_073841_create_claim_requests_table', 1),
(10, '2023_10_05_073954_create_user_product_images_table', 1),
(11, '2023_10_05_074227_create_notifications_table', 1),
(12, '2023_11_03_073342_add_columns_in_user_products_table', 1),
(13, '2023_11_29_081733_add_qr_description_in_user_products_table', 1),
(14, '2023_12_28_121426_create_user_cards_table', 1),
(15, '2023_12_28_121904_create_plans_table', 1),
(16, '2023_12_28_140237_create_user_subscriptions_table', 1),
(17, '2023_12_28_140525_create_payments_table', 1),
(18, '2023_12_29_091228_add_subscriptions_column_in_users_table', 1),
(19, '2023_12_29_154956_add_is_trial_availed_column_in_users_table', 1),
(20, '2024_01_12_082047_add_is_cancelled_in_users_table', 1),
(22, '2024_05_10_112534_create_item_warranty_histories_table', 1),
(23, '2024_05_10_115406_add_is_extended_in_user_products_table', 1),
(24, '2024_05_14_105709_add_pm_token_in_user_cards_table', 1),
(25, '2024_05_15_083110_create_user_order_templates_table', 1),
(26, '2024_05_15_111316_add_start_date_in_user_subscriptions_table', 1),
(27, '2024_05_16_105855_add_columns_in_user_subscription_table', 1),
(28, '2023_10_05_073805_create_manufacturers_table', 2),
(29, '2024_05_09_080540_add_is_affiliated_column_in_manufacturers_table', 2),
(30, '2024_07_10_114634_add_soft_deletes_in_user_products_table', 3),
(31, '2024_07_10_115218_create_delete_account_requests_table', 3),
(32, '2024_07_23_070630_create_supports_table', 4),
(33, '2024_07_26_115816_add_source_column_in_user_subscriptions_table', 5),
(34, '2024_08_17_085138_add_columns_in_user_subscriptions_table', 6),
(35, '2024_08_17_170108_add_restored_column_in_user_subscriptions_table', 7),
(36, '2024_09_04_103448_create_subscription_histories_table', 8),
(37, '2025_02_10_094234_add_is_free_column_in_users_table', 9);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text DEFAULT NULL,
  `is_read` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `receiver_id`, `title`, `content`, `is_read`, `created_at`, `updated_at`) VALUES
(1, 15, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 13:40:13', '2024-08-17 13:40:13'),
(2, 15, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 13:45:23', '2024-08-17 13:45:23'),
(3, 15, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 13:50:14', '2024-08-17 13:50:14'),
(4, 15, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 13:55:23', '2024-08-17 13:55:23'),
(5, 15, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 14:55:11', '2024-08-17 14:55:11'),
(6, 15, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 15:55:08', '2024-08-17 15:55:08'),
(7, 15, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 16:55:08', '2024-08-17 16:55:08'),
(8, 15, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 17:55:15', '2024-08-17 17:55:15'),
(9, 21, 'Subscription', 'You have purchased subscription successfully', 0, '2024-08-17 19:15:43', '2024-08-17 19:15:43'),
(10, 21, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 19:19:42', '2024-08-17 19:19:42'),
(11, 21, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 19:24:43', '2024-08-17 19:24:43'),
(12, 21, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 20:08:11', '2024-08-17 20:08:11'),
(13, 21, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 20:13:12', '2024-08-17 20:13:12'),
(14, 21, 'Subscription', NULL, 0, '2024-08-17 20:21:11', '2024-08-17 20:21:11'),
(15, 21, 'Subscription', NULL, 0, '2024-08-17 20:22:51', '2024-08-17 20:22:51'),
(16, 21, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 20:25:08', '2024-08-17 20:25:08'),
(17, 21, 'Subscription', NULL, 0, '2024-08-17 20:26:32', '2024-08-17 20:26:32'),
(18, 21, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 20:30:31', '2024-08-17 20:30:31'),
(19, 21, 'Subscription', NULL, 0, '2024-08-17 20:31:12', '2024-08-17 20:31:12'),
(20, 21, 'Subscription', NULL, 0, '2024-08-17 20:32:20', '2024-08-17 20:32:20'),
(21, 21, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 20:35:35', '2024-08-17 20:35:35'),
(22, 21, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 20:40:41', '2024-08-17 20:40:41'),
(23, 21, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 20:49:16', '2024-08-17 20:49:16'),
(24, 21, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 20:53:21', '2024-08-17 20:53:21'),
(25, 21, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 20:58:20', '2024-08-17 20:58:20'),
(26, 21, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 21:03:18', '2024-08-17 21:03:18'),
(27, 21, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 21:08:17', '2024-08-17 21:08:17'),
(28, 21, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 21:13:32', '2024-08-17 21:13:32'),
(29, 21, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-17 21:18:21', '2024-08-17 21:18:21'),
(30, 21, 'Subscription', 'You subscription has been cancelled', 0, '2024-08-17 21:31:28', '2024-08-17 21:31:28'),
(31, 21, 'Subscription', 'You have disabled auto-renew subscriptions', 0, '2024-08-19 10:20:07', '2024-08-19 10:20:07'),
(32, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 11:54:41', '2024-08-19 11:54:41'),
(33, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 11:59:41', '2024-08-19 11:59:41'),
(34, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 12:05:06', '2024-08-19 12:05:06'),
(35, 19, 'Subscription', NULL, 0, '2024-08-19 12:07:08', '2024-08-19 12:07:08'),
(36, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 12:10:02', '2024-08-19 12:10:02'),
(37, 19, 'Subscription', 'You have disabled auto-renew subscriptions', 0, '2024-08-19 12:15:44', '2024-08-19 12:15:44'),
(38, 19, 'Subscription', 'You subscription has been cancelled', 0, '2024-08-19 12:29:46', '2024-08-19 12:29:46'),
(39, 19, 'Subscription', NULL, 0, '2024-08-19 12:30:53', '2024-08-19 12:30:53'),
(40, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 12:35:26', '2024-08-19 12:35:26'),
(41, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 12:41:23', '2024-08-19 12:41:23'),
(42, 19, 'Subscription', NULL, 0, '2024-08-19 12:42:32', '2024-08-19 12:42:32'),
(43, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 12:46:21', '2024-08-19 12:46:21'),
(44, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 13:45:41', '2024-08-19 13:45:41'),
(45, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 14:45:39', '2024-08-19 14:45:39'),
(46, 19, 'Subscription', 'You have disabled auto-renew subscriptions', 0, '2024-08-19 15:08:07', '2024-08-19 15:08:07'),
(47, 19, 'Subscription', NULL, 0, '2024-08-19 15:16:55', '2024-08-19 15:16:55'),
(48, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 15:19:28', '2024-08-19 15:19:28'),
(49, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 15:21:51', '2024-08-19 15:21:51'),
(50, 19, 'Subscription', 'You have disabled auto-renew subscriptions', 0, '2024-08-19 15:23:13', '2024-08-19 15:23:13'),
(51, 19, 'Subscription', 'You subscription has been cancelled', 0, '2024-08-19 15:33:08', '2024-08-19 15:33:08'),
(52, 19, 'Subscription', 'You have purchased subscription successfully', 0, '2024-08-19 16:18:07', '2024-08-19 16:18:07'),
(53, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 16:21:15', '2024-08-19 16:21:15'),
(54, 19, 'Subscription', 'You have disabled auto-renew subscriptions', 0, '2024-08-19 16:22:04', '2024-08-19 16:22:04'),
(55, 19, 'Subscription', 'You have purchased subscription successfully', 0, '2024-08-19 16:25:19', '2024-08-19 16:25:19'),
(56, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 16:27:21', '2024-08-19 16:27:21'),
(57, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 16:30:55', '2024-08-19 16:30:55'),
(58, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 16:33:30', '2024-08-19 16:33:30'),
(59, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 16:36:30', '2024-08-19 16:36:30'),
(60, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 16:39:36', '2024-08-19 16:39:36'),
(61, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 16:42:23', '2024-08-19 16:42:23'),
(62, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 16:45:50', '2024-08-19 16:45:50'),
(63, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 16:48:28', '2024-08-19 16:48:28'),
(64, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 16:52:10', '2024-08-19 16:52:10'),
(65, 19, 'Subscription', 'You subscription has been cancelled', 0, '2024-08-19 17:02:23', '2024-08-19 17:02:23'),
(66, 19, 'Subscription', 'You have purchased subscription successfully', 0, '2024-08-19 17:56:08', '2024-08-19 17:56:08'),
(67, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 17:58:18', '2024-08-19 17:58:18'),
(68, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 18:01:32', '2024-08-19 18:01:32'),
(69, 19, 'Subscription', NULL, 0, '2024-08-19 18:02:11', '2024-08-19 18:02:11'),
(70, 19, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-19 18:04:36', '2024-08-19 18:04:36'),
(71, 19, 'Subscription', 'You subscription has been cancelled', 0, '2024-08-19 18:48:15', '2024-08-19 18:48:15'),
(72, 19, 'Subscription', 'You have purchased subscription successfully', 0, '2024-08-20 04:45:54', '2024-08-20 04:45:54'),
(73, 7, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-20 05:44:50', '2024-08-20 05:44:50'),
(74, 7, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-20 06:44:47', '2024-08-20 06:44:47'),
(75, 7, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-20 07:44:51', '2024-08-20 07:44:51'),
(76, 7, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-20 08:45:11', '2024-08-20 08:45:11'),
(77, 7, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-20 09:49:11', '2024-08-20 09:49:11'),
(78, 7, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-20 10:48:33', '2024-08-20 10:48:33'),
(79, 7, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-20 11:48:52', '2024-08-20 11:48:52'),
(80, 7, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-20 12:48:44', '2024-08-20 12:48:44'),
(81, 7, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-20 13:48:10', '2024-08-20 13:48:10'),
(82, 7, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-20 14:48:12', '2024-08-20 14:48:12'),
(83, 7, 'Subscription', 'Your subscription has been renewed', 0, '2024-08-20 15:48:32', '2024-08-20 15:48:32'),
(84, 7, 'Subscription', 'You subscription has been cancelled', 0, '2024-08-20 16:56:21', '2024-08-20 16:56:21'),
(85, 24, 'Warranty Expire', 'prime is going to expire', 0, '2024-10-04 01:00:01', '2024-10-04 01:00:01'),
(86, 24, 'Warranty Expire', 'prime is going to expire', 0, '2024-10-04 13:00:02', '2024-10-04 13:00:02'),
(87, 24, 'Warranty Expire', 'prime is going to expire', 0, '2024-10-05 01:00:01', '2024-10-05 01:00:01'),
(88, 24, 'Warranty Expire', 'prime is going to expire', 0, '2024-10-05 13:00:02', '2024-10-05 13:00:02'),
(89, 24, 'Warranty Expire', 'prime is going to expire', 0, '2024-10-06 01:00:02', '2024-10-06 01:00:02'),
(90, 24, 'Warranty Expire', 'prime is going to expire', 0, '2024-10-06 13:00:02', '2024-10-06 13:00:02'),
(91, 38, 'Warranty Expire', 'iPad is going to expire', 0, '2025-02-12 01:00:02', '2025-02-12 01:00:02'),
(92, 38, 'Warranty Expire', 'iPad is going to expire', 0, '2025-02-12 13:00:01', '2025-02-12 13:00:01'),
(93, 38, 'Warranty Expire', 'iPad is going to expire', 0, '2025-02-13 01:00:01', '2025-02-13 01:00:01'),
(94, 38, 'Warranty Expire', 'iPad is going to expire', 0, '2025-02-13 13:00:01', '2025-02-13 13:00:01'),
(95, 38, 'Warranty Expire', 'iPad is going to expire', 0, '2025-02-14 01:00:01', '2025-02-14 01:00:01'),
(96, 38, 'Warranty Expire', 'iPad is going to expire', 0, '2025-02-14 13:00:01', '2025-02-14 13:00:01'),
(97, 4, 'Warranty Expire', 'LED Screen is going to expire', 0, '2025-06-29 01:00:01', '2025-06-29 01:00:01'),
(98, 7, 'Warranty Expire', 'LED Screen is going to expire', 0, '2025-06-29 01:00:01', '2025-06-29 01:00:01'),
(99, 4, 'Warranty Expire', 'LED Screen is going to expire', 0, '2025-06-29 13:00:02', '2025-06-29 13:00:02'),
(100, 7, 'Warranty Expire', 'LED Screen is going to expire', 0, '2025-06-29 13:00:02', '2025-06-29 13:00:02'),
(101, 4, 'Warranty Expire', 'LED Screen is going to expire', 0, '2025-06-30 01:00:02', '2025-06-30 01:00:02'),
(102, 7, 'Warranty Expire', 'LED Screen is going to expire', 0, '2025-06-30 01:00:02', '2025-06-30 01:00:02'),
(103, 4, 'Warranty Expire', 'LED Screen is going to expire', 0, '2025-06-30 13:00:01', '2025-06-30 13:00:01'),
(104, 7, 'Warranty Expire', 'LED Screen is going to expire', 0, '2025-06-30 13:00:01', '2025-06-30 13:00:01'),
(105, 4, 'Warranty Expire', 'LED Screen is going to expire', 0, '2025-07-01 01:00:01', '2025-07-01 01:00:01'),
(106, 7, 'Warranty Expire', 'LED Screen is going to expire', 0, '2025-07-01 01:00:01', '2025-07-01 01:00:01'),
(107, 4, 'Warranty Expire', 'LED Screen is going to expire', 0, '2025-07-01 13:00:02', '2025-07-01 13:00:02'),
(108, 7, 'Warranty Expire', 'LED Screen is going to expire', 0, '2025-07-01 13:00:02', '2025-07-01 13:00:02');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `amount` decimal(8,2) NOT NULL,
  `user_subscription_id` int(11) DEFAULT NULL,
  `date` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 2, 'API Token', '0f567cf6503ee05baedf724b7f1307b0c9739b25ea8259d262d68f04e4243af3', '[\"*\"]', '2024-06-13 11:51:56', '2024-06-13 09:29:14', '2024-06-13 11:51:56'),
(2, 'App\\Models\\User', 3, 'API Token', '9dae643220fb5e71b8f10b7d5cd09d9bc465ec3554616efbd842b757ed5f771e', '[\"*\"]', '2024-06-13 09:55:07', '2024-06-13 09:51:03', '2024-06-13 09:55:07'),
(3, 'App\\Models\\User', 3, 'API Token', 'b58fe3c81b032d6f5235043ad0650c834405f01e602e4d83d6e06449f62590bb', '[\"*\"]', '2024-06-13 10:25:26', '2024-06-13 10:20:08', '2024-06-13 10:25:26'),
(4, 'App\\Models\\User', 2, 'API Token', 'a892e23f33917674b0fcfa19cc1381bec6b3a8fd64c791dce073ad981d6ccf74', '[\"*\"]', '2024-06-13 12:55:58', '2024-06-13 10:59:38', '2024-06-13 12:55:58'),
(5, 'App\\Models\\User', 2, 'API Token', '0a6f0801a7235c75cd8f3ad0cecccd040e8d8b3c146cea1c73b8ea8a3cfac635', '[\"*\"]', '2024-06-13 13:00:29', '2024-06-13 12:52:43', '2024-06-13 13:00:29'),
(6, 'App\\Models\\User', 2, 'API Token', '0b14900b2e40e136493e03bc0a5ea32140fc1223a2bcf944f897e4f6c817abfd', '[\"*\"]', '2024-08-07 16:15:51', '2024-06-13 13:04:05', '2024-08-07 16:15:51'),
(7, 'App\\Models\\User', 4, 'API Token', '198ca2b3f3a8683ead1f00df8b7a0503511364174c2cc4e5cd078bf29c7b13d7', '[\"*\"]', '2024-07-09 15:01:53', '2024-06-20 15:15:55', '2024-07-09 15:01:53'),
(8, 'App\\Models\\User', 4, 'API Token', 'adec18f61d88670dc902c58c7bf79ece0d81323427d63af4fa6a178f0a68cf8f', '[\"*\"]', NULL, '2024-06-24 08:13:05', '2024-06-24 08:13:05'),
(9, 'App\\Models\\User', 4, 'API Token', '383159cbbcd2f3ba33984a6f065ad434bb872f9c428eff32cdb2806493b2fba7', '[\"*\"]', NULL, '2024-06-24 08:16:52', '2024-06-24 08:16:52'),
(10, 'App\\Models\\User', 4, 'API Token', 'd24939ad260055aa1235dc007b57143248e2a8fbb0e7bc5ba3303db1aaa82542', '[\"*\"]', NULL, '2024-06-24 08:17:41', '2024-06-24 08:17:41'),
(11, 'App\\Models\\User', 4, 'API Token', 'c0fd1036c64f26552be0a5473c376d0f5e16510f5577ede1ecd0146b2be289d7', '[\"*\"]', NULL, '2024-06-24 08:23:28', '2024-06-24 08:23:28'),
(12, 'App\\Models\\User', 4, 'API Token', '37dface55ded47dcbae6a0fe693460503cd369675f24e21a2db122603afb3efa', '[\"*\"]', NULL, '2024-06-24 08:23:56', '2024-06-24 08:23:56'),
(13, 'App\\Models\\User', 4, 'API Token', '9666c035b6c3f8111457dbae475cf006dd677035b8d7e7d3d08e04d4634357c8', '[\"*\"]', NULL, '2024-06-24 08:25:56', '2024-06-24 08:25:56'),
(14, 'App\\Models\\User', 4, 'API Token', '2b11ef3d1fe2be1c5a9bbf09e9af24edad0ee2aec5462fcb720c08794dbee8a0', '[\"*\"]', NULL, '2024-06-24 08:27:31', '2024-06-24 08:27:31'),
(15, 'App\\Models\\User', 4, 'API Token', 'a9c2f5062a94905f2155a9da5ae07d7817197cfdcc6975b8a344ffd0cb351a8a', '[\"*\"]', NULL, '2024-06-25 06:42:34', '2024-06-25 06:42:34'),
(16, 'App\\Models\\User', 4, 'API Token', 'debc07be035f93e9c615f515a8c255106a6f633af716642e79d27f1ba702b964', '[\"*\"]', NULL, '2024-06-25 06:43:32', '2024-06-25 06:43:32'),
(17, 'App\\Models\\User', 4, 'API Token', 'b6c3167046810e5b210f0e3993b24aa9ae36ef48ec56323325e1e758f4bd6462', '[\"*\"]', NULL, '2024-06-25 06:49:13', '2024-06-25 06:49:13'),
(18, 'App\\Models\\User', 4, 'API Token', '14f0012d69044ee8883d902d94e8a271887cd72f0a66d6eedbccdaebd79e29f0', '[\"*\"]', NULL, '2024-06-25 07:00:18', '2024-06-25 07:00:18'),
(19, 'App\\Models\\User', 4, 'API Token', '9f9f8c36dd7033c7d315c2fbf144be5a7abc571765580943ab4afa792d13f2e1', '[\"*\"]', NULL, '2024-06-25 07:01:26', '2024-06-25 07:01:26'),
(20, 'App\\Models\\User', 4, 'API Token', 'c153aa340847a72c1a640a3630a8a78e4ec5911fc32b78d343feea2c39186e12', '[\"*\"]', NULL, '2024-06-25 07:01:54', '2024-06-25 07:01:54'),
(21, 'App\\Models\\User', 4, 'API Token', '1c15bf2fc1b9366cd07b13d71c42a596802cbafdab14feba55b23b8c9c444636', '[\"*\"]', NULL, '2024-06-25 07:09:01', '2024-06-25 07:09:01'),
(22, 'App\\Models\\User', 4, 'API Token', 'aa0b747bc9ebe8e3c0fb628d5755733a77a1f9a2c16a1049ee83c0a6a6cd7107', '[\"*\"]', NULL, '2024-06-25 07:13:58', '2024-06-25 07:13:58'),
(23, 'App\\Models\\User', 4, 'API Token', '5c8c25a0ace021dbf9239ae8a8677933289fef7e1ae68857fd2b68ebedfc2e5b', '[\"*\"]', NULL, '2024-06-25 07:20:01', '2024-06-25 07:20:01'),
(24, 'App\\Models\\User', 4, 'API Token', '76d0e75f8db2cbcf6e9a97ce6d538f244c40177c59c92541954c2fee2e14ab97', '[\"*\"]', NULL, '2024-06-25 07:26:09', '2024-06-25 07:26:09'),
(25, 'App\\Models\\User', 4, 'API Token', '19371cf8b7b9fd94f769c7accbda0b6e7c7b527e9d028e73448c4f0da7909620', '[\"*\"]', NULL, '2024-06-25 07:27:04', '2024-06-25 07:27:04'),
(26, 'App\\Models\\User', 4, 'API Token', 'd66dad2dfca4985935d7d52ddd385d1cc5fd0f90108cf77d1114aa0c3bcd73e4', '[\"*\"]', NULL, '2024-06-25 07:29:15', '2024-06-25 07:29:15'),
(27, 'App\\Models\\User', 4, 'API Token', '5318949ad163044e83e6acb7835d9ea7c4b8bdd7ff14943af283d401cdc33e61', '[\"*\"]', NULL, '2024-06-25 07:30:14', '2024-06-25 07:30:14'),
(28, 'App\\Models\\User', 4, 'API Token', 'b15fd1a311aa04b9cd323bf61c4b0e3027c95eefc34a27d4263a5569b7aff734', '[\"*\"]', NULL, '2024-06-25 07:31:51', '2024-06-25 07:31:51'),
(29, 'App\\Models\\User', 4, 'API Token', 'd38b077ec549ac224db553195d25b347628f440ed4cb37412b03fc5816532a9a', '[\"*\"]', NULL, '2024-06-25 07:33:41', '2024-06-25 07:33:41'),
(30, 'App\\Models\\User', 4, 'API Token', '777276f90c11cc4590897b1833067dc98ff52d56b67b60676c6ef5309692632d', '[\"*\"]', NULL, '2024-06-25 07:34:28', '2024-06-25 07:34:28'),
(31, 'App\\Models\\User', 3, 'API Token', 'e2916e77ccf6588a0cffd47beecbde5b25ffd28347374122ea88c84b15d73d7f', '[\"*\"]', NULL, '2024-06-25 15:22:42', '2024-06-25 15:22:42'),
(32, 'App\\Models\\User', 3, 'API Token', '09bdb467a03f77307e11a3421948de4bc65bc24a46765711ad78ba939a08e2bc', '[\"*\"]', '2024-07-10 10:08:29', '2024-07-10 10:05:29', '2024-07-10 10:08:29'),
(33, 'App\\Models\\User', 3, 'API Token', '48dcdfb9f6fb7deeba184125cc0c7a78e440b886eb580b7aca6b427e566bebe6', '[\"*\"]', '2024-07-10 10:10:54', '2024-07-10 10:10:02', '2024-07-10 10:10:54'),
(34, 'App\\Models\\User', 3, 'API Token', '9740713e04692f6162f901efbe6cf2aadcdd29d98b00c79f3248954aca566766', '[\"*\"]', '2024-07-10 15:29:49', '2024-07-10 10:12:41', '2024-07-10 15:29:49'),
(35, 'App\\Models\\User', 3, 'API Token', 'e0ab5d0c0eb553df9e07c8d7436041c3d4e0062c5691a5dbf1cce4a51579b30c', '[\"*\"]', '2024-07-10 15:49:37', '2024-07-10 15:46:14', '2024-07-10 15:49:37'),
(36, 'App\\Models\\User', 3, 'API Token', 'd29add1c71cb1d2be3eb18fcecc91191daa83166662e362c1571a08751a0da26', '[\"*\"]', '2024-07-10 17:31:53', '2024-07-10 17:30:30', '2024-07-10 17:31:53'),
(37, 'App\\Models\\User', 3, 'API Token', 'dc6868746eac909446612640b4c2b03a6365dedf3d09729b5ffa48b29f091235', '[\"*\"]', '2024-07-15 08:33:42', '2024-07-11 12:41:56', '2024-07-15 08:33:42'),
(38, 'App\\Models\\User', 3, 'API Token', 'd029846587ba70de9a9318783ba788c44f44269f2915daab9a668126c8b62b16', '[\"*\"]', '2024-07-22 15:30:42', '2024-07-13 11:52:33', '2024-07-22 15:30:42'),
(39, 'App\\Models\\User', 3, 'API Token', 'fb62cf30e69b54cc9225198f912a441e712c7faed9e845984dbf579ab3d0be5f', '[\"*\"]', '2024-07-22 05:16:36', '2024-07-22 05:16:20', '2024-07-22 05:16:36'),
(40, 'App\\Models\\User', 3, 'API Token', '3e1b699c3dbd87a615fc4b0370d0b7cab17e3627e73709ade3f42025559d6873', '[\"*\"]', '2024-07-22 15:36:09', '2024-07-22 15:36:07', '2024-07-22 15:36:09'),
(41, 'App\\Models\\User', 3, 'API Token', '26c5b840b0846b429e7949f0ed5a6a340ddf01138c9c3a7e638ea067f3bc164d', '[\"*\"]', '2024-07-22 19:33:51', '2024-07-22 19:31:01', '2024-07-22 19:33:51'),
(42, 'App\\Models\\User', 3, 'API Token', '461622e8db2e71e79661de658b8d1517558542cbd63a966b6fb30dd5ea7c6e2c', '[\"*\"]', '2024-07-25 01:43:04', '2024-07-25 01:39:34', '2024-07-25 01:43:04'),
(43, 'App\\Models\\User', 5, 'API Token', '63ce8058a0aa6b0f97763137ff7de45dd228b025a28da8496517c05db11544af', '[\"*\"]', '2024-07-25 02:23:56', '2024-07-25 02:23:54', '2024-07-25 02:23:56'),
(44, 'App\\Models\\User', 3, 'API Token', '379cee6d86c75145a28d08119ef276bb2119d581bcc01cc86754e72319451c60', '[\"*\"]', '2024-07-25 02:40:32', '2024-07-25 02:37:13', '2024-07-25 02:40:32'),
(45, 'App\\Models\\User', 4, 'API Token', '41be9433a9c27db3dc73121d7a4a1194b646f1cc1d1a27922989807370434a76', '[\"*\"]', '2024-07-30 07:03:53', '2024-07-25 11:52:46', '2024-07-30 07:03:53'),
(46, 'App\\Models\\User', 4, 'API Token', '7288564a91b9b28362d7e08a3c460cc8bea9b279b627a7ae44cee7a59763e7da', '[\"*\"]', '2024-07-25 16:04:38', '2024-07-25 15:33:06', '2024-07-25 16:04:38'),
(47, 'App\\Models\\User', 4, 'API Token', 'c3377b2d1b25afafeaabc942fcae43637d8b29c9abc71a51450b009c9668b2e7', '[\"*\"]', '2024-07-26 13:52:43', '2024-07-25 15:45:04', '2024-07-26 13:52:43'),
(48, 'App\\Models\\User', 4, 'API Token', '50c099950d7e2c73c2e593f4b77947df3cee87fcfabbfac8130f9d760899e7ea', '[\"*\"]', '2024-07-26 15:14:28', '2024-07-26 11:21:55', '2024-07-26 15:14:28'),
(49, 'App\\Models\\User', 4, 'API Token', '1f879bc82534595f2deecac54201c22b4a60041566b371792e95ab0a7d6a1bc1', '[\"*\"]', '2024-08-08 12:01:02', '2024-07-26 13:40:54', '2024-08-08 12:01:02'),
(50, 'App\\Models\\User', 4, 'API Token', 'e2433e54c26510f3ab7947645b02c94cb23b9bc4dbfd94e3e707ea9fca4044f7', '[\"*\"]', '2024-07-30 13:35:45', '2024-07-30 13:34:46', '2024-07-30 13:35:45'),
(51, 'App\\Models\\User', 3, 'API Token', '2c1ce40fcf628573cc979778110dc34b2b6f086313b6193f42e564c451fe6fe2', '[\"*\"]', '2024-07-30 22:29:09', '2024-07-30 22:27:16', '2024-07-30 22:29:09'),
(52, 'App\\Models\\User', 4, 'API Token', 'b90706ac0151cd1c53c56fa044891bf3f5df7cc747ac34afdae48ca3b4e56300', '[\"*\"]', '2024-07-31 15:31:17', '2024-07-31 14:27:23', '2024-07-31 15:31:17'),
(53, 'App\\Models\\User', 4, 'API Token', '871e8c3815b25833c6bae191388c25e7584b5d2a8056359a6ae94290327d667e', '[\"*\"]', '2024-07-31 15:33:49', '2024-07-31 15:33:48', '2024-07-31 15:33:49'),
(54, 'App\\Models\\User', 4, 'API Token', '48f48d4c054b3d7a6bf7d8dc488bb8875548e6c21700652da454c22022a9d477', '[\"*\"]', '2024-08-07 14:16:18', '2024-07-31 15:35:45', '2024-08-07 14:16:18'),
(55, 'App\\Models\\User', 4, 'API Token', '105b1cbc57fd371da10bfaccd061cb0f9d780847497d7623a34a9f6ab895d51d', '[\"*\"]', '2024-08-01 09:47:26', '2024-08-01 09:47:24', '2024-08-01 09:47:26'),
(56, 'App\\Models\\User', 4, 'API Token', 'f55a2719738629ce1d8eacd1c1b025c251c8e3876e48f1f7e61593573e9c8c63', '[\"*\"]', '2024-08-01 09:51:17', '2024-08-01 09:51:15', '2024-08-01 09:51:17'),
(57, 'App\\Models\\User', 4, 'API Token', '761404e5b7a767ed75ce0631a21dcee01e8eab792105ac51164540f8d607f9a3', '[\"*\"]', '2024-08-01 10:21:25', '2024-08-01 10:21:23', '2024-08-01 10:21:25'),
(58, 'App\\Models\\User', 4, 'API Token', '48f7c8e6d1331f24e304283b0a058fdac58b81642feadd59c20982fd259eb114', '[\"*\"]', '2024-08-01 10:27:55', '2024-08-01 10:27:54', '2024-08-01 10:27:55'),
(59, 'App\\Models\\User', 4, 'API Token', '12d84085ed840e9e68ff7d301b7984fa444ba191a4806cdae5e1a5aa72875232', '[\"*\"]', '2024-08-01 10:41:46', '2024-08-01 10:39:08', '2024-08-01 10:41:46'),
(60, 'App\\Models\\User', 6, 'API Token', '5b15c2dc50485dee30f4ac0acab616cb9b4b62eba99cfa8b56bb32233480812a', '[\"*\"]', '2024-08-01 10:43:27', '2024-08-01 10:43:15', '2024-08-01 10:43:27'),
(61, 'App\\Models\\User', 4, 'API Token', '47647982622ad8183053a4ba1eab9606ee958cd7319bfee5a60ad6b42bf7f43d', '[\"*\"]', '2024-08-01 10:50:06', '2024-08-01 10:43:57', '2024-08-01 10:50:06'),
(62, 'App\\Models\\User', 6, 'API Token', 'e1789d141a879b9f051051cc259ddf80b7746dba4081419d605c35e9203fb7a7', '[\"*\"]', '2024-08-01 13:31:57', '2024-08-01 10:51:41', '2024-08-01 13:31:57'),
(63, 'App\\Models\\User', 7, 'API Token', '8f6b241303f0a1b00f151442aac090a82fa07d9dc5e69b580f86fc7f66abaf00', '[\"*\"]', '2024-08-07 15:23:30', '2024-08-01 13:33:04', '2024-08-07 15:23:30'),
(64, 'App\\Models\\User', 7, 'API Token', '387fc3ea42c6219d8d02999473d1b563ffae59dd958b6bba58129792722b9b5c', '[\"*\"]', '2024-08-02 01:03:05', '2024-08-02 00:58:35', '2024-08-02 01:03:05'),
(65, 'App\\Models\\User', 8, 'API Token', 'c6da0c1699be74245260ef9badf562ded3f1ee2a5338785aac9de214a68d3b03', '[\"*\"]', '2024-08-02 01:36:29', '2024-08-02 01:35:49', '2024-08-02 01:36:29'),
(66, 'App\\Models\\User', 8, 'API Token', '63b41e9dc8e5fb99a94ef21a83d86a391d0b8ab2a01768b0f6b3b9e0581122ba', '[\"*\"]', '2024-08-02 01:39:57', '2024-08-02 01:38:12', '2024-08-02 01:39:57'),
(67, 'App\\Models\\User', 4, 'API Token', '87bed3e2cf0595ee10e9d26c6eea2741c5b2c84ca922ee934b1ae0cb5a418aab', '[\"*\"]', '2024-08-13 15:34:02', '2024-08-06 14:47:58', '2024-08-13 15:34:02'),
(68, 'App\\Models\\User', 4, 'API Token', '7a7a81a1999959d71c1696dd0722ab6782515f2dbf925454d75da551468ce583', '[\"*\"]', '2024-08-07 15:30:28', '2024-08-07 15:30:10', '2024-08-07 15:30:28'),
(69, 'App\\Models\\User', 4, 'API Token', '749f6104691b9011240a40b3c42dc562936baed2b00574d48e2755900b4b271a', '[\"*\"]', '2024-08-07 15:50:41', '2024-08-07 15:31:37', '2024-08-07 15:50:41'),
(70, 'App\\Models\\User', 4, 'API Token', '3af7388e1e736e0293bbd27f264524d90b43b5299e8d1721ecb43533ac44b771', '[\"*\"]', '2024-08-07 16:24:39', '2024-08-07 15:48:21', '2024-08-07 16:24:39'),
(71, 'App\\Models\\User', 4, 'API Token', '30f4c7ef9542c6202806acece5e326717a631c2d40fcce7decc86afd621f63db', '[\"*\"]', '2024-08-08 13:32:08', '2024-08-07 15:55:17', '2024-08-08 13:32:08'),
(72, 'App\\Models\\User', 4, 'API Token', 'bfee11473fe189dea64f7060df3cd585f39bd165310dd2ed71530e52f34c541a', '[\"*\"]', '2024-08-12 11:29:34', '2024-08-08 09:55:26', '2024-08-12 11:29:34'),
(73, 'App\\Models\\User', 4, 'API Token', 'b0ffce6fa19805f5d2944503139bd505867a390763ee6cecab44e5e4ac07b735', '[\"*\"]', '2024-08-13 15:06:23', '2024-08-08 14:24:49', '2024-08-13 15:06:23'),
(74, 'App\\Models\\User', 7, 'API Token', '578166cbdf88ee6203380fba4cbbca174fd9b7e84b6d98dde9aad4b182237354', '[\"*\"]', '2024-08-09 14:59:51', '2024-08-08 15:06:05', '2024-08-09 14:59:51'),
(75, 'App\\Models\\User', 7, 'API Token', '257bc09c84aed4c288b7d2b92f2c8066db66c1ad787fc015ad32eebaa664b849', '[\"*\"]', '2024-08-12 16:12:00', '2024-08-09 06:01:16', '2024-08-12 16:12:00'),
(76, 'App\\Models\\User', 7, 'API Token', '282dc7c3087a337b3f1335b6f707ac1af36664b074e32cbb2f15cfcb37861aa8', '[\"*\"]', '2024-08-22 12:30:31', '2024-08-11 14:04:40', '2024-08-22 12:30:31'),
(77, 'App\\Models\\User', 9, 'API Token', 'f3ac894294cc4012524c6e6c4de43affdfbff44b5e64fd8c22499a3eca11e7ca', '[\"*\"]', '2024-08-11 15:22:56', '2024-08-11 15:22:29', '2024-08-11 15:22:56'),
(78, 'App\\Models\\User', 7, 'API Token', '36ef6b219bd9365342101b985d966717198a294a7e1cf5313a7f6d9c8eb3bcc1', '[\"*\"]', '2024-08-13 08:40:37', '2024-08-13 08:35:02', '2024-08-13 08:40:37'),
(79, 'App\\Models\\User', 4, 'API Token', '7e4b3c20165683045e86acdc1b339584c2693198f82085907fe3092efe1e2e0b', '[\"*\"]', '2024-08-13 15:21:37', '2024-08-13 15:10:13', '2024-08-13 15:21:37'),
(80, 'App\\Models\\User', 4, 'API Token', '47b65e6471048ddb57e0cda754a4ada6d5c5d1078ccf8a9835c93356d0265ecc', '[\"*\"]', '2024-08-13 17:00:47', '2024-08-13 15:24:12', '2024-08-13 17:00:47'),
(81, 'App\\Models\\User', 4, 'API Token', 'ecea4de0e9de191702ead067bad4bba0bcc8198bb1bf2ca4f29e97063105ed77', '[\"*\"]', '2024-08-13 17:11:05', '2024-08-13 17:07:18', '2024-08-13 17:11:05'),
(82, 'App\\Models\\User', 3, 'API Token', '01645f5ebc2120cdfc6a702ed672d8c712182558f4f6b6d9792f81b8020df221', '[\"*\"]', '2024-08-13 17:12:37', '2024-08-13 17:12:31', '2024-08-13 17:12:37'),
(83, 'App\\Models\\User', 3, 'API Token', 'a816ef41fa8a70f47770b7b67aa98f20fc4a217b2f792679823a7f4750bb2ebb', '[\"*\"]', '2024-08-15 11:19:05', '2024-08-15 10:06:09', '2024-08-15 11:19:05'),
(84, 'App\\Models\\User', 10, 'API Token', '107477c0664ed999c92a619e3065b032d972c6416d13a7324491024b9fb284e0', '[\"*\"]', '2024-08-15 12:21:38', '2024-08-15 11:38:13', '2024-08-15 12:21:38'),
(85, 'App\\Models\\User', 11, 'API Token', '36bdeded0fb0607545cb792e453de8e91f5f9fd3d7facd60d056ea699c336695', '[\"*\"]', '2024-08-15 12:30:23', '2024-08-15 12:30:15', '2024-08-15 12:30:23'),
(86, 'App\\Models\\User', 11, 'API Token', 'e3ce564d342f19f9f4cc1b9f6b07dd5d02115f31724e3dc4c4fd55655a87d4fb', '[\"*\"]', '2024-08-15 12:39:57', '2024-08-15 12:33:02', '2024-08-15 12:39:57'),
(87, 'App\\Models\\User', 12, 'API Token', '62c1dae9ddd6a301bec4581b6f1427125c02309928d47fae504be1b1ed225157', '[\"*\"]', '2024-08-15 13:32:21', '2024-08-15 12:47:16', '2024-08-15 13:32:21'),
(88, 'App\\Models\\User', 13, 'API Token', '780b208a31f36414ffb2907de0cff60cd000d537952b5ceb27b29ce991eb03b2', '[\"*\"]', '2024-08-15 14:19:39', '2024-08-15 13:34:42', '2024-08-15 14:19:39'),
(89, 'App\\Models\\User', 11, 'API Token', '3e390bd863c6e0713b75cf98a1e93abd48b68305636abdbd7b57f084e5e749bd', '[\"*\"]', '2024-08-15 14:24:19', '2024-08-15 14:24:13', '2024-08-15 14:24:19'),
(90, 'App\\Models\\User', 14, 'API Token', '5ae33cda9eafbdbef1fec11217dc0c984c813fc9b050746c1987ab73f22bdb8a', '[\"*\"]', '2024-08-15 14:28:55', '2024-08-15 14:28:48', '2024-08-15 14:28:55'),
(91, 'App\\Models\\User', 11, 'API Token', '5fdcbf602d9a0dd8ea61a92b77cbf9bf78ffd43e0a0fce2efa5fe2c309520ded', '[\"*\"]', '2024-08-15 16:05:03', '2024-08-15 14:47:06', '2024-08-15 16:05:03'),
(92, 'App\\Models\\User', 3, 'API Token', 'e8afaf4bdea64d872c5781451e448937e870ade40e6dc5e50336ba5e0737829e', '[\"*\"]', '2024-08-16 09:16:31', '2024-08-15 16:48:22', '2024-08-16 09:16:31'),
(93, 'App\\Models\\User', 3, 'API Token', 'c579aec2855a3cdf64d333f8f307e7f3ec4a355f641c87e4a14cc48eabf8fca8', '[\"*\"]', '2024-08-16 10:04:21', '2024-08-16 09:29:35', '2024-08-16 10:04:21'),
(94, 'App\\Models\\User', 3, 'API Token', '973cc0cf93f2bcf93f0b0ba063facb302c2ac6abb3fe7bd036508972d0208767', '[\"*\"]', '2024-08-16 10:50:03', '2024-08-16 10:12:01', '2024-08-16 10:50:03'),
(95, 'App\\Models\\User', 7, 'API Token', '547f2056dcbcf787df78cf6a8bed4a98e2f33df07d58b2e487a4d6610f8bbea0', '[\"*\"]', '2024-08-17 11:47:41', '2024-08-16 10:50:59', '2024-08-17 11:47:41'),
(96, 'App\\Models\\User', 15, 'API Token', '25d24219e0a34b8c49563c7abcea163cd9c8bf58b7e06fe8f681da974ef33413', '[\"*\"]', '2024-08-16 12:57:46', '2024-08-16 12:13:43', '2024-08-16 12:57:46'),
(97, 'App\\Models\\User', 15, 'API Token', '2388bcadada9d0d30cc9474d0f55a48c32b936d94cd029a22d04dd4f3ecbd492', '[\"*\"]', '2024-08-16 14:25:19', '2024-08-16 13:50:04', '2024-08-16 14:25:19'),
(98, 'App\\Models\\User', 15, 'API Token', '657ef157dd5e22ea0438c3fd04e70dc5854c5f218cc566a369ff1afb1f538e6f', '[\"*\"]', '2024-08-17 11:14:50', '2024-08-17 10:07:43', '2024-08-17 11:14:50'),
(99, 'App\\Models\\User', 15, 'API Token', 'c2923944658d48744cea6361f09df593f4fe317b4413d0e9810e92a008d6c1c4', '[\"*\"]', '2024-08-17 13:15:46', '2024-08-17 11:19:59', '2024-08-17 13:15:46'),
(100, 'App\\Models\\User', 16, 'API Token', '46d8f20413c24f4f399464452c1b145667d2b0c1ae1e85c160e8fe1d8dec9742', '[\"*\"]', NULL, '2024-08-17 12:01:00', '2024-08-17 12:01:00'),
(101, 'App\\Models\\User', 16, 'API Token', '0c1ed0bab9f09b22c36ff253c39cd3d923fe8e69f68142c4c3b4bb9b09c55ef2', '[\"*\"]', '2024-08-17 12:07:54', '2024-08-17 12:06:51', '2024-08-17 12:07:54'),
(102, 'App\\Models\\User', 16, 'API Token', 'ec69ac60a3f41e9481c76ebee5334de22d927096dc4280024bd254e8b536f339', '[\"*\"]', '2024-08-17 12:13:34', '2024-08-17 12:12:25', '2024-08-17 12:13:34'),
(103, 'App\\Models\\User', 15, 'API Token', 'ea456916953aa12a304a9bae26d8e879f025564a2a44625b1c25c2755d352428', '[\"*\"]', '2024-08-17 13:38:56', '2024-08-17 13:19:41', '2024-08-17 13:38:56'),
(104, 'App\\Models\\User', 15, 'API Token', '85fa83d89c4f4579239bf9603db3e5d9fcdc6df44c77b5adef1805dc21b3dfa6', '[\"*\"]', '2024-08-17 13:41:22', '2024-08-17 13:41:17', '2024-08-17 13:41:22'),
(105, 'App\\Models\\User', 17, 'API Token', 'c4bc0d75d2ae2711f0bad15c6cde13287ebf9539d073cce7b207062f4e483fc3', '[\"*\"]', NULL, '2024-08-17 13:42:36', '2024-08-17 13:42:36'),
(106, 'App\\Models\\User', 17, 'API Token', 'f8d3b521d5845898f43ab9d6e0ff2842b5e10635b33ff742be0e8b8c7af3b6bf', '[\"*\"]', '2024-08-17 14:08:57', '2024-08-17 13:45:34', '2024-08-17 14:08:57'),
(107, 'App\\Models\\User', 15, 'API Token', '582af21c9c92b5ff163c28d62a08ac76773cb57b34709afa11aa55f201673cf2', '[\"*\"]', '2024-08-17 17:09:19', '2024-08-17 14:28:25', '2024-08-17 17:09:19'),
(108, 'App\\Models\\User', 18, 'API Token', '15fd8b853285591128744b7366b2f450dbbd92f7532800aa9e109e7485475db5', '[\"*\"]', NULL, '2024-08-17 16:56:14', '2024-08-17 16:56:14'),
(109, 'App\\Models\\User', 19, 'API Token', '0548a7ee626ce81274a56ca19020dac03d9e41616d0b7aaabbcacfbcc44c69c6', '[\"*\"]', NULL, '2024-08-17 16:57:02', '2024-08-17 16:57:02'),
(110, 'App\\Models\\User', 19, 'API Token', '258531bcd2067b24127c03030adb53d6777e317a4fceea988a7a2f3ef58f25a0', '[\"*\"]', '2024-08-17 18:19:52', '2024-08-17 16:57:53', '2024-08-17 18:19:52'),
(111, 'App\\Models\\User', 20, 'API Token', 'dfcf4796aac2c3a79a105b1be144882be2627e7b0beee2a23777cea49ae0faed', '[\"*\"]', NULL, '2024-08-17 18:22:15', '2024-08-17 18:22:15'),
(112, 'App\\Models\\User', 20, 'API Token', '8ef4cf8c1bf5eaa2566a7244ce9edf9f16301db99a0d693e93a333ed670696d0', '[\"*\"]', '2024-08-17 18:55:15', '2024-08-17 18:22:58', '2024-08-17 18:55:15'),
(113, 'App\\Models\\User', 20, 'API Token', '8e29cfd2780b24b9c789153736005d07506d07d8da82ca6cad13177910569801', '[\"*\"]', '2024-08-17 19:00:07', '2024-08-17 18:56:13', '2024-08-17 19:00:07'),
(114, 'App\\Models\\User', 21, 'API Token', '2023909ddfb9b8f6e9ac9c5b5bcf1c9131698254ae146beff49d24f0ac357037', '[\"*\"]', NULL, '2024-08-17 19:13:32', '2024-08-17 19:13:32'),
(115, 'App\\Models\\User', 21, 'API Token', 'cb8df56fc5bcb2d86a217275e4a4b4f68492e6f1732057ac3d8f6a7e33814905', '[\"*\"]', '2024-08-17 20:38:30', '2024-08-17 19:14:56', '2024-08-17 20:38:30'),
(116, 'App\\Models\\User', 22, 'API Token', '05fa23201b4ed443d108e4c318c71646f6bdc502ef1e6244af3c26b29c608582', '[\"*\"]', NULL, '2024-08-18 19:49:55', '2024-08-18 19:49:55'),
(117, 'App\\Models\\User', 22, 'API Token', '69d728871a0938172b2c3fac45f0df0de3ea140ac8eccae20cc1d69bc4a0d76d', '[\"*\"]', '2024-08-18 19:51:30', '2024-08-18 19:51:29', '2024-08-18 19:51:30'),
(118, 'App\\Models\\User', 19, 'API Token', 'c7a3cf7a5a8bccc5e02dce53ef00abe8e9d8e283d6fbd8f2c66f12fd4ff06207', '[\"*\"]', '2024-08-19 15:17:19', '2024-08-19 09:34:49', '2024-08-19 15:17:19'),
(119, 'App\\Models\\User', 23, 'API Token', '8b6e890b5963ec088d858d398fdfcc500860d44a4d91b0f084c3341b336c3445', '[\"*\"]', NULL, '2024-08-19 15:24:04', '2024-08-19 15:24:04'),
(120, 'App\\Models\\User', 23, 'API Token', '3548e80ffa6bf122e30b1f77ea054b18b767c9a8f454ca90b3cfc165f791bc8d', '[\"*\"]', '2024-08-19 16:11:27', '2024-08-19 15:25:40', '2024-08-19 16:11:27'),
(121, 'App\\Models\\User', 23, 'API Token', '25f76570f76183d8e92c8ce11e6ff1889619cc47235f02693621683862f485e0', '[\"*\"]', '2024-08-19 16:25:54', '2024-08-19 16:11:44', '2024-08-19 16:25:54'),
(122, 'App\\Models\\User', 19, 'API Token', '995ab0b7a4acaf1bf9fb764d40205f8c451a9bf59edb07a5c519df4acabb2dd4', '[\"*\"]', '2024-08-19 16:26:32', '2024-08-19 16:26:26', '2024-08-19 16:26:32'),
(123, 'App\\Models\\User', 23, 'API Token', 'b87a1d262d7b823956bb0eec8440f125129497500e8657342442decacb7223d3', '[\"*\"]', '2024-08-19 16:27:19', '2024-08-19 16:26:58', '2024-08-19 16:27:19'),
(124, 'App\\Models\\User', 23, 'API Token', 'b2bd5e81caf25ac36eeb972a676576cf39fc5fc43634d60b4f319da35c54a2f5', '[\"*\"]', '2024-08-19 16:29:37', '2024-08-19 16:28:08', '2024-08-19 16:29:37'),
(125, 'App\\Models\\User', 23, 'API Token', 'fe759e26ca1a32149c28f9c9dc3e075cc329a785161f77cd2a37fbeffd07106e', '[\"*\"]', '2024-08-19 16:41:48', '2024-08-19 16:30:33', '2024-08-19 16:41:48'),
(126, 'App\\Models\\User', 19, 'API Token', '2001251d24090408ee43cbd3b18cb2e31adf74aee04973b511794aa9b9188fd9', '[\"*\"]', '2024-08-21 09:32:13', '2024-08-19 17:16:54', '2024-08-21 09:32:13'),
(127, 'App\\Models\\User', 7, 'API Token', '36660b02a7868d74f63d6491f4548a286776f0e2cd8b06d2f65a9c743fd513ab', '[\"*\"]', NULL, '2024-08-19 18:15:47', '2024-08-19 18:15:47'),
(128, 'App\\Models\\User', 7, 'API Token', '640699588921754e715aaf578aa3c6ef37f4530fe6d1f14ca952266726fa1606', '[\"*\"]', '2024-08-20 04:54:03', '2024-08-20 04:42:46', '2024-08-20 04:54:03'),
(129, 'App\\Models\\User', 7, 'API Token', '7aa7260c29ef0f6c3e1868e2cbec2967098294cd6f3586102ed81973d66183c9', '[\"*\"]', '2024-08-20 15:55:32', '2024-08-20 15:54:52', '2024-08-20 15:55:32'),
(130, 'App\\Models\\User', 7, 'API Token', '23a04c266907ce56526dcad1f28785d5c32a6ca4a17f4a29902c080ed34331a4', '[\"*\"]', '2024-08-20 15:58:48', '2024-08-20 15:56:52', '2024-08-20 15:58:48'),
(131, 'App\\Models\\User', 7, 'API Token', '5690aa03b9073b4d8d20d4edd9a71b926d518a07c07a2f31b18d8ba2dd92112a', '[\"*\"]', '2024-08-21 16:45:26', '2024-08-21 16:44:50', '2024-08-21 16:45:26'),
(132, 'App\\Models\\User', 7, 'API Token', '421926d034a8f50cdf6d8eb7ed2ec586a17f094efd49d52e5832b5fd3da00c73', '[\"*\"]', '2024-08-30 15:37:36', '2024-08-21 16:46:12', '2024-08-30 15:37:36'),
(133, 'App\\Models\\User', 20, 'API Token', '03db707b5959a405bf611745d13bdb1e451318f61fcb89815904bb412b588a09', '[\"*\"]', '2024-08-22 14:20:21', '2024-08-22 13:07:06', '2024-08-22 14:20:21'),
(134, 'App\\Models\\User', 7, 'API Token', '14445c0405332884e2c2adf9ed31d0eeefe7040dd48200ff01b0412dfea63d7e', '[\"*\"]', '2024-08-22 14:49:34', '2024-08-22 14:20:48', '2024-08-22 14:49:34'),
(135, 'App\\Models\\User', 7, 'API Token', 'd3442746b441a3282232aca712863b279f9c0127dfcf2a04d4cb70ecf3d44669', '[\"*\"]', '2024-08-30 15:37:57', '2024-08-22 20:54:36', '2024-08-30 15:37:57'),
(136, 'App\\Models\\User', 24, 'API Token', 'bef262b81085aa4329115dae383bfdec51271e3725cd94e19336e72f38feb2a3', '[\"*\"]', '2025-02-06 22:30:33', '2024-08-23 05:56:51', '2025-02-06 22:30:33'),
(137, 'App\\Models\\User', 25, 'API Token', 'c9f0e3e6576f3190231f8b10d553fe2c659c2becfa3e1a520a6a498f98330cbd', '[\"*\"]', '2024-08-23 18:05:28', '2024-08-23 18:05:07', '2024-08-23 18:05:28'),
(138, 'App\\Models\\User', 4, 'API Token', '9bfde4c3503e5147e598b5821d5005ee5a4f03b1b9de0221c953afc37afda52e', '[\"*\"]', '2024-08-27 07:09:32', '2024-08-26 13:43:26', '2024-08-27 07:09:32'),
(139, 'App\\Models\\User', 4, 'API Token', '970254d16ce2a065fb7ddb1b6013b59d9661c8f285a50a8d272a0952a87410bf', '[\"*\"]', '2024-08-27 11:56:46', '2024-08-26 13:55:54', '2024-08-27 11:56:46'),
(140, 'App\\Models\\User', 4, 'API Token', 'd1434d636a70525cfa38a7621b15b6a02d5bc282c020dca84d971e24fdee0fca', '[\"*\"]', '2024-08-27 14:05:17', '2024-08-27 11:44:58', '2024-08-27 14:05:17'),
(141, 'App\\Models\\User', 3, 'API Token', 'c54fcc0f3f76be5d92ed225dd642ac5b036eaa5f958d311923a910e2c4ab68eb', '[\"*\"]', '2024-08-27 13:58:44', '2024-08-27 13:55:38', '2024-08-27 13:58:44'),
(142, 'App\\Models\\User', 26, 'API Token', '63a55b8f9b403226c1abf2256553cdbb0d3b6b53ee4d05df845bf3e0fa09c500', '[\"*\"]', '2024-08-28 10:57:31', '2024-08-28 10:56:53', '2024-08-28 10:57:31'),
(143, 'App\\Models\\User', 27, 'API Token', '1846fbd087e1b8ac8d565e70ba7618f8effba715b442fa1b773226b634c95eea', '[\"*\"]', '2025-07-14 19:13:49', '2024-08-29 19:40:56', '2025-07-14 19:13:49'),
(144, 'App\\Models\\User', 3, 'API Token', 'ef26469278c3ea79ecd8687b4e80701d87f89d512205d2edd9f23864aad2edeb', '[\"*\"]', '2024-08-30 12:01:17', '2024-08-30 11:59:02', '2024-08-30 12:01:17'),
(145, 'App\\Models\\User', 4, 'API Token', '54d59407f7df6380108944463b88801e0a59642645f4760aa74ce67bac219841', '[\"*\"]', '2024-08-30 15:35:25', '2024-08-30 15:29:00', '2024-08-30 15:35:25'),
(146, 'App\\Models\\User', 3, 'API Token', '07c4ff9f62bba7852c4c23ae6ec6046a5c732b77a12902983aa0e55106ae4af3', '[\"*\"]', '2024-08-30 15:47:11', '2024-08-30 15:43:43', '2024-08-30 15:47:11'),
(147, 'App\\Models\\User', 4, 'API Token', '7c8a3773f6cde259dfb7a14e2c6c2df98fb0164f4292e1c1f07b18e7a2186c2a', '[\"*\"]', '2024-08-30 15:50:19', '2024-08-30 15:50:07', '2024-08-30 15:50:19'),
(148, 'App\\Models\\User', 3, 'API Token', '1cde725881dc3344692a79e61288da012c81658e312e390963690073b57feb0a', '[\"*\"]', '2024-08-30 16:07:56', '2024-08-30 16:05:10', '2024-08-30 16:07:56'),
(149, 'App\\Models\\User', 28, 'API Token', '0778042a59e52b98a966b67c3f3f9cf5ecee2c314eada3bee183898480cb03e4', '[\"*\"]', '2024-09-14 20:17:29', '2024-08-30 17:56:16', '2024-09-14 20:17:29'),
(150, 'App\\Models\\User', 29, 'API Token', 'b2ec84aff99feff592a19febcd3f2ebdc0c146246d71ec3600c3b1051ccc840a', '[\"*\"]', '2024-08-30 18:22:59', '2024-08-30 18:22:58', '2024-08-30 18:22:59'),
(151, 'App\\Models\\User', 7, 'API Token', '5f74772e8730e4c2e0f68d1d84dd27048af47d97b5474510e99fc84133b32887', '[\"*\"]', '2024-09-01 08:24:42', '2024-09-01 08:24:40', '2024-09-01 08:24:42'),
(152, 'App\\Models\\User', 30, 'API Token', '31f77b1eb070f2833395965221f9171c7cd78eebfcac0ed796cd94da8e95423e', '[\"*\"]', '2024-09-02 13:59:43', '2024-09-02 13:23:03', '2024-09-02 13:59:43'),
(153, 'App\\Models\\User', 31, 'API Token', '2aef567935ff77801f35677cce644602e023c7c9cabd071514feb04e3a7a3b91', '[\"*\"]', '2024-09-02 13:43:50', '2024-09-02 13:43:48', '2024-09-02 13:43:50'),
(154, 'App\\Models\\User', 31, 'API Token', '981a6afb65195fdc037422cc7797c72cbd49c15805f6872b031c38b72b8cd8f1', '[\"*\"]', '2024-09-02 13:44:36', '2024-09-02 13:44:34', '2024-09-02 13:44:36'),
(155, 'App\\Models\\User', 32, 'API Token', 'cb97131fbf757171627214e76383fa4ea61b0bf5fdad39b77b514793d3bdf2d2', '[\"*\"]', '2024-09-03 23:38:11', '2024-09-03 23:37:20', '2024-09-03 23:38:11'),
(156, 'App\\Models\\User', 33, 'API Token', 'f187a30656d4bb888513b04c7c12f33db5ee7e831278b8509c8c96d757226dbe', '[\"*\"]', '2024-09-04 17:19:54', '2024-09-04 12:13:57', '2024-09-04 17:19:54'),
(157, 'App\\Models\\User', 30, 'API Token', '39bb172ea471768e5e2a9d141bdae669bf0023202ac65229126c4a814c5c6582', '[\"*\"]', '2024-09-04 13:22:59', '2024-09-04 12:35:29', '2024-09-04 13:22:59'),
(158, 'App\\Models\\User', 30, 'API Token', 'e9f3ab63773eafa05088a7a80e0f8ae26c05ba8e3b012f883813da960c9d44a6', '[\"*\"]', '2024-09-04 15:34:43', '2024-09-04 15:33:56', '2024-09-04 15:34:43'),
(159, 'App\\Models\\User', 30, 'API Token', '26f5bc47c9b8500c8cbed513ee39320f60cd838bbd65b6658ba1c83a7a913a5c', '[\"*\"]', '2024-09-11 15:59:14', '2024-09-11 15:59:13', '2024-09-11 15:59:14'),
(160, 'App\\Models\\User', 34, 'API Token', 'd0c0cdfb38fbdd4ca643e66c6cc243ede49b51a88b2db402985802349a1bc2d1', '[\"*\"]', '2024-09-12 02:57:22', '2024-09-12 02:57:20', '2024-09-12 02:57:22'),
(161, 'App\\Models\\User', 30, 'API Token', 'cd0ccf18d52aca419d1a9d8cb6df738cb6be662dce2a5ed33b68352abdbab0e8', '[\"*\"]', '2024-09-16 11:04:48', '2024-09-16 10:03:10', '2024-09-16 11:04:48'),
(162, 'App\\Models\\User', 35, 'API Token', '5a1d92126db85a0e611764b79d5dc66de7c7fc53ca198700b1a6c4f04b3e79c6', '[\"*\"]', '2024-09-26 23:55:03', '2024-09-25 23:43:59', '2024-09-26 23:55:03'),
(163, 'App\\Models\\User', 36, 'API Token', '352df164189b820f4e47be4f8fc1df8202030f6b69ed8785db3afca9d0d2ce47', '[\"*\"]', '2024-11-27 03:25:28', '2024-10-21 05:38:37', '2024-11-27 03:25:28'),
(164, 'App\\Models\\User', 37, 'API Token', 'f9e2ce0bc35060bf4bbb60828ac312823fbe77dd6699a008648f8e1dac1adead', '[\"*\"]', '2024-10-31 16:20:00', '2024-10-31 16:18:34', '2024-10-31 16:20:00'),
(165, 'App\\Models\\User', 38, 'API Token', 'bae9078e70c84aec19e84ebb42b55fa124ab09b2abac1290105e6e53bbcf627a', '[\"*\"]', '2024-11-04 01:48:21', '2024-11-04 01:38:02', '2024-11-04 01:48:21'),
(166, 'App\\Models\\User', 39, 'API Token', '37a655f70cd0a189f41b5ca535e108054e0d06e7a7fc14eabb82c3766b7d590b', '[\"*\"]', '2024-11-13 09:20:37', '2024-11-13 09:18:06', '2024-11-13 09:20:37'),
(167, 'App\\Models\\User', 40, 'API Token', '2488e80c2a4f0511d06597c685f20fd7dde75df16bad692c28cf5f31f07c60e2', '[\"*\"]', '2024-12-26 00:13:33', '2024-12-26 00:13:15', '2024-12-26 00:13:33'),
(168, 'App\\Models\\User', 41, 'API Token', '632bb11f432b6c8ebfefe39f46a403bbb788bc76591b60128ca7fb26faea8541', '[\"*\"]', '2025-01-25 22:45:16', '2025-01-25 22:45:15', '2025-01-25 22:45:16'),
(169, 'App\\Models\\User', 42, 'API Token', 'a0af1e8f4cde5df614edf8b17e5a41a22ca48fefb08114e67e38485432ef59fb', '[\"*\"]', '2025-06-06 19:37:38', '2025-01-26 02:39:11', '2025-06-06 19:37:38'),
(170, 'App\\Models\\User', 43, 'API Token', 'bde51b7a5e07187ab990e8d947c6e043930312326ee13385768da28ebf48d460', '[\"*\"]', '2025-02-01 11:20:48', '2025-02-01 11:20:46', '2025-02-01 11:20:48'),
(171, 'App\\Models\\User', 45, 'API Token', 'e55791cd127b649df8922da3225a34ea71d111d1fb88dc78147ba55e567d8ba5', '[\"*\"]', '2025-02-10 19:38:46', '2025-02-06 22:31:26', '2025-02-10 19:38:46'),
(172, 'App\\Models\\User', 46, 'API Token', '10952e4fd36ab9f4362da84dbdb91ac145e5a3bf807197215a7e189ff50122b4', '[\"*\"]', '2025-02-07 02:11:32', '2025-02-07 02:11:14', '2025-02-07 02:11:32'),
(173, 'App\\Models\\User', 7, 'API Token', 'ba624838d44dae0977b97f782f4d1e87d03ca2daa6f1910f4e49d1c03d74123f', '[\"*\"]', '2025-02-13 09:07:55', '2025-02-07 14:48:46', '2025-02-13 09:07:55'),
(174, 'App\\Models\\User', 47, 'API Token', 'eb54a18ceb2e0c4d0c5d09488db26306d6d56d81985ba1c03439ee61dda18479', '[\"*\"]', '2025-02-07 17:25:17', '2025-02-07 16:53:33', '2025-02-07 17:25:17'),
(175, 'App\\Models\\User', 30, 'API Token', 'aa501498d39eb7d1a827ab1f96ab6b951236f58e8782353df229a3d14cb356a7', '[\"*\"]', '2025-02-11 14:17:14', '2025-02-11 08:21:37', '2025-02-11 14:17:14'),
(176, 'App\\Models\\User', 31, 'API Token', 'a40dfc3ce0e58c7952e7b3d5c5933ee70dc314bce4efee8f5bb4feae685039e5', '[\"*\"]', '2025-02-11 15:36:05', '2025-02-11 08:36:03', '2025-02-11 15:36:05'),
(177, 'App\\Models\\User', 31, 'API Token', '19962d0760db740f3fa451b162d83501f71834a21a17d799cc1a0b4d5a125221', '[\"*\"]', '2025-02-13 08:34:54', '2025-02-13 08:34:16', '2025-02-13 08:34:54'),
(178, 'App\\Models\\User', 31, 'API Token', '5480b83f15326a047ef8a27e89ecc7fb8aaef59ff588a273bbeec02b271b6138', '[\"*\"]', '2025-02-13 08:54:40', '2025-02-13 08:52:49', '2025-02-13 08:54:40'),
(179, 'App\\Models\\User', 30, 'API Token', 'bacc289b24ea0be45599f5679b9e6eb9f6a04286dbb24774486de0650f2094dd', '[\"*\"]', '2025-02-13 11:09:34', '2025-02-13 11:09:00', '2025-02-13 11:09:34'),
(180, 'App\\Models\\User', 48, 'API Token', '55c75670c2d2e0f33a7aaedc8e05c0ab5c64648db5cb5c91f756a17c90b52665', '[\"*\"]', '2025-02-28 00:46:41', '2025-02-27 23:55:09', '2025-02-28 00:46:41'),
(181, 'App\\Models\\User', 49, 'API Token', '0e2c18e8ab862032c2ff9a0201d356e104abbe1603e643a0735c6e04fbf8e790', '[\"*\"]', '2025-03-04 05:03:59', '2025-03-04 05:03:40', '2025-03-04 05:03:59'),
(182, 'App\\Models\\User', 50, 'API Token', 'a190f9ad0aa8073fe2ef6d06ab538802727899e5e0f55645076746cb61733357', '[\"*\"]', '2025-03-21 17:46:47', '2025-03-16 02:01:01', '2025-03-21 17:46:47'),
(183, 'App\\Models\\User', 51, 'API Token', 'e2d09989f48356f5b105e704ce999ce767fd7275754ca78179e78934d21147cb', '[\"*\"]', '2025-05-09 13:20:11', '2025-05-09 13:19:16', '2025-05-09 13:20:11'),
(184, 'App\\Models\\User', 52, 'API Token', '82ea4f8ea25061be3dd8f2a5ec916a257cf369d3249545f4b5209b6544399a50', '[\"*\"]', '2025-06-20 00:31:29', '2025-06-20 00:31:28', '2025-06-20 00:31:29'),
(185, 'App\\Models\\User', 53, 'API Token', 'c9c76a8d947470366a0a30b71e84263da05be08b7c97a5e28b10ab930fedff04', '[\"*\"]', '2025-08-01 23:45:04', '2025-07-30 00:41:13', '2025-08-01 23:45:04');

-- --------------------------------------------------------

--
-- Table structure for table `plans`
--

CREATE TABLE `plans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `stripe_plan_id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `interval` varchar(255) DEFAULT NULL,
  `trial_period` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'admin', '2024-06-13 08:23:45', '2024-06-13 08:23:45'),
(2, 'customer', '2024-06-13 08:23:45', '2024-06-13 08:23:45');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `platform_charge` decimal(8,2) NOT NULL DEFAULT 0.00,
  `stripe_api_key` varchar(255) DEFAULT NULL,
  `stripe_secret_key` varchar(255) DEFAULT NULL,
  `paypal_client_key` varchar(255) DEFAULT NULL,
  `paypal_secret_key` varchar(255) DEFAULT NULL,
  `currency` varchar(255) NOT NULL DEFAULT '$',
  `facebook` varchar(255) DEFAULT NULL,
  `instagram` varchar(255) DEFAULT NULL,
  `twitter` varchar(255) DEFAULT NULL,
  `linkedin` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `title`, `phone`, `email`, `address`, `platform_charge`, `stripe_api_key`, `stripe_secret_key`, `paypal_client_key`, `paypal_secret_key`, `currency`, `facebook`, `instagram`, `twitter`, `linkedin`, `logo`, `created_at`, `updated_at`) VALUES
(1, 'Warranty Database Direct', '012345678', 'info@warrantydatabasedirect.com', NULL, 0.00, NULL, NULL, NULL, NULL, '$', NULL, NULL, NULL, NULL, NULL, '2024-06-13 08:23:45', '2024-06-13 08:23:45');

-- --------------------------------------------------------

--
-- Table structure for table `subscription_histories`
--

CREATE TABLE `subscription_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `subscription_id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `status` varchar(255) NOT NULL,
  `sub_status` varchar(255) NOT NULL,
  `product_id` varchar(255) NOT NULL,
  `amount` varchar(255) NOT NULL DEFAULT '0',
  `purchase_date` varchar(255) DEFAULT NULL,
  `trans_id` varchar(255) DEFAULT NULL,
  `source` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `supports`
--

CREATE TABLE `supports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `otp` int(11) DEFAULT NULL,
  `api_token` text DEFAULT NULL,
  `fcm_token` text DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `is_active` tinyint(4) NOT NULL DEFAULT 1,
  `is_notify` tinyint(4) NOT NULL DEFAULT 1,
  `is_subscribed` tinyint(4) NOT NULL DEFAULT 0,
  `is_trial_availed` tinyint(4) NOT NULL DEFAULT 0,
  `is_cancelled` tinyint(4) NOT NULL DEFAULT 0,
  `is_free` tinyint(4) NOT NULL DEFAULT 0,
  `subscription_id` int(11) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `role_id`, `name`, `email`, `phone`, `password`, `otp`, `api_token`, `fcm_token`, `profile_image`, `status`, `is_active`, `is_notify`, `is_subscribed`, `is_trial_availed`, `is_cancelled`, `is_free`, `subscription_id`, `email_verified_at`, `deleted_at`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 1, 'Admin', 'admin@wdd.com', '+123456120', '$2y$10$5NCoiG9JxdQF7fHDHSIOser/ChEpvl/aPttJCVxuGvgGPjUDXvfOi', NULL, NULL, 'cvXWXMzuFPPDmqIMTL9gYE:APA91bFtFodwDkcUsXyFf1XU2yRSaQnwsGhUiYjw0Un_NG7CmI6vfklz6EthG9hdynk7djvOSY9dyfAjTv1-fRSosDJ8UdLO3HqR_kNxnhNr6X6-L7OPL565TuvxmPybyjEOsKj6ryKl', NULL, 0, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-06-13 08:23:45', '2025-02-10 10:16:04'),
(2, 2, 'Alex Carter', 'alex.carter@yopmail.com', NULL, '$2y$10$y/Wo5cxn8.SQEwoznFge5.H1qyd2msEaoYnF9QeANRMkkmUuIjOl6', 395765, '6|5glNYBkIl0C7MFmlOgtCpaE8rzPhwFbhclvJ2XLr', 'ctqdy_SbSHGgbkgpiBcyB_:APA91bFsF5W3elC3W4k7K0NCAtuE1isPsTxXMGGXzFqpCoYDTeCo0zujwC880sis30nc_MDYQga7ZTDVAYhBG9gq9eb6iuod9pcYTGO3k1JaupLD-mMpw-1HipoKMr9r7A2NJI6VIDEF', 'https://warrantydatabase.warrantydatabasedirect.com/uploads/users/17182841870.png', 1, 1, 1, 1, 0, 0, 0, 1, NULL, '2024-08-28 23:58:18', NULL, '2024-06-13 09:29:14', '2024-08-28 23:58:18'),
(3, 2, 'John Wick', 'john.wick@yopmail.com', NULL, '$2y$10$wwZd6NAzprs4oREmxKesfOO8tDo/Bv0Sdx4uLSOF6Xpt8UGkAPcge', 651851, '148|9PUcztrYLCpWELz3PEAXc7QYEoRSn3dLIL3VeDgR', 'fRtTgLpV60jGgXL9pAXGIy:APA91bGT2NnBL0h1RpPWG_Oj5WmyL_jrMtrBF9dk1yzlI4OA_BfTzyTnqyDatGiiGbosN2jp5ILHm0dDf8F-RI3bT_vhm5pU1rlm3_tQbEbTNDcfDhVObNlcg7WJtrkg9Tu8u8uzO04F', 'https://warrantydatabase.warrantydatabasedirect.com/uploads/users/17206072770.png', 1, 1, 0, 0, 1, 0, 0, 0, NULL, '2024-09-02 11:40:20', NULL, '2024-06-13 09:51:03', '2024-09-02 11:40:20'),
(4, 2, 'Alex Carter', 'devtest@mailinator.com', NULL, '$2y$10$Lzn28sgiU0efzh/SoqVFn.GEF1zcJ.qip7uJc21exDKP/ZVmDZ3TW', 793316, '147|KnvJWWgFKcP5HhGksx1FhQWbuRfWCKXxJzcM90Ee', 'd-feDsJ5SjSUZvTxy7hr2s:APA91bEcPTtrPodnq4yynaC2w4nYz9-iSx6xvv--jMx8vY72PxN_9JGGAB9zZU5ym6U12gmzKEpnF9jYKQ8khwWd3eqWW8HiiT-O0AdIw8BiWpGzjIoD5UyrBKDzJzZVuy6xj-tEsRLA', 'https://warrantydatabase.warrantydatabasedirect.com/uploads/users/1724759330-5f7686e2-91b5-419d-92b4-78269260eaca7607475670505128365.jpg', 1, 1, 1, 1, 0, 0, 0, 81, NULL, '2024-08-30 21:06:19', NULL, '2024-06-20 15:15:55', '2024-08-30 15:50:10'),
(5, 2, 'Ulysses Ruff', 'ulysses.ruff.sr@gmail.com', NULL, '$2y$10$HPoMiGsEabhNkRdrloZG4OZNVJlfZslxzvbAf602pmX0bBu/VK2P2', 471111, '43|GclvwyuhdeQPZ5cikmImiYY8Q0tUl4N91KJxIpRK', 'dFH0pTyDSAGsEQIx31AQff:APA91bGD5KT8SVzgzV2phKKgBPk-C99ONsOdGnFQV-dBWalpL8wnZqKDEJLmImtRT-2KDJhPiNxDfybMoa99I-TmV7TMRx3l8UJqsBIF3Lm0fuR4idkZ5Sx9K8k0YXevtJOzsMQs7-oz', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-07-25 02:23:54', '2024-07-25 02:23:56'),
(6, 2, 'Wick Sam', 'wicksam56@yopmail.com', NULL, '$2y$10$/eYPyicAXc29pSWHiOt5/OWssYergy.r3J7cBPVz/.bN3079HmSoa', 104836, '62|kv6oS0oN5vqmfwFTRRoXNM9MG4gwnR3MtcDNSXAZ', 'fPrRexJr1E5xjcRY6iKs-0:APA91bECGnUlsC-vxWAlf0SocLW5WBVLFX30MgTnhbcF4lH8nbQl60IAUJYb3zTllVlAWWUdpipKgh855iT3X1KVSf2PHDFuqCE5La9TB1BUlh6nY3s3ZnOg7bLA3KRLSjt1op6Rk3MV', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 1, 0, 0, 0, 5, NULL, '2024-08-01 13:31:57', NULL, '2024-08-01 10:43:15', '2024-08-01 13:31:57'),
(7, 2, 'George Sam', 'georgesam56@yopmail.com', NULL, '$2y$10$/eYPyicAXc29pSWHiOt5/OWssYergy.r3J7cBPVz/.bN3079HmSoa', 104836, '173|V4Y3s49Bv8nXEeeVEHHvBGoj6pWW3Dpt6upM7tRS', 'feU956TaF0mTrse2Z-vEW6:APA91bH3l8-Kt_Q4c2ZgjT9ZGCZ3FpXX1ru7JBo0wJ9lmRLs5LRVeZ6_sRePAQG_PV7Gnqq-Q4JKCztaBBqgpbOqpSMirXXJNkLmdpHXPU84QdBMDeoAho_kNumj7qjZCKKv2egVqx1_', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 1, 0, NULL, NULL, NULL, NULL, '2024-08-01 10:43:15', '2025-02-07 14:48:46'),
(8, 2, 'Meshac Eguin', 'arquillanelly02@gmail.com', NULL, '$2y$10$dRIpk//rEaODDf0H56.8Pu5aI3ppqFdVQS4hotybSsniqQ8PZN5vO', 336275, '66|VumXg8iEvTf8LKnQLyn7uagCCW42dxxHccO9jjlb', 'fBTlN7KkSUuA85wFZICsvS:APA91bGixjUzrCcc2zrCNojBYts0ZdKx4iw7e_HamPKU88irL6yI5kUcqi8CD2qBVB2w050l9famrwyiGvqgEi7pW3lVUsZELuNjC6EprtBikpdyZu_P6bO3HuXarlXV7ZpRHKGIPv_o', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-08-02 01:35:49', '2024-08-02 01:38:12'),
(9, 2, 'bob', 'bobika.99@gmail.com', NULL, '$2y$10$vKuSsLIVROEea0.OSFV2bef35sUh07L8jsA4OL851CXs3haSDV8Jq', 111538, '77|XzKrU7JBRMdAhQkILgQagMpBDcXIaS4BDov9MhMf', 'eP5OBqkMSjWrsmQrVzx3ct:APA91bEtwDkv-XVIeV5nRIesNRSAau-grPLy_DZOaY02l9XT-jXMbKVR0RLt3yekG56lgcjnLjOLJuKZ4UrIXD_vX07pXzkvtOdEDGvzSywq4jL8hg27M7x5FENkeVIrpILUk0MXcz2-', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-08-11 15:22:29', '2024-08-11 15:22:31'),
(10, 2, 'Tes iOs', 'test@gmail.com', NULL, '$2y$10$9f8d2Z0V6mbD35o3FI362ODwIYwh4OkoiGxvn9jzSaGN.tz17USBa', 264185, '84|powXNx85OG8ENkvZmL9oJ7eK5CGjGXHMxQCFd2Gg', 'fvDjoU2v9EWciaZcOGgzWb:APA91bEuHKROJ9XGIijrIoJbMva_CMTLRq1BM08_bCIDYVZdpZ_zb_UjMl08icuEvg2G5SoYwBynXTy95Q3jNI_QLHb_wwpl_T3bo0n-ffEhLdJ31Pyi8NDOh8e1YcVEB2E5hySt7jRf', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, '2024-08-28 23:59:55', NULL, '2024-08-15 11:38:13', '2024-08-28 23:59:55'),
(19, 2, 'iPhone2', 'inapp97@gmail.com', NULL, '$2y$10$/eYPyicAXc29pSWHiOt5/OWssYergy.r3J7cBPVz/.bN3079HmSoa', 212201, '126|wjnhhWPOkzs9z2WVVZo6ABZh7rT8HmlzpSvficXj', 'eO7J-vbcOkr-ve_XW3Uqqs:APA91bHtYJJdix7nt3OG9KG2KLn-3rFc98dH2jJVv12N_8X-1pbzqm1Q1u35mJzPOHxPr3sdfotPobkiFl00Ea2UBhDwHQQWXzJWcbWOG-n-Z8ZN_SCw36888CIv5wZL69-bJIh1TCU4', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 1, 0, 0, 0, 37, NULL, '2024-08-28 23:59:34', NULL, '2024-08-17 16:57:02', '2024-08-28 23:59:34'),
(20, 2, 'Iphone 12', 'inapp2@gmail.com', NULL, '$2y$10$CBfsUQYnTG/2n673Nlo8fu9hmRYb3EvxJP0LIjmbVtf3T8VpauMrC', 954038, '133|Dg1ifmBpxswCkcqQTv9GmjKjpoclcr5tXR1PvOQM', 'fIdn-HGBN0kRlJ3_WufN1r:APA91bFOLHbNxBYug1EEr4XZooa5MkQhG_8GR6DStMPEQ6Dp366CxXCE9rDOyy2Js4wH4vpkxer3-LLy4HEdjZC2W1hk-Og9s3Yaf-6uccLOAdiL5Vy1mnJ68txHbJZjlgPlJ7g1plwP', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 1, 0, 0, 0, 32, NULL, '2024-08-29 00:00:01', NULL, '2024-08-17 18:22:15', '2024-08-29 00:00:01'),
(21, 2, 'Test', 'user999@gmail.com', NULL, '$2y$10$3bXJCn6Edxj77IVLvHkH6uXdaCasxgq8YW1IYIVcvIAor.BdkiJbK', 933022, '115|UAFA9tybf7FaC2hYvGdRYkJrRwS1anRIaFmvNxoH', 'emEZLj7JxUzKiZpZtdtlcD:APA91bHhgnmoJKbo1tTHvG6vTLMpbL0OfDLc-AsJPR9NC3I-LQdt6_XevLaOjG38B7Gky5WL3VAwdqXjv87OWpkMnWdPXYLGIUtDYDziUStMjlAEi6DLYiVpa2hjRU76z9a4bOyIIhNI', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 1, 0, NULL, NULL, '2024-08-28 23:58:08', NULL, '2024-08-17 19:13:32', '2024-08-28 23:58:08'),
(22, 2, 'Krzysztof Banaszek', 'krisbanan@gmail.com', NULL, '$2y$10$uIGYTXTgQVYPqTeceHvS1.Aq3qhgTaZqM49aTickeJ5qPll6y63Gi', 931208, '117|5ksPaAOrNeodsbNflBdALlkQWh3K7eeFzUXIwIcy', NULL, 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-08-18 19:49:55', '2024-08-18 19:51:29'),
(23, 2, 'Restore Test', 'restore@gmail.com', NULL, '$2y$10$YuE5AxWQlto8xhTf6Rk6nuICj0C.wkhMfwyY20JrLjt/d4DXe2tM.', 678636, '125|9UG04CSQd79oMF1HCWnDwqcJY3G035knvxup6fDm', 'eO7J-vbcOkr-ve_XW3Uqqs:APA91bHtYJJdix7nt3OG9KG2KLn-3rFc98dH2jJVv12N_8X-1pbzqm1Q1u35mJzPOHxPr3sdfotPobkiFl00Ea2UBhDwHQQWXzJWcbWOG-n-Z8ZN_SCw36888CIv5wZL69-bJIh1TCU4', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 1, 0, 0, 0, 72, NULL, '2024-08-28 23:59:44', NULL, '2024-08-19 15:24:04', '2024-08-28 23:59:44'),
(24, 2, 'Ulysses Ruff', 'ulyssesruff@gmail.com', NULL, '$2y$10$GeDODayeMRnp60vV6gjHmOeieQ0.e/kVJfJz3LVWn4fQklGAga0Q2', 162630, '136|KhSgj93OgQuS9cw7OK7scMaVnxfQ1HJg67LxylDD', 'eMyegp5lUUjfoRS4gUJ6zh:APA91bEMN5ertiXhuBl7_gRJuohCxN9rGCNlEzJc0ZCqwSwhVd5sF6m9v5caJbF3eDtvuXGdzZvAvQerdGI_b2sn-iJfGFGbu6_98LLy9Nn1FbvcxttQEsPpyTMV9f3J_ZBnEFRu-u2M', 'https://warrantydatabase.warrantydatabasedirect.com/uploads/users/1738881003-image_picker_9CED2449-5FF5-47D7-BDEB-F76E8D6E286D-16604-000009873C981C45.jpg', 1, 1, 1, 0, 0, 1, 0, NULL, NULL, '2025-02-06 22:30:33', NULL, '2024-08-23 05:56:51', '2025-02-06 22:30:33'),
(25, 2, 'Balvinder Singh Bison', 'info@bison.co.in', NULL, '$2y$10$Aqe2CAmYZg/i0l0AKg6X8ueYXgqaC1FoQnUwUu60er4HM7vVuzu7S', 145703, '137|oWl4yhxcxgEMEZ7tclNP7KsqcNoi0Gor4z06licl', 'cmSGiKwBSaihHOyTHM8CzI:APA91bHiHSX0KitE4NiojNDZ7xPP1KGmiyH2EKg_lUquru47iheAHpBZkL_qnh9aYccj28Uu7SB1sUBEvWEQvP7rW440njdM-0Xp9yuJ8E2lOrnO7V6blJwDXHhjX5PNTJx9mW4wHycG', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-08-23 18:05:07', '2024-08-23 18:05:09'),
(26, 2, 'Novath Lyaruu', 'novathmarki@gmail.com', NULL, '$2y$10$g2y57AUUQ7YbstSAoCSZg.mNa2v2YIDprkK6JG5oUyIFy7qq9yPim', 920276, '142|dT3ltqray8trAk5aOedH3qAVoIXJApTc0r6axEZ0', 'dmOfbXg4SrKQa3jRVX7TR8:APA91bH-nLgbfqJ6qxwjG6CB9QWwZP7ktZ86rLcLPyLUeWZJHwbFZ-iyBlUHxP2-4MOy0-WxPNx2JQ1I1w8C7G9-KyCwFVBpJ3u4DynKLDnH-29moOTz7mcshpA_myN3nCNwqnJCCEw7', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-08-28 10:56:53', '2025-04-23 04:36:23'),
(27, 2, 'Tericia Ruff', 'tericiaruff@gmail.com', NULL, '$2y$10$YBy.rT9ZyCHEG0IyY6tk7OtICY8w3U7fkG5E0JNEeaBimLMChOB1G', 368415, '143|AzN907ZkBI5romBjUWVP27NoYHaY9Nlb9JHsJYXO', 'cNbQzJKXH0gvjUJvyj29h2:APA91bF3OyLsNbcWQrpZpEFEcaHIRSih7kMtaGmWJ0wSKAbuWaEb2UyYq0wkJ2KpgNoGU8HT7dl6z2TlB8pvhRPAugS_6wojgIIo77GT4Shy8Ge31DoFT-biT06-ARD24yjj8qeRWGiS', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 1, 0, 0, 1, 4, NULL, NULL, NULL, '2024-08-29 19:40:56', '2025-02-16 03:21:15'),
(28, 2, 'zedekiah', 'zedekiahvruff@gmail.com', NULL, '$2y$10$O0byw9L/2BI2hLFXVCtBEeK4Xcu80MO1LqZqrpXasnT4K.DWl0lIy', 209120, '149|RhBYMo0rr6QLSKLvdKnYKWK5OZ06PQjuwKo5vf13', 'fAQTD26VAkh8nCIYhCSSNQ:APA91bGcQoxhw1hryAoSU8jkiKpmXk3l_QXZ-id8AZ4M57pXcr76ek52UP33V44-r6Xw40yP4QGc9TfRFBAjhxKNbNYBMiDLSnmmeP6H_BE-Y2lg2J-4BZX7TT3Dd_bj7tKLK7hvnhAJ', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-08-30 17:56:16', '2024-08-30 17:56:18'),
(29, 2, 'Ajani Ruff', 'ajaniruff@gmail.com', NULL, '$2y$10$SabAei5b.51NfMH86hDgLOoLwJNlYcB/Umx5ULF2IFQK/KSfTz1Ku', 706117, '150|tt4H7KLMq4YWfswRPmC3hFlR3TCzHmcMVEnmsAY3', 'cK2tATb8P0gmpnyECp8LLb:APA91bFnqF4HwJcUNlIheOYaKPtBtxnXLJ5l2ITSilB8f6BwHJKaWGRwC0uA6xVPkKzfGrMRF0OaaxpPDbltvDR9jcsafKlTLWYfR_T_xpRPRrYEdXiPsupchhuWsPCW3eRJXVx51sL1', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-08-30 18:22:58', '2024-08-30 18:22:59'),
(30, 2, 'Test Dev', 'testdev@mailinator.com', NULL, '$2y$10$CTzyCQXlk44yQZtspyOTbuggT8MzRdfgvcqZsnQ/x/gPrxUY3jR/O', 746068, '179|c25EUi1XmuNqoCEVe167qVBZpY6wDI2XNG0EOZHx', 'cgsFtFVySwapF6tnFS-h6V:APA91bHaYb8lLA52cdDWuFVnqCoGnY27hNPNGkHuGpWbEpi22K6_L8mx4HC4HRd2uxcRXBIC4rRk4iS2YR3LVXuG7i0FiRcCYkpZCCTgU_naF89AdYj_FXM', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 1, 0, 0, 1, 1, NULL, NULL, NULL, '2024-09-02 13:23:03', '2025-02-13 11:09:00'),
(31, 2, 'Dev Ios', 'deviost@yopmail.com', NULL, '$2y$10$CTzyCQXlk44yQZtspyOTbuggT8MzRdfgvcqZsnQ/x/gPrxUY3jR/O', 465580, '178|u088mNJnVhuPWgPovKMHLMvCUzHEq2FL4QcnhBYI', 'ezWXt-7juEBXo1WfeycErA:APA91bGLCKu2IeU_8pylr10tvlbjKYAPYc6XbiMtv2qomzuouhep42SRZGgYO-arSoEmJ3Ado4MFYNp9M0qG1J_50_brgW06DDAHpNDj8vfcDF4DPIPod3w', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-09-02 13:43:48', '2025-02-13 08:52:51'),
(32, 2, 'Emmanuel', 'eyemoh@gmail.com', NULL, '$2y$10$ctnGb7gshH73BHetLXPmMOz/VgR.bsDSUGbNX2Cg3cL/z3XJNS2Xa', 516134, '155|DD69ALwaK8IXOSa0S7BEAuyMBU9j4v5Fdovm6DxZ', 'd12y_6d3QMOWUtFU7FNARp:APA91bF8fvfks0Kr6rIHKkcJ2j7foxqoC9iJnBE9UYlaE8JxvcoMjOXgEvvYC0C_G1Gf2l0vGfIYFxiKqUqwv0rDx4ZKJFrjobQ5WpCRz21ZngVzMf3dUT_FnZBPp3cru4xYBZG_sUE2', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-09-03 23:37:20', '2024-09-03 23:37:21'),
(33, 2, 'Lenaesha haynes', 'Muffinmami@yahoo.com', NULL, '$2y$10$x7ltwBLQSPvePcuchOs5V.j.2/3EdPHmm4wky4XfHpRuQjGMe9UE2', 785176, '156|iw1MPUhJqw7rXl1FaRix9dyyjAXnbdC8PowLh3Os', 'dO4ctDahNkm1pBfwwB9qXU:APA91bGvRNAbKGxjD2mfcB9wqPRMricJYbb_L0YBYeg3zeydIKvpTytnxK1A3EBcOYNRbpeMQGRmgo1qgc39fDkqtND4mYStUCJyhnshAqeyhYkVk_uRqG9-VbzZt8AEfp6WQhHZlEhm', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-09-04 12:13:57', '2024-09-04 12:13:59'),
(34, 2, 'Martize Gregory', 'Martize.gregory@gmail.com', NULL, '$2y$10$r494EKNH9ThHKBwHYK4u/eBVhhi1S5tXomcahmvJTtkLdBrXYfKua', 566564, '160|isfR7awpUcLdClWyXA8reioeOuk9NSmj00IBeHcl', 'emr1CHq6RRqXNvIewWS7Ni:APA91bEVZMdt2SkqZqn6J-ygYjUWj8LmXzMk5GURsc7NMKNWS5sSgWNzmpMaxLyhNVNRxDRhZHPc4IHb_ituufrC2b3wvCtUaLC17U9Q9lxlgPag3um9iNU_1ofT5FpE68L0AydnIDWH', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-09-12 02:57:20', '2024-09-12 02:57:22'),
(35, 2, 'Chanel', 'chanelmariska308@gmail.com', NULL, '$2y$10$EKwgjjLLN4TJToqL4zHp2e7Wk1dmuXebNQLGnKF9.vucnoCZVE2w6', 793854, '162|0r2YuFtGksK9jOckrxKQXY7waAET9HYJ9xaVWl0F', 'egN-i4DzO08StlkyhvzR4-:APA91bEvthu8VXzkPd5fKn6gGkC04KU_7Es6vZ7q3BFji5KniMi-BFdcISg4PcCyFxxSNz4hHNiAEWOmAjDogdQKum7tch4QtnnuZO3C48w7d7AS6Eb1vnsezmUVAPTs77zURVfct-hI', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-09-25 23:43:59', '2024-09-25 23:44:01'),
(36, 2, 'chandra', 'mincm2002@yahoo.com', NULL, '$2y$10$.cFevTwvltJNeijVpdVM0uh49FGtzmYeAIX0LgaGvmLfuBlRiV4H6', 512061, '163|1yvB58LgsC8T3NwGiX3wLOjBuQ1FrllL5ffT9n7X', 'fx0-w5c6F0zAkj3s42ASdg:APA91bHBS9m-KseGsGP1fegDglGLFgdmxXXxZ6SrTNWGvg0A_Z4iZiy4HmDQ8r443vpOTPDC7SP_7aCRo7oJI0a78LZ4R5jh__NHej2TCI4TZ9r9IfR33Nmb5Pon6ZY1IwubLlRq_aCg', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-10-21 05:38:37', '2024-10-21 05:38:39'),
(37, 2, 'marlon watson', 'dorightgrocery@yahoo.com', NULL, '$2y$10$JxOR2DIascHwpBw87yt0E.rQZoJdQSlZGYae5vbXwEpyXm5TpAI6K', 848721, '164|tKXDaXa4p56bhIF6vXFX19M3Tz04CYK7zVS2u5VI', 'cSy4riNnR1yDnMymawuLDD:APA91bEB84juHgbFYsrSU6RCmQlRZee0G15CJFqxPtckM5xDGz1PH-EN3GBKipHwSYYLZ5n3kTnD1Wcmg04LqnGDqT_xbeaKt583qNSiyuLBH9nKUCXAKME', 'https://warrantydatabase.warrantydatabasedirect.com/uploads/users/1730391578-214b313c-22f0-48c8-abf3-1d9e83932a3a8993802423631079906.jpg', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-10-31 16:18:34', '2024-10-31 16:19:38'),
(38, 2, 'Jimmy E. Mitchell II', 'earljr96@gmail.com', NULL, '$2y$10$OaXdiX.TDgHnRAo6s0VMbeP4FMmtsfEXjmzsY7ZJx4juCsR1/yAXG', 942609, '165|REphhOK2Z6AwkItJqxJk76Lz72UKkPunGjB3U581', 'dQh5QtEsqkjWma91mL6Sx5:APA91bGIywoprHOiOoyKB_4RjXyQvInpbkWkh3NMbj4m37NGHtrkVjm1C3v2DlmL_SUWGJqfMak1y15qP2ivKSiVo-5hnbJxGF8p9gNneuo0sbg_Evjvg1fuBhdfFcXIiXi7QHAjEVYD', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 1, 0, 0, 1, 7, NULL, NULL, NULL, '2024-11-04 01:38:02', '2025-04-23 13:01:41'),
(39, 2, 'Cdr Ajit Kumar', 'jajitkumar@hotmail.com', NULL, '$2y$10$oJ5b7sdzDbrOsbCAzzKN5.r6QucIEtaKR8jJ4XvRjR6hky3sGPi7C', 338390, '166|wdoYpwaG2mzV8VLJXE4nJJzOmINTrQ2dEG5IkUGt', 'd6Lf5cIqTXGCCRdADOC-E3:APA91bE5aemu70JVQCWWFp495mIrv6tYtkm8HSpFybhSOnhAe_PY7fpIzkwUmGpHDKx5iQZd__lOPGidyDP2Pt4oISIyBLOOOVKEyIpZlUgA7uGKq_erWt4', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 1, 0, NULL, NULL, '2024-11-13 09:20:37', NULL, '2024-11-13 09:18:06', '2024-11-13 09:20:37'),
(40, 2, 'Alice', 'alicewebb28@icloud.com', NULL, '$2y$10$Rj.S6sjlGDJabrb9mXTzuOuSgbRoWEqEF/lMQ8GnNVn3XNHDDYAaC', 382903, '167|8vdVYYch53BSF22DSXEyox05ov1l003r3rqQDWAP', 'f5T7pRS320jRqqE9p7Qc3l:APA91bHtEy72BMOK9qJwPLc1JtMBIEw7bgisx9IFSoki6vGwVG_I1HcEkpuZaJxiJDg5MKfS7m_4b2WsCWopXpEhAnr_nIA02kkVzmcLoReJCT4Y44Dycg4', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2024-12-26 00:13:15', '2024-12-26 00:13:17'),
(41, 2, 'Juan Simancas', 'juan@thebornforeign.com', NULL, '$2y$10$IU1v1LUEsTkzc1n237BJmeuL/M97ckPQ3wnJS6Vxwc/d5F9w/2EjC', 337067, '168|tIogtQZENpDuAEnG6oh2D3uV6Wmprq9BaLX1gA2X', 'cR8fMeZf5UWvj37PraXyV4:APA91bFOtCGBVf-vgMW2YzXUaYWj653XwigxI1lG-CssFC3Bpd7AiO-P888UJjcmMr03c57jDUy3wVLkWhXqAFy2ej5hylgNGuL0FOy0CQ2xf6IkQ5qeZ5M', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2025-01-25 22:45:15', '2025-01-25 22:45:16'),
(42, 2, 'Melvin Troyer', 'melvinetroyer@gmail.com', NULL, '$2y$10$RvIkhLzUuhXDD4XXobBLXeAZgb45itKSqIWYgT7uVnyYeUkhP7hr6', 936031, '169|2kISju68ThSOgzMXJHN0SX8aub7dsGUuFaLpZ0Kp', 'eMWiWmN2TeaS_lCBKWjyPj:APA91bH93BPBxFsvAyLUsDv8n0nMPEPDs6LL92-m7EJ5J6pMnxMuMZ3pvtWD5dVfQsXk6rMDlLMhevOPlkFo-Tw7TOnsq519jS7OwSHw44DvR31j77RfLeE', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2025-01-26 02:39:11', '2025-01-26 02:39:12'),
(43, 2, 'nikos', 'houridisnikos@yahoo.gr', NULL, '$2y$10$9/5xSSaIppaprAmEu8UfNuwViWDsHcfms9AlM2o965TcWY.mYjrXO', 235574, '170|oTjSCocJFhVrxPlYwVc3viGWGklwmDPZ9i5WqNYE', 'eafrBT3RRmODQk2DYPhQ-s:APA91bHuva1jKph_yYm8g8BezWgb3ZbrHzRAOLyt4Em_P4EjlDaPJLYBvf1giOW-5a7FI_fyH70c7KMe2lsVInqu1AJSfAjpYyRLvh6vSCeNmZ5dVpk7TxU', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2025-02-01 11:20:46', '2025-02-01 11:20:48'),
(45, 2, 'Ulysses Ruff', 'ulyssesruff@yahoo.com', NULL, '$2y$10$i3ieT5MJAvOuzybVi1A0KODHuoEX3ygWl84fy3Duf/zFnM8U1TZpe', 209621, '171|oKMGBiDaYbBDFYOAC38ya5nJWFECYPxcsTozYFdo', 'eMyegp5lUUjfoRS4gUJ6zh:APA91bEMN5ertiXhuBl7_gRJuohCxN9rGCNlEzJc0ZCqwSwhVd5sF6m9v5caJbF3eDtvuXGdzZvAvQerdGI_b2sn-iJfGFGbu6_98LLy9Nn1FbvcxttQEsPpyTMV9f3J_ZBnEFRu-u2M', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 1, 0, 0, 1, 2, NULL, NULL, NULL, '2025-02-06 22:31:26', '2025-02-16 03:20:27'),
(46, 2, 'Samarth', 'samarthr22@gmail.com', NULL, '$2y$10$hbuE0EXXx8xFpnSRgTH78OHrFhPNTmxeeRlkS83TCTpZ0CSb2NAfe', 281570, '172|Z89ZwjgQCmG1ZVSAWtazO58kd09Ki5bhEoIuoHiR', 'dn-12H3oSCCpBp8WSW7gLI:APA91bFbv41GmfMQ1G9F-_M0flavPpmFhSxh8B0anqh9PkJQD3aaxpPAvgLQkK73OFf7jEtaRWAmbos2yvqa2OGgTRgisK6ftUnlGs_speUycHk8UlSu6cg', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2025-02-07 02:11:14', '2025-02-16 03:20:36'),
(47, 2, 'Cameron Gradei', 'camerongradei@yahoo.com', NULL, '$2y$10$uSbdv96dY46oME.e0Jr.kOQ5utVMQ5ZGr8zrzH4lkhnK46eytb8xG', 727118, '174|RDdo5miqR4L3gcpbN4tSXA8d7fXbVlIE4GvmobVk', 'eHlcq6WWwUn3iTJMoVWX8L:APA91bGk--FGev8LvR2OCwp_KdgJSMW-ippIlmslaoWEQ7xomT3xjl0HwqHYnW9HDlMDjnsuTWU8zc4FAt1Y3tTj43mEgXv3bW6O4sLhwdvae2JzoJ6QYdA', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2025-02-07 16:53:33', '2025-02-07 16:53:34'),
(48, 2, 'Jean Bordelon', 'jbordelon@bordelondesign.com', NULL, '$2y$10$Otds.9Bvx4Drf/Z6ZidGSuFFYo.DbxLbOJUSTydtYpyhoqv2ZGrx6', 231297, '180|MhOsUKdYcDXbsfe0u02KlMnVqU3ccSydKUAN4iMa', 'dlGpKv-ATi-vC8VDcoubMO:APA91bHZ1lauMqUXDguVh2YwVF243yOZcacotFKvL2xxFhN8GHZZVnR9y2VgGI6PFiSJGpXaUNaa9SHwfl3FY-hRp9b4dgHtw4DU_GNOUPRLyRGyd--035M', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2025-02-27 23:55:09', '2025-02-27 23:55:10'),
(49, 2, 'golu', 'golukhan@gmail.com', NULL, '$2y$10$bNH7UwVdwY5CEGnmn5n.TeWPIsQlF176sRlxIKfFZR3IoiV5vJ726', 827557, '181|Ym8QjesKhxXki5NLBunS9JqxO8i1XvC9MwEfghWD', 'ei2VX_nGSKeeRz8HGd5DzG:APA91bGuy4ymOsVO5_tCPCuuFrw91_hnxYdWRSYRlHb0JOfwmPunGoog4gSjbo0eH-Z6x7B825-TXesId9AiTyfp-XsU7h3UhSytGrmL-Wwd2nCA4X8HQvQ', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2025-03-04 05:03:40', '2025-03-04 05:03:42'),
(50, 2, 'Jessica Robinson', 'jachildr@gmail.com', NULL, '$2y$10$p8YRNbjvcn2bcvSHyFPOW.fUO4F.sqam1cspD11Mmlmxmp/H6FEp.', 217992, '182|UXMOvXwrWNYnbIijrVItWTWHKA5xP1z2E78lcbw9', 'ddrPBudGPkKYvgSBlKos6g:APA91bHxUGK5lO6WPI8OlimvqwiJDmXLLYQB53Pokxy6IQxebRu7hfS-9ppsw3hesnq3P9MfrwecHcE5jnBhtESNmrTR1bTqfzZpsgVUKjtfqnPonlqRgrY', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2025-03-16 02:01:01', '2025-03-16 02:01:02'),
(51, 2, 'Carlos S', 'carlossosa07@outlook.com', NULL, '$2y$10$SY1U055Td3kWZOVr2rvheOxrjiuB3t3GumKH5ukUqlv4Y855/yidG', 120845, '183|uOEtGLO9XRhLEoELBZ4esAYFcQznpAvv7ixG5Obx', 'eQzcco2c40mwlumgf6ILM9:APA91bEVtrCzBvK4m-YUT_NcopmSKDr6l4Q8mw4gq8Ge5guTguE9mPMdZ858lfCl6eoaDgGACMFwnhpwS0ynPEKoSM2ul7rhzoFf3zCfKG1G-R390t1biEY', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 1, 0, NULL, NULL, '2025-05-09 13:20:11', NULL, '2025-05-09 13:19:16', '2025-05-09 13:20:11'),
(52, 2, 'Alphonzo Collins', 'ma2g3ic@gmail.com', NULL, '$2y$10$dEA/Xjh5h7FoM7kPdx/5CORR7Xz6srQTMPrXS3yWdfa5RlPI8ft3u', 910216, '184|8oe9i9NHJv2Xsust9EET44ekZ4lbiqmPOxPZGEFL', 'dZzDmEFFPk3Ws-1jo6KT4d:APA91bHSpNeE4DiarTdbjjT0n1omsIt8BhXqeXT9zDWtKcBN5gYRjWaFGtDODEBQbULMM3tYzGgOyKf60B-ymtd1EthMdROdCBCLwDJVdBlkSqNKqP5_iB8', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2025-06-20 00:31:28', '2025-06-20 00:31:29'),
(53, 2, 'Mike Bibby', 'whoadawg007@yahoo.com', NULL, '$2y$10$zaD7rRxr3xyHhcVBnpxTauYViDBtbDPi2wRi7OwuNjuGGB/Z22k8a', 622404, '185|ycfeNbr2lhoiqC04dmbpSUbHtHKmbx6bkYmJD7m4', 'dqTLeC-Ts0cCsOP5ZR1xiU:APA91bF4g5dSvEWFpXIeER6LDcia5dlxUKGLXSlh8FMfO3-xdsgaHpmMVsiPK2mQwnVOYv6JFaigJsuUS1_aWSBijPtMoWUrOVZNhRJ5qBXWbhM3QwUx7J0', 'https://warrantydatabase.warrantydatabasedirect.com/images/avatar_placeholder.png', 1, 1, 1, 0, 0, 0, 0, NULL, NULL, NULL, NULL, '2025-07-30 00:41:13', '2025-07-30 00:41:14');

-- --------------------------------------------------------

--
-- Table structure for table `user_cards`
--

CREATE TABLE `user_cards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `customer_id` varchar(255) NOT NULL,
  `card_id` varchar(255) DEFAULT NULL,
  `pm_id` varchar(255) DEFAULT NULL,
  `last4` varchar(255) NOT NULL,
  `type` varchar(255) DEFAULT NULL,
  `holder_name` varchar(255) DEFAULT NULL,
  `is_default` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_cards`
--

INSERT INTO `user_cards` (`id`, `user_id`, `customer_id`, `card_id`, `pm_id`, `last4`, `type`, `holder_name`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 2, 'QEMPDZ0YRR0933DK45Y5A2VT50', NULL, 'cnon:CBASEBjGece9kgEyKSG_7EP_TlM', '1111', 'visa', 'Alex Carter', 1, '2024-06-13 09:42:49', '2024-06-13 09:42:49'),
(2, 3, 'QPJ64G6ADJYTNHY8XX1YGA5C7G', NULL, 'cnon:CBASEMKYJvGspqXBleXqjwbr-74', '1111', 'visa', 'John Wick', 1, '2024-06-13 09:51:39', '2024-06-13 09:51:39'),
(3, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', NULL, 'cnon:CBASEMGKxOIuW3Msrb1dwGAieUo', '1111', 'visa', 'Alex Carter', 0, '2024-08-08 08:04:56', '2024-08-27 13:14:53'),
(4, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', NULL, 'cnon:CBASEKZ1L2znaEfnZ8JvzwOxM6Y', '1111', 'visa', 'Alex Carter', 0, '2024-08-27 11:56:45', '2024-08-27 13:14:53'),
(5, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', NULL, 'cnon:CBASEG4bije46rN2N1b_Ol7R3k4', '1111', 'visa', 'Alex Carter', 0, '2024-08-27 11:58:58', '2024-08-27 13:14:53'),
(6, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', NULL, 'cnon:CBASEJKG0N7MuSTAQE2X0odDTBU', '1111', 'visa', 'Alex Carter', 0, '2024-08-27 12:29:28', '2024-08-27 13:14:53'),
(7, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', NULL, 'cnon:CBASEKq42lmwUZrbHlh0OW7yJag', '1111', 'visa', 'Alex Carter', 0, '2024-08-27 12:39:51', '2024-08-27 13:14:53'),
(8, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', NULL, 'cnon:CBESEJ-389ZN4caXJexs42iqw4Q', '1111', 'visa', 'Alex Carter', 0, '2024-08-27 12:42:23', '2024-08-27 13:14:53'),
(9, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', NULL, 'cnon:CBESECp1EfVyoMOTYVwOf2iVM1A', '1111', 'visa', 'Alex Carter', 0, '2024-08-27 12:45:53', '2024-08-27 13:14:53'),
(10, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', NULL, 'cnon:CBESEEPb58vgRbQ2aVTwDqD7jcE', '1111', 'visa', 'Alex Carter', 0, '2024-08-27 12:47:11', '2024-08-27 13:14:53'),
(11, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', NULL, 'cnon:CBESEAC4DgpApuWK0ukbRfyiW4g', '4242', 'visa', 'Alex Carter', 1, '2024-08-27 13:14:53', '2024-08-27 13:14:53');

-- --------------------------------------------------------

--
-- Table structure for table `user_order_templates`
--

CREATE TABLE `user_order_templates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `customer_id` varchar(255) NOT NULL,
  `order_template_id` varchar(255) NOT NULL,
  `location_id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_order_templates`
--

INSERT INTO `user_order_templates` (`id`, `user_id`, `customer_id`, `order_template_id`, `location_id`, `created_at`, `updated_at`) VALUES
(1, 2, 'QEMPDZ0YRR0933DK45Y5A2VT50', 'tV1PnuTSQBQgCxgxSnsgrsDqfa4F', 'LWWKRKQBVM0G0', '2024-06-13 09:42:49', '2024-06-13 09:42:49'),
(2, 3, 'QPJ64G6ADJYTNHY8XX1YGA5C7G', 'jqAalKKEtZuvpQ9MyJpgDj8UQg4F', 'LWWKRKQBVM0G0', '2024-06-13 09:51:40', '2024-06-13 09:51:40'),
(3, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', 'Zbj83DtPUPC5e7abJ7c8v4l6rSWZY', 'L6H46X2SAZZ58', '2024-08-08 08:04:56', '2024-08-08 08:04:56'),
(4, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', 'LGij3maAqcK4cTarnAncS9g6OdZZY', 'L6H46X2SAZZ58', '2024-08-27 11:56:46', '2024-08-27 11:56:46'),
(5, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', 'VlJcL3oyhMn88ayen2N5FjrYW3IZY', 'L6H46X2SAZZ58', '2024-08-27 11:58:58', '2024-08-27 11:58:58'),
(6, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', 'HYCaPxBURUST6pjEOGcCDCurnkIZY', 'L6H46X2SAZZ58', '2024-08-27 12:29:28', '2024-08-27 12:29:28'),
(7, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', 'HOFQW2sFyuuWJEgPU9GvNjuGVHFZY', 'L6H46X2SAZZ58', '2024-08-27 12:39:52', '2024-08-27 12:39:52'),
(8, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', 'DSs06a1IyefmojWqlsyI49apkrYZY', 'L6H46X2SAZZ58', '2024-08-27 12:42:23', '2024-08-27 12:42:23'),
(9, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', 'JdISIcWACvrQx42IN2GmjJPnx0MZY', 'L6H46X2SAZZ58', '2024-08-27 12:45:53', '2024-08-27 12:45:53'),
(10, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', '7sXIG8lqsxRGxVWHBGd7UdsjDT8YY', 'L6H46X2SAZZ58', '2024-08-27 12:47:11', '2024-08-27 12:47:11'),
(11, 4, 'KPVQEZ3JKTJ6DVTPE7ZEPGVYG8', 'T8x08XEB1a0sV86KIY4Oj1HciOAZY', 'L6H46X2SAZZ58', '2024-08-27 13:14:53', '2024-08-27 13:14:53');

-- --------------------------------------------------------

--
-- Table structure for table `user_products`
--

CREATE TABLE `user_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(11) NOT NULL,
  `manufacturer_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `purchase_date` date NOT NULL,
  `expiry_date` date NOT NULL,
  `warranty_card_number` varchar(255) NOT NULL,
  `model_number` varchar(255) DEFAULT NULL,
  `serial_number` varchar(255) DEFAULT NULL,
  `store_purchased` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `qr_description` text DEFAULT NULL,
  `is_expired` tinyint(4) NOT NULL DEFAULT 0,
  `is_extended` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_products`
--

INSERT INTO `user_products` (`id`, `user_id`, `manufacturer_id`, `name`, `purchase_date`, `expiry_date`, `warranty_card_number`, `model_number`, `serial_number`, `store_purchased`, `description`, `qr_description`, `is_expired`, `is_extended`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 31, 33, 'Mac i7', '2024-06-13', '2024-06-15', '1231qwe', '342343222', '43342311', 'NY', 'mac I7', NULL, 0, 0, '2024-06-13 12:47:12', '2024-06-13 12:47:12', NULL),
(2, 30, 5, 'laptop', '2024-06-13', '2024-06-15', '272727', '363636', '362672', 'NY', 'aggag', NULL, 0, 0, '2024-06-13 13:11:08', '2025-02-11 14:05:43', '2025-02-11 14:05:43'),
(3, 7, 8, 'LED', '2024-07-01', '2024-07-10', '09123ASD', 'S5400', '01QW2342', 'NY, UK', 'LG LED S5400 64 inch screen size. I had purchased it on july 1st 2024. its expiry date is after 3years. Currently product is in good condition.', NULL, 0, 0, '2024-07-10 10:32:45', '2024-07-10 10:32:45', NULL),
(4, 4, 8, 'LED Screen', '2024-07-01', '2025-07-01', '89123A', 'D740', '01QW1119', 'NY, UK', 'LG LED D740 40 inch screen size. I had purchased it on july 1st 2024. its expiration period is 01 year. Currently product is in good condition.', NULL, 0, 0, '2024-07-10 10:32:45', '2024-07-10 10:32:45', NULL),
(5, 4, 33, 'Mac i7', '2024-06-13', '2024-06-15', '1231qwe', '342343222', '43342311', 'NY', 'mac I7', NULL, 0, 0, '2024-06-13 12:47:12', '2024-06-13 12:47:12', NULL),
(6, 7, 5, 'laptop', '2024-06-13', '2024-06-15', '272727', '363636', '362672', 'NY', 'aggag', NULL, 0, 0, '2024-06-13 13:11:08', '2024-06-13 13:11:08', NULL),
(7, 7, 8, 'LED', '2024-07-01', '2024-07-10', '09123ASD', 'S5400', '01QW2342', 'NY, UK', 'LG LED S5400 64 inch screen size. I had purchased it on july 1st 2024. its expiry date is after 3years. Currently product is in good condition.', NULL, 0, 0, '2024-07-10 10:32:45', '2024-07-10 10:32:45', NULL),
(8, 7, 8, 'LED Screen', '2024-07-01', '2025-07-01', '89123A', 'D740', '01QW1119', 'NY, UK', 'LG LED D740 40 inch screen size. I had purchased it on july 1st 2024. its expiration period is 01 year. Currently product is in good condition.', NULL, 0, 0, '2024-07-10 10:32:45', '2024-07-10 10:32:45', NULL),
(9, 4, 2, 'Laptop', '2023-06-01', '2024-05-31', '0134512334', NULL, NULL, NULL, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.', NULL, 0, 0, '2024-08-07 15:55:52', '2024-08-07 15:55:52', NULL),
(10, 4, 2, 'Laptop', '2023-06-01', '2024-05-31', '0134512334', NULL, NULL, NULL, 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.', NULL, 0, 0, '2024-08-07 16:01:35', '2024-08-07 16:01:35', NULL),
(11, 4, 9, 'test new', '2024-08-01', '2024-08-31', '123211', '1231sdfsd', '12312QW', 'NY USA', 'sdfsdfsdf sdfsd sdf sdf sdfs dsd fsd fsdf sdf sd fsd fsd fsd fsdf sd', NULL, 0, 0, '2024-08-08 08:06:23', '2024-08-08 08:06:23', NULL),
(12, 4, 9, 'sgsgg', '2024-08-01', '2024-08-31', '363736', 'sgag', '262662', 'nnshs.', 'zhshshhs hsjjsh sjjshs sjsjjs sjsj', NULL, 0, 0, '2024-08-08 10:01:12', '2024-08-08 10:01:12', NULL),
(13, 4, 9, 'test formdata', '2024-08-01', '2024-08-31', 'sdfs232323', 'Model12', '123123123', 'ny usa', 'dsfsf sdfs dsdf sdf sdf', NULL, 0, 0, '2024-08-08 10:47:53', '2024-08-08 10:47:53', NULL),
(14, 4, 0, 'test formdata', '2024-08-01', '2024-08-31', 'sdfs232323', 'Model12', '123123123', 'ny usa', 'dsfsf sdfs dsdf sdf sdf', NULL, 0, 1, '2024-08-08 10:50:39', '2024-08-08 11:15:37', NULL),
(15, 4, 9, 'test formdata', '2024-08-01', '2024-08-31', 'sdfs232323', 'Model12', '123123123', 'ny usa', 'dsfsf sdfs dsdf sdf sdf', NULL, 0, 0, '2024-08-08 10:50:40', '2024-08-08 10:50:40', NULL),
(16, 4, 11, 'test nn', '2024-08-01', '2024-08-31', 'qweq', '1231qw', '1231sad', '1231qwe', 'qweqw qweqwecqweqw e', NULL, 0, 0, '2024-08-08 10:55:38', '2024-08-08 10:55:38', NULL),
(17, 4, 0, 'New ItemNN', '2024-08-01', '2027-10-30', 'weqweqwe', '123qweasd', 'csdfsd', 'sdf sdf s', 'dfdfgdfgdfgd', NULL, 0, 1, '2024-08-08 11:01:13', '2024-08-08 11:12:45', NULL),
(18, 4, 8, '2324w', '2024-08-01', '2024-08-31', '23423', 'rerrrtewr', '45345', '345 sew', 'dfgdgdfgfgd', NULL, 0, 0, '2024-08-08 11:05:46', '2024-08-08 11:05:46', NULL),
(19, 24, 88, 'shoes', '2024-08-22', '2028-08-01', '1', 'uytfr', 'khyuj', 'Run down', 'shoes', NULL, 0, 0, '2024-08-23 06:08:00', '2024-08-23 06:08:00', NULL),
(20, 4, 7, 'Dell Laptop', '2024-08-27', '2034-08-27', '12WCN12', '12914W794', '0123TX4123', NULL, NULL, 'Model Number         12914W794\nSerial Number        0123TX4123\nPurchased Date       2023-06-01\nEnd Date             2014-06-01\nProduct Name         Dell Laptop\nManufacturer         Dell\nWarranty card        12WCN12', 0, 0, '2024-08-27 11:47:59', '2024-08-27 11:47:59', NULL),
(21, 24, 5, 'Frigidaire Stove', '2024-09-06', '2025-09-06', '2', 'FCFG3083ASC', 'VF43010104', 'Home Depot', 'Stove', NULL, 0, 0, '2024-09-06 14:33:24', '2024-09-06 14:33:24', NULL),
(22, 24, 8, 'prime', '2024-09-06', '2024-10-06', '3', 'gtujogdhk', '479553268', NULL, 'prime', NULL, 0, 0, '2024-09-06 14:36:24', '2024-09-06 14:36:24', NULL),
(23, 38, 33, 'iPad', '2024-02-14', '2025-02-14', '1', 'MP5X3LL/A', 'CM6TD792NK', 'Verizon', 'iPad Pro 12.9 6 gen', NULL, 0, 0, '2024-11-04 01:47:36', '2024-11-04 01:47:36', NULL),
(24, 31, 41, 'test new', '2025-02-11', '2025-02-28', '123123', '1231231', 'WS123123123', 'Apple', 'test product', NULL, 0, 0, '2025-02-11 15:35:44', '2025-02-13 08:34:52', '2025-02-13 08:34:52');

-- --------------------------------------------------------

--
-- Table structure for table `user_product_images`
--

CREATE TABLE `user_product_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_product_id` int(11) NOT NULL,
  `file_path` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_product_images`
--

INSERT INTO `user_product_images` (`id`, `user_product_id`, `file_path`) VALUES
(1, 1, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17182828320.png'),
(2, 1, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17182828321.png'),
(3, 2, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17182842680.png'),
(4, 2, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17182842681.png'),
(5, 3, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17206075650.png'),
(6, 3, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17206075651.png'),
(7, 4, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17206075650.png'),
(8, 4, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17206075651.png'),
(9, 5, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17182828320.png'),
(10, 5, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17182828321.png'),
(11, 6, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17182842680.png'),
(12, 6, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17182842681.png'),
(13, 7, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17206075650.png'),
(14, 7, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17206075651.png'),
(15, 8, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17206075650.png'),
(16, 8, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17206075651.png'),
(17, 11, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17231043830.png'),
(18, 16, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/1723114538-536342e1-1f4d-44ca-9c7d-2340fd459cc88315125419204181230.jpg'),
(19, 17, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/1723114873-744dd799-26f2-49b2-b944-31cb0537fe13523047193510553582.jpg'),
(20, 18, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/1723115146-26d44006-e921-4bfc-9a37-cef8200014444114781390404109413.jpg'),
(21, 18, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/1723115146-2ffd6ab7-b728-420f-9967-443b837e2df76194677702378275505.jpg'),
(22, 17, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17231155651.png'),
(23, 17, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/17231155652.png'),
(24, 19, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/1724393280-image_picker_CFDBCABD-138D-44E8-A0EC-9324D392AE4C-9506-0000089EF11DF5F3.jpg'),
(25, 20, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/1724759279-f45648b4-93ed-466b-acc5-a802051638c81812407815022345784.jpg'),
(26, 20, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/1724759279-11378fbe-8b73-4cc8-98e4-5eb7de31e8518053036659867045747.jpg'),
(27, 21, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/1725633204-image_picker_82B0834E-C2EE-4CBE-9A53-6766922359C0-26074-00001BC65A0821A1.jpg'),
(28, 22, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/1725633384-image_picker_9FD5FEAE-3667-4AE9-B0DB-D61BEACAD715-26074-00001BC850F1D45F.jpg'),
(29, 23, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/1730684856-image_picker_9F4DC04B-8792-4AD4-898C-4671812D6368-35303-0000127B1A23EF27.jpg'),
(30, 24, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/1739288144-image_picker_61AA1259-0DDC-4A88-86E3-00C269071453-37627-00001647D644E2F9.jpg'),
(31, 24, 'https://warrantydatabase.warrantydatabasedirect.com/uploads/products/1739288144-image_picker_1E203094-A7BA-4092-8F60-33C7D8450A04-37627-0000164A4667337D.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `user_subscriptions`
--

CREATE TABLE `user_subscriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `plan_id` varchar(255) NOT NULL,
  `subscription_id` varchar(255) NOT NULL,
  `new_trans_id` varchar(255) DEFAULT NULL,
  `start_date` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `notification_type` varchar(255) DEFAULT NULL,
  `notification_sub_type` varchar(255) DEFAULT NULL,
  `amount` decimal(8,2) NOT NULL DEFAULT 0.00,
  `title` varchar(255) DEFAULT NULL,
  `interval` varchar(255) DEFAULT NULL,
  `source` varchar(255) DEFAULT NULL,
  `apple_id` varchar(255) DEFAULT NULL,
  `is_auto_renew` tinyint(4) NOT NULL DEFAULT 1,
  `notify_date_time` varchar(255) DEFAULT NULL,
  `is_restored` tinyint(4) NOT NULL DEFAULT 0,
  `restored_with` bigint(20) DEFAULT NULL,
  `expired_at` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_subscriptions`
--

INSERT INTO `user_subscriptions` (`id`, `user_id`, `plan_id`, `subscription_id`, `new_trans_id`, `start_date`, `status`, `notification_type`, `notification_sub_type`, `amount`, `title`, `interval`, `source`, `apple_id`, `is_auto_renew`, `notify_date_time`, `is_restored`, `restored_with`, `expired_at`, `created_at`, `updated_at`) VALUES
(1, 30, 'free_yearly', 'free_yearly_30', NULL, '2025-02-13', 'ACTIVE', NULL, NULL, 99.99, 'Yearly', NULL, 'free', NULL, 1, NULL, 0, NULL, NULL, '2025-02-13 11:02:36', '2025-02-13 11:02:36'),
(2, 45, 'free_yearly', 'free_yearly_45', NULL, '2025-02-16', 'ACTIVE', NULL, NULL, 99.99, 'Yearly', NULL, 'free', NULL, 1, NULL, 0, NULL, NULL, '2025-02-16 03:20:27', '2025-02-16 03:20:27'),
(4, 27, 'free_yearly', 'free_yearly_27', NULL, '2025-02-16', 'ACTIVE', NULL, NULL, 99.99, 'Yearly', NULL, 'free', NULL, 1, NULL, 0, NULL, NULL, '2025-02-16 03:21:15', '2025-02-16 03:21:15'),
(7, 38, 'free_yearly', 'free_yearly_38', NULL, '2025-04-23', 'ACTIVE', NULL, NULL, 99.99, 'Yearly', NULL, 'free', NULL, 1, NULL, 0, NULL, NULL, '2025-04-23 13:01:41', '2025-04-23 13:01:41');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `claim_requests`
--
ALTER TABLE `claim_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `delete_account_requests`
--
ALTER TABLE `delete_account_requests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `item_warranty_histories`
--
ALTER TABLE `item_warranty_histories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `manufacturers`
--
ALTER TABLE `manufacturers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `plans`
--
ALTER TABLE `plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscription_histories`
--
ALTER TABLE `subscription_histories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `supports`
--
ALTER TABLE `supports`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `user_cards`
--
ALTER TABLE `user_cards`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_order_templates`
--
ALTER TABLE `user_order_templates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_products`
--
ALTER TABLE `user_products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_product_images`
--
ALTER TABLE `user_product_images`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_subscriptions`
--
ALTER TABLE `user_subscriptions`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `claim_requests`
--
ALTER TABLE `claim_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `delete_account_requests`
--
ALTER TABLE `delete_account_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `item_warranty_histories`
--
ALTER TABLE `item_warranty_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `manufacturers`
--
ALTER TABLE `manufacturers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=194;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=109;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=186;

--
-- AUTO_INCREMENT for table `plans`
--
ALTER TABLE `plans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `subscription_histories`
--
ALTER TABLE `subscription_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `supports`
--
ALTER TABLE `supports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `user_cards`
--
ALTER TABLE `user_cards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `user_order_templates`
--
ALTER TABLE `user_order_templates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `user_products`
--
ALTER TABLE `user_products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `user_product_images`
--
ALTER TABLE `user_product_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `user_subscriptions`
--
ALTER TABLE `user_subscriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
