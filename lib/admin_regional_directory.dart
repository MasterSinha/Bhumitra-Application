import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'services/chat_connection_service.dart';

// ==========================================
// 1. REGIONAL FARMER MODELS & DATA
// ==========================================
class RegionalZoneData {
  final String id;
  final String name;
  final String districts;
  final String keyCrops;
  final String irrigationType;
  final int totalFarmers;
  final int activeFpos;
  final Color themeColor;
  final List<RegionalFarmerItem> farmers;

  const RegionalZoneData({
    required this.id,
    required this.name,
    required this.districts,
    required this.keyCrops,
    required this.irrigationType,
    required this.totalFarmers,
    required this.activeFpos,
    required this.themeColor,
    required this.farmers,
  });
}

class RegionalFarmerItem {
  final String id;
  final String name;
  final String district;
  final String cropVariety;
  final String landHolding;
  String status;
  final String phone;
  final String aadhaarStatus;
  final String land712Status;

  RegionalFarmerItem({
    required this.id,
    required this.name,
    required this.district,
    required this.cropVariety,
    required this.landHolding,
    required this.status,
    required this.phone,
    this.aadhaarStatus = 'Aadhaar Verified ✓',
    this.land712Status = '7/12 Extract Pending Audit',
  });
}

final List<RegionalZoneData> maharashtraZonesData = [
  RegionalZoneData(
    id: 'western_mh',
    name: 'Western Maharashtra Region',
    districts: 'Pune, Nashik, Kolhapur, Satara, Solapur',
    keyCrops: 'Sugarcane, Grapes, Onions, Vegetables',
    irrigationType: 'Drip & Canal Irrigated',
    totalFarmers: 342,
    activeFpos: 28,
    themeColor: const Color(0xFF15803D),
    farmers: [
      RegionalFarmerItem(id: 'f_w1', name: 'Raj', district: 'Pune (Kalyanpur)', cropVariety: 'Wheat (HD-2967) & Veggies', landHolding: '15.0 Acres', status: 'ACTIVE', phone: '+91 98765 43210', land712Status: '7/12 Plot #42 Audit Ready'),
      RegionalFarmerItem(id: 'f_w2', name: 'Sanjay Deshmukh', district: 'Nashik (Pimpalgaon)', cropVariety: 'Export Grapes & Onions', landHolding: '22.5 Acres', status: 'VERIFIED', phone: '+91 98220 11223', land712Status: '7/12 Approved (APMC Nashik)'),
      RegionalFarmerItem(id: 'f_w3', name: 'Anand Pawar', district: 'Kolhapur (Shirol)', cropVariety: 'Sugarcane (Co 86032)', landHolding: '18.0 Acres', status: 'VERIFIED', phone: '+91 94230 44556', land712Status: '7/12 Approved (Shirol Tahsil)'),
      RegionalFarmerItem(id: 'f_w4', name: 'Pratap Patil', district: 'Satara (Mahabaleshwar)', cropVariety: 'Strawberries & Turmeric', landHolding: '12.0 Acres', status: 'ACTIVE', phone: '+91 98900 77889', land712Status: '7/12 Audit In Progress'),
      RegionalFarmerItem(id: 'f_w5', name: 'Eknath Shinde', district: 'Solapur (Pandharpur)', cropVariety: 'Bhagwa Pomegranate & Jowar', landHolding: '30.0 Acres', status: 'VERIFIED', phone: '+91 97654 32109', land712Status: '7/12 Approved (Pandharpur)'),
    ],
  ),
  RegionalZoneData(
    id: 'vidarbha',
    name: 'Vidarbha Region',
    districts: 'Nagpur, Amravati, Akola, Yavatmal, Wardha',
    keyCrops: 'Bt Cotton, Soybean, Nagpur Oranges, Tur',
    irrigationType: 'Cotton & Citrus Rainfed/Well Belt',
    totalFarmers: 285,
    activeFpos: 22,
    themeColor: const Color(0xFFB45309),
    farmers: [
      RegionalFarmerItem(id: 'f_v1', name: 'Vijayrao Barve', district: 'Nagpur (Katol)', cropVariety: 'Nagpur Mandarins / Oranges', landHolding: '25.0 Acres', status: 'VERIFIED', phone: '+91 98231 99887'),
      RegionalFarmerItem(id: 'f_v2', name: 'Santosh Bhoyar', district: 'Amravati (Chandur)', cropVariety: 'Bt Cotton & JS-335 Soy', landHolding: '16.5 Acres', status: 'VERIFIED', phone: '+91 94228 66554'),
      RegionalFarmerItem(id: 'f_v3', name: 'Ganesh Dhande', district: 'Akola (Murtizapur)', cropVariety: 'Pigeon Pea (Tur) & Cotton', landHolding: '14.0 Acres', status: 'ACTIVE', phone: '+91 98600 22334'),
      RegionalFarmerItem(id: 'f_v4', name: 'Prakash Gawande', district: 'Yavatmal (Pusad)', cropVariety: 'Organic Soybean & Gram', landHolding: '20.0 Acres', status: 'VERIFIED', phone: '+91 97633 44112'),
      RegionalFarmerItem(id: 'f_v5', name: 'Ramesh Zade', district: 'Wardha (Hinganghat)', cropVariety: 'Non-GMO Bt Cotton', landHolding: '10.5 Acres', status: 'VERIFIED', phone: '+91 98225 55667'),
    ],
  ),
  RegionalZoneData(
    id: 'marathwada',
    name: 'Marathwada Region',
    districts: 'Chhatrapati Sambhajinagar, Nanded, Latur, Jalna, Beed',
    keyCrops: 'Soybean, Pulses, Cotton, Sweet Lime',
    irrigationType: 'Pulses & Oilseeds Belt',
    totalFarmers: 260,
    activeFpos: 18,
    themeColor: const Color(0xFF1D4ED8),
    farmers: [
      RegionalFarmerItem(id: 'f_m1', name: 'Balasaheb Jadhav', district: 'Chhatrapati Sambhajinagar (Paithan)', cropVariety: 'Sweet Lime (Mosambi)', landHolding: '18.0 Acres', status: 'VERIFIED', phone: '+91 98224 88776'),
      RegionalFarmerItem(id: 'f_m2', name: 'Govind Rathod', district: 'Nanded (Degloor)', cropVariety: 'Soybean & Hybrid Cotton', landHolding: '15.5 Acres', status: 'ACTIVE', phone: '+91 94218 33221'),
      RegionalFarmerItem(id: 'f_m3', name: 'Shivaji Garad', district: 'Latur (Ausa)', cropVariety: 'Soybean & Bengal Gram', landHolding: '28.0 Acres', status: 'VERIFIED', phone: '+91 98601 44556'),
      RegionalFarmerItem(id: 'f_m4', name: 'Vishnu Solanke', district: 'Jalna (Ambad)', cropVariety: 'Sweet Corn & Pomegranate', landHolding: '12.0 Acres', status: 'VERIFIED', phone: '+91 97644 66778'),
      RegionalFarmerItem(id: 'f_m5', name: 'Kishor Deshmukh', district: 'Beed (Georai)', cropVariety: 'Pearl Millet (Bajra) & Tur', landHolding: '21.0 Acres', status: 'VERIFIED', phone: '+91 98230 11998'),
    ],
  ),
  RegionalZoneData(
    id: 'konkan',
    name: 'Konkan Coastal Region',
    districts: 'Thane, Raigad, Ratnagiri, Sindhudurg, Palghar',
    keyCrops: 'Alphonso Mango, Rice, Cashew, Coconut',
    irrigationType: 'High Rainfall & Coastal Belt',
    totalFarmers: 182,
    activeFpos: 12,
    themeColor: const Color(0xFF0F766E),
    farmers: [
      RegionalFarmerItem(id: 'f_k1', name: 'Janardan Sawant', district: 'Ratnagiri (Dapoli)', cropVariety: 'Hapus Alphonso Mango', landHolding: '35.0 Acres', status: 'VERIFIED', phone: '+91 98222 33445'),
      RegionalFarmerItem(id: 'f_k2', name: 'Subhash Kadam', district: 'Sindhudurg (Vengurla)', cropVariety: 'Vengurla Cashew & Spices', landHolding: '16.0 Acres', status: 'VERIFIED', phone: '+91 94223 77889'),
      RegionalFarmerItem(id: 'f_k3', name: 'Dattatray Gharat', district: 'Raigad (Karjat)', cropVariety: 'Wada Kolam GI Rice', landHolding: '12.5 Acres', status: 'ACTIVE', phone: '+91 98690 11223'),
      RegionalFarmerItem(id: 'f_k4', name: 'Manohar Naik', district: 'Thane (Bhiwandi)', cropVariety: 'Paddy & Organic Veggies', landHolding: '8.0 Acres', status: 'VERIFIED', phone: '+91 98200 44556'),
      RegionalFarmerItem(id: 'f_k5', name: 'Bhaskar Patil', district: 'Palghar (Dahanu)', cropVariety: 'Gholvad Sapota (Chikoo) & Rice', landHolding: '19.0 Acres', status: 'VERIFIED', phone: '+91 97650 88990'),
    ],
  ),
  RegionalZoneData(
    id: 'khandesh',
    name: 'Khandesh & North Maharashtra',
    districts: 'Jalgaon, Dhule, Nandurbar',
    keyCrops: 'Grand Naine Banana, Cotton, Maize, Groundnut',
    irrigationType: 'Banana & Cotton Hub',
    totalFarmers: 171,
    activeFpos: 10,
    themeColor: const Color(0xFF6B21A8),
    farmers: [
      RegionalFarmerItem(id: 'f_kh1', name: 'Rajendra Chaudhari', district: 'Jalgaon (Raver)', cropVariety: 'Grand Naine Tissue Banana', landHolding: '40.0 Acres', status: 'VERIFIED', phone: '+91 98235 66778'),
      RegionalFarmerItem(id: 'f_kh2', name: 'Nitin Patil', district: 'Dhule (Shirpur)', cropVariety: 'Hybrid Bt Cotton & Maize', landHolding: '22.0 Acres', status: 'VERIFIED', phone: '+91 94227 11223'),
      RegionalFarmerItem(id: 'f_kh3', name: 'Gulabrao Valvi', district: 'Nandurbar (Shahada)', cropVariety: 'Groundnut & Red Papaya', landHolding: '15.0 Acres', status: 'ACTIVE', phone: '+91 98605 99001'),
      RegionalFarmerItem(id: 'f_kh4', name: 'Yogesh Mahajan', district: 'Jalgaon (Yawal)', cropVariety: 'Export Banana & Maize', landHolding: '28.5 Acres', status: 'VERIFIED', phone: '+91 97630 44332'),
      RegionalFarmerItem(id: 'f_kh5', name: 'Rakesh Ahire', district: 'Dhule (Sakri)', cropVariety: 'Red Chilly & Sorghum', landHolding: '11.0 Acres', status: 'VERIFIED', phone: '+91 98229 22110'),
    ],
  ),
];

