Feature: RunParallelTests

  Background: 
    * url 'https://devapi.finsights.biz/finsightsorgandmastersmanagementapi'

  Scenario: CostCategoryTree
    Given path '/v1/cost-categories/tree'
    And header X-Organization-ID = 270010
    When method get
    Then status 200

  Scenario: CostCategoriesCheckUniqueAlias
    Given path '/v1/cost-categories/check-unique/alias/Primary%20Cost%20Category'
    And header X-Organization-ID = 1
    And header CostCategoryAlias = "E6"
    When method get
    Then status 200

  Scenario: CostCategoriesCheckUniqueName
    Given path '/v1/cost-categories/check-unique/name/Primary%20Cost%20Category'
    And header X-Organization-ID = 270010
    And header CostCategoryName = "Primary Cost Category"
    When method get
    Then status 200

  Scenario: GetCentersByCostCategoriesByOrgIdByCateGoryId
    Given path '/v1/cost-categories/1530001/centers'
    And header X-Organization-ID = 270010
    And header CategoryID = 1530001
    When method get
    Then status 200

  Scenario: GetCostCategories
    Given path '/v1/cost-categories'
    And header X-Organization-ID = 270010
    When method get
    Then status 200

  Scenario: GetCostCatogoriesByCategoryId
    Given path '/v1/cost-categories/1530001'
    And header X-Organization-ID = 270010
    And header CategoryID = 1530001
    When method get
    Then status 200

  Scenario: GetCostCategoryCentesByOrgIdCategoryIdCenterId
    Given path '/v1/cost-categories/0/centers/1500001'
    And header X-Organization-ID = 270010
    And header CategoryID = 0
    And header CenterID = 1500001
    When method get
    Then status 200

  Scenario: GetCostCenterClassesByOrgId
    Given path '/v1/cost-center-classes'
    And header X-Organization-ID = 1
    When method get
    Then status 200

  Scenario: GetCostCenterClassesBareBones
    Given path '/v1/cost-center-classes/bare-bones'
    And header X-Organization-ID = 150028
    When method get
    Then status 200

  Scenario: GetCostCenterClassesByCostCenterClassId
    Given path '/v1/cost-center-classes/90001'
    And header X-Organization-ID = 1
    And header costCenterClassID = 90001
    When method get
    Then status 200

  Scenario: GetCostCenterClassesCheckUniquenameByCostCenterClassName
    Given path '/v1/cost-center-classes/check-unique/name/Home%20Appliances-721'
    And header X-Organization-ID = 1
    And header CostCenterClassName = "Home Appliances-721"
    When method get
    Then status 200

  Scenario: GetCostCenterClassesGridTree
    Given path '/v1/cost-center-classes/grid-tree'
    And header X-Organization-ID = 1
    When method get
    Then status 200

  Scenario: GetCostCentresCheckUniqueNameByCostCenterName
    Given path '/v1/cost-centers/check-unique/name/AP31CT8359%20CLA'
    And header X-Organization-ID = 1
    And header CostCenterName = "AP31CT8359 CLA"
    When method get
    Then status 200

  Scenario: GetCostCentersTreeByCategoryId
    Given path '/v1/cost-categories/0/cost-centers/tree'
    And header X-Organization-ID = 270010
    And header CategoryID = 0
    When method get
    Then status 200

  Scenario: GetCostCentersTreeByOrgId
    Given path '/v1/cost-centers/tree'
    And header X-Organization-ID = 30502
    When method get
    Then status 200

  Scenario: GetCostCentersByOrgId
    Given path '/v1/cost-centers'
    And header X-Organization-ID = 1
    When method get
    Then status 200

  Scenario: GetCostCentresCheckUniqueByCostCenterAlias
    Given path '/v1/cost-centers/check-unique/alias/Admin'
    And header X-Organization-ID = 1
    And header CostCenterAlias = "Admin"
    When method get
    Then status 200

  Scenario: GetSalesVouchersWithOrgId
    Given path '/v1/vouchers/GetVouchersList/2021-04-01/2022-03-31/Sales'
    And header X-Organization-ID = 270010
    And param fromDate = '2021-04-01'
    And param toDate = '2022-03-31'
    And param natureType = 'Sales'
    When method get
    Then status 200

  Scenario: GetVoucherInfoByOrgIdVoucherTypeVoucherId
    Given path '/v1/vouchers/Payment/12048565'
    And header X-Organization-ID = 1560004
    And header VoucherType = "Payment"
    And header VoucherID = 12048565
    When method get
    Then status 200

  Scenario: GetVouchersLedgerMailingDetailsbyId
    Given path '/v1/vouchers/ledgerMailingDetails/30933'
    And header X-Organization-ID = 30502
    And header id = 30933
    When method get
    Then status 200
