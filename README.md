# DM-STOCK | DM文宣客源管理系統

## 專案簡介
此系統用於管理和派發 DM 文宣及開發客戶來源，讓管理者能明確掌握 DM 推廣效果及庫存/客戶數據。  
主要技術：**C#** + **SQLite（免費數據庫）**

---

## 主要功能模塊

### 1. 🔧 DM資料維護
- **欄位設計：**
  - DM代號
  - DM圖片（檔案路徑/URL）
  - 庫存數量
  - 安全庫存
- **功能：**
  - DM資料新增、修改、查詢、刪除
  - 庫存預警

### 2. 👥 客戶資料維護
- **欄位設計：**
  - 客戶編號
  - 客戶名稱
  - 客戶類別
  - 客戶電話
  - 客戶窗口（聯絡人）
  - 派發狀況（已派發/未派發等）
  - 電子郵件
- **功能：**
  - 客戶資料新增、修改、查詢、刪除
  - 客戶分類、快速檢索

### 3. 📦 產品資料維護
- **欄位設計：**
  - 產品編號
  - 產品名稱
  - 產品規格
  - 庫存數量
  - 安全庫存數
- **功能：**
  - 產品資料新增、修改、查詢、刪除
  - 庫存狀態監控

### 4. 📊 分析報表
- DM派發效果統計（出庫、庫存、發放明細）
- 客戶開發成效分析（客戶類型分布、來源分析等）
- 產品庫存預警及分析

### 5. 💬 客戶問與答
- 客戶常見問題提交與回覆
- 客戶問題歷程查詢

---

## 🗄️ 資料庫規劃（SQLite）

### DM Table
```sql
CREATE TABLE DM (
    DMId TEXT PRIMARY KEY,
    DMImage TEXT,
    DMStockQty INTEGER,
    DMStockSafe INTEGER,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME DEFAULT CURRENT_TIMESTAMP
);
```

### 客戶 Table
```sql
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
```

### 產品 Table
```sql
CREATE TABLE Product (
    ProdId TEXT PRIMARY KEY,
    ProdName TEXT NOT NULL,
    ProdSpec TEXT,
    ProdStockQty INTEGER,
    ProdStockSafe INTEGER,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME DEFAULT CURRENT_TIMESTAMP
);
```

### 客戶問與答 Table
```sql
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
```

---

## 📁 專案結構

```
DM-STOCK/
├── docs/
│   ├── README.md                 # 專案說明
│   ├── requirements.md           # 需求規格
│   └── database-schema.sql       # 資料庫 SQL
├── src/
│   ├── DM.Stock.API/             # 後端 API (C# ASP.NET Core)
│   │   ├── Controllers/
│   │   ├── Models/
│   │   ├── Services/
│   │   └── appsettings.json
│   ├── DM.Stock.Data/            # 資料訪問層 (EF Core + SQLite)
│   │   ├── DbContext.cs
│   │   ├── Repositories/
│   │   └── Migrations/
│   ├── DM.Stock.Web/             # 前端 (可選：WinForms、WPF 或 Blazor)
│   └── DM.Stock.Core/            # 核心業務邏輯
├── tests/
│   ├── DM.Stock.Tests/           # 單元測試
│   └── DM.Stock.IntegrationTests/ # 整合測試
├── .gitignore
├── README.md
└── DM-STOCK.sln                  # Visual Studio Solution
```

---

## 🚀 開發計劃

### Phase 1: 基礎架構 (Milestone 1)
- [ ] 建立 C# 專案結構 (ASP.NET Core / WinForms)
- [ ] SQLite 資料庫初始化
- [ ] EF Core ORM 配置

### Phase 2: 資料維護模塊 (Milestone 2)
- [ ] DM資料維護 CRUD
- [ ] 客戶資料維護 CRUD
- [ ] 產品資料維護 CRUD

### Phase 3: 進階功能 (Milestone 3)
- [ ] 分析報表模塊
- [ ] 客戶問與答模塊
- [ ] 庫存預警通知

### Phase 4: 優化與上線 (Milestone 4)
- [ ] 系統測試
- [ ] 效能優化
- [ ] 上線部署

---

## 🛠️ 技術棧

| 層次 | 技術選擇 |
|------|---------|
| 後端 | C# ASP.NET Core |
| 前端 | WinForms / WPF / Blazor Server |
| 資料庫 | SQLite (Entity Framework Core) |
| ORM | Entity Framework Core |
| 測試 | xUnit / NUnit |

---

## 📝 授權與貢獻

由 WeiMingYu 發起，歡迎貢獻！
