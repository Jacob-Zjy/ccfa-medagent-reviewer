# ==============================================================================
# CCFA-MedAgent-Reviewer Skill 配套脚本：临床队列数据体检与统计风险审计
# 用法：Rscript audit_cohort_hygiene.R <csv_path> <outcome_col> [group_col]
# 示例：Rscript audit_cohort_hygiene.R data.csv status group
# ==============================================================================

suppressPackageStartupMessages({
  library(dplyr)
})

args <- commandArgs(trailingOnly = TRUE)
csv_path    <- ifelse(length(args) >= 1, args[1], "data.csv")
outcome_col <- ifelse(length(args) >= 2, args[2], "status")
group_col   <- ifelse(length(args) >= 3, args[3], "group")

df <- read.csv(csv_path, stringsAsFactors = FALSE)
cat("================ 1. 基础概况与缺失值审计 ================\n")
cat(sprintf("样本量 N = %d, 变量数 P = %d\n", nrow(df), ncol(df)))
na_cnt <- colSums(is.na(df))
if (all(na_cnt == 0)) {
  cat("[PASS] 全部字段无缺失值。\n")
} else {
  cat("[WARN] 存在缺失字段：\n")
  print(na_cnt[na_cnt > 0])
}

cat("\n================ 2. 结局分布与 EPV 承载上限 ================\n")
if (outcome_col %in% names(df)) {
  tab_y <- table(df[[outcome_col]])
  print(tab_y)
  min_events <- min(tab_y)
  event_rate <- max(tab_y) / nrow(df)
  cat(sprintf("少数类事件数 = %d -> 按 EPV>=10，多因素模型建议最多纳入 %d 个自由度。\n",
              min_events, floor(min_events / 10)))
  if (length(tab_y) == 2 && (tab_y[2] / nrow(df)) > 0.10) {
    cat("[FLAG] 结局发生率 > 10%，Logistic 回归 OR 不可直接解释为相对危险度 (RR)。\n")
  }
}

cat("\n================ 3. 连续变量正态性与极端值审计 ================\n")
for (col in names(df)) {
  x <- df[[col]]
  if (is.numeric(x) && length(unique(x)) > 10 && tolower(col) != "id") {
    sw <- if (length(x) <= 5000) shapiro.test(x)$p.value else NA
    q <- quantile(x, probs = c(0.25, 0.75), na.rm = TRUE)
    iqr <- q[2] - q[1]
    outliers <- sum(x < (q[1] - 1.5 * iqr) | x > (q[2] + 1.5 * iqr), na.rm = TRUE)
    cat(sprintf("变量 %-18s | Min=%.2f, Median=%.2f, Max=%.2f | Shapiro P=%.4f | IQR离群值=%d\n",
                col, min(x, na.rm=TRUE), median(x, na.rm=TRUE), max(x, na.rm=TRUE), sw, outliers))
    if (!is.na(sw) && sw < 0.05) {
      cat(sprintf("  -> [FLAG] %s 不符合正态分布，建议采用中位数(IQR) + 非参数检验。\n", col))
    }
  }
}

cat("\n================ 4. 分类变量完全分离与理论频数审计 ================\n")
for (col in names(df)) {
  x <- df[[col]]
  if (col != outcome_col && col != "id" && length(unique(x)) <= 6) {
    if (outcome_col %in% names(df)) {
      ct_y <- table(x, df[[outcome_col]])
      if (any(ct_y == 0)) {
        cat(sprintf("[WARN] %s x %s 存在零单元格，常规 Logistic 回归可能触发完全分离！\n", col, outcome_col))
      }
    }
    if (group_col %in% names(df) && col != group_col) {
      ct_g <- table(x, df[[group_col]])
      min_exp <- suppressWarnings(min(chisq.test(ct_g)$expected))
      if (min_exp < 5) {
        cat(sprintf("[FLAG] %s x %s 最小理论频数 = %.2f (<5)，基线表应切换 Fisher 精确检验。\n",
                    col, group_col, min_exp))
      }
    }
  }
}
cat("\n审计完成。请结合临床专业知识对以上 [WARN]/[FLAG] 条目进行人工复核。\n")
