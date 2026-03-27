/// Design codes and engineering constants for SiteBuddy.
///
/// Provides standard values from various building codes and
/// design standards used in civil/structural engineering.
abstract class DesignCodes {
  // ==========================================================================
  // Indian Standard Codes (IS)
  // ==========================================================================

  /// IS 456: Plain and Reinforced Concrete - Code of Practice
  static const String is456 = 'IS 456:2000';

  /// IS 800: General Construction in Steel - Code of Practice
  static const String is800 = 'IS 800:2007';

  /// IS 875: Design Loads (Other than Earthquake) for Buildings and Structures
  static const String is875Part1 = 'IS 875 Part 1:1987'; // Dead Loads
  static const String is875Part2 = 'IS 875 Part 2:1987'; // Imposed Loads
  static const String is875Part3 = 'IS 875 Part 3:2015'; // Wind Loads
  static const String is875Part4 = 'IS 875 Part 4:1987'; // Snow Loads
  static const String is875Part5 = 'IS 875 Part 5:1987'; // Special Loads

  /// IS 1893: Criteria for Earthquake Resistant Design of Structures
  static const String is1893 = 'IS 1893:2016';

  /// IS 13920: Ductile Design and Detailing of Reinforced Concrete Structures
  static const String is13920 = 'IS 13920:1993';

  /// IS 4326: Earthquake Resistant Design and Construction of Buildings
  static const String is4326 = 'IS 4326:1993';

  /// IS 13828: Earthquake Resistant Design and Construction of Low-rise Masonry Buildings
  static const String is13828 = 'IS 13828:1993';

  /// SP 16: Design Aids for Reinforced Concrete to IS 456:1978
  static const String sp16 = 'SP 16:1980';

  /// SP 34: Handbook on Concrete Reinforcement and Detailing
  static const String sp34 = 'SP 34:1987';

  // ==========================================================================
  // American Concrete Institute (ACI)
  // ==========================================================================

  /// ACI 318: Building Code Requirements for Structural Concrete
  static const String aci318 = 'ACI 318-19';

  /// ACI 350: Code Requirements for Environmental Engineering Concrete Structures
  static const String aci350 = 'ACI 350-06';

  // ==========================================================================
  // British Standards (BS)
  // ==========================================================================

  /// BS 8110: Structural Use of Concrete
  static const String bs8110 = 'BS 8110:1997';

  /// BS 5950: Structural Use of Steelwork in Building
  static const String bs5950 = 'BS 5950:2000';

  // ==========================================================================
  // Eurocodes (EN)
  // ==========================================================================

  /// EN 1992: Eurocode 2 - Design of Concrete Structures
  static const String en1992 = 'EN 1992-1-1:2004';

  /// EN 1993: Eurocode 3 - Design of Steel Structures
  static const String en1993 = 'EN 1993-1-1:2005';

  /// EN 1998: Eurocode 8 - Design of Structures for Earthquake Resistance
  static const String en1998 = 'EN 1998-1:2004';

  // ==========================================================================
  // Concrete Properties
  // ==========================================================================

  /// Standard concrete grades ( compressive strength in N/mm²)
  static const Map<String, double> concreteGrades = {
    'M15': 15.0,
    'M20': 20.0,
    'M25': 25.0,
    'M30': 30.0,
    'M35': 35.0,
    'M40': 40.0,
    'M45': 45.0,
    'M50': 50.0,
    'M55': 55.0,
    'M60': 60.0,
    'M65': 65.0,
    'M70': 70.0,
    'M75': 75.0,
    'M80': 80.0,
  };

  /// Modular ratio constants (Es/Ec) - typically 2800/(5*sqrt(fck))
  static const double modularRatioDefault = 10.0;

  /// Modulus of elasticity for concrete (N/mm²) - Ec = 5000*sqrt(fck)
  static double modulusOfElasticityConcrete(double fck) => 5000 * _sqrt(fck);

  /// Poisson's ratio for concrete
  static const double poissonRatioConcrete = 0.2;

  /// Creep coefficient for concrete (typical)
  static const double creepCoefficient = 1.6;

  /// Shrinkage strain for concrete (typical)
  static const double shrinkageStrain = 0.0003;

  // ==========================================================================
  // Steel Properties
  // ==========================================================================

