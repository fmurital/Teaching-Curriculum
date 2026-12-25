# STAT 8320 -- Module 7 Coding Exercise: Cluster Analysis
#
# Part 1 uses the real 11-language number-name dissimilarity data from the
# course's own "Clustering R code" reference document (counts of how often
# the same number 1-10 starts with a different letter in each pair of
# languages; English, Norwegian, Danish, Dutch, German, French, Spanish,
# Italian, Polish, Hungarian, Finnish). The matrix below is transcribed
# directly from that document's own printed R output, not re-derived.
#
# Part 2 demonstrates K-means on R's built-in USArrests data set (real
# 1973 US crime statistics by state: Murder, Assault, UrbanPop, Rape).
# The course's own R-code document illustrates K-means on a 97-country
# birth/death/infant-mortality data set hosted at an external course
# website; that full 97-row table could not be independently re-verified
# in this environment, so USArrests is used here instead as a real,
# base-R-provided data set with the same structure (several continuous
# variables measured on many units, looking for natural groupings).
# Students who want the original country example can find it worked in
# full in Cluster-analysis-R-code.pdf in this module's References folder.

# ---------------------------------------------------------------------
# Part 1: Hierarchical clustering on the language dissimilarity data
# ---------------------------------------------------------------------

languages <- c("en", "no", "dk", "nl", "de", "fr", "es", "it", "pl", "hu", "fi")

# Dissimilarity values for every pair, transcribed directly from the
# course's own printed R "dist" object (number of number-names, out of 10,
# that start with a different letter between each pair of languages).
# Each pair is assigned explicitly by name into a full symmetric matrix,
# which avoids relying on any particular row/column fill order.
pairs <- list(
  c("no","en",2),
  c("dk","en",2), c("dk","no",1),
  c("nl","en",7), c("nl","no",5), c("nl","dk",6),
  c("de","en",6), c("de","no",4), c("de","dk",5), c("de","nl",5),
  c("fr","en",6), c("fr","no",6), c("fr","dk",6), c("fr","nl",9), c("fr","de",7),
  c("es","en",6), c("es","no",6), c("es","dk",5), c("es","nl",9), c("es","de",7), c("es","fr",2),
  c("it","en",6), c("it","no",6), c("it","dk",5), c("it","nl",9), c("it","de",7), c("it","fr",1), c("it","es",1),
  c("pl","en",7), c("pl","no",7), c("pl","dk",6), c("pl","nl",10), c("pl","de",8), c("pl","fr",5), c("pl","es",3), c("pl","it",4),
  c("hu","en",9), c("hu","no",8), c("hu","dk",8), c("hu","nl",8), c("hu","de",9), c("hu","fr",10), c("hu","es",10), c("hu","it",10), c("hu","pl",10),
  c("fi","en",9), c("fi","no",9), c("fi","dk",9), c("fi","nl",9), c("fi","de",9), c("fi","fr",9), c("fi","es",9), c("fi","it",8), c("fi","pl",9), c("fi","hu",8)
)
stopifnot(length(pairs) == choose(11, 2))

d_full <- matrix(0, nrow = 11, ncol = 11, dimnames = list(languages, languages))
for (p in pairs) {
  a <- p[1]; b <- p[2]; v <- as.numeric(p[3])
  d_full[a, b] <- v
  d_full[b, a] <- v
}
stopifnot(isSymmetric(d_full))
d <- as.dist(d_full)

cat("Language dissimilarity matrix:\n")
print(d)

d_single <- hclust(d, method = "single")
d_complete <- hclust(d, method = "complete")
d_ward <- hclust(d, method = "ward.D")

png("lang_dendrograms.png", width = 1400, height = 500, res = 110)
par(mfrow = c(1, 3))
plot(d_single, main = "Single Linkage")
plot(d_complete, main = "Complete Linkage")
plot(d_ward, main = "Ward's Method")
rect.hclust(d_ward, 3)
dev.off()

cat("\nWard's method, cut into 3 clusters:\n")
print(cutree(d_ward, 3))

# ---------------------------------------------------------------------
# Part 2: K-means on USArrests (real base-R data, 50 US states, 1973)
# ---------------------------------------------------------------------

data(USArrests)
cat("\nUSArrests, first rows:\n")
print(head(USArrests))

arrests.s <- scale(USArrests)

set.seed(8320)
km3 <- kmeans(arrests.s, 3, nstart = 20)
cat("\nK-means (k=3) cluster sizes:\n")
print(km3$size)
cat("\nK-means (k=3) cluster centers (standardized units):\n")
print(round(km3$centers, 3))

# Scree / elbow plot: total within-cluster SS across k = 1..10
wss <- sapply(1:10, function(k) kmeans(arrests.s, k, nstart = 20)$tot.withinss)
png("usarrests_scree.png", width = 700, height = 500, res = 110)
plot(1:10, wss, type = "b", pch = 19,
     xlab = "Number of clusters k", ylab = "Total within-cluster SS",
     main = "USArrests: Choosing k")
dev.off()

cat("\nTotal within-cluster SS for k = 1..10:\n")
print(round(wss, 2))

cat("\nStates in each cluster (k=3):\n")
for (cl in 1:3) {
  cat("Cluster", cl, ":\n")
  print(rownames(USArrests)[km3$cluster == cl])
}

cat("\nDone.\n")
