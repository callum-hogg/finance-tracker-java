PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS "FinanceAccount" (
                                                "id" INTEGER PRIMARY KEY,
                                                "name" TEXT NOT NULL,
                                                "startingBalance" INTEGER NOT NULL,
                                                "accountType" TEXT NOT NULL
) STRICT;

CREATE TABLE IF NOT EXISTS "Transaction" (
                                             "id" INTEGER PRIMARY KEY,
                                             "amount" INTEGER NOT NULL CHECK ("amount" > 0),
    "category" TEXT NOT NULL,
    "date" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "accountID" INTEGER NOT NULL,
    FOREIGN KEY ("accountID") REFERENCES "FinanceAccount"("id")
    ON UPDATE NO ACTION ON DELETE NO ACTION
    ) STRICT;

CREATE TABLE IF NOT EXISTS "InvestmentAccount" (
                                                   "id" INTEGER PRIMARY KEY,
                                                   "name" TEXT NOT NULL,
                                                   "accountType" TEXT NOT NULL
) STRICT;

CREATE TABLE IF NOT EXISTS "Instrument" (
                                            "identifier" TEXT NOT NULL PRIMARY KEY,
                                            "name" TEXT NOT NULL,
                                            "type" TEXT NOT NULL
) STRICT;

CREATE TABLE IF NOT EXISTS "Investment" (
                                            "id" INTEGER PRIMARY KEY,
                                            "identifier" TEXT NOT NULL,
                                            "numberOfShares" INTEGER NOT NULL CHECK ("numberOfShares" > 0),
    "purchasePrice" INTEGER NOT NULL CHECK ("purchasePrice" >= 0),
    "purchaseDate" TEXT NOT NULL,
    "accountID" INTEGER NOT NULL,
    FOREIGN KEY ("accountID") REFERENCES "InvestmentAccount"("id")
    ON UPDATE NO ACTION ON DELETE NO ACTION,
    FOREIGN KEY ("identifier") REFERENCES "Instrument"("identifier")
    ON UPDATE NO ACTION ON DELETE NO ACTION
    ) STRICT;

CREATE TABLE IF NOT EXISTS "Asset" (
                                       "id" INTEGER PRIMARY KEY,
                                       "type" TEXT NOT NULL,
                                       "description" TEXT NOT NULL,
                                       "value" INTEGER NOT NULL CHECK ("value" >= 0)
    ) STRICT;

CREATE TABLE IF NOT EXISTS "Liability" (
                                           "id" INTEGER PRIMARY KEY,
                                           "type" TEXT NOT NULL,
                                           "description" TEXT NOT NULL,
                                           "initialValue" INTEGER NOT NULL CHECK ("initialValue" >= 0),
    "remainingValue" INTEGER NOT NULL CHECK ("remainingValue" >= 0),
    "interest" INTEGER NOT NULL CHECK ("interest" >= 0),
    "monthlyPayments" INTEGER NOT NULL CHECK ("monthlyPayments" >= 0)
    ) STRICT;