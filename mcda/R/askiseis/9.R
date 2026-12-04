# 1. Δημιουργία του πίνακα συνάφειας (Contingency Table)
data <- matrix(c(100, 71, 29,
                 146, 32, 17), 
               nrow = 2, byrow = TRUE)

# Προσθήκη ονομάτων στις γραμμές και τις στήλες για ευκρίνεια
rownames(data) <- c("Placebo", "Νέο Εμβόλιο")
colnames(data) <- c("Δεν νόσησαν", "Νόσησαν ελαφρά", "Νόσησαν βαριά")

# Εμφάνιση του πίνακα
print(data)

# 2. Εκτέλεση του ελέγχου ανεξαρτησίας X^2 (Chi-squared test)
test_result <- chisq.test(data)

# Εμφάνιση των αποτελεσμάτων του ελέγχου
print(test_result)

# Προαιρετικά: Εμφάνιση των αναμενόμενων συχνοτήτων (Expected frequencies)
print(test_result$expected)

# 3. Έλεγχος απόφασης για α = 10% (0.10) και α = 5% (0.05)
p_val <- test_result$p.value

cat("p-value:", p_val, "\n")
cat("Απόρριψη H0 σε ε.σ. 10%:", p_val < 0.10, "\n")
cat("Απόρριψη H0 σε ε.σ. 5%:", p_val < 0.05, "\n")