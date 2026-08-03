CREATE TABLE "dim_date" (
	"date_id"	INTEGER,
	"date"	DATE NOT NULL UNIQUE,
	"year"	INTEGER NOT NULL,
	"month"	INTEGER NOT NULL,
	"quarter"	INTEGER NOT NULL,
	"is_weekday"	INTEGER NOT NULL,
	PRIMARY KEY("date_id")
);

CREATE TABLE "dim_fund" (
	"amfi_code"	TEXT,
	"scheme_name"	TEXT NOT NULL,
	"fund_house"	TEXT NOT NULL,
	"category"	TEXT NOT NULL,
	"expense_ratio"	REAL NOT NULL,
	PRIMARY KEY("amfi_code")
);

CREATE TABLE "fact_aum" (
	"aum_id"	INTEGER,
	"fund_house"	TEXT NOT NULL,
	"date"	DATE NOT NULL,
	"aum_score"	REAL,
	"num_schemes"	INTEGER,
	PRIMARY KEY("aum_id" AUTOINCREMENT)
);

CREATE TABLE "fact_nav" (
	"nav_id"	INTEGER,
	"amfi_code"	TEXT NOT NULL,
	"nav"	REAL NOT NULL,
	"dates"	DATE NOT NULL,
	"daily_return_pct"	REAL,
	PRIMARY KEY("nav_id" AUTOINCREMENT),
	FOREIGN KEY("amfi_code") REFERENCES "dim_fund"("amfi_code")
);

CREATE TABLE "fact_performance" (
	"performance_id"	INTEGER,
	"amfi_code"	TEXT NOT NULL,
	"as_of_date"	DATE NOT NULL,
	"return_1yr"	REAL,
	"sharpe"	REAL,
	"alpha"	REAL,
	"max_dd"	REAL,
	PRIMARY KEY("performance_id" AUTOINCREMENT),
	FOREIGN KEY("amfi_code") REFERENCES "dim_fund"("amfi_code")
);

CREATE TABLE "fact_portfolio" (
	"portfolio_id"	INTEGER,
	"amfi_code"	TEXT NOT NULL,
	"stock_symbol"	TEXT NOT NULL,
	"weight_pct"	REAL,
	"sector"	TEXT,
	"date"	DATE,
	PRIMARY KEY("portfolio_id" AUTOINCREMENT),
	FOREIGN KEY("amfi_code") REFERENCES "dim_fund"("amfi_code")
);

CREATE TABLE "fact_sip_industry" (
	"sip_id"	INTEGER,
	"month"	TEXT NOT NULL,
	"sip_inflow_crore"	REAL,
	"sip_accounts_crore"	REAL,
	PRIMARY KEY("sip_id" AUTOINCREMENT)
);

CREATE TABLE "fact_transcations" (
	"tx_id"	INTEGER,
	"investor_id"	TEXT NOT NULL,
	"amfi_code"	TEXT NOT NULL,
	"date"	DATE NOT NULL,
	"amount"	REAL NOT NULL,
	"transaction_type"	TEXT NOT NULL,
	PRIMARY KEY("tx_id"),
	FOREIGN KEY("amfi_code") REFERENCES "dim_fund"("amfi_code")
);