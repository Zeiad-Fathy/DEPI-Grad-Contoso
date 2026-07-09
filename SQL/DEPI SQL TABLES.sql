
CREATE TABLE dim_vAcquisitionChannel (
    [AcquisitionChannelKey] INT,
    [ChannelName] NVARCHAR(255),
    [ChannelCategory] NVARCHAR(255),
    [IsDigital] BIT,
    [EstimatedCACLow] DECIMAL(18,2),
    [EstimatedCACHigh] DECIMAL(18,2),
    [CACMidpoint] DECIMAL(18,2)
);
GO

CREATE TABLE dim_vCustomer (
    [CustomerKey] INT,
    [FullName] NVARCHAR(255),
    [CustomerType] NVARCHAR(255),
    [CompanyName] NVARCHAR(255),
    [EmailAddress] NVARCHAR(255),
    [Phone] NVARCHAR(255),
    [Gender] NVARCHAR(255),
    [MaritalStatus] NVARCHAR(255),
    [BirthDate] DATE,
    [Age] INT,
    [AgeGroup] NVARCHAR(255),
    [Education] NVARCHAR(255),
    [Occupation] NVARCHAR(255),
    [TotalChildren] NVARCHAR(255),
    [NumberChildrenAtHome] NVARCHAR(255),
    [HouseOwnerFlag] NVARCHAR(255),
    [NumberCarsOwned] NVARCHAR(255),
    [YearlyIncome] NVARCHAR(255),
    [IncomeGroup] NVARCHAR(255),
    [LifeStage] NVARCHAR(255),
    [DateFirstPurchase] DATE,
    [CustomerTenureYears] INT,
    [CustomerLifecycleStage] NVARCHAR(255),
    [AddressLine1] NVARCHAR(255),
    [AddressLine2] NVARCHAR(255),
    [CustomerContinent] NVARCHAR(255),
    [CustomerCountry] NVARCHAR(255),
    [CustomerState] NVARCHAR(255),
    [CustomerCity] NVARCHAR(255)
);
GO

CREATE TABLE dim_vDate (
    [DateKey] INT,
    [Date] DATE,
    [CalendarYear] INT,
    [CalendarYearLabel] NVARCHAR(255),
    [CalendarHalfYear] INT,
    [CalendarHalfYearLabel] NVARCHAR(255),
    [CalendarQuarter] INT,
    [CalendarQuarterLabel] NVARCHAR(255),
    [CalendarMonth] INT,
    [CalendarMonthLabel] NVARCHAR(255),
    [CalendarWeek] INT,
    [CalendarWeekLabel] NVARCHAR(255),
    [CalendarDayOfWeek] INT,
    [CalendarDayOfWeekLabel] NVARCHAR(255),
    [DayOfMonth] INT,
    [DayOfYear] INT,
    [FiscalYear] INT,
    [FiscalYearLabel] NVARCHAR(255),
    [FiscalHalfYear] INT,
    [FiscalHalfYearLabel] NVARCHAR(255),
    [FiscalQuarter] INT,
    [FiscalQuarterLabel] NVARCHAR(255),
    [FiscalMonth] INT,
    [FiscalMonthLabel] NVARCHAR(255),
    [YearMonthKey] INT,
    [IsWorkDay] NVARCHAR(255),
    [IsHoliday] INT,
    [HolidayName] NVARCHAR(255),
    [EuropeSeason] NVARCHAR(255),
    [NorthAmericaSeason] NVARCHAR(255),
    [AsiaSeason] NVARCHAR(255),
    [IsCurrentYear] BIT,
    [IsCurrentMonth] BIT,
    [IsToday] BIT
);
GO