  /// Standard steel grades (yield strength in N/mm²)
  static const Map<String, double> steelGradesFe = {
    'Fe250': 250.0,
    'Fe415': 415.0,
    'Fe500': 500.0,
    'Fe550': 550.0,
    'Fe600': 600.0,
  };

  /// Standard structural steel grades (N/mm²)
  static const Map<String, Map<String, double>> structuralSteelGrades = {
    'E250': {'fy': 250.0, 'fu': 410.0},
    'E275': {'fy': 275.0, 'fu': 430.0},
    'E350': {'fy': 350.0, 'fu': 490.0},
    'E410': {'fy': 410.0, 'fu': 540.0},
  };

  /// Modulus of elasticity for steel (N/mm²)
  static const double modulusOfElasticitySteel = 200000.0;

  /// Poisson's ratio for steel
  static const double poissonRatioSteel = 0.3;

  /// Density of steel (kg/m³)
  static const double densitySteel = 7850.0;

  // ==========================================================================
  // Reinforcement Bar Properties
  // ==========================================================================

  /// Standard bar diameters (mm)
  static const List<double> standardBarDiameters = [
    6, 8, 10, 12, 14, 16, 18, 20, 22, 25, 28, 32, 36, 40
  ];

  /// Bar area calculation (mm²)
  static double barArea(double diameter) => 0.7854 * diameter * diameter;

  /// Bar weight per meter (kg/m)
  static double barWeightPerMeter(double diameter) {
    return (barArea(diameter) * densitySteel) / 1000000;
  }

  // ==========================================================================
  // Load Factors and Safety Factors
  // ==========================================================================

  /// Load factors for limit state design (IS 456)
  static const Map<String, double> loadFactors = {
    'deadLoad': 1.5,
    'liveLoad': 1.5,
    'windLoad': 1.5,
    'earthquakeLoad': 1.5,
    'deadLoadAndLiveLoad': 1.5,
    'deadLoadAndWindLoad': 1.5,
    'deadLoadAndEarthquakeLoad': 1.25,
    'allLoads': 1.5,
  };

  /// Material safety factors
  static const double materialSafetyFactorConcrete = 1.5;
  static const double materialSafetyFactorSteel = 1.15;

  /// Limit state of collapse - shear
  static const double tauCMaxM20 = 3.5;
  static const double tauCMaxM25 = 4.0;
  static const double tauCMaxM30 = 4.5;
  static const double tauCMaxM35 = 5.0;
  static const double tauCMaxM40 = 5.5;

  /// Limit state of collapse - bond
  static const double stressBondM20 = 1.2;
  static const double stressBondM25 = 1.4;
  static const double stressBondM30 = 1.5;
  static const double stressBondM35 = 1.7;
  static const double stressBondM40 = 1.9;

  // ==========================================================================
  // Deflection Limits
  // ==========================================================================

  /// Maximum span/depth ratios for deflection control
  static const Map<String, double> spanDepthRatios = {
    'cantilever': 7.0,
    'simplySupported': 20.0,
    'continuous': 26.0,
    'flatSlab': 32.0,
  };

  /// Maximum allowable deflection (mm)
  static const double maxDeflection = 20.0; // For spans < 10m

  // ==========================================================================
  // Minimum Reinforcement Requirements
  // ==========================================================================

  /// Minimum reinforcement percentage for beams (IS 456)
  static const double minReinforcementPercentageBeams = 0.85;

  /// Minimum reinforcement percentage for slabs
  static const double minReinforcementPercentageSlabs = 0.12;

  /// Minimum reinforcement percentage for columns
  static const double minReinforcementPercentageColumns = 0.8;
  static const double maxReinforcementPercentageColumns = 6.0;

  /// Maximum reinforcement percentage for beams
  static const double maxReinforcementPercentageBeams = 4.0;

  // ==========================================================================
  // Cover Requirements (mm)
  // ==========================================================================

  /// Nominal cover for different exposure conditions (IS 456)
  static const Map<String, Map<String, int>> nominalCover = {
    'mild': {'beam': 25, 'column': 25, 'slab': 20, 'footing': 50},
    'moderate': {'beam': 30, 'column': 30, 'slab': 25, 'footing': 50},
    'severe': {'beam': 45, 'column': 40, 'slab': 30, 'footing': 50},
    'verySevere': {'beam': 50, 'column': 45, 'slab': 45, 'footing': 50},
    'extreme': {'beam': 75, 'column': 50, 'slab': 50, 'footing': 75},
  };

