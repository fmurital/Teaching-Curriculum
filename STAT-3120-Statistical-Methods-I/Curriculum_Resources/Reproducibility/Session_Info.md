# Reproducibility

Captured from the actual RStudio session the Module 1-6 scripts were
run and verified in, after all six modules' packages were loaded.

```
R version 4.5.2 (2025-10-31 ucrt)
Platform: x86_64-w64-mingw32/x64
Running under: Windows 11 x64 (build 26200)

other attached packages:
epiR_3.0.1     survival_3.8-3   car_3.1-5   carData_3.0-6
nortest_1.0-4  moments_0.14.1   dplyr_1.2.1 readxl_1.5.0.1
```

`ggplot2` (4.0.3) and `tidyr` (1.3.2) also get pulled in as
dependencies of the packages above, even though no module loads them
directly.

A fresh install only needs:

```r
install.packages(c("readxl", "dplyr", "car", "moments", "nortest", "epiR"))
```

`epiR` wasn't already on the machine this course was built on and had
to be installed the first time Module 6 needed it; everything else
was already present from earlier modules.
