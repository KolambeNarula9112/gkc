class CustomerLoanDetailModel {
  List<Customer>? customer;
  List<ReportMajorCustomers>? reportMajorCustomers;
  List<ReportMajorCustomers>? reportMajorSuppliers;
  List<ReportMajorCustomers>? reportReferences;
  List<FirmRegistration>? firmRegistration;
  List<InvestmentDetails>? investmentDetails;
  List<FinancialDetails>? financialDetails;
  List<OtherDetails>? otherDetails;

  CustomerLoanDetailModel(
      {this.customer,
      this.reportMajorCustomers,
      this.reportMajorSuppliers,
      this.reportReferences,
      this.firmRegistration,
      this.investmentDetails,
      this.financialDetails,
      this.otherDetails});

  CustomerLoanDetailModel.fromJson(Map<String, dynamic> json) {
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
      });
    }
    if (json['investment_details'] != null) {
      investmentDetails = <InvestmentDetails>[];
      json['investment_details'].forEach((v) {
        investmentDetails!.add(InvestmentDetails.fromJson(v));
      });
    }
    if (json['financial_details'] != null) {
      financialDetails = <FinancialDetails>[];
      json['financial_details'].forEach((v) {
        financialDetails!.add(FinancialDetails.fromJson(v));
      });
    }
    if (json['other_details'] != null) {
      otherDetails = <OtherDetails>[];
      json['other_details'].forEach((v) {
        otherDetails!.add(OtherDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (customer != null) {
      data['customer'] = customer!.map((v) => v.toJson()).toList();
    }
    if (reportMajorCustomers != null) {
      data['report_major_customers'] = reportMajorCustomers!.map((v) => v.toJson()).toList();
    }
    if (reportMajorSuppliers != null) {
      data['report_major_suppliers'] = reportMajorSuppliers!.map((v) => v.toJson()).toList();
    }
    if (reportReferences != null) {
      data['report_references'] = reportReferences!.map((v) => v.toJson()).toList();
    }
    if (firmRegistration != null) {
      data['firm_registration'] = firmRegistration!.map((v) => v.toJson()).toList();
    }
    if (investmentDetails != null) {
      data['investment_details'] = investmentDetails!.map((v) => v.toJson()).toList();
    }
    if (financialDetails != null) {
      data['financial_details'] = financialDetails!.map((v) => v.toJson()).toList();
    }
    if (otherDetails != null) {
      data['other_details'] = otherDetails!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Customer {
  String? bankId;
  String? bankName;
  var customerId;
  String? losNo;
  String? loanAmount;
  String? typeOfLoan;
  String? personContacted;
  String? pcContactNo;
  String? officeAddress;
  String? entityType;
  String? assets;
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
    bankId = json['bank_id'] ?? "";
    bankName = json['bank_name'] ?? "";
    customerId = json['customer_id'] ?? "";
    losNo = json['los_no'] ?? "";
    loanAmount = json['loan_amount'] ?? "";
    typeOfLoan = json['type_of_loan'] ?? "";
    personContacted = json['person_contacted'] ?? "";
    pcContactNo = json['pc_contact_no'] ?? "";
    officeAddress = json['office_address'] ?? "";
    entityType = json['entity_type'] ?? "";
    assets = json['assets'] ?? "";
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
    data['assets'] = assets;
    data['company_name'] = companyName;
    return data;
  }
}

class ReportMajorCustomers {
  var id;
  var reportId;
  var customerId;
  String? name;
  String? email;
  String? phone;
  String? relationshipYear;
  String? location;
  String? createdAt;
  String? updatedAt;

  ReportMajorCustomers(
      {this.id,
      this.reportId,
      this.customerId,
      this.name,
      this.email,
      this.phone,
      this.relationshipYear,
      this.location,
      this.createdAt,
      this.updatedAt});

  ReportMajorCustomers.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? "";
    reportId = json['report_id'] ?? "";
    customerId = json['customer_id'] ?? "";
    name = json['name'] ?? "";
    email = json['email'] ?? "";
    phone = json['phone'] ?? "";
    relationshipYear = json['relationship_year'] ?? "";
    location = json['location'] ?? "";
    createdAt = json['created_at'] ?? "";
    updatedAt = json['updated_at'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['report_id'] = reportId;
    data['customer_id'] = customerId;
    data['name'] = name;
    data['email'] = email;
    data['phone'] = phone;
    data['relationship_year'] = relationshipYear;
    data['location'] = location;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class FirmRegistration {
  var customerId;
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
      this.businessStabilityYears});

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
  String? monthlySaleWithMargin;
  String? siteLandmark;
  String? propertyMortgagedDetails;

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
      this.propertyMortgagedDetails});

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
    return data;
  }
}

class FinancialDetails {
  var customerId;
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
  var customerId;
  String? otherSourceOfIncome;
  String? loanFor;
  String? pdAddress;
  String? propertyRentOwn;
  String? areaAndMVOfTheProperty;
  String? propertType;
  String? otherObservations;
  String? specifyReason;
  String? branch;
  String? pdStatus;

  OtherDetails(
      {this.customerId,
      this.otherSourceOfIncome,
      this.loanFor,
      this.pdAddress,
      this.propertyRentOwn,
      this.areaAndMVOfTheProperty,
      this.propertType,
      this.otherObservations,
      this.specifyReason,
      this.branch,
      this.pdStatus});

  OtherDetails.fromJson(Map<String, dynamic> json) {
    customerId = json['customer_id'] ?? "";
    otherSourceOfIncome = json['other_source_of_income'] ?? "";
    loanFor = json['loan_for'] ?? "";
    pdAddress = json['pd_address'] ?? "";
    propertyRentOwn = json['property_rent_own'] ?? "";
    areaAndMVOfTheProperty = json['area_and_m_v_of_the_property'] ?? "";
    propertType = json['propert_type'] ?? "";
    otherObservations = json['other_observations'] ?? "";
    specifyReason = json['specify_reason'] ?? "";
    branch = json['branch'] ?? "";
    pdStatus = json['pd_status'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['customer_id'] = customerId;
    data['other_source_of_income'] = otherSourceOfIncome;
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