// ==========================================
// 2. DEPARTMENTAL EXPERT MODELS & DATA
// ==========================================
class ExpertDepartmentData {
  final String id;
  final String title;
  final String leadExpertName;
  final String description;
  final IconData icon;
  final Color themeColor;
  final int activeCases;
  final List<DepartmentExpertItem> experts;

  const ExpertDepartmentData({
    required this.id,
    required this.title,
    required this.leadExpertName,
    required this.description,
    required this.icon,
    required this.themeColor,
    required this.activeCases,
    required this.experts,
  });
}

class DepartmentExpertItem {
  final String id;
  final String name;
  final String qualification;
  final String specialty;
  final String code;
  final String rating;
  final String solvedCases;

  const DepartmentExpertItem({
    required this.id,
    required this.name,
    required this.qualification,
    required this.specialty,
    required this.code,
    required this.rating,
    required this.solvedCases,
  });
}

final List<ExpertDepartmentData> expertDepartmentsData = const [
  ExpertDepartmentData(
    id: 'dept_agronomy',
    title: 'Agronomy & Cereal Crops Department',
    leadExpertName: 'Dr. Amit Verma',
    description: 'Wheat, Maize, Paddy, Millets cultivation & crop yield management',
    icon: LucideIcons.sprout,
    themeColor: Color(0xFF15803D),
    activeCases: 156,
    experts: [
      DepartmentExpertItem(id: 'exp_11', name: 'Dr. Amit Verma', qualification: 'PhD Agronomy (ICAR-IARI)', specialty: 'Wheat & Cereals Crop Science', code: 'BHUMI-AMIT-9921', rating: '4.9 ⭐', solvedCases: '42 Solved'),
      DepartmentExpertItem(id: 'exp_12', name: 'Dr. Rajesh Kulkarni', qualification: 'M.Sc Agri (MPKV Rahuri)', specialty: 'Maize & Sugarcane Agronomy', code: 'BHUMI-RAJE-8812', rating: '4.8 ⭐', solvedCases: '35 Solved'),
      DepartmentExpertItem(id: 'exp_13', name: 'Dr. Sunita Deshmukh', qualification: 'PhD Crop Physiology (BSKKV)', specialty: 'Paddy & Millets Yield Optimization', code: 'BHUMI-SUNI-3341', rating: '4.9 ⭐', solvedCases: '51 Solved'),
      DepartmentExpertItem(id: 'exp_14', name: 'Dr. Mahendra Patil', qualification: 'M.Sc Agronomy (VSI Pune)', specialty: 'High-Density Crop Rotation', code: 'BHUMI-MAHE-7710', rating: '4.7 ⭐', solvedCases: '28 Solved'),
    ],
  ),
  ExpertDepartmentData(
    id: 'dept_pathology',
    title: 'Plant Pathology & Disease Diagnostics',
    leadExpertName: 'Dr. Priya Sharma',
    description: 'Leaf spot, rust, bacterial blight, and pest control diagnostics',
    icon: LucideIcons.stethoscope,
    themeColor: Color(0xFF1D4ED8),
    activeCases: 134,
    experts: [
      DepartmentExpertItem(id: 'exp_21', name: 'Dr. Priya Sharma', qualification: 'PhD Pathology (State Extension)', specialty: 'Fungal & Viral Disease Diagnostics', code: 'BHUMI-PRIYA-4012', rating: '4.8 ⭐', solvedCases: '38 Solved'),
      DepartmentExpertItem(id: 'exp_22', name: 'Dr. Arvind Bhosale', qualification: 'PhD Entomology (Dr. PDKV)', specialty: 'Bt Cotton & Soybean Pest Traps', code: 'BHUMI-ARVI-9023', rating: '4.9 ⭐', solvedCases: '47 Solved'),
      DepartmentExpertItem(id: 'exp_23', name: 'Dr. Meenakshi Joshi', qualification: 'M.Sc Plant Pathology (ICAR)', specialty: 'Orchid & Fruit Blight Control', code: 'BHUMI-MEEN-1120', rating: '4.85 ⭐', solvedCases: '31 Solved'),
      DepartmentExpertItem(id: 'exp_24', name: 'Dr. Sanjay Kadam', qualification: 'M.Sc Agri Pathology (VNMKV)', specialty: 'Biopesticides & Fungicide Sprays', code: 'BHUMI-SANJ-6654', rating: '4.75 ⭐', solvedCases: '22 Solved'),
    ],
  ),
  ExpertDepartmentData(
    id: 'dept_soil',
    title: 'Soil Science & Irrigation Engineering',
    leadExpertName: 'Prof. Sahil Kumar',
    description: 'Soil pH, N-P-K nutrient balancing, and drip fertigation engineering',
    icon: LucideIcons.flaskConical,
    themeColor: Color(0xFFB45309),
    activeCases: 182,
    experts: [
      DepartmentExpertItem(id: 'exp_31', name: 'Prof. Sahil Kumar', qualification: 'M.Tech Irrigation (PAU Ludhiana)', specialty: 'Soil Moisture & Telemetry Systems', code: 'BHUMI-SAHIL-1104', rating: '4.95 ⭐', solvedCases: '56 Solved'),
      DepartmentExpertItem(id: 'exp_32', name: 'Dr. Dattatray Shinde', qualification: 'PhD Soil Science (MPKV)', specialty: 'Salinity & PH Correction', code: 'BHUMI-DATT-4432', rating: '4.8 ⭐', solvedCases: '40 Solved'),
      DepartmentExpertItem(id: 'exp_33', name: 'Er. Rahul More', qualification: 'B.Tech Agri Eng. (Jain Agri)', specialty: 'Precision Drip Fertigation', code: 'BHUMI-RAHU-8876', rating: '4.9 ⭐', solvedCases: '62 Solved'),
      DepartmentExpertItem(id: 'exp_34', name: 'Dr. Ashwini Gaikwad', qualification: 'M.Sc Soil Chemistry (CSSRI)', specialty: 'Micro-Nutrient & Nitrogen Cards', code: 'BHUMI-ASHW-5511', rating: '4.7 ⭐', solvedCases: '19 Solved'),
    ],
  ),
  ExpertDepartmentData(
    id: 'dept_organic',
    title: 'Organic Farming & Bio-Nutrients',
    leadExpertName: 'Ms. Ananya Iyer',
    description: 'Vedic farming, vermicomposting, neem formulations & NOP certifications',
    icon: LucideIcons.leaf,
    themeColor: Color(0xFF0F766E),
    activeCases: 98,
    experts: [
      DepartmentExpertItem(id: 'exp_41', name: 'Ms. Ananya Iyer', qualification: 'M.Sc Sustainable Agri (Guild)', specialty: 'Bio-Organic & Crop Rotation', code: 'BHUMI-IYER-5530', rating: '4.7 ⭐', solvedCases: '29 Solved'),
      DepartmentExpertItem(id: 'exp_42', name: 'Shri Milind Wagh', qualification: 'Certified Organic Auditor', specialty: 'Vermicompost & Bio-Fertilizers', code: 'BHUMI-MILI-3301', rating: '4.9 ⭐', solvedCases: '44 Solved'),
      DepartmentExpertItem(id: 'exp_43', name: 'Dr. Savita Kulkarni', qualification: 'PhD Biochemistry (NCL Pune)', specialty: 'Neem-Based Bio-Pesticides', code: 'BHUMI-SAVI-7722', rating: '4.85 ⭐', solvedCases: '33 Solved'),
      DepartmentExpertItem(id: 'exp_44', name: 'Shri Pandurang Chavan', qualification: 'Master Trainer (ZBNF)', specialty: 'Natural Farming Inputs', code: 'BHUMI-PAND-9910', rating: '4.8 ⭐', solvedCases: '37 Solved'),
    ],
  ),
  ExpertDepartmentData(
    id: 'dept_agritech',
    title: 'Agri-Tech & Farm Mechanization',
    leadExpertName: 'Er. Vikram Rane',
    description: 'Drones, solar pump automation, telemetry sensors & tractor implements',
    icon: LucideIcons.wrench,
    themeColor: Color(0xFF6B21A8),
    activeCases: 112,
    experts: [
      DepartmentExpertItem(id: 'exp_51', name: 'Er. Vikram Rane', qualification: 'M.Tech Farm Automation (IIT B)', specialty: 'Drones & Spectral Mapping', code: 'BHUMI-VIKR-2211', rating: '4.9 ⭐', solvedCases: '48 Solved'),
      DepartmentExpertItem(id: 'exp_52', name: 'Er. Sneha Kulkarni', qualification: 'B.Tech Robotics (DroneAgri)', specialty: 'Thermal Crop Sensing', code: 'BHUMI-SNEH-4455', rating: '4.85 ⭐', solvedCases: '36 Solved'),
      DepartmentExpertItem(id: 'exp_53', name: 'Er. Nilesh Pawar', qualification: 'B.Tech Energy Eng. (SolarAgri)', specialty: 'Solar Irrigation Automation', code: 'BHUMI-NILE-8833', rating: '4.8 ⭐', solvedCases: '25 Solved'),
      DepartmentExpertItem(id: 'exp_54', name: 'Er. Kavita Thorat', qualification: 'M.Sc IoT (TelemetryLab)', specialty: 'Wireless Sensor Nodes', code: 'BHUMI-KAVI-6612', rating: '4.7 ⭐', solvedCases: '21 Solved'),
    ],
  ),
];

