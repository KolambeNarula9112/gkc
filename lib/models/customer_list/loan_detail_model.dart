class LoanDetailModel {
  List<Customer>? customer;
  List<ReportMajorCustomers>? reportMajorCustomers;
  List<ReportMajorCustomers>? reportMajorSuppliers;
  List<ReportMajorCustomers>? reportReferences;
  List<FirmRegistration>? firmRegistration;
  List<InvestmentDetails>? investmentDetails;
  List<FinancialDetails>? financialDetails;
  List<OtherDetails>? otherDetails;
  List<ReportDetails>? reportDetails;

  LoanDetailModel(
      {this.customer,
      this.reportMajorCustomers,
      this.reportMajorSuppliers,
      this.reportReferences,
      this.firmRegistration,
      this.investmentDetails,
      this.financialDetails,
      this.otherDetails,
      this.reportDetails});

  LoanDetailModel.fromJson(Map<String, dynamic> json) {
    print("ACUAL LOAN RES:  $json");
    if (json['customer'] != null) {
      customer = <Customer>[];
      json['customer'].forEach((v) {
        customer!.add(Customer.fromJson(v));
      });
    }
    if (json['report_major_customers'] != null) {
      reportMajorCustomers = <ReportMajorCustomers>[];
      json['report_major_customers'].forEach((v) {
        reportMajorCustomers!.add(ReportMajorCustomers.fromJson(v));
      });
    }
    if (json['report_major_suppliers'] != null) {
      reportMajorSuppliers = <ReportMajorCustomers>[];
      json['report_major_suppliers'].forEach((v) {
        reportMajorSuppliers!.add(ReportMajorCustomers.fromJson(v));
      });
    }
    if (json['report_references'] != null) {
      reportReferences = <ReportMajorCustomers>[];
      json['report_references'].forEach((v) {
        reportReferences!.add(ReportMajorCustomers.fromJson(v));
      });
    }
    if (json['firm_registration'] != null) {
      firmRegistration = <FirmRegistration>[];
      json['firm_registration'].forEach((v) {
            firmRegistration!.add(FirmRegistration.fromJson(v));
          }) ??
          [];
    }
    if (json['investment_details'] != null) {
      investmentDetails = <InvestmentDetails>[];
      json['investment_details'].forEach((v) {
            investmentDetails!.add(InvestmentDetails.fromJson(v));
          }) ??
          [];
    }
    if (json['financial_details'] != null) {
      financialDetails = <FinancialDetails>[];
      json['financial_details'].forEach((v) {
            financialDetails!.add(FinancialDetails.fromJson(v));
          }) ??
          [];
    }
    if (json['other_details'] != null) {
      otherDetails = <OtherDetails>[];
      json['other_details'].forEach((v) {
            otherDetails!.add(OtherDetails.fromJson(v));
          }) ??
          [];
    }
    if (json['report_details'] != null) {
      reportDetails = <ReportDetails>[];
      json['report_details'].forEach((v) {
            reportDetails!.add(ReportDetails.fromJson(v));
          }) ??
          [];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (customer != null) {
      data['customer'] = customer!.map((v) => v.toJson()).toList();
    }
    if (reportMajorCustomers != null) {
      data['report_major_customers'] =
          reportMajorCustomers!.map((v) => v.toJson()).toList();
    }
    if (reportMajorSuppliers != null) {
      data['report_major_suppliers'] =
          reportMajorSuppliers!.map((v) => v.toJson()).toList();
    }
    if (reportReferences != null) {
      data['report_references'] =
          reportReferences!.map((v) => v.toJson()).toList();
    }
    if (firmRegistration != null) {
      data['firm_registration'] =
          firmRegistration!.map((v) => v.toJson()).toList();
    }
    if (investmentDetails != null) {
      data['investment_details'] =
          investmentDetails!.map((v) => v.toJson()).toList();
    }
    if (financialDetails != null) {
      data['financial_details'] =
          financialDetails!.map((v) => v.toJson()).toList();
    }
    if (otherDetails != null) {
      data['other_details'] = otherDetails!.map((v) => v.toJson()).toList();
    }
    if (reportDetails != null) {
      data['report_details'] = reportDetails!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Customer {
  String? bankId;
  String? bankName;
  int? customerId;
  String? fatherName;
  String? motherName;
  String? email;
  String? contact_1;
  String? contact_2;
  String? maritalStatus;
  String? gender;
  String? occupation;
  String? salary;
  String? description;
  DateTime? dob;
  String? losNo;
  String? loanAmount;
  String? typeOfLoan;
  String? personContacted;
  String? pcContactNo;
  String? officeAddress;
  String? entityType;
  List<Assets>? assets;
  String? companyName;

  Customer(
      {this.bankId,
      this.bankName,
      this.customerId,
      this.losNo,
      this.loanAmount,
      this.typeOfLoan,
      this.personContacted,
      this.pcContactNo,
      this.officeAddress,
      this.entityType,
      this.assets,
      this.companyName});

  Customer.fromJson(Map<String, dynamic> json) {
    print("RESPONSE JSON : $json");

    bankId = json['bank_id'] ?? "";
    bankName = json['bank_name'] ?? "";
    customerId = json['customer_id'] ?? "";
    losNo = json['los_no'] ?? "";
    loanAmount = json['requested_loan_amount'] ?? "";
    typeOfLoan = json['loan_type'] ?? "";
    // personContacted = json['person_contacted'] ?? "";
    // pcContactNo = json['pc_contact_no'] ?? "";
    officeAddress = json['office_address'] ?? "";
    entityType = json['entity_type'] ?? "";
    if (json['assets'] != null) {
      assets = <Assets>[];
      json['assets'].forEach((v) {
            assets!.add(Assets.fromJson(v));
          }) ??
          "";
    }
    companyName = json['company_name'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['bank_id'] = bankId;
    data['bank_name'] = bankName;
    data['customer_id'] = customerId;
    data['los_no'] = losNo;
    data['loan_amount'] = loanAmount;
    data['type_of_loan'] = typeOfLoan;
    data['person_contacted'] = personContacted;
    data['pc_contact_no'] = pcContactNo;
    data['office_address'] = officeAddress;
    data['entity_type'] = entityType;
    if (assets != null) {
      data['assets'] = assets!.map((v) => v.toJson()).toList();
    }
    data['company_name'] = companyName;
    return data;
  }
}

class Assets {
  String? assetName;
  bool? status;

  Assets({this.assetName, this.status});

  Assets.fromJson(Map<String, dynamic> json) {
    assetName = json['asset_name'] ?? "";
    status = json['status'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['asset_name'] = assetName;
    data['status'] = status;
    return data;
  }
}

class ReportMajorCustomers {
  var id;
  String? customerId;
  String? reportId;
  String? name;
  String? email;
  String? phone;
  String? contactDetails;
  String? relationshipYear;
  String? location;
  String? createdAt;
  String? updatedAt;

  ReportMajorCustomers(
      {this.id,
      this.customerId,
      this.reportId,
      this.name,
      this.email,
      this.phone,
      this.contactDetails,
      this.relationshipYear,
      this.location,
      this.createdAt,
      this.updatedAt});

  ReportMajorCustomers.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? "";
    customerId = json['customer_id'] ?? "";
    reportId = json['report_id'] ?? "";
    name = json['name'] ?? "";
    email = json['email'] ?? "";
    phone = json['phone'] ?? "";
    contactDetails = json['contact_details'] ?? "";
    relationshipYear = json['relationship_year'] ?? "";
    location = json['location'] ?? "";
    createdAt = json['created_at'] ?? "";
    updatedAt = json['updated_at'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['customer_id'] = customerId;
    data['report_id'] = reportId;
    data['name'] = name;
    data['email'] = email;
    data['phone'] = phone;
    data['contact_details'] = contactDetails;
    data['relationship_year'] = relationshipYear;
    data['location'] = location;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class FirmRegistration {
  String? customerId;
  String? isApplicantsOtherFirm;
  String? shareHoldinPattern;
  String? gstinNo;
  String? panNo;
  String? aadharNo;
  String? membershipNo;
  String? mcrNo;
  String? mcNo;
  String? bcNo;
  String? idNo;
  String? hospitalRegNo;
  var isSeenEmpAttendanceReg;
  var isSeenElecBill;
  var isSeenRentAgreement;
  var isSeenSalarySlip;
  var isSeenIdCard;
  String? businessStabilityYears;
  String? typeOfOffceDescription;

  FirmRegistration(
      {this.customerId,
      this.isApplicantsOtherFirm,
      this.shareHoldinPattern,
      this.gstinNo,
      this.panNo,
      this.aadharNo,
      this.membershipNo,
      this.mcrNo,
      this.mcNo,
      this.bcNo,
      this.idNo,
      this.hospitalRegNo,
      this.isSeenEmpAttendanceReg,
      this.isSeenElecBill,
      this.isSeenRentAgreement,
      this.isSeenSalarySlip,
      this.isSeenIdCard,
      this.businessStabilityYears,
      this.typeOfOffceDescription});

  FirmRegistration.fromJson(Map<String, dynamic> json) {
    customerId = json['customer_id'] ?? "";
    isApplicantsOtherFirm = json['is_applicants_other_firm'] ?? "";
    shareHoldinPattern = json['share_holdin_pattern'] ?? "";
    gstinNo = json['gstin_no'] ?? "";
    panNo = json['pan_no'] ?? "";
    aadharNo = json['aadhar_no'] ?? "";
    membershipNo = json['membership_no'] ?? "";
    mcrNo = json['mcr_no'] ?? "";
    mcNo = json['mc_no'] ?? "";
    bcNo = json['bc_no'] ?? "";
    idNo = json['id_no'] ?? "";
    hospitalRegNo = json['hospital_reg_no'] ?? "";
    isSeenEmpAttendanceReg = json['is_seen_emp_attendance_reg'] ?? "";
    isSeenElecBill = json['is_seen_elec_bill'] ?? "";
    isSeenRentAgreement = json['is_seen_rent_agreement'] ?? "";
    isSeenSalarySlip = json['is_seen_salary_slip'] ?? "";
    isSeenIdCard = json['is_seen_id_card'] ?? "";
    businessStabilityYears = json['business_stability_years'] ?? "";
    typeOfOffceDescription = json['type_of_offce_description'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['customer_id'] = customerId;
    data['is_applicants_other_firm'] = isApplicantsOtherFirm;
    data['share_holdin_pattern'] = shareHoldinPattern;
    data['gstin_no'] = gstinNo;
    data['pan_no'] = panNo;
    data['aadhar_no'] = aadharNo;
    data['membership_no'] = membershipNo;
    data['mcr_no'] = mcrNo;
    data['mc_no'] = mcNo;
    data['bc_no'] = bcNo;
    data['id_no'] = idNo;
    data['hospital_reg_no'] = hospitalRegNo;
    data['is_seen_emp_attendance_reg'] = isSeenEmpAttendanceReg;
    data['is_seen_elec_bill'] = isSeenElecBill;
    data['is_seen_rent_agreement'] = isSeenRentAgreement;
    data['is_seen_salary_slip'] = isSeenSalarySlip;
    data['is_seen_id_card'] = isSeenIdCard;
    data['business_stability_years'] = businessStabilityYears;
    data['type_of_offce_description'] = typeOfOffceDescription;
    return data;
  }
}

class InvestmentDetails {
  var customerId;
  String? invProperty;
  String? invInsurance;
  String? invFd;
  String? invChitFund;
  String? invPoSaving;
  String? invMf;
  String? officePhysicalDescription;
  var monthlySaleWithMargin;
  String? siteLandmark;
  String? propertyMortgagedDetails;
  String? manufacturingProcess;

  InvestmentDetails(
      {this.customerId,
      this.invProperty,
      this.invInsurance,
      this.invFd,
      this.invChitFund,
      this.invPoSaving,
      this.invMf,
      this.officePhysicalDescription,
      this.monthlySaleWithMargin,
      this.siteLandmark,
      this.propertyMortgagedDetails,
      this.manufacturingProcess});

  InvestmentDetails.fromJson(Map<String, dynamic> json) {
    customerId = json['customer_id'] ?? "";
    invProperty = json['inv_property'] ?? "";
    invInsurance = json['inv_insurance'] ?? "";
    invFd = json['inv_fd'] ?? "";
    invChitFund = json['inv_chit_fund'] ?? "";
    invPoSaving = json['inv_po_saving'] ?? "";
    invMf = json['inv_mf'] ?? "";
    officePhysicalDescription = json['office_physical_description'] ?? "";
    monthlySaleWithMargin = json['monthly_sale_with_margin'] ?? "";
    siteLandmark = json['site_landmark'] ?? "";
    propertyMortgagedDetails = json['property_mortgaged_details'] ?? "";
    manufacturingProcess = json['manufacturing_process'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['customer_id'] = customerId;
    data['inv_property'] = invProperty;
    data['inv_insurance'] = invInsurance;
    data['inv_fd'] = invFd;
    data['inv_chit_fund'] = invChitFund;
    data['inv_po_saving'] = invPoSaving;
    data['inv_mf'] = invMf;
    data['office_physical_description'] = officePhysicalDescription;
    data['monthly_sale_with_margin'] = monthlySaleWithMargin;
    data['site_landmark'] = siteLandmark;
    data['property_mortgaged_details'] = propertyMortgagedDetails;
    data['manufacturing_process'] = manufacturingProcess;
    return data;
  }
}

class FinancialDetails {
  String? customerId;
  String? yearlyTurnover;
  String? fyTurnover;
  String? currentTurnover;
  String? avgMonthlyPurchase;
  String? conveyanceExpenses;
  String? monthlyInsurancePremium;
  String? yearlyProfit;
  String? debtorsCollectionPeriod;
  String? creaditorsPaymentsPeriod;
  String? currentDebtorsOutstanding;
  String? currentCreditorsOutstandigng;
  String? salesDone;
  String? monthlyExpenses;
  String? netMargins;
  String? gstPercentag;
  String? latestGstReturn;
  String? levelOfStockSeen;
  String? noOfStaff;
  String? actualStaffSeen;
  String? otherSourceOfIncome;

  FinancialDetails(
      {this.customerId,
      this.yearlyTurnover,
      this.fyTurnover,
      this.currentTurnover,
      this.avgMonthlyPurchase,
      this.conveyanceExpenses,
      this.monthlyInsurancePremium,
      this.yearlyProfit,
      this.debtorsCollectionPeriod,
      this.creaditorsPaymentsPeriod,
      this.currentDebtorsOutstanding,
      this.currentCreditorsOutstandigng,
      this.salesDone,
      this.monthlyExpenses,
      this.netMargins,
      this.gstPercentag,
      this.latestGstReturn,
      this.levelOfStockSeen,
      this.noOfStaff,
      this.actualStaffSeen,
      this.otherSourceOfIncome});

  FinancialDetails.fromJson(Map<String, dynamic> json) {
    customerId = json['customer_id'] ?? "";
    yearlyTurnover = json['yearly_turnover'] ?? "";
    fyTurnover = json['fy_turnover'] ?? "";
    currentTurnover = json['current_turnover'] ?? "";
    avgMonthlyPurchase = json['avg_monthly_purchase'] ?? "";
    conveyanceExpenses = json['conveyance_expenses'] ?? "";
    monthlyInsurancePremium = json['monthly_insurance_premium'] ?? "";
    yearlyProfit = json['yearly_profit'] ?? "";
    debtorsCollectionPeriod = json['debtors_collection_period'] ?? "";
    creaditorsPaymentsPeriod = json['creaditors_payments_period'] ?? "";
    currentDebtorsOutstanding = json['current_debtors_outstanding'] ?? "";
    currentCreditorsOutstandigng = json['current_creditors_outstandigng'] ?? "";
    salesDone = json['sales_done'] ?? "";
    monthlyExpenses = json['monthly_expenses'] ?? "";
    netMargins = json['net_margins'] ?? "";
    gstPercentag = json['gst_percentag'] ?? "";
    latestGstReturn = json['latest_gst_return'] ?? "";
    levelOfStockSeen = json['level_of_stock_seen'] ?? "";
    noOfStaff = json['no_of_staff'] ?? "";
    actualStaffSeen = json['actual_staff_seen'] ?? "";
    otherSourceOfIncome = json['other_source_of_income'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['customer_id'] = customerId;
    data['yearly_turnover'] = yearlyTurnover;
    data['fy_turnover'] = fyTurnover;
    data['current_turnover'] = currentTurnover;
    data['avg_monthly_purchase'] = avgMonthlyPurchase;
    data['conveyance_expenses'] = conveyanceExpenses;
    data['monthly_insurance_premium'] = monthlyInsurancePremium;
    data['yearly_profit'] = yearlyProfit;
    data['debtors_collection_period'] = debtorsCollectionPeriod;
    data['creaditors_payments_period'] = creaditorsPaymentsPeriod;
    data['current_debtors_outstanding'] = currentDebtorsOutstanding;
    data['current_creditors_outstandigng'] = currentCreditorsOutstandigng;
    data['sales_done'] = salesDone;
    data['monthly_expenses'] = monthlyExpenses;
    data['net_margins'] = netMargins;
    data['gst_percentag'] = gstPercentag;
    data['latest_gst_return'] = latestGstReturn;
    data['level_of_stock_seen'] = levelOfStockSeen;
    data['no_of_staff'] = noOfStaff;
    data['actual_staff_seen'] = actualStaffSeen;
    data['other_source_of_income'] = otherSourceOfIncome;
    return data;
  }
}

class OtherDetails {
  String? customerId;
  String? loanFor;
  String? pdAddress;
  String? propertyRentOwn;
  String? areaAndMVOfTheProperty;
  String? propertType;
  String? otherObservations;
  String? specifyReason;
  String? DedupCtrl;
  String? branch;
  String? pdStatus;
  String? remark1;
  String? remark2;
  String? remark3;
  String? remark4;
  String? remark5;

  OtherDetails(
      {this.customerId,
      this.loanFor,
      this.pdAddress,
      this.DedupCtrl,
      this.propertyRentOwn,
      this.areaAndMVOfTheProperty,
      this.propertType,
      this.otherObservations,
      this.specifyReason,
      this.branch,
      this.pdStatus,
      this.remark1,
      this.remark2,
      this.remark3,
      this.remark4,
      this.remark5});

  OtherDetails.fromJson(Map<String, dynamic> json) {
    customerId = json['customer_id'] ?? "";
    loanFor = json['loan_for'] ?? "";
    DedupCtrl = json['DedupCtrl'] ?? "";
    pdAddress = json['pd_address'] ?? "";
    propertyRentOwn = json['property_rent_own'] ?? "";
    areaAndMVOfTheProperty = json['area_and_m_v_of_the_property'] ?? "";
    propertType = json['propert_type'] ?? "";
    otherObservations = json['other_observations'] ?? "";
    specifyReason = json['specify_reason'] ?? "";
    branch = json['branch'] ?? "";
    pdStatus = json['pd_status'] ?? "";
    remark1 = json['remark1'] ?? "";
    remark2 = json['remark2'] ?? "";
    remark3 = json['remark3'] ?? "";
    remark4 = json['remark4'] ?? "";
    remark5 = json['remark5'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['customer_id'] = customerId;
    data['DedupCtrl'] = DedupCtrl;
    data['loan_for'] = loanFor;
    data['pd_address'] = pdAddress;
    data['property_rent_own'] = propertyRentOwn;
    data['area_and_m_v_of_the_property'] = areaAndMVOfTheProperty;
    data['propert_type'] = propertType;
    data['other_observations'] = otherObservations;
    data['specify_reason'] = specifyReason;
    data['branch'] = branch;
    data['pd_status'] = pdStatus;
    return data;
  }
}

class ReportDetails {
  var id;
  var customerId;
  var bankDetailsId;
  var businessIncomeId;
  var customersReferenceId;
  var existingLoanId;
  var financialDetailsId;
  var majorCustomersId;
  var majorSuppliersId;
  var tpcCheckId;
  var bankNbfcName;
  var logo;
  var losNo;
  var loanAmount;
  var typeOfLoan;
  var personContacted;
  var pcContactNo;
  var pdPlace;
  var pdAddress;
  var isBusinessBoardSeen;
  var visitedAt;
  var entityType;
  var companyName;
  var companyDetails;
  var firmType;
  var isApplicantsOtherFirm;
  var shareHoldinPattern;
  var gstinNo;
  var panNo;
  var aadharNo;
  var membershipNo;
  var mcrNo;
  var mcNo;
  var bcNo;
  var idNo;
  var hospitalRegNo;
  var isSeenEmpAttendanceReg;
  var isSeenElecBill;
  var isSeenRentAgreement;
  var isSeenSalarySlip;
  var isSeenIdCard;
  var businessStabilityYears;
  var isParentalStarted;
  var applicantBussineExperience;
  var typeOfOffceDescription;
  var natureOfBusiness;
  var branch;
  var isSmartPhone;
  var isWashingMachine;
  var isComputer;
  var isCar;
  var carRacNo;
  var isTwoWheeler;
  var isAc;
  var isFridge;
  var isInduction;
  var invProperty;
  var invInsurance;
  var invFd;
  var invChitFund;
  var invPoSaving;
  var invMf;
  var manufacturingProcess;
  var officePhysicalDescription;
  var officeAddress;
  var activityObservation;
  var monthlySaleWithMargin;
  var areaAndMVOfTheProperty;
  var propertyMortgagedDetails;
  var mainProductEndUserSame;
  var siteLandmark;
  var deadupStatus;
  var pdStatus;
  var otherSourceOfIncome;
  var endUseOfLoanFund;
  var propertType;
  var loanFor;
  var propertyRentOwn;
  var specifyReason;
  var majorObservation;
  var otherObservations;
  var isPhotoAllowed;
  var verifiedBy;
  var createdAt;
  var updatedAt;
  //new added keys===========

  var networtDetailsAssetsOwnedCtrl;
  var salesCntl;
  var receiptsCntl;
  var totalMonthlyRevenueCntl;
  var purchasesCntl;
  var rentCntl;
  var employeesSalaryCntl;
  var utilityExpensesCntl;
  var conveyancePetrolCntl;
  var otherExpensesCntl;
  var totalMonthlyExpensesCntl;
  var finalExpensesCntl;
  var natureOfBusinessCtrl;
  var branchCtrl;
  var levelOfActivityCtrl;
  var carNameCtrl;
  var DedupCtrl;
  var twoWheeler;
  var marketValueCtnl;
  var businessStabilityCtnl;
  var verifiedDuringPDCntl;
  var tPCCheckCtrl;
  var netWortDetailsCtnl;
  var pdConductedCntl;
  var businessBoardSeenCntl;
  var dateOfVisitTimeCntl;
  var otherFirmPartnersCntl;
  var shareHoldingPatternCtnl;
  var mainProductCtrl;
  var noOfCustomerCtrl;
  var noOfSupplierCtrl;

  List<BankingDetails>? bankingDetails;
  List<CapitalFacility>? capitalFacility;
  ReportDetails(
      {this.id,
      this.networtDetailsAssetsOwnedCtrl,
      this.DedupCtrl,
      this.finalExpensesCntl,
      this.mainProductCtrl,
      this.noOfCustomerCtrl,
      this.noOfSupplierCtrl,
      this.salesCntl,
      this.receiptsCntl,
      this.totalMonthlyRevenueCntl,
      this.purchasesCntl,
      this.rentCntl,
      this.employeesSalaryCntl,
      this.utilityExpensesCntl,
      this.conveyancePetrolCntl,
      this.otherExpensesCntl,
      this.totalMonthlyExpensesCntl,
      this.natureOfBusinessCtrl,
      this.branchCtrl,
      this.levelOfActivityCtrl,
      this.bankingDetails,
      this.capitalFacility,
      this.carNameCtrl,
      this.twoWheeler,
      this.marketValueCtnl,
      this.businessStabilityCtnl,
      this.verifiedDuringPDCntl,
      this.tPCCheckCtrl,
      this.netWortDetailsCtnl,
      this.pdConductedCntl,
      this.businessBoardSeenCntl,
      this.dateOfVisitTimeCntl,
      this.otherFirmPartnersCntl,
      this.shareHoldingPatternCtnl,
      this.customerId,
      this.bankDetailsId,
      this.businessIncomeId,
      this.customersReferenceId,
      this.existingLoanId,
      this.financialDetailsId,
      this.majorCustomersId,
      this.majorSuppliersId,
      this.tpcCheckId,
      this.bankNbfcName,
      this.logo,
      this.losNo,
      this.loanAmount,
      this.typeOfLoan,
      this.personContacted,
      this.pcContactNo,
      this.pdPlace,
      this.pdAddress,
      this.isBusinessBoardSeen,
      this.visitedAt,
      this.entityType,
      this.companyName,
      this.companyDetails,
      this.firmType,
      this.isApplicantsOtherFirm,
      this.shareHoldinPattern,
      this.gstinNo,
      this.panNo,
      this.aadharNo,
      this.membershipNo,
      this.mcrNo,
      this.mcNo,
      this.bcNo,
      this.idNo,
      this.hospitalRegNo,
      this.isSeenEmpAttendanceReg,
      this.isSeenElecBill,
      this.isSeenRentAgreement,
      this.isSeenSalarySlip,
      this.isSeenIdCard,
      this.businessStabilityYears,
      this.isParentalStarted,
      this.applicantBussineExperience,
      this.typeOfOffceDescription,
      this.natureOfBusiness,
      this.branch,
      this.isSmartPhone,
      this.isWashingMachine,
      this.isComputer,
      this.isCar,
      this.carRacNo,
      this.isTwoWheeler,
      this.isAc,
      this.isFridge,
      this.isInduction,
      this.invProperty,
      this.invInsurance,
      this.invFd,
      this.invChitFund,
      this.invPoSaving,
      this.invMf,
      this.manufacturingProcess,
      this.officePhysicalDescription,
      this.officeAddress,
      this.activityObservation,
      this.monthlySaleWithMargin,
      this.areaAndMVOfTheProperty,
      this.propertyMortgagedDetails,
      this.mainProductEndUserSame,
      this.siteLandmark,
      this.deadupStatus,
      this.pdStatus,
      this.otherSourceOfIncome,
      this.endUseOfLoanFund,
      this.propertType,
      this.loanFor,
      this.propertyRentOwn,
      this.specifyReason,
      this.majorObservation,
      this.otherObservations,
      this.isPhotoAllowed,
      this.verifiedBy,
      this.createdAt,
      this.updatedAt});

  ReportDetails.fromJson(Map<String, dynamic> json) {
    networtDetailsAssetsOwnedCtrl = json['networtDetailsAssetsOwnedCtrl'];
    mainProductCtrl = json['mainProductCtrl'];
    noOfCustomerCtrl = json['noOfCustomerCtrl'];
    DedupCtrl = json['DedupCtrl'];
    noOfSupplierCtrl = json['noOfSupplierCtrl'];
    finalExpensesCntl = json['finalExpensesCntl'];
    salesCntl = json['salesCntl'];
    receiptsCntl = json['receiptsCntl'];
    totalMonthlyRevenueCntl = json['totalMonthlyRevenueCntl'];
    purchasesCntl = json['PurchasesCntl'];
    rentCntl = json['RentCntl'];
    employeesSalaryCntl = json['employeesSalaryCntl'];
    utilityExpensesCntl = json['utilityExpensesCntl'];
    conveyancePetrolCntl = json['conveyancePetrolCntl'];
    otherExpensesCntl = json['otherExpensesCntl'];
    totalMonthlyExpensesCntl = json['totalMonthlyExpensesCntl'];
    natureOfBusinessCtrl = json['natureOfBusinessCtrl'];
    branchCtrl = json['BranchCtrl'];
    levelOfActivityCtrl = json['levelOfActivityCtrl'];
    if (json['bankingDetails'] != null) {
      bankingDetails = <BankingDetails>[];
      json['bankingDetails'].forEach((v) {
        bankingDetails!.add(new BankingDetails.fromJson(v));
      });
    }
    if (json['capitalFacility'] != null) {
      capitalFacility = <CapitalFacility>[];
      json['capitalFacility'].forEach((v) {
        capitalFacility!.add(new CapitalFacility.fromJson(v));
      });
    }
    carNameCtrl = json['carNameCtrl'];
    twoWheeler = json['twoWheeler'];
    marketValueCtnl = json['marketValueCtnl'];
    businessStabilityCtnl = json['businessStabilityCtnl'];
    verifiedDuringPDCntl = json['verifiedDuringPDCntl'];
    tPCCheckCtrl = json['TPCCheckCtrl'];
    netWortDetailsCtnl = json['netWortDetailsCtnl'];
    pdConductedCntl = json['pdConductedCntl'];
    businessBoardSeenCntl = json['businessBoardSeenCntl'];
    dateOfVisitTimeCntl = json['dateOfVisitTimeCntl'];
    otherFirmPartnersCntl = json['otherFirmPartnersCntl'];
    shareHoldingPatternCtnl = json['shareHoldingPatternCtnl'];
    id = json['id'] ?? "";
    customerId = json['customer_id'] ?? "";
    bankDetailsId = json['bank_details_id'] ?? "";
    businessIncomeId = json['business_income_id'] ?? "";
    customersReferenceId = json['customers_reference_id'] ?? "";
    existingLoanId = json['existing_loan_id'] ?? "";
    financialDetailsId = json['financial_details_id'] ?? "";
    majorCustomersId = json['major_customers_id'] ?? "";
    majorSuppliersId = json['major_suppliers_id'] ?? "";
    tpcCheckId = json['tpc_check_id'] ?? "";
    bankNbfcName = json['bank_nbfc_name'] ?? "";
    logo = json['logo'] ?? "";
    losNo = json['los_no'] ?? "";
    loanAmount = json['loan_amount'] ?? "";
    typeOfLoan = json['type_of_loan'] ?? "";
    personContacted = json['person_contacted'] ?? "";
    pcContactNo = json['pc_contact_no'] ?? "";
    pdPlace = json['pd_place'] ?? "";
    pdAddress = json['pd_address'] ?? "";
    isBusinessBoardSeen = json['is_business_board_seen'] ?? "";
    visitedAt = json['visited_at'] ?? "";
    entityType = json['entity_type'] ?? "";
    companyName = json['company_name'] ?? "";
    companyDetails = json['company_details'] ?? "";
    firmType = json['firm_type'] ?? "";
    isApplicantsOtherFirm = json['is_applicants_other_firm'] ?? "";
    shareHoldinPattern = json['share_holdin_pattern'] ?? "";
    gstinNo = json['gstin_no'] ?? "";
    panNo = json['pan_no'] ?? "";
    aadharNo = json['aadhar_no'] ?? "";
    membershipNo = json['membership_no'] ?? "";
    mcrNo = json['mcr_no'] ?? "";
    mcNo = json['mc_no'] ?? "";
    bcNo = json['bc_no'] ?? "";
    idNo = json['id_no'] ?? "";
    hospitalRegNo = json['hospital_reg_no'] ?? "";
    isSeenEmpAttendanceReg = json['is_seen_emp_attendance_reg'] ?? "";
    isSeenElecBill = json['is_seen_elec_bill'] ?? "";
    isSeenRentAgreement = json['is_seen_rent_agreement'] ?? "";
    isSeenSalarySlip = json['is_seen_salary_slip'] ?? "";
    isSeenIdCard = json['is_seen_id_card'] ?? "";
    businessStabilityYears = json['business_stability_years'] ?? "";
    isParentalStarted = json['is_parental_started'] ?? "";
    applicantBussineExperience = json['applicant_bussine_experience'] ?? "";
    typeOfOffceDescription = json['type_of_offce_description'] ?? "";
    natureOfBusiness = json['nature_of_business'] ?? "";
    branch = json['branch'] ?? "";
    isSmartPhone = json['is_smart_phone'] ?? "";
    isWashingMachine = json['is_washing_machine'] ?? "";
    isComputer = json['is_computer'] ?? "";
    isCar = json['is_car'] ?? "";
    carRacNo = json['car_rac_no'] ?? "";
    isTwoWheeler = json['is_two_wheeler'] ?? "";
    isAc = json['is_ac'] ?? "";
    isFridge = json['is_fridge'] ?? "";
    isInduction = json['is_induction'] ?? "";
    invProperty = json['inv_property'] ?? "";
    invInsurance = json['inv_insurance'] ?? "";
    invFd = json['inv_fd'] ?? "";
    invChitFund = json['inv_chit_fund'] ?? "";
    invPoSaving = json['inv_po_saving'] ?? "";
    invMf = json['inv_mf'] ?? "";
    manufacturingProcess = json['manufacturing_process'] ?? "";
    officePhysicalDescription = json['office_physical_description'] ?? "";
    officeAddress = json['office_address'] ?? "";
    activityObservation = json['activity_observation'] ?? "";
    monthlySaleWithMargin = json['monthly_sale_with_margin'] ?? "";
    areaAndMVOfTheProperty = json['area_and_m_v_of_the_property'] ?? "";
    propertyMortgagedDetails = json['property_mortgaged_details'] ?? "";
    mainProductEndUserSame = json['main_product_end_user_same'] ?? "";
    siteLandmark = json['site_landmark'] ?? "";
    deadupStatus = json['deadup_status'] ?? "";
    pdStatus = json['pd_status'] ?? "";
    otherSourceOfIncome = json['other_source_of_income'] ?? "";
    endUseOfLoanFund = json['end_use_of_loan_fund'] ?? "";
    propertType = json['propert_type'] ?? "";
    loanFor = json['loan_for'] ?? "";
    propertyRentOwn = json['property_rent_own'] ?? "";
    specifyReason = json['specify_reason'] ?? "";
    majorObservation = json['major_observation'] ?? "";
    otherObservations = json['other_observations'] ?? "";
    isPhotoAllowed = json['is_photo_allowed'] ?? "";
    verifiedBy = json['verified_by'] ?? "";
    createdAt = json['created_at'] ?? "";
    updatedAt = json['updated_at'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['finalExpensesCntl'] = this.finalExpensesCntl;
    data['DedupCtrl'] = this.DedupCtrl;
    data['networtDetailsAssetsOwnedCtrl'] = this.networtDetailsAssetsOwnedCtrl;
    data['mainProductCtrl'] = this.mainProductCtrl;
    data['noOfCustomerCtrl'] = this.noOfCustomerCtrl;
    data['noOfSupplierCtrl'] = this.noOfSupplierCtrl;
    data['salesCntl'] = this.salesCntl;
    data['receiptsCntl'] = this.receiptsCntl;
    data['totalMonthlyRevenueCntl'] = this.totalMonthlyRevenueCntl;
    data['PurchasesCntl'] = this.purchasesCntl;
    data['RentCntl'] = this.rentCntl;
    data['employeesSalaryCntl'] = this.employeesSalaryCntl;
    data['utilityExpensesCntl'] = this.utilityExpensesCntl;
    data['conveyancePetrolCntl'] = this.conveyancePetrolCntl;
    data['otherExpensesCntl'] = this.otherExpensesCntl;
    data['totalMonthlyExpensesCntl'] = this.totalMonthlyExpensesCntl;
    data['natureOfBusinessCtrl'] = this.natureOfBusinessCtrl;
    data['BranchCtrl'] = this.branchCtrl;
    data['levelOfActivityCtrl'] = this.levelOfActivityCtrl;
    if (this.bankingDetails != null) {
      data['bankingDetails'] =
          this.bankingDetails!.map((v) => v.toJson()).toList();
    }
    if (this.capitalFacility != null) {
      data['capitalFacility'] =
          this.capitalFacility!.map((v) => v.toJson()).toList();
    }
    data['carNameCtrl'] = this.carNameCtrl;
    data['twoWheeler'] = this.twoWheeler;
    data['marketValueCtnl'] = this.marketValueCtnl;
    data['businessStabilityCtnl'] = this.businessStabilityCtnl;
    data['verifiedDuringPDCntl'] = this.verifiedDuringPDCntl;
    data['TPCCheckCtrl'] = this.tPCCheckCtrl;
    data['netWortDetailsCtnl'] = this.netWortDetailsCtnl;
    data['pdConductedCntl'] = this.pdConductedCntl;
    data['businessBoardSeenCntl'] = this.businessBoardSeenCntl;
    data['dateOfVisitTimeCntl'] = this.dateOfVisitTimeCntl;
    data['otherFirmPartnersCntl'] = this.otherFirmPartnersCntl;
    data['shareHoldingPatternCtnl'] = this.shareHoldingPatternCtnl;

    data['id'] = id;
    data['customer_id'] = customerId;
    data['bank_details_id'] = bankDetailsId;
    data['business_income_id'] = businessIncomeId;
    data['customers_reference_id'] = customersReferenceId;
    data['existing_loan_id'] = existingLoanId;
    data['financial_details_id'] = financialDetailsId;
    data['major_customers_id'] = majorCustomersId;
    data['major_suppliers_id'] = majorSuppliersId;
    data['tpc_check_id'] = tpcCheckId;
    data['bank_nbfc_name'] = bankNbfcName;
    data['logo'] = logo;
    data['los_no'] = losNo;
    data['loan_amount'] = loanAmount;
    data['type_of_loan'] = typeOfLoan;
    data['person_contacted'] = personContacted;
    data['pc_contact_no'] = pcContactNo;
    data['pd_place'] = pdPlace;
    data['pd_address'] = pdAddress;
    data['is_business_board_seen'] = isBusinessBoardSeen;
    data['visited_at'] = visitedAt;
    data['entity_type'] = entityType;
    data['company_name'] = companyName;
    data['company_details'] = companyDetails;
    data['firm_type'] = firmType;
    data['is_applicants_other_firm'] = isApplicantsOtherFirm;
    data['share_holdin_pattern'] = shareHoldinPattern;
    data['gstin_no'] = gstinNo;
    data['pan_no'] = panNo;
    data['aadhar_no'] = aadharNo;
    data['membership_no'] = membershipNo;
    data['mcr_no'] = mcrNo;
    data['mc_no'] = mcNo;
    data['bc_no'] = bcNo;
    data['id_no'] = idNo;
    data['hospital_reg_no'] = hospitalRegNo;
    data['is_seen_emp_attendance_reg'] = isSeenEmpAttendanceReg;
    data['is_seen_elec_bill'] = isSeenElecBill;
    data['is_seen_rent_agreement'] = isSeenRentAgreement;
    data['is_seen_salary_slip'] = isSeenSalarySlip;
    data['is_seen_id_card'] = isSeenIdCard;
    data['business_stability_years'] = businessStabilityYears;
    data['is_parental_started'] = isParentalStarted;
    data['applicant_bussine_experience'] = applicantBussineExperience;
    data['type_of_offce_description'] = typeOfOffceDescription;
    data['nature_of_business'] = natureOfBusiness;
    data['branch'] = branch;
    data['is_smart_phone'] = isSmartPhone;
    data['is_washing_machine'] = isWashingMachine;
    data['is_computer'] = isComputer;
    data['is_car'] = isCar;
    data['car_rac_no'] = carRacNo;
    data['is_two_wheeler'] = isTwoWheeler;
    data['is_ac'] = isAc;
    data['is_fridge'] = isFridge;
    data['is_induction'] = isInduction;
    data['inv_property'] = invProperty;
    data['inv_insurance'] = invInsurance;
    data['inv_fd'] = invFd;
    data['inv_chit_fund'] = invChitFund;
    data['inv_po_saving'] = invPoSaving;
    data['inv_mf'] = invMf;
    data['manufacturing_process'] = manufacturingProcess;
    data['office_physical_description'] = officePhysicalDescription;
    data['office_address'] = officeAddress;
    data['activity_observation'] = activityObservation;
    data['monthly_sale_with_margin'] = monthlySaleWithMargin;
    data['area_and_m_v_of_the_property'] = areaAndMVOfTheProperty;
    data['property_mortgaged_details'] = propertyMortgagedDetails;
    data['main_product_end_user_same'] = mainProductEndUserSame;
    data['site_landmark'] = siteLandmark;
    data['deadup_status'] = deadupStatus;
    data['pd_status'] = pdStatus;
    data['other_source_of_income'] = otherSourceOfIncome;
    data['end_use_of_loan_fund'] = endUseOfLoanFund;
    data['propert_type'] = propertType;
    data['loan_for'] = loanFor;
    data['property_rent_own'] = propertyRentOwn;
    data['specify_reason'] = specifyReason;
    data['major_observation'] = majorObservation;
    data['other_observations'] = otherObservations;
    data['is_photo_allowed'] = isPhotoAllowed;
    data['verified_by'] = verifiedBy;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }

  @override
  String toString() {
    return 'ReportDetails{id: $id, customerId: $customerId, bankDetailsId: $bankDetailsId, businessIncomeId: $businessIncomeId, customersReferenceId: $customersReferenceId, existingLoanId: $existingLoanId, financialDetailsId: $financialDetailsId, majorCustomersId: $majorCustomersId, majorSuppliersId: $majorSuppliersId, tpcCheckId: $tpcCheckId, bankNbfcName: $bankNbfcName, logo: $logo, losNo: $losNo, loanAmount: $loanAmount, typeOfLoan: $typeOfLoan, personContacted: $personContacted, pcContactNo: $pcContactNo, pdPlace: $pdPlace, pdAddress: $pdAddress, isBusinessBoardSeen: $isBusinessBoardSeen, visitedAt: $visitedAt, entityType: $entityType, companyName: $companyName, companyDetails: $companyDetails, firmType: $firmType, isApplicantsOtherFirm: $isApplicantsOtherFirm, shareHoldinPattern: $shareHoldinPattern, gstinNo: $gstinNo, panNo: $panNo, aadharNo: $aadharNo, membershipNo: $membershipNo, mcrNo: $mcrNo, mcNo: $mcNo, bcNo: $bcNo, idNo: $idNo, hospitalRegNo: $hospitalRegNo, isSeenEmpAttendanceReg: $isSeenEmpAttendanceReg, isSeenElecBill: $isSeenElecBill, isSeenRentAgreement: $isSeenRentAgreement, isSeenSalarySlip: $isSeenSalarySlip, isSeenIdCard: $isSeenIdCard, businessStabilityYears: $businessStabilityYears, isParentalStarted: $isParentalStarted, applicantBussineExperience: $applicantBussineExperience, typeOfOffceDescription: $typeOfOffceDescription, natureOfBusiness: $natureOfBusiness, branch: $branch, isSmartPhone: $isSmartPhone, isWashingMachine: $isWashingMachine, isComputer: $isComputer, isCar: $isCar, carRacNo: $carRacNo, isTwoWheeler: $isTwoWheeler, isAc: $isAc, isFridge: $isFridge, isInduction: $isInduction, invProperty: $invProperty, invInsurance: $invInsurance, invFd: $invFd, invChitFund: $invChitFund, invPoSaving: $invPoSaving, invMf: $invMf, manufacturingProcess: $manufacturingProcess, officePhysicalDescription: $officePhysicalDescription, officeAddress: $officeAddress, activityObservation: $activityObservation, monthlySaleWithMargin: $monthlySaleWithMargin, areaAndMVOfTheProperty: $areaAndMVOfTheProperty, propertyMortgagedDetails: $propertyMortgagedDetails, mainProductEndUserSame: $mainProductEndUserSame, siteLandmark: $siteLandmark, deadupStatus: $deadupStatus, pdStatus: $pdStatus, otherSourceOfIncome: $otherSourceOfIncome, endUseOfLoanFund: $endUseOfLoanFund, propertType: $propertType, loanFor: $loanFor, propertyRentOwn: $propertyRentOwn, specifyReason: $specifyReason, majorObservation: $majorObservation, otherObservations: $otherObservations, isPhotoAllowed: $isPhotoAllowed, verifiedBy: $verifiedBy, createdAt: $createdAt, updatedAt: $updatedAt, networtDetailsAssetsOwnedCtrl: $networtDetailsAssetsOwnedCtrl, salesCntl: $salesCntl, receiptsCntl: $receiptsCntl, totalMonthlyRevenueCntl: $totalMonthlyRevenueCntl, purchasesCntl: $purchasesCntl, rentCntl: $rentCntl, employeesSalaryCntl: $employeesSalaryCntl, utilityExpensesCntl: $utilityExpensesCntl, conveyancePetrolCntl: $conveyancePetrolCntl, otherExpensesCntl: $otherExpensesCntl, totalMonthlyExpensesCntl: $totalMonthlyExpensesCntl, natureOfBusinessCtrl: $natureOfBusinessCtrl, branchCtrl: $branchCtrl, levelOfActivityCtrl: $levelOfActivityCtrl, carNameCtrl: $carNameCtrl, twoWheeler: $twoWheeler, marketValueCtnl: $marketValueCtnl, businessStabilityCtnl: $businessStabilityCtnl, verifiedDuringPDCntl: $verifiedDuringPDCntl, tPCCheckCtrl: $tPCCheckCtrl, netWortDetailsCtnl: $netWortDetailsCtnl, pdConductedCntl: $pdConductedCntl, businessBoardSeenCntl: $businessBoardSeenCntl, dateOfVisitTimeCntl: $dateOfVisitTimeCntl, otherFirmPartnersCntl: $otherFirmPartnersCntl, shareHoldingPatternCtnl: $shareHoldingPatternCtnl, bankingDetails: $bankingDetails, capitalFacility: $capitalFacility}';
  }
}

class BankingDetails {
  var bankName;
  var accountType;
  var accountNo;
  var branch;
  var nameHolder;

  BankingDetails(
      {this.bankName,
      this.accountType,
      this.accountNo,
      this.branch,
      this.nameHolder});

  BankingDetails.fromJson(Map<String, dynamic> json) {
    bankName = json['bankName'];
    accountType = json['accountType'];
    accountNo = json['accountNo'];
    branch = json['branch'];
    nameHolder = json['nameHolder'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bankName'] = this.bankName;
    data['accountType'] = this.accountType;
    data['accountNo'] = this.accountNo;
    data['branch'] = this.branch;
    data['nameHolder'] = this.nameHolder;
    return data;
  }

  @override
  String toString() {
    return '{"bankName": "${bankName}", "accountType": "${accountType}", "accountNo": "${accountNo}", "branch": "${branch}", "nameHolder": "${nameHolder}"}';
  }
}

class CapitalFacility {
  String? sNo;
  String? nameOfBank;
  String? monthlyEMI;
  String? typeOfLoan;
  String? eMILeft;

  CapitalFacility(
      {this.sNo,
      this.nameOfBank,
      this.monthlyEMI,
      this.typeOfLoan,
      this.eMILeft});

  CapitalFacility.fromJson(Map<String, dynamic> json) {
    sNo = json['sNo'];
    nameOfBank = json['nameOfBank'];
    monthlyEMI = json['monthlyEMI'];
    typeOfLoan = json['typeOfLoan'];
    eMILeft = json['eMILeft'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['sNo'] = this.sNo;
    data['nameOfBank'] = this.nameOfBank;
    data['monthlyEMI'] = this.monthlyEMI;
    data['typeOfLoan'] = this.typeOfLoan;
    data['eMILeft'] = this.eMILeft;
    return data;
  }
}

class BankParametersAll {
  List<BankParameters>? bank_parameters;
  BankParametersAll(this.bank_parameters);

  BankParametersAll.fromJson(Map<String, dynamic> json) {
    bank_parameters = [];
    json['bank_parameters'].forEach((v) {
      bank_parameters!.add(BankParameters.fromJson(v));
    });
  }
}

class BankParameters {
  int? bank_id;
  int? perameter_id;
  String? label_name;
  String? placeholder_name;
  int? is_mandatory;

  BankParameters(
      {this.bank_id,
      this.perameter_id,
      this.label_name,
      this.placeholder_name,
      this.is_mandatory});

  BankParameters.fromJson(Map<String, dynamic> json) {
    bank_id = json['bank_id'] ?? "";
    perameter_id = json['perameter_id'] ?? "";
    label_name = json['label_name'] ?? "";
    placeholder_name = json['placeholder_name'] ?? "";
    is_mandatory = json['is_mandatory'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['bank_id'] = bank_id;
    data['perameter_id'] = perameter_id;
    data['label_name'] = label_name;
    data['placeholder_name'] = placeholder_name;
    data['is_mandatory'] = is_mandatory;
    return data;
  }
}
