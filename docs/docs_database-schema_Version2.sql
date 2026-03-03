-- SQLite Database Schema for DM-STOCK
-- Created: 2026-03-03

-- DM 資料表
CREATE TABLE DM (
    DMId TEXT PRIMARY KEY,
    DMImage TEXT,
    DMStockQty INTEGER NOT NULL DEFAULT 0,
    DMStockSafe INTEGER NOT NULL DEFAULT 0,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 客戶資料表
CREATE TABLE Customer (
    CustId TEXT PRIMARY KEY,
    CustName TEXT NOT NULL,
    CustType TEXT,
    CustPhone TEXT,
    CustContact TEXT,
    CustDelivery TEXT,
    CustEmail TEXT,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 產品資料表
CREATE TABLE Product (
    ProdId TEXT PRIMARY KEY,
    ProdName TEXT NOT NULL,
    ProdSpec TEXT,
    ProdStockQty INTEGER NOT NULL DEFAULT 0,
    ProdStockSafe INTEGER NOT NULL DEFAULT 0,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 客戶問與答表
CREATE TABLE QnA (
    QnAId TEXT PRIMARY KEY,
    CustId TEXT NOT NULL,
    Question TEXT NOT NULL,
    Answer TEXT,
    Status TEXT DEFAULT 'PENDING',
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (CustId) REFERENCES Customer(CustId)
);

-- 派發紀錄表
CREATE TABLE DMDeliveryLog (
    LogId TEXT PRIMARY KEY,
    DMId TEXT NOT NULL,
    CustId TEXT NOT NULL,
    DeliveryQty INTEGER NOT NULL,
    DeliveryDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    Remarks TEXT,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (DMId) REFERENCES DM(DMId),
    FOREIGN KEY (CustId) REFERENCES Customer(CustId)
);

-- 建立索引以提升查詢效能
CREATE INDEX idx_DM_StockQty ON DM(DMStockQty);
CREATE INDEX idx_Customer_CustName ON Customer(CustName);
CREATE INDEX idx_Customer_CustType ON Customer(CustType);
CREATE INDEX idx_Product_ProdName ON Product(ProdName);
CREATE INDEX idx_QnA_CustId ON QnA(CustId);
CREATE INDEX idx_QnA_Status ON QnA(Status);
CREATE INDEX idx_DMDeliveryLog_DMId ON DMDeliveryLog(DMId);
CREATE INDEX idx_DMDeliveryLog_CustId ON DMDeliveryLog(CustId);