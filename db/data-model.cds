namespace contractmanagement;
using { cuid, managed, Currency } from '@sap/cds/common';

@assert.unique: { supplierCode: [supplierCode] }
entity Suppliers : cuid, managed {
  supplierCode: String(20) @mandatory;
  name: String(100);
  contactPerson: String(100);
  email: String(100);
  phone: String(20);
  address: String(255);
  status: String(10);
}

@assert.unique: { contractNumber: [contractNumber] }
entity PurchaseContracts : cuid, managed {
  contractNumber: String(20) @mandatory;
  title: String(200);
  startDate: Date;
  endDate: Date;
  contractValue: Decimal(15,2);
  Currency: Currency;
  terms: String(1000);
  status: String(20);
  supplier: Association to Suppliers;
}

entity ContractBudgets : cuid, managed {
  targetAmount: Decimal(15,2);
  Currency: Currency;
  spentAmount: Decimal(15,2);
  remainingAmount: Decimal(15,2) = (targetAmount - spentAmount) stored;
  utilizationPercentage: Decimal(5,2) = ((spentAmount / targetAmount) * 100) stored;
  status: String(20);
  lastModified: DateTime;
  contract: Association to PurchaseContracts;
}

