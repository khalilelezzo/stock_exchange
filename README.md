# stock_exchange

Database Systems course project at Lebanese International University, built in SQL Server.

The system stores the data of a group of stock markets such as NASDAQ, DOW JONES, S&P 500, FTSE, and the Beirut Stock Exchange. A company that wants its shares to be traded registers them in one market under a unique share ID, and the system keeps the company's name, the total number of registered shares, its capital in US dollars, the current share price, and the highest and lowest price of the last 52 weeks.

Every market opens one trading session per day, except on its holidays. During a session, shareholders place buy or sell orders for a company's shares, and shares change hands through trades, each with a buyer, a seller, a volume, and a price per share. The system exists to keep a complete and consistent record of who traded what, where, and when, so that it can answer questions such as the traded volume of a share, its daily opening and closing price, or the trade history of a shareholder.

## Tables

There are 7 tables: `markets`, `holidays`, `sessions`, `companies`, `shareholders`, `orders`, and `trades`.

A few design notes:
- `companies` has `UNIQUE (share_id, market_id)` so `orders` and `trades` can use a composite foreign key on both columns and block trading a share outside its own market.
- `trade_value` (`volume * price`) isn't stored in `trades` because it can be calculated in queries.
- Blocking sessions on market holidays and matching `trade_time` to `session_date` aren't enforced by `CHECK` constraints.
- Prices and capital are in USD, and the inserted rows are sample/test data.

## Running it

Open the `.sql` file in SSMS and run it to create the `stock_exchange` database, the tables, and the sample data.

Done by Khalil El-Ezzo.