CREATE TABLE dim_vProduct (
    [ProductKey] INT,
    [ProductLabel] NVARCHAR(255),
    [ProductName] NVARCHAR(255),
    [ProductDescription] NVARCHAR(255),
    [CategoryName] NVARCHAR(255),
    [SubcategoryName] NVARCHAR(255),
    [ProductBreadcrumb] NVARCHAR(255),
    [Manufacturer] NVARCHAR(255),
    [BrandName] NVARCHAR(255),
    [ClassName] NVARCHAR(255),
    [StyleName] NVARCHAR(255),
    [ColorName] NVARCHAR(255),
    [Size] NVARCHAR(255),
    [SizeRange] NVARCHAR(255),
    [Weight] NVARCHAR(255),
    [UnitOfMeasureName] NVARCHAR(255),
    [StockTypeName] NVARCHAR(255),
    [CatalogCost] NVARCHAR(255),
    [CatalogPrice] NVARCHAR(255),
    [CatalogGrossMarginPct] DECIMAL(18,2),
    [AvailableForSaleDate] DATE,
    [StopSaleDate] DATE,
    [ProductStatus] NVARCHAR(255),
    [CatalogueAgeYears] INT
);
GO

CREATE TABLE dim_vPromotion (
    [PromotionKey] INT,
    [PromotionLabel] NVARCHAR(255),
    [PromotionName] NVARCHAR(255),
    [PromotionDescription] NVARCHAR(255),
    [PromotionType] NVARCHAR(255),
    [PromotionCategory] NVARCHAR(255),
    [DiscountPercent] NVARCHAR(255),
    [MinQuantity] INT,
    [MaxQuantity] INT,
    [DiscountTier] NVARCHAR(255),
    [StartDate] DATE,
    [EndDate] DATE,
    [PromotionStatus] NVARCHAR(255),
    [PromotionDurationDays] INT
);
GO

CREATE TABLE dim_vReturnReason (
    [ReturnReasonKey] INT,
    [ReturnReasonCode] NVARCHAR(255),
    [ReturnReasonName] NVARCHAR(255),
    [ReturnReasonCategory] NVARCHAR(255),
    [IsOperationalFailure] BIT,
    [AppliesTo] NVARCHAR(255)
);
GO

CREATE TABLE dim_vStore (
    [StoreKey] INT,
    [StoreName] NVARCHAR(255),
    [StoreType] NVARCHAR(255),
    [StoreDescription] NVARCHAR(255),
    [StoreManager] INT,
    [EmployeeCount] INT,
    [SellingAreaSize] NVARCHAR(255),
    [StoreSizeCategory] NVARCHAR(255),
    [OpenDate] DATE,
    [CloseDate] DATE,
    [StoreStatus] NVARCHAR(255),
    [StoreAgeYears] INT,
    [LastRemodelDate] DATE,
    [CloseReason] NVARCHAR(255),
    [StoreContinent] NVARCHAR(255),
    [StoreCountry] NVARCHAR(255),
    [StoreState] NVARCHAR(255),
    [StoreCity] NVARCHAR(255),
    [StorePhone] NVARCHAR(255),
    [StoreFax] NVARCHAR(255),
    [AddressLine1] NVARCHAR(255),
    [AddressLine2] NVARCHAR(255),
    [ZipCode] NVARCHAR(255)
);
GO

CREATE TABLE fact_vCustomerAcquisition (
    [CustomerKey] INT,
    [AcquisitionChannelKey] INT,
    [AcquisitionDateKey] INT,
    [AcquisitionDate] DATE,
    [CACMidpoint] NVARCHAR(255),
    [CACTier] NVARCHAR(255)
);
GO

CREATE TABLE fact_vMarketingSpend (
    [MarketingSpendID] INT,
    [AcquisitionChannelKey] INT,
    [MonthStartDateKey] INT,
    [MonthStartDate] DATE,
    [YearMonthKey] INT,
    [MonthlySpend] DECIMAL(18,2),
    [Impressions] INT,
    [Clicks] INT,
    [NewCustomersAcquired] INT,
    [CostPerClick] DECIMAL(18,2),
    [CostPerAcquisition] DECIMAL(18,2),
    [ClickThroughRate] DECIMAL(18,2),
    [SpendEfficiencyTier] NVARCHAR(255)
);
GO

