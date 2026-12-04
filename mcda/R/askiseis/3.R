# Δεδομένα
x <- 140      # Αριθμός ατόμων που απάντησαν ΝΑΙ
n <- 240      # Συνολικό δείγμα
p0 <- 0.50    # Ποσοστό αναφοράς (50%)

# i) Έλεγχος υπόθεσης (H0: p = 0.50 έναντι H1: p > 0.50) σε α = 0.05
# Βάζουμε correct = FALSE για κανονική προσέγγιση χωρίς διόρθωση συνέχειας (όπως στη θεωρία)
test_i <- prop.test(x = x, n = n, p = p0, alternative = "greater", correct = FALSE)
print(test_i)

# ii) 95% Διάστημα Εμπιστοσύνης για το πραγματικό ποσοστό p
test_ii <- prop.test(x = x, n = n, conf.level = 0.95, correct = FALSE)
test_ii$conf.int