  // ==========================================================================
  // Development Length
  // ==========================================================================

  /// Development length factor for tension bars (IS 456)
  static const double developmentLengthFactorTension = 1.0;

  /// Development length factor for compression bars (IS 456)
  static const double developmentLengthFactorCompression = 0.8;

  /// Hook allowance factor (for 90° bend)
  static const double hookAllowanceFactor = 8;

  // ==========================================================================
  // Unit Conversions
  // ==========================================================================

  /// Length conversions
  static const double mmToM = 0.001;
  static const double cmToM = 0.01;
  static const double inchToMm = 25.4;
  static const double footToMm = 304.8;
  static const double meterToFoot = 3.28084;
  static const double meterToInch = 39.3701;

  /// Area conversions
  static const double sqmToSqft = 10.7639;
  static const double sqftToSqm = 0.0929;
  static const double sqcmToSqmm = 100.0;

  /// Force conversions
  static const double knToN = 1000.0;
  static const double knToKN = 1.0;
  static const double kgToN = 9.80665;
  static const double tonToKN = 9.80665;
  static const double kipToKN = 4.44822;

  /// Stress conversions
  static const double mpaToNPerSqmm = 1.0;
  static const double nPerSqmmToMpa = 1.0;
  static const double nPerSqmmTokNPerSqm = 0.001;
  static const double kgPerSqcmToMpa = 0.0980665;
  static const double psiToMpa = 0.00689476;

  /// Moment conversions
  static const double knmToNm = 1000000.0;
  static const double knmTokNm = 1.0;
  static const double kgmToNm = 9.80665;
  static const double ftLbToNm = 1.35582;

  // ==========================================================================
  // Standard Section Dimensions
  // ==========================================================================

  /// Standard beam depths (mm)
  static const List<double> standardBeamDepths = [
    150, 200, 225, 250, 300, 350, 400, 450, 500, 550, 600
  ];

  /// Standard beam widths (mm)
  static const List<double> standardBeamWidths = [
    150, 200, 225, 230, 250, 300, 350, 400
  ];

  /// Standard column sizes (mm)
  static const List<double> standardColumnSizes = [
    230, 300, 350, 400, 450, 500, 550, 600
  ];

  /// Standard slab thicknesses (mm)
  static const List<double> standardSlabThicknesses = [
    100, 110, 120, 125, 130, 150, 180, 200, 250, 300
  ];

  // ==========================================================================
  // Helper Methods
  // ==========================================================================

  /// Calculate square root
  static double _sqrt(double value) {
    if (value <= 0) return 0;
    double x = value;
    double y = (x + 1) / 2;
    while (y < x) {
      x = y;
      y = (x + value / x) / 2;
    }
    return x;
  }

  /// Get fck from concrete grade
  static double getFckFromGrade(String grade) {
    return concreteGrades[grade] ?? 20.0;
  }

  /// Get fy from steel grade
  static double getFyFromGrade(String grade) {
    return steelGradesFe[grade] ?? 415.0;
  }

  /// Get tau_c max for given grade
  static double getTauCMax(int grade) {
    switch (grade) {
      case 15: return 2.5;
      case 20: return 2.8;
      case 25: return 3.2;
      case 30: return 3.6;
      case 35: return 4.0;
      case 40: return 4.4;
      case 45: return 4.8;
      case 50: return 5.2;
      default: return 3.6;
    }
  }

  /// Get stress in bond for given grade
  static double getStressBond(int grade) {
    switch (grade) {
      case 20: return 1.2;
      case 25: return 1.4;
      case 30: return 1.5;
      case 35: return 1.7;
      case 40: return 1.9;
      default: return 1.5;
    }
  }

  /// Convert mm to appropriate unit string
  static String mmToString(double mm) {
    if (mm >= 1000) {
      return '${(mm / 1000).toStringAsFixed(2)} m';
    } else if (mm >= 10) {
      return '${(mm / 10).toStringAsFixed(2)} cm';
    }
    return '${mm.toStringAsFixed(1)} mm';
  }

  /// Convert N/mm² to appropriate unit string
  static String stressToString(double mpa) {
    if (mpa >= 1000) {
      return '${(mpa / 1000).toStringAsFixed(2)} GPa';
    }
    return '${mpa.toStringAsFixed(2)} N/mm²';
  }
}