CREATE TABLE fact_vOnlineSales (
    [OnlineSalesKey] INT,
    [DateKey] INT,
    [OrderDate] DATE,
    [StoreKey] INT,
    [ProductKey] INT,
    [PromotionKey] INT,
    [CurrencyKey] INT,
    [CustomerKey] INT,
    [SalesOrderNumber] NVARCHAR(255),
    [SalesOrderLineNumber] INT,
    [SalesQuantity] INT,
    [SalesAmount] NVARCHAR(255),
    [ReturnQuantity] INT,
    [ReturnAmount] NVARCHAR(255),
    [DiscountQuantity] INT,
    [DiscountAmount] NVARCHAR(255),
    [TotalCost] NVARCHAR(255),
    [UnitCost] NVARCHAR(255),
    [UnitPrice] NVARCHAR(255),
    [GrossProfit] NVARCHAR(255)
);
GO

CREATE TABLE fact_vReturns (
    [ReturnEventKey] NVARCHAR(255),
    [ReturnEventID] NVARCHAR(255),
    [ReturnDateKey] INT,
    [ReturnDate] DATE,
    [OriginalSaleDateKey] INT,
    [OriginalSaleDate] DATE,
    [CustomerKey] INT,
    [StoreKey] INT,
    [ProductKey] INT,
    [ReturnReasonKey] INT,
    [SalesOrderNumber] NVARCHAR(255),
    [SalesOrderLineNumber] INT,
    [ReturnQuantity] INT,
    [ReturnAmount] DECIMAL(18,2),
    [RefundAmount] DECIMAL(18,2),
    [IsRefunded] BIT,
    [ReturnLagDays] INT,
    [ReturnChannel] NVARCHAR(255)
);
GO

CREATE TABLE fact_vStoreSales (
    [SalesKey] INT,
    [DateKey] INT,
    [SaleDate] DATE,
    [ChannelKey] INT,
    [StoreKey] INT,
    [ProductKey] INT,
    [PromotionKey] INT,
    [CurrencyKey] INT,
    [SalesQuantity] INT,
    [SalesAmount] NVARCHAR(255),
    [ReturnQuantity] INT,
    [ReturnAmount] NVARCHAR(255),
    [DiscountQuantity] INT,
    [DiscountAmount] NVARCHAR(255),
    [TotalCost] NVARCHAR(255),
    [UnitCost] NVARCHAR(255),
    [UnitPrice] NVARCHAR(255),
    [GrossProfit] NVARCHAR(255)
);
GO

ALTER TABLE dim_vAcquisitionChannel
    ADD CONSTRAINT PK_AcquisitionChannel PRIMARY KEY ([AcquisitionChannelKey]);

ALTER TABLE dim_vCustomer
    ADD CONSTRAINT PK_Customer PRIMARY KEY ([CustomerKey]);

ALTER TABLE dim_vDate
    ADD CONSTRAINT PK_Date PRIMARY KEY ([DateKey]);

ALTER TABLE dim_vProduct
    ADD CONSTRAINT PK_Product PRIMARY KEY ([ProductKey]);

ALTER TABLE dim_vPromotion
    ADD CONSTRAINT PK_Promotion PRIMARY KEY ([PromotionKey]);

ALTER TABLE dim_vReturnReason
    ADD CONSTRAINT PK_ReturnReason PRIMARY KEY ([ReturnReasonKey]);

ALTER TABLE dim_vStore
    ADD CONSTRAINT PK_Store PRIMARY KEY ([StoreKey]);

ALTER TABLE fact_vCustomerAcquisition
    ADD CONSTRAINT PK_CustomerAcquisition PRIMARY KEY ([CustomerKey], [AcquisitionChannelKey], [AcquisitionDateKey]);

ALTER TABLE fact_vMarketingSpend
    ADD CONSTRAINT PK_MarketingSpend PRIMARY KEY ([MarketingSpendID]);

ALTER TABLE fact_vOnlineSales
    ADD CONSTRAINT PK_OnlineSales PRIMARY KEY ([OnlineSalesKey]);

