CREATE DATABASE stock_exchange;
GO

USE stock_exchange;

CREATE TABLE markets (
    market_id  VARCHAR(10)  PRIMARY KEY,
    name       VARCHAR(100) NOT NULL UNIQUE,
    open_time  TIME(0)      NOT NULL,
    close_time TIME(0)      NOT NULL,
    CHECK (close_time > open_time)
);

CREATE TABLE holidays (
    market_id    VARCHAR(10)  NOT NULL,
    holiday_date DATE         NOT NULL,
    reason       VARCHAR(100) NOT NULL DEFAULT 'Public holiday',
    PRIMARY KEY (market_id, holiday_date),
    FOREIGN KEY (market_id) REFERENCES markets(market_id)
);

CREATE TABLE sessions (
    market_id    VARCHAR(10) NOT NULL,
    session_date DATE        NOT NULL,
    PRIMARY KEY (market_id, session_date),
    FOREIGN KEY (market_id) REFERENCES markets(market_id)
);

CREATE TABLE companies (
    share_id      VARCHAR(10)    PRIMARY KEY,
    market_id     VARCHAR(10)    NOT NULL,
    name          VARCHAR(100)   NOT NULL,
    total_shares  BIGINT         NOT NULL CHECK (total_shares > 0),
    capital       DECIMAL(18, 2) NOT NULL CHECK (capital > 0),
    current_price DECIMAL(10, 2) NOT NULL,
    high_52w      DECIMAL(10, 2) NOT NULL,
    low_52w       DECIMAL(10, 2) NOT NULL,
    UNIQUE (share_id, market_id),
    FOREIGN KEY (market_id) REFERENCES markets(market_id),
    CHECK (low_52w > 0 AND low_52w <= current_price AND current_price <= high_52w)
);

CREATE TABLE shareholders (
    shareholder_id INT         PRIMARY KEY,
    first_name     VARCHAR(50) NOT NULL,
    middle_initial CHAR(1)     NULL,
    last_name      VARCHAR(50) NOT NULL,
    phone          VARCHAR(20) NOT NULL
);

CREATE TABLE orders (
    market_id      VARCHAR(10) NOT NULL,
    session_date   DATE        NOT NULL,
    order_id       INT         NOT NULL,
    share_id       VARCHAR(10) NOT NULL,
    shareholder_id INT         NOT NULL,
    order_type     VARCHAR(4)  NOT NULL CHECK (order_type IN ('BUY', 'SELL')),
    volume         INT         NOT NULL CHECK (volume > 0),
    PRIMARY KEY (market_id, session_date, order_id),
    FOREIGN KEY (market_id, session_date) REFERENCES sessions(market_id, session_date),
    FOREIGN KEY (share_id, market_id)     REFERENCES companies(share_id, market_id),
    FOREIGN KEY (shareholder_id)          REFERENCES shareholders(shareholder_id)
);

CREATE TABLE trades (
    market_id    VARCHAR(10)    NOT NULL,
    session_date DATE           NOT NULL,
    trade_id     INT            NOT NULL,
    share_id     VARCHAR(10)    NOT NULL,
    buyer_id     INT            NOT NULL,
    seller_id    INT            NOT NULL,
    volume       INT            NOT NULL CHECK (volume > 0),
    price        DECIMAL(10, 2) NOT NULL CHECK (price > 0),
    trade_time   DATETIME2      NOT NULL,
    PRIMARY KEY (market_id, session_date, trade_id),
    FOREIGN KEY (market_id, session_date) REFERENCES sessions(market_id, session_date),
    FOREIGN KEY (share_id, market_id)     REFERENCES companies(share_id, market_id),
    FOREIGN KEY (buyer_id)                REFERENCES shareholders(shareholder_id),
    FOREIGN KEY (seller_id)               REFERENCES shareholders(shareholder_id),
    CHECK (buyer_id <> seller_id));