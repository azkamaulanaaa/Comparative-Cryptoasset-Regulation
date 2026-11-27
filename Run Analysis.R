# Run from the repository root: Rscript "Run Analysis.R"
stopifnot(getRversion() >= "4.2.0", file.exists("Data/Source Register.csv"))
for (folder in c("Data/Processed", "Results/Tables", "Results/Figures")) dir.create(folder, recursive = TRUE, showWarnings = FALSE)

# ---- 1. Shared Functions ----
# Shared analysis functions (base R only)
read_data <- function(path) read.csv(path, check.names = FALSE, stringsAsFactors = FALSE, na.strings = c("", "NA"), fileEncoding = "UTF-8")
write_data <- function(x, path) { dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE); write.csv(x, path, row.names = FALSE, na = "NA", fileEncoding = "UTF-8") }
assert_columns <- function(d, cols) stopifnot(all(cols %in% names(d)))

# ---- 2. 01 Validate Sources ----
# Verify local raw data and source keys. No network requests.
sources <- read_data("Data/Source Register.csv")
assert_columns(sources, c("Source ID", "URL"))
stopifnot(!anyDuplicated(sources[["Source ID"]]), all(nzchar(sources[["Source ID"]])), all(grepl("^https?://", sources$URL)))
files <- list.files("Data/Raw", pattern = "[.]csv$", full.names = TRUE)
checks <- lapply(files, function(p) {
  d <- read_data(p); stopifnot(nrow(d) > 0, !anyDuplicated(d))
  if ("source id" %in% names(d)) stopifnot(all(!is.na(d[["source id"]]) & d[["source id"]] %in% sources[["Source ID"]]))
  data.frame(file = basename(p), rows = nrow(d), columns = ncol(d), missing_cells = sum(is.na(d)), md5 = unname(tools::md5sum(p)))
})
write_data(do.call(rbind, checks), "Results/Tables/Data Audit.csv")

# ---- 3. 02 Data Cleaning ----
# Preserve the original extracts. No imputation or fabricated observations.
files <- list.files("Data/Raw", pattern = "[.]csv$", full.names = TRUE)
for (p in files) {
  d <- read_data(p)
  if ("month" %in% names(d)) { stopifnot(!anyNA(as.Date(paste0(d$month,"-01")))); d <- d[order(d$month),,drop=FALSE] }
  write_data(d, file.path("Data/Processed",basename(p)))
}

# ---- 4. Main Analysis ----
e <- read_data("Data/Processed/Regulatory Evidence.csv")
j <- read_data("Data/Processed/Jurisdiction Scope.csv")
t <- read_data("Data/Processed/Taxonomy.csv")
stopifnot(all(e$jurisdiction %in% j$jurisdiction), all(e$dimension %in% t$dimension))
for (field in c("jurisdiction", "dimension")) {
  m <- as.data.frame(table(e[[field]])); names(m) <- c(field, "documented_records")
  write_data(m, file.path("Results/Tables", paste0("Evidence by ", field, ".csv")))
}
write_data(data.frame(documented_records=nrow(e), jurisdictions=length(unique(e$jurisdiction))), "Results/Tables/Evidence Summary.csv")
png("Results/Figures/Evidence by Function.png", width=1400, height=950, res=140)
par(mar=c(5,13,4,1)); z <- table(e$dimension)
barplot(z, horiz=TRUE, las=1, xlab="Documented records", main="Selected regulatory evidence", col="#126782"); dev.off()

writeLines(capture.output(sessionInfo()), "Results/R Session Information.txt")
message("Analysis completed successfully.")
