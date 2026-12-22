boxplot(streams)

# paired test, because both measurements were made at the same location
t.test(streams$down, streams$up, paired = TRUE)
