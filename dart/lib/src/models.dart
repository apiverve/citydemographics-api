/// Response models for the City Demographics API.

/// API Response wrapper.
class CitydemographicsResponse {
  final String status;
  final dynamic error;
  final CitydemographicsData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  CitydemographicsResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory CitydemographicsResponse.fromJson(Map<String, dynamic> json) => CitydemographicsResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? CitydemographicsData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the City Demographics API.

class CitydemographicsData {
  String? city;
  String? placeType;
  String? state;
  String? stateCode;
  dynamic county;
  String? placeFips;
  num? acsYear;
  CitydemographicsDataPopulation? population;
  CitydemographicsDataIncome? income;
  CitydemographicsDataHousing? housing;
  CitydemographicsDataEducation? education;
  CitydemographicsDataEmployment? employment;
  CitydemographicsDataRace? race;
  CitydemographicsDataFormatted? formatted;
  List<dynamic>? otherMatches;
  CitydemographicsDataDetails? details;

  CitydemographicsData({
    this.city,
    this.placeType,
    this.state,
    this.stateCode,
    this.county,
    this.placeFips,
    this.acsYear,
    this.population,
    this.income,
    this.housing,
    this.education,
    this.employment,
    this.race,
    this.formatted,
    this.otherMatches,
    this.details,
  });

  factory CitydemographicsData.fromJson(Map<String, dynamic> json) => CitydemographicsData(
      city: json['city'],
      placeType: json['placeType'],
      state: json['state'],
      stateCode: json['stateCode'],
      county: json['county'],
      placeFips: json['placeFips'],
      acsYear: json['acsYear'],
      population: json['population'] != null ? CitydemographicsDataPopulation.fromJson(json['population']) : null,
      income: json['income'] != null ? CitydemographicsDataIncome.fromJson(json['income']) : null,
      housing: json['housing'] != null ? CitydemographicsDataHousing.fromJson(json['housing']) : null,
      education: json['education'] != null ? CitydemographicsDataEducation.fromJson(json['education']) : null,
      employment: json['employment'] != null ? CitydemographicsDataEmployment.fromJson(json['employment']) : null,
      race: json['race'] != null ? CitydemographicsDataRace.fromJson(json['race']) : null,
      formatted: json['formatted'] != null ? CitydemographicsDataFormatted.fromJson(json['formatted']) : null,
      otherMatches: (json['otherMatches'] as List?)?.cast<dynamic>(),
      details: json['details'] != null ? CitydemographicsDataDetails.fromJson(json['details']) : null,
    );
}

class CitydemographicsDataPopulation {
  num? total;
  num? male;
  num? female;
  num? medianAge;

  CitydemographicsDataPopulation({
    this.total,
    this.male,
    this.female,
    this.medianAge,
  });

  factory CitydemographicsDataPopulation.fromJson(Map<String, dynamic> json) => CitydemographicsDataPopulation(
      total: json['total'],
      male: json['male'],
      female: json['female'],
      medianAge: json['medianAge'],
    );
}

class CitydemographicsDataIncome {
  num? medianHousehold;
  num? perCapita;
  bool? medianHouseholdTopCoded;

  CitydemographicsDataIncome({
    this.medianHousehold,
    this.perCapita,
    this.medianHouseholdTopCoded,
  });

  factory CitydemographicsDataIncome.fromJson(Map<String, dynamic> json) => CitydemographicsDataIncome(
      medianHousehold: json['medianHousehold'],
      perCapita: json['perCapita'],
      medianHouseholdTopCoded: json['medianHouseholdTopCoded'],
    );
}

class CitydemographicsDataHousing {
  num? medianHomeValue;
  num? medianRent;
  num? totalUnits;
  num? occupiedUnits;
  num? vacantUnits;
  num? ownerOccupied;
  num? renterOccupied;
  num? homeOwnershipRate;
  bool? medianHomeValueTopCoded;
  bool? medianRentTopCoded;
  num? averageHouseholdSize;

