# Reference script to retrieve major equity index price series via quantmod.

source(file.path("code", "edgar_helpers.r"))

INDEX_SYMBOLS <- c(
  sp500 = "^GSPC",       # S&P 500 (500 large-cap U.S. stocks)
  djia = "^DJI",         # Dow Jones Industrial Average (30 large U.S. stocks)
  nasdaq = "^IXIC",      # NASDAQ Composite Index
  russell2000 = "^RUT",  # Russell 2000 (small-cap U.S. stocks)
  ftse100 = "^FTSE",     # FTSE 100 (London Stock Exchange)
  nikkei225 = "^N225",   # Nikkei 225 (Tokyo Stock Exchange)
  hang_seng = "^HSI"     # Hang Seng Index (Hong Kong Stock Exchange)
)

fetch_index_series <- function(symbols = INDEX_SYMBOLS, env = new.env(parent = emptyenv())) {
  ensure_packages(c("quantmod"))
  quantmod::getSymbols(unname(symbols), env = env, auto.assign = TRUE)
  invisible(env)
}

if (sys.nframe() == 0) {
  fetch_index_series()
}