// ==========================================
// 3. TIER 1: ECOSYSTEM PORTAL GATEWAY
// ==========================================
class BhumitraEcosystemGatewayView extends StatelessWidget {
  const BhumitraEcosystemGatewayView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          const Text(
            'PORTAL ACCESS',
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.2),
          ),
          const SizedBox(height: 4),
          const Text(
            'Bhumitra Ecosystem',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xFF001F3F),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Select directory to access tailored tools, regional networks, and services.',
            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
          ),
          const SizedBox(height: 24),

          // CARD 1: FARMERS (ROLE 01)
          _EcosystemRoleCard(
            roleBadge: 'ROLE 01',
            icon: LucideIcons.sprout,
            iconBg: const Color(0xFFF0FDF4),
            iconColor: const Color(0xFF15803D),
            title: 'Farmers Network',
            subtitle: 'Crop management, daily tasks & regional networks',
            bulletPoints: const [
              'Daily task & fertilizer reminders',
              'AI crop disease detection',
              'Direct access to 5 Maharashtra Agro-Climatic Regions',
            ],
            buttonLabel: 'View Farmers Directory →',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AdminRegionalOverviewScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 20),

          // CARD 2: EXPERTS (ROLE 02)
          _EcosystemRoleCard(
            roleBadge: 'ROLE 02',
            icon: LucideIcons.stethoscope,
            iconBg: const Color(0xFFEFF6FF),
            iconColor: const Color(0xFF1D4ED8),
            title: 'Experts Network',
            subtitle: 'Agricultural departments, graduates & field advisors',
            bulletPoints: const [
              '5 Specialized Agri Departments (Agronomy, Pathology, Soil...)',
              'Assigned farmer visit tracker & telemetry',
              'Digital clinical notes & advisory hub',
            ],
            buttonLabel: 'View Experts Directory →',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ExpertsDepartmentOverviewScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 20),

          // CARD 3: TRADERS (ROLE 03)
          _EcosystemRoleCard(
            roleBadge: 'ROLE 03',
            icon: LucideIcons.store,
            iconBg: const Color(0xFFFFFBEB),
            iconColor: const Color(0xFFB45309),
            title: 'Traders & APMC Mandis',
            subtitle: 'APMC mandis, buyers, & input suppliers',
            bulletPoints: const [
              'Live mandi buying rates',
              'Direct harvest contracts',
              'Certified seeds & fertilizer supply',
            ],
            buttonLabel: 'View Traders Directory →',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TradersDirectoryDetailScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class _EcosystemRoleCard extends StatelessWidget {
  final String roleBadge;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final List<String> bulletPoints;
  final String buttonLabel;
  final VoidCallback onTap;

  const _EcosystemRoleCard({
    required this.roleBadge,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.bulletPoints,
    required this.buttonLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
                child: Icon(icon, size: 22, color: iconColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  roleBadge,
                  style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1),
          const SizedBox(height: 14),

          // Bullet Points
          ...bulletPoints.map(
            (point) => Padding(
              padding: const EdgeInsets.only(bottom: 6.0),
              child: Row(
                children: [
                  const Icon(LucideIcons.checkCircle2, size: 14, color: Colors.green),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      point,
                      style: TextStyle(fontSize: 12, color: Colors.grey[800]),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),

          // Button
          SizedBox(
            width: double.infinity,
            height: 46,
            child: OutlinedButton(
              onPressed: onTap,
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF001F3F),
                side: const BorderSide(color: Color(0xFF001F3F), width: 1.5),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(
                buttonLabel,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 4. TIER 2: MAHARASHTRA 5 REGIONS DIRECTORY (ENHANCED DESIGN)
// ==========================================
class AdminRegionalOverviewScreen extends StatefulWidget {
  const AdminRegionalOverviewScreen({super.key});

  @override
  State<AdminRegionalOverviewScreen> createState() => _AdminRegionalOverviewScreenState();
}

class _AdminRegionalOverviewScreenState extends State<AdminRegionalOverviewScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final filteredZones = maharashtraZonesData.where((zone) {
      final query = _searchQuery.toLowerCase();
      return zone.name.toLowerCase().contains(query) ||
          zone.districts.toLowerCase().contains(query) ||
          zone.keyCrops.toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: Color(0xFF001F3F)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Maharashtra Regional Network', style: TextStyle(color: Color(0xFF001F3F), fontWeight: FontWeight.bold, fontSize: 16)),
            Text('5 Agro-Climatic Zones Directory', style: TextStyle(color: Colors.grey, fontSize: 11)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Polished Network Stat Cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF001F3F), Color(0xFF0A3663)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(color: Color(0x20001F3F), blurRadius: 15, offset: Offset(0, 6)),
                  ],
                ),
                child: const Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _PolishedStatItem(icon: LucideIcons.users, value: '1,240+', label: 'Registered Farmers'),
                        _PolishedStatDivider(),
                        _PolishedStatItem(icon: LucideIcons.map, value: '5', label: 'Agro-Climatic Zones'),
                        _PolishedStatDivider(),
                        _PolishedStatItem(icon: LucideIcons.building, value: '85+', label: 'Active FPOs'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // District & Crop Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: TextField(
                onChanged: (val) => setState(() => _searchQuery = val),
                decoration: InputDecoration(
                  hintText: 'Search region, district, or crop e.g. Pune, Nashik, Cotton...',
                  hintStyle: TextStyle(color: Colors.grey[400], fontSize: 12.5),
                  prefixIcon: const Icon(LucideIcons.search, size: 18, color: Color(0xFF001F3F)),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Directory Section Header
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'MAHARASHTRA REGIONS DIRECTORY',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.2),
              ),
            ),
            const SizedBox(height: 12),

            // 5 Agro-Climatic Zone Cards
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: filteredZones.length,
              itemBuilder: (context, index) {
                final zone = filteredZones[index];
                return _EnhancedZoneCard(
                  zone: zone,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RegionalFarmersDetailScreen(zone: zone),
                      ),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class _PolishedStatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _PolishedStatItem({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.greenAccent, size: 20),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.white70)),
      ],
    );
  }
}

class _PolishedStatDivider extends StatelessWidget {
  const _PolishedStatDivider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 36, color: Colors.white24);
  }
}

class _EnhancedZoneCard extends StatelessWidget {
  final RegionalZoneData zone;
  final VoidCallback onTap;

  const _EnhancedZoneCard({required this.zone, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(color: Color(0x0A000000), blurRadius: 12, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              color: zone.themeColor.withAlpha(15),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(LucideIcons.mapPin, size: 20, color: zone.themeColor),
                    const SizedBox(width: 8),
                    Text(
                      zone.name,
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: zone.themeColor),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: zone.themeColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${zone.totalFarmers} Farmers',
                    style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(LucideIcons.map, size: 14, color: Colors.grey),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Districts: ${zone.districts}',
                        style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(LucideIcons.sprout, size: 14, color: Colors.green),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Key Crops: ${zone.keyCrops}',
                        style: const TextStyle(fontSize: 12, color: Color(0xFF15803D), fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(LucideIcons.droplets, size: 14, color: Colors.blue),
                    const SizedBox(width: 6),
                    Text(
                      'Irrigation: ${zone.irrigationType} • ${zone.activeFpos} Active FPOs',
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: ElevatedButton.icon(
                    onPressed: onTap,
                    icon: const Text('View Farmers Directory', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    label: const Icon(LucideIcons.arrowRight, size: 16),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF001F3F),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 5. TIER 3: REGIONAL FARMERS DETAIL SCREEN (INTERACTIVE CALL & VERIFY)
// ==========================================
class RegionalFarmersDetailScreen extends StatefulWidget {
  final RegionalZoneData zone;

  const RegionalFarmersDetailScreen({super.key, required this.zone});

  @override
  State<RegionalFarmersDetailScreen> createState() => _RegionalFarmersDetailScreenState();
}

class _RegionalFarmersDetailScreenState extends State<RegionalFarmersDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: Color(0xFF001F3F)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.zone.name,
              style: const TextStyle(color: Color(0xFF001F3F), fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              '5 Verified Farmers Directory',
              style: TextStyle(color: Colors.grey[600], fontSize: 11),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Zone Info Banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: widget.zone.themeColor.withAlpha(15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: widget.zone.themeColor.withAlpha(50)),
              ),
              child: Row(
                children: [
                  Icon(LucideIcons.mapPin, color: widget.zone.themeColor, size: 28),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Agro-Climatic Coverage', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: widget.zone.themeColor)),
                        Text(widget.zone.districts, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF001F3F))),
                        Text('Crops: ${widget.zone.keyCrops}', style: TextStyle(fontSize: 11, color: Colors.grey[700])),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text(
              'VERIFIED REGIONAL FARMER DIRECTORY',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.1),
            ),
            const SizedBox(height: 12),

            // 5 Verified Farmers List
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.zone.farmers.length,
              itemBuilder: (context, index) {
                final farmer = widget.zone.farmers[index];
                return _InteractiveFarmerCard(
                  farmer: farmer,
                  themeColor: widget.zone.themeColor,
                  onVerified: () => setState(() {}),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _InteractiveFarmerCard extends StatelessWidget {
  final RegionalFarmerItem farmer;
  final Color themeColor;
  final VoidCallback onVerified;

  const _InteractiveFarmerCard({
    required this.farmer,
    required this.themeColor,
    required this.onVerified,
  });

  @override
  Widget build(BuildContext context) {
    final isVerified = farmer.status == 'VERIFIED';

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(color: Color(0x06000000), blurRadius: 8, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F4F8),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFD4E3F3)),
                ),
                child: Center(
                  child: Text(
                    farmer.name.isNotEmpty ? farmer.name[0] : 'F',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            farmer.name,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: isVerified ? const Color(0xFFF0FDF4) : const Color(0xFFFFFBEB),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: isVerified ? const Color(0xFF86EFAC) : const Color(0xFFFDE68A)),
                          ),
                          child: Text(
                            farmer.status,
                            style: TextStyle(
                              color: isVerified ? const Color(0xFF15803D) : const Color(0xFFB45309),
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(LucideIcons.mapPin, size: 12, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(farmer.district, style: TextStyle(fontSize: 12, color: Colors.grey[700])),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Icon(LucideIcons.sprout, size: 12, color: Colors.green),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            farmer.cropVariety,
                            style: const TextStyle(fontSize: 12, color: Color(0xFF15803D), fontWeight: FontWeight.w600),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(LucideIcons.map, size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text('Holding: ${farmer.landHolding}', style: TextStyle(fontSize: 12, color: Colors.grey[700], fontWeight: FontWeight.bold)),
                ],
              ),
              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: () => CallFarmerSheet.show(context, farmer),
                    icon: const Icon(LucideIcons.phone, size: 12),
                    label: const Text('Call', style: TextStyle(fontSize: 11)),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      side: const BorderSide(color: Color(0xFF001F3F)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    onPressed: () => VerifyFarmerSheet.show(context, farmer, onVerified),
                    icon: Icon(isVerified ? LucideIcons.checkCheck : LucideIcons.shieldCheck, size: 12),
                    label: Text(isVerified ? 'Verified' : 'Verify', style: const TextStyle(fontSize: 11)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isVerified ? const Color(0xFF15803D) : const Color(0xFF001F3F),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      elevation: 0,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 6. CALL & VERIFY MODAL SHEETS FOR FARMERS
// ==========================================
class CallFarmerSheet extends StatelessWidget {
  final RegionalFarmerItem farmer;

  const CallFarmerSheet({super.key, required this.farmer});

  static void show(BuildContext context, RegionalFarmerItem farmer) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => CallFarmerSheet(farmer: farmer),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFF001F3F),
                child: Text(farmer.name[0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Contact ${farmer.name}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF001F3F))),
                    Text('${farmer.district} • ${farmer.phone}', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),

          // Options
          ListTile(
            leading: const Icon(LucideIcons.phoneCall, color: Color(0xFF001F3F)),
            title: const Text('Direct Voice Call', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            subtitle: Text('Dial ${farmer.phone} directly', style: const TextStyle(fontSize: 11)),
            trailing: const Icon(LucideIcons.chevronRight, size: 16),
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Calling ${farmer.name} at ${farmer.phone}...')),
              );
            },
          ),
          ListTile(
            leading: const Icon(LucideIcons.messageSquare, color: Color(0xFF15803D)),
            title: const Text('Send WhatsApp / SMS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            subtitle: const Text('Send task reminder or advisory link', style: TextStyle(fontSize: 11)),
            trailing: const Icon(LucideIcons.chevronRight, size: 16),
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Opening message channel for ${farmer.name}...')),
              );
            },
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class VerifyFarmerSheet extends StatefulWidget {
  final RegionalFarmerItem farmer;
  final VoidCallback onVerified;

  const VerifyFarmerSheet({super.key, required this.farmer, required this.onVerified});

  static void show(BuildContext context, RegionalFarmerItem farmer, VoidCallback onVerified) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => VerifyFarmerSheet(farmer: farmer, onVerified: onVerified),
    );
  }

  @override
  State<VerifyFarmerSheet> createState() => _VerifyFarmerSheetState();
}

class _VerifyFarmerSheetState extends State<VerifyFarmerSheet> {
  bool _landRecordChecked = true;
  bool _aadhaarChecked = true;
  bool _cropTelemetryChecked = true;

  void _approveVerification() {
    setState(() {
      widget.farmer.status = 'VERIFIED';
    });
    widget.onVerified();
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Farmer ${widget.farmer.name} verified successfully! Status badge updated to VERIFIED ✅'),
        backgroundColor: Colors.green[800],
        duration: const Duration(seconds: 4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(color: Color(0xFFF0FDF4), shape: BoxShape.circle),
                child: const Icon(LucideIcons.shieldCheck, color: Color(0xFF15803D), size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Verify ${widget.farmer.name}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF001F3F))),
                    Text('Land record 7/12 & identity verification audit', style: TextStyle(fontSize: 11, color: Colors.grey[600])),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 12),

          // Audit Checkboxes
          CheckboxListTile(
            value: _landRecordChecked,
            activeColor: const Color(0xFF15803D),
            title: Text(widget.farmer.land712Status, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            subtitle: Text('Land Holding: ${widget.farmer.landHolding} in ${widget.farmer.district}', style: const TextStyle(fontSize: 11)),
            onChanged: (val) => setState(() => _landRecordChecked = val ?? false),
          ),
          CheckboxListTile(
            value: _aadhaarChecked,
            activeColor: const Color(0xFF15803D),
            title: Text(widget.farmer.aadhaarStatus, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            subtitle: const Text('Biometric Aadhaar authentication on file', style: TextStyle(fontSize: 11)),
            onChanged: (val) => setState(() => _aadhaarChecked = val ?? false),
          ),
          CheckboxListTile(
            value: _cropTelemetryChecked,
            activeColor: const Color(0xFF15803D),
            title: const Text('Crop Telemetry & Satellite Mapping Validated', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            subtitle: Text('Active Crop: ${widget.farmer.cropVariety}', style: const TextStyle(fontSize: 11)),
            onChanged: (val) => setState(() => _cropTelemetryChecked = val ?? false),
          ),
          const SizedBox(height: 20),

          // Approve Button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: (_landRecordChecked && _aadhaarChecked && _cropTelemetryChecked) ? _approveVerification : null,
              icon: const Icon(LucideIcons.checkCheck, size: 18),
              label: const Text('APPROVE & MARK VERIFIED ✅', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF001F3F),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

// ==========================================
// 7. EXPERTS DEPARTMENTAL OVERVIEW SCREEN
// ==========================================
class ExpertsDepartmentOverviewScreen extends StatelessWidget {
  const ExpertsDepartmentOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: Color(0xFF001F3F)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Certified Experts Network', style: TextStyle(color: Color(0xFF001F3F), fontWeight: FontWeight.bold, fontSize: 16)),
            Text('5 Agricultural Departments Directory', style: TextStyle(color: Colors.grey, fontSize: 11)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'SPECIALIZED AGRICULTURAL DEPARTMENTS',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.2),
            ),
            const SizedBox(height: 12),

            // 5 Department Cards
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: expertDepartmentsData.length,
              itemBuilder: (context, index) {
                final dept = expertDepartmentsData[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                    boxShadow: const [
                      BoxShadow(color: Color(0x06000000), blurRadius: 10, offset: Offset(0, 4)),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: dept.themeColor.withAlpha(20), shape: BoxShape.circle),
                            child: Icon(dept.icon, size: 24, color: dept.themeColor),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(dept.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF001F3F))),
                                Text('Lead: ${dept.leadExpertName} • ${dept.activeCases} Active Cases', style: TextStyle(color: Colors.grey[600], fontSize: 11)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(dept.description, style: TextStyle(fontSize: 12, color: Colors.grey[700])),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 42,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DepartmentExpertsListScreen(department: dept),
                              ),
                            );
                          },
                          icon: Text('View Department Experts (${dept.experts.length})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                          label: const Icon(LucideIcons.arrowRight, size: 16),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF001F3F),
                            side: const BorderSide(color: Color(0xFF001F3F), width: 1.5),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// --- DEPARTMENT EXPERTS LIST SCREEN (4 EXPERTS PER DEPARTMENT) ---
class DepartmentExpertsListScreen extends StatelessWidget {
  final ExpertDepartmentData department;

  const DepartmentExpertsListScreen({super.key, required this.department});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: Color(0xFF001F3F)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(department.title, style: const TextStyle(color: Color(0xFF001F3F), fontWeight: FontWeight.bold, fontSize: 15)),
            Text('${department.experts.length} Verified Certified Agronomists', style: TextStyle(color: Colors.grey[600], fontSize: 11)),
          ],
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: department.experts.length,
        itemBuilder: (context, index) {
          final exp = department.experts[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE2E8F0)),
              boxShadow: const [
                BoxShadow(color: Color(0x06000000), blurRadius: 8, offset: Offset(0, 3)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: const Color(0xFF001F3F),
                      child: Text(exp.name[0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  exp.name,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF001F3F)),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Icon(LucideIcons.checkCircle, color: Colors.green, size: 16),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(exp.qualification, style: TextStyle(color: Colors.grey[700], fontSize: 12, fontWeight: FontWeight.w500)),
                          Text(exp.specialty, style: const TextStyle(color: Color(0xFF15803D), fontSize: 11, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(height: 1),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Code: ${exp.code}', style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
                        Text('${exp.rating} • ${exp.solvedCases}', style: const TextStyle(fontSize: 11, color: Color(0xFF001F3F), fontWeight: FontWeight.bold)),
                      ],
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ConsultExpertScreen(expert: exp),
                          ),
                        );
                      },
                      icon: const Icon(LucideIcons.userCheck, size: 14),
                      label: const Text('Consult Expert', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF001F3F),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ==========================================
// 8. CONSULT EXPERT PAGE (FULL INTERACTIVE)
// ==========================================
class ConsultExpertScreen extends StatefulWidget {
  final DepartmentExpertItem expert;

  const ConsultExpertScreen({super.key, required this.expert});

  @override
  State<ConsultExpertScreen> createState() => _ConsultExpertScreenState();
}

class _ConsultExpertScreenState extends State<ConsultExpertScreen> {
  String _selectedMode = 'Chat';
  String _selectedSlot = 'Today (04:00 PM)';
  final TextEditingController _queryCtrl = TextEditingController(
    text: 'Observed yellow leaf margins in Wheat Sector B after nitrogen application. Requesting advisory.',
  );

  @override
  void dispose() {
    _queryCtrl.dispose();
    super.dispose();
  }

  void _submitConsultation() {
    final query = _queryCtrl.text.trim();
    if (query.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please describe your crop issue or query.')),
      );
      return;
    }

    // Register expert connection code automatically
    ChatConnectionService().validateAndConnectWithCode(widget.expert.code);

    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Connected with ${widget.expert.name}! Advisory chat & diagnostic ticket initialized for ${widget.expert.code}.'),
        backgroundColor: Colors.green[800],
        duration: const Duration(seconds: 4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: Color(0xFF001F3F)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Consultation: ${widget.expert.name}', style: const TextStyle(color: Color(0xFF001F3F), fontWeight: FontWeight.bold, fontSize: 16)),
            Text('Code: ${widget.expert.code}', style: const TextStyle(color: Colors.grey, fontSize: 11)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Expert Info Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE2E8F0)),
                boxShadow: const [
                  BoxShadow(color: Color(0x08000000), blurRadius: 10, offset: Offset(0, 4)),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: const Color(0xFF001F3F),
                    child: Text(widget.expert.name[0], style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                widget.expert.name,
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(LucideIcons.checkCircle, color: Colors.green, size: 18),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(widget.expert.qualification, style: TextStyle(fontSize: 12, color: Colors.grey[700])),
                        Text(widget.expert.specialty, style: const TextStyle(fontSize: 11, color: Color(0xFF15803D), fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Text('${widget.expert.rating} • ${widget.expert.solvedCases}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF001F3F))),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(color: const Color(0xFFF0FDF4), borderRadius: BorderRadius.circular(6)),
                              child: const Text('AVAILABLE', style: TextStyle(color: Color(0xFF15803D), fontSize: 9, fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Mode Selector
            const Text(
              'SELECT CONSULTATION MODE',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.1),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _buildModeCard(
                    id: 'Chat',
                    icon: LucideIcons.messageSquare,
                    title: 'Live Chat',
                    subtitle: 'Instant Advisory',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildModeCard(
                    id: 'Scan',
                    icon: LucideIcons.camera,
                    title: 'Leaf Scan',
                    subtitle: 'Image Diagnosis',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildModeCard(
                    id: 'Call',
                    icon: LucideIcons.phone,
                    title: 'Audio Call',
                    subtitle: 'Scheduled Slot',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildModeCard(
                    id: 'Visit',
                    icon: LucideIcons.mapPin,
                    title: 'Field Visit',
                    subtitle: 'On-Site Inspection',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Preferred Time Slot
            const Text(
              'PREFERRED TIME SLOT',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.1),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _selectedSlot,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                fillColor: Colors.white,
                filled: true,
              ),
              items: const [
                DropdownMenuItem(value: 'Immediate (Instant Chat)', child: Text('Immediate (Instant Chat)')),
                DropdownMenuItem(value: 'Today (04:00 PM)', child: Text('Today (04:00 PM)')),
                DropdownMenuItem(value: 'Tomorrow (10:30 AM)', child: Text('Tomorrow (10:30 AM)')),
              ],
              onChanged: (val) {
                if (val != null) setState(() => _selectedSlot = val);
              },
            ),
            const SizedBox(height: 24),

            // Issue Query Text
            const Text(
              'DESCRIBE CROP ISSUE OR ADVICE NEEDED',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.1),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _queryCtrl,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Describe crop symptoms, soil moisture levels, or required fertilizer advice...',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                fillColor: Colors.white,
                filled: true,
              ),
            ),
            const SizedBox(height: 28),

            // Start Consultation Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _submitConsultation,
                icon: const Icon(LucideIcons.userCheck, size: 18),
                label: Text('START ADVISORY WITH ${widget.expert.name.toUpperCase()}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF001F3F),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  elevation: 0,
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildModeCard({
    required String id,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final isSelected = _selectedMode == id;
    return GestureDetector(
      onTap: () => setState(() => _selectedMode = id),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF001F3F) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? const Color(0xFF001F3F) : const Color(0xFFE2E8F0)),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? Colors.greenAccent : const Color(0xFF001F3F), size: 24),
            const SizedBox(height: 8),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: isSelected ? Colors.white : const Color(0xFF001F3F))),
            Text(subtitle, style: TextStyle(fontSize: 10, color: isSelected ? Colors.white70 : Colors.grey)),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 9. TRADERS & APMC MANDIS DIRECTORY SCREEN
// ==========================================
class TraderItemData {
  final String name;
  final String location;
  final String traderType;
  final String buyingRates;
  final String spotPayment;
  final List<String> farmerBenefits;

  const TraderItemData({
    required this.name,
    required this.location,
    required this.traderType,
    required this.buyingRates,
    required this.spotPayment,
    required this.farmerBenefits,
  });
}

final List<TraderItemData> maharashtraTradersData = const [
  TraderItemData(
    name: 'Sahyadri Agro Mandi Link',
    location: 'Pune / Nashik Region',
    traderType: 'Direct APMC Harvest Buyer',
    buyingRates: 'Wheat: ₹2,350/Qtl | Grapes: ₹62/Kg',
    spotPayment: '95% Instant RTGS / Cash on Loading',
    farmerBenefits: [
      'Free farmgate pickup truck within 2 hours',
      'Complimentary certified plastic harvest crates',
      'Zero mandi tax deduction for registered farmers',
    ],
  ),
  TraderItemData(
    name: 'Kolhapur Sugarcane & Seedling Nursery',
    location: 'Kolhapur / Shirol Region',
    traderType: 'Certified Seed & Inputs Supplier',
    buyingRates: 'Sugarcane: ₹3,150/Tonne | Saplings: ₹3.50',
    spotPayment: '45-Day Credit Facility / On-Spot Cash',
    farmerBenefits: [
      'Agronomist field planning & soil inspection included',
      'Tissue-culture tissue virus-free certified seedlings',
      'Guaranteed buyback contract at harvesting',
    ],
  ),
  TraderItemData(
    name: 'Vidarbha White Gold Cotton & Soya Trade',
    location: 'Nagpur / Amravati Region',
    traderType: 'Cotton Ginning & Oil Mill Buyer',
    buyingRates: 'Bt Cotton: ₹7,450/Qtl | Soy: ₹4,600/Qtl',
    spotPayment: 'Instant On-Farm Electronic Weighment',
    farmerBenefits: [
      'Electronic digital weighbridge receipt provided',
      'On-farm moisture tester for remote cotton lots',
      '30-day interest-free warehouse storage',
    ],
  ),
  TraderItemData(
    name: 'Latur & Nanded Pulse Procurement Hub',
    location: 'Latur / Marathwada Region',
    traderType: 'Government APMC MSP Procurement Depot',
    buyingRates: 'Tur (Pigeon Pea): ₹9,800/Qtl | Gram: ₹5,800/Qtl',
    spotPayment: 'Direct Benefit Transfer (DBT) in 24 Hours',
    farmerBenefits: [
      'Guaranteed MSP pricing for certified lots',
      'On-farm grain quality testing & moisture check',
      'Subsidized transport reimbursement for 10+ quintals',
    ],
  ),
  TraderItemData(
    name: 'Konkan Hapus Alphonso Export Consortium',
    location: 'Ratnagiri / Sindhudurg Region',
    traderType: 'Phytosanitary Certified Mango Exporter',
    buyingRates: 'Alphonso Mango: ₹1,200/Dozen | Cashew: ₹14,500/Qtl',
    spotPayment: '100% Cash / RTGS Advance Upon Inspection',
    farmerBenefits: [
      'Refrigerated cold-chain transport from orchard',
      'Export quality grading & phytosanitary certification',
      'Direct EU & Gulf market export pricing premium',
    ],
  ),
];

class TradersDirectoryDetailScreen extends StatelessWidget {
  const TradersDirectoryDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: Color(0xFF001F3F)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Maharashtra Traders Directory', style: TextStyle(color: Color(0xFF001F3F), fontWeight: FontWeight.bold, fontSize: 16)),
            Text('APMC Mandis, Harvest Buyers & Input Suppliers', style: TextStyle(color: Colors.grey, fontSize: 11)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Description Banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFBEB),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFFDE68A)),
              ),
              child: const Row(
                children: [
                  Icon(LucideIcons.store, color: Color(0xFFB45309), size: 28),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Direct Harvest & Input Access', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFFB45309))),
                        SizedBox(height: 2),
                        Text(
                          'Direct harvest buyers, APMC mandi commission agents, seed suppliers, and certified input aggregators across all agro-climatic zones.',
                          style: TextStyle(fontSize: 12, color: Color(0xFF78350F), height: 1.35),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Directory Stats
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF001F3F),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _TraderStatItem(value: '142', label: 'Certified Traders'),
                  _TraderStatDivider(),
                  _TraderStatItem(value: '36', label: 'APMC Mandi Hubs'),
                  _TraderStatDivider(),
                  _TraderStatItem(value: '< 2 hrs', label: 'Farmgate Pickup'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text(
              'MAHARASHTRA TRADERS & MANDI DIRECTORY',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.1),
            ),
            const SizedBox(height: 12),

            // Traders Cards List
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: maharashtraTradersData.length,
              itemBuilder: (context, index) {
                final trader = maharashtraTradersData[index];
                return _TraderCard(trader: trader);
              },
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _TraderStatItem extends StatelessWidget {
  final String value;
  final String label;

  const _TraderStatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.amberAccent)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.white70)),
      ],
    );
  }
}

class _TraderStatDivider extends StatelessWidget {
  const _TraderStatDivider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 28, color: Colors.white24);
  }
}

class _TraderCard extends StatelessWidget {
  final TraderItemData trader;

  const _TraderCard({required this.trader});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(color: Color(0x06000000), blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(color: Color(0xFFFFFBEB), shape: BoxShape.circle),
                child: const Icon(LucideIcons.store, color: Color(0xFFB45309), size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(trader.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF001F3F))),
                    Text('${trader.traderType} • ${trader.location}', style: TextStyle(fontSize: 11, color: Colors.grey[600])),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFFF0FDF4), borderRadius: BorderRadius.circular(6), border: Border.all(color: const Color(0xFF86EFAC))),
                child: const Text('VERIFIED', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Color(0xFF15803D))),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Live Rates Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F5FA),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFD4E3F3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(LucideIcons.trendingUp, size: 14, color: Color(0xFF1D4ED8)),
                    SizedBox(width: 6),
                    Text('LIVE MANDI / BUYING RATES:', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF1D4ED8))),
                  ],
                ),
                const SizedBox(height: 4),
                Text(trader.buyingRates, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF001F3F))),
                const SizedBox(height: 2),
                Text('Payment: ${trader.spotPayment}', style: TextStyle(fontSize: 11, color: Colors.grey[700])),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Farmer Benefits
          const Text('FARMER SUPPORT & SERVICES:', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 0.5)),
          const SizedBox(height: 6),
          ...trader.farmerBenefits.map(
            (benefit) => Padding(
              padding: const EdgeInsets.only(bottom: 4.0),
              child: Row(
                children: [
                  const Icon(LucideIcons.check, size: 14, color: Colors.green),
                  const SizedBox(width: 6),
                  Expanded(child: Text(benefit, style: TextStyle(fontSize: 11.5, color: Colors.grey[800]))),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => OfferHarvestLotSheet.show(context, trader),
                  icon: const Icon(LucideIcons.truck, size: 14),
                  label: const Text('Offer Lot (Harvest)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF001F3F),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    elevation: 0,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton.icon(
                onPressed: () => ContactTraderHubSheet.show(context, trader),
                icon: const Icon(LucideIcons.phone, size: 14),
                label: const Text('Contact Hub', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF001F3F),
                  side: const BorderSide(color: Color(0xFF001F3F)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 10. INTERACTIVE OFFER LOT & CONTACT MODALS
// ==========================================
class OfferHarvestLotSheet extends StatefulWidget {
  final TraderItemData trader;

  const OfferHarvestLotSheet({super.key, required this.trader});

  static void show(BuildContext context, TraderItemData trader) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => OfferHarvestLotSheet(trader: trader),
    );
  }

  @override
  State<OfferHarvestLotSheet> createState() => _OfferHarvestLotSheetState();
}

class _OfferHarvestLotSheetState extends State<OfferHarvestLotSheet> {
  final TextEditingController _quantityCtrl = TextEditingController(text: '25');
  final TextEditingController _priceCtrl = TextEditingController(text: '2350');
  String _selectedCrop = 'Wheat (HD-2967)';
  String _selectedDate = 'Tomorrow (09:00 AM)';

  @override
  void dispose() {
    _quantityCtrl.dispose();
    _priceCtrl.dispose();
    super.dispose();
  }

  void _submitOffer() {
    final qty = _quantityCtrl.text.trim();
    final price = _priceCtrl.text.trim();

    if (qty.isEmpty || price.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter valid harvest quantity and target price.')),
      );
      return;
    }

    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Harvest Lot Offer ($qty Qtl $_selectedCrop @ ₹$price/Qtl) submitted to ${widget.trader.name}! Reference ID: #LOT-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}'),
        backgroundColor: Colors.green[800],
        duration: const Duration(seconds: 4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag Handle
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)),
                ),
              ),
              const SizedBox(height: 16),

              // Title
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(color: Color(0xFFF0FDF4), shape: BoxShape.circle),
                    child: const Icon(LucideIcons.truck, color: Color(0xFF15803D), size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Offer Harvest Lot', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF001F3F))),
                        Text('Target Trader: ${widget.trader.name}', style: TextStyle(fontSize: 11, color: Colors.grey[600])),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 16),

              // Crop Selection
              const Text('CROP / PRODUCE TYPE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1)),
              const SizedBox(height: 6),
              DropdownButtonFormField<String>(
                initialValue: _selectedCrop,
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                ),
                items: const [
                  DropdownMenuItem(value: 'Wheat (HD-2967)', child: Text('Wheat (HD-2967)')),
                  DropdownMenuItem(value: 'Bt Cotton (Quality A)', child: Text('Bt Cotton (Quality A)')),
                  DropdownMenuItem(value: 'JS-335 Soybean', child: Text('JS-335 Soybean')),
                  DropdownMenuItem(value: 'Sugarcane (Co 86032)', child: Text('Sugarcane (Co 86032)')),
                  DropdownMenuItem(value: 'Alphonso Mango', child: Text('Alphonso Mango')),
                ],
                onChanged: (val) {
                  if (val != null) setState(() => _selectedCrop = val);
                },
              ),
              const SizedBox(height: 16),

              // Quantity & Price
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('QUANTITY (QUINTALS)', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1)),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _quantityCtrl,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: 'e.g. 25',
                            suffixText: 'Qtl',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('EXPECTED PRICE (₹/QTL)', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1)),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _priceCtrl,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: 'e.g. 2350',
                            prefixText: '₹ ',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Preferred Pickup Date
              const Text('PREFERRED FARMGATE PICKUP TIME', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1)),
              const SizedBox(height: 6),
              DropdownButtonFormField<String>(
                initialValue: _selectedDate,
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                ),
                items: const [
                  DropdownMenuItem(value: 'Today (Within 2 Hours)', child: Text('Today (Within 2 Hours)')),
                  DropdownMenuItem(value: 'Tomorrow (09:00 AM)', child: Text('Tomorrow (09:00 AM)')),
                  DropdownMenuItem(value: 'In 2 Days', child: Text('In 2 Days')),
                ],
                onChanged: (val) {
                  if (val != null) setState(() => _selectedDate = val);
                },
              ),
              const SizedBox(height: 24),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _submitOffer,
                  icon: const Icon(LucideIcons.checkCircle2, size: 18),
                  label: const Text('SUBMIT HARVEST OFFER TO MANDI', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF001F3F),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    elevation: 0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ContactTraderHubSheet extends StatelessWidget {
  final TraderItemData trader;

  const ContactTraderHubSheet({super.key, required this.trader});

  static void show(BuildContext context, TraderItemData trader) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => ContactTraderHubSheet(trader: trader),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag Handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(height: 16),

          // Trader Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(color: Color(0xFFFFFBEB), shape: BoxShape.circle),
                child: const Icon(LucideIcons.store, color: Color(0xFFB45309), size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(trader.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF001F3F))),
                    Text('${trader.traderType} • ${trader.location}', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 12),

          // Location & Hours
          Row(
            children: [
              const Icon(LucideIcons.mapPin, size: 16, color: Colors.grey),
              const SizedBox(width: 8),
              Expanded(child: Text('APMC Yard Gate No. 4, ${trader.location}', style: const TextStyle(fontSize: 12.5, color: Colors.black87))),
            ],
          ),
          const SizedBox(height: 8),
          const Row(
            children: [
              Icon(LucideIcons.clock, size: 16, color: Colors.grey),
              SizedBox(width: 8),
              Text('Live Yard Operations: 06:00 AM – 06:00 PM (Mon-Sat)', style: TextStyle(fontSize: 12.5, color: Colors.black87)),
            ],
          ),
          const SizedBox(height: 24),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Calling ${trader.name} APMC Helpline (+91 98220 11223)...')),
                    );
                  },
                  icon: const Icon(LucideIcons.phone, size: 16),
                  label: const Text('CALL MANDI DESK', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF001F3F),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    elevation: 0,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Opening WhatsApp chat with ${trader.name}...')),
                    );
                  },
                  icon: const Icon(LucideIcons.messageSquare, size: 16),
                  label: const Text('WHATSAPP CHAT', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF15803D),
                    side: const BorderSide(color: Color(0xFF15803D), width: 1.5),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