  CitydemographicsDataHousing({
    this.medianHomeValue,
    this.medianRent,
    this.totalUnits,
    this.occupiedUnits,
    this.vacantUnits,
    this.ownerOccupied,
    this.renterOccupied,
    this.homeOwnershipRate,
    this.medianHomeValueTopCoded,
    this.medianRentTopCoded,
    this.averageHouseholdSize,
  });

  factory CitydemographicsDataHousing.fromJson(Map<String, dynamic> json) => CitydemographicsDataHousing(
      medianHomeValue: json['medianHomeValue'],
      medianRent: json['medianRent'],
      totalUnits: json['totalUnits'],
      occupiedUnits: json['occupiedUnits'],
      vacantUnits: json['vacantUnits'],
      ownerOccupied: json['ownerOccupied'],
      renterOccupied: json['renterOccupied'],
      homeOwnershipRate: json['homeOwnershipRate'],
      medianHomeValueTopCoded: json['medianHomeValueTopCoded'],
      medianRentTopCoded: json['medianRentTopCoded'],
      averageHouseholdSize: json['averageHouseholdSize'],
    );
}

class CitydemographicsDataEducation {
  num? collegeEducatedPct;
  num? bachelors;
  num? masters;
  num? professional;
  num? doctorate;

  CitydemographicsDataEducation({
    this.collegeEducatedPct,
    this.bachelors,
    this.masters,
    this.professional,
    this.doctorate,
  });

  factory CitydemographicsDataEducation.fromJson(Map<String, dynamic> json) => CitydemographicsDataEducation(
      collegeEducatedPct: json['collegeEducatedPct'],
      bachelors: json['bachelors'],
      masters: json['masters'],
      professional: json['professional'],
      doctorate: json['doctorate'],
    );
}

class CitydemographicsDataEmployment {
  num? laborForce;
  num? unemployed;
  num? unemploymentRate;

  CitydemographicsDataEmployment({
    this.laborForce,
    this.unemployed,
    this.unemploymentRate,
  });

  factory CitydemographicsDataEmployment.fromJson(Map<String, dynamic> json) => CitydemographicsDataEmployment(
      laborForce: json['laborForce'],
      unemployed: json['unemployed'],
      unemploymentRate: json['unemploymentRate'],
    );
}

class CitydemographicsDataRace {
  CitydemographicsDataRaceWhite? white;
  CitydemographicsDataRaceBlack? black;
  CitydemographicsDataRaceAsian? asian;
  CitydemographicsDataRaceHispanic? hispanic;

  CitydemographicsDataRace({
    this.white,
    this.black,
    this.asian,
    this.hispanic,
  });

  factory CitydemographicsDataRace.fromJson(Map<String, dynamic> json) => CitydemographicsDataRace(
      white: json['white'] != null ? CitydemographicsDataRaceWhite.fromJson(json['white']) : null,
      black: json['black'] != null ? CitydemographicsDataRaceBlack.fromJson(json['black']) : null,
      asian: json['asian'] != null ? CitydemographicsDataRaceAsian.fromJson(json['asian']) : null,
      hispanic: json['hispanic'] != null ? CitydemographicsDataRaceHispanic.fromJson(json['hispanic']) : null,
    );
}

class CitydemographicsDataRaceWhite {
  num? count;
  num? percent;

  CitydemographicsDataRaceWhite({
    this.count,
    this.percent,
  });

  factory CitydemographicsDataRaceWhite.fromJson(Map<String, dynamic> json) => CitydemographicsDataRaceWhite(
      count: json['count'],
      percent: json['percent'],
    );
}

class CitydemographicsDataRaceBlack {
  num? count;
  num? percent;

  CitydemographicsDataRaceBlack({
    this.count,
    this.percent,
  });

  factory CitydemographicsDataRaceBlack.fromJson(Map<String, dynamic> json) => CitydemographicsDataRaceBlack(
      count: json['count'],
      percent: json['percent'],
    );
}

class CitydemographicsDataRaceAsian {
  num? count;
  num? percent;

  CitydemographicsDataRaceAsian({
    this.count,
    this.percent,
  });

  factory CitydemographicsDataRaceAsian.fromJson(Map<String, dynamic> json) => CitydemographicsDataRaceAsian(
      count: json['count'],
      percent: json['percent'],
    );
}

class CitydemographicsDataRaceHispanic {
  num? count;
  num? percent;

