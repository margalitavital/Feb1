using { contractmanagement } from '../db/data-model.cds';

@path: '/odata/v4/ContractService/'
service ContractService {
  @odata.draft.enabled
  entity Suppliers as projection on contractmanagement.Suppliers;
  @odata.draft.enabled
  entity PurchaseContracts as projection on contractmanagement.PurchaseContracts;
  @odata.draft.enabled
  entity ContractBudgets as projection on contractmanagement.ContractBudgets;
}