ALTER TABLE fact_vReturns
    ADD CONSTRAINT PK_Returns PRIMARY KEY ([ReturnEventKey]);

ALTER TABLE fact_vStoreSales
    ADD CONSTRAINT PK_StoreSales PRIMARY KEY ([SalesKey]);

ALTER TABLE fact_vCustomerAcquisition
    ADD CONSTRAINT FK_CustAcq_Customer
        FOREIGN KEY ([CustomerKey]) REFERENCES dim_vCustomer ([CustomerKey]),
        CONSTRAINT FK_CustAcq_Channel
        FOREIGN KEY ([AcquisitionChannelKey]) REFERENCES dim_vAcquisitionChannel ([AcquisitionChannelKey]),
        CONSTRAINT FK_CustAcq_Date
        FOREIGN KEY ([AcquisitionDateKey]) REFERENCES dim_vDate ([DateKey]);


ALTER TABLE fact_vMarketingSpend
    ADD CONSTRAINT FK_MktSpend_Channel
        FOREIGN KEY ([AcquisitionChannelKey]) REFERENCES dim_vAcquisitionChannel ([AcquisitionChannelKey]),
        CONSTRAINT FK_MktSpend_Date
        FOREIGN KEY ([MonthStartDateKey]) REFERENCES dim_vDate ([DateKey]);

ALTER TABLE fact_vOnlineSales
    ADD CONSTRAINT FK_OnlineSales_Date
        FOREIGN KEY ([DateKey]) REFERENCES dim_vDate ([DateKey]),
        CONSTRAINT FK_OnlineSales_Store
        FOREIGN KEY ([StoreKey]) REFERENCES dim_vStore ([StoreKey]),
        CONSTRAINT FK_OnlineSales_Product
        FOREIGN KEY ([ProductKey]) REFERENCES dim_vProduct ([ProductKey]),
        CONSTRAINT FK_OnlineSales_Promotion
        FOREIGN KEY ([PromotionKey]) REFERENCES dim_vPromotion ([PromotionKey]),
        CONSTRAINT FK_OnlineSales_Customer
        FOREIGN KEY ([CustomerKey]) REFERENCES dim_vCustomer ([CustomerKey]);

ALTER TABLE fact_vReturns
    ADD CONSTRAINT FK_Returns_ReturnDate
        FOREIGN KEY ([ReturnDateKey]) REFERENCES dim_vDate ([DateKey]),
        CONSTRAINT FK_Returns_SaleDate
        FOREIGN KEY ([OriginalSaleDateKey]) REFERENCES dim_vDate ([DateKey]),
        CONSTRAINT FK_Returns_Customer
        FOREIGN KEY ([CustomerKey]) REFERENCES dim_vCustomer ([CustomerKey]),
        CONSTRAINT FK_Returns_Store
        FOREIGN KEY ([StoreKey]) REFERENCES dim_vStore ([StoreKey]),
        CONSTRAINT FK_Returns_Product
        FOREIGN KEY ([ProductKey]) REFERENCES dim_vProduct ([ProductKey]),
        CONSTRAINT FK_Returns_ReturnReason
        FOREIGN KEY ([ReturnReasonKey]) REFERENCES dim_vReturnReason ([ReturnReasonKey]);

ALTER TABLE fact_vStoreSales
    ADD CONSTRAINT FK_StoreSales_Date
        FOREIGN KEY ([DateKey]) REFERENCES dim_vDate ([DateKey]),
        CONSTRAINT FK_StoreSales_Store
        FOREIGN KEY ([StoreKey]) REFERENCES dim_vStore ([StoreKey]),
        CONSTRAINT FK_StoreSales_Product
        FOREIGN KEY ([ProductKey]) REFERENCES dim_vProduct ([ProductKey]),
        CONSTRAINT FK_StoreSales_Promotion
        FOREIGN KEY ([PromotionKey]) REFERENCES dim_vPromotion ([PromotionKey]);