  CitydemographicsDataRaceHispanic({
    this.count,
    this.percent,
  });

  factory CitydemographicsDataRaceHispanic.fromJson(Map<String, dynamic> json) => CitydemographicsDataRaceHispanic(
      count: json['count'],
      percent: json['percent'],
    );
}

class CitydemographicsDataFormatted {
  String? medianHouseholdIncome;
  String? perCapitaIncome;
  String? medianHomeValue;
  String? medianRent;

  CitydemographicsDataFormatted({
    this.medianHouseholdIncome,
    this.perCapitaIncome,
    this.medianHomeValue,
    this.medianRent,
  });

  factory CitydemographicsDataFormatted.fromJson(Map<String, dynamic> json) => CitydemographicsDataFormatted(
      medianHouseholdIncome: json['medianHouseholdIncome'],
      perCapitaIncome: json['perCapitaIncome'],
      medianHomeValue: json['medianHomeValue'],
      medianRent: json['medianRent'],
    );
}

class CitydemographicsDataDetails {
  num? households;
  CitydemographicsDataDetailsAge? age;
  CitydemographicsDataDetailsCommute? commute;
  num? broadbandPct;
  num? healthInsuredPct;
  num? povertyRate;
  num? otherLanguagePct;
  num? veteranPct;
  num? giniIndex;
  num? medianYearBuilt;
  num? rentBurdenPct;

  CitydemographicsDataDetails({
    this.households,
    this.age,
    this.commute,
    this.broadbandPct,
    this.healthInsuredPct,
    this.povertyRate,
    this.otherLanguagePct,
    this.veteranPct,
    this.giniIndex,
    this.medianYearBuilt,
    this.rentBurdenPct,
  });

  factory CitydemographicsDataDetails.fromJson(Map<String, dynamic> json) => CitydemographicsDataDetails(
      households: json['households'],
      age: json['age'] != null ? CitydemographicsDataDetailsAge.fromJson(json['age']) : null,
      commute: json['commute'] != null ? CitydemographicsDataDetailsCommute.fromJson(json['commute']) : null,
      broadbandPct: json['broadbandPct'],
      healthInsuredPct: json['healthInsuredPct'],
      povertyRate: json['povertyRate'],
      otherLanguagePct: json['otherLanguagePct'],
      veteranPct: json['veteranPct'],
      giniIndex: json['giniIndex'],
      medianYearBuilt: json['medianYearBuilt'],
      rentBurdenPct: json['rentBurdenPct'],
    );
}

class CitydemographicsDataDetailsAge {
  num? under18Pct;
  num? over65Pct;

  CitydemographicsDataDetailsAge({
    this.under18Pct,
    this.over65Pct,
  });

  factory CitydemographicsDataDetailsAge.fromJson(Map<String, dynamic> json) => CitydemographicsDataDetailsAge(
      under18Pct: json['under18Pct'],
      over65Pct: json['over65Pct'],
    );
}

class CitydemographicsDataDetailsCommute {
  num? meanMinutes;
  num? driveAlonePct;
  num? publicTransitPct;
  num? walkedPct;
  num? workFromHomePct;

  CitydemographicsDataDetailsCommute({
    this.meanMinutes,
    this.driveAlonePct,
    this.publicTransitPct,
    this.walkedPct,
    this.workFromHomePct,
  });

  factory CitydemographicsDataDetailsCommute.fromJson(Map<String, dynamic> json) => CitydemographicsDataDetailsCommute(
      meanMinutes: json['meanMinutes'],
      driveAlonePct: json['driveAlonePct'],
      publicTransitPct: json['publicTransitPct'],
      walkedPct: json['walkedPct'],
      workFromHomePct: json['workFromHomePct'],
    );
}

class CitydemographicsRequest {
  String city;
  String? state;
  bool? details;

  CitydemographicsRequest({
    required this.city,
    this.state,
    this.details,
  });

  Map<String, dynamic> toJson() => {
      'city': city,
      if (state != null) 'state': state,
      if (details != null) 'details': details,
    };
}
