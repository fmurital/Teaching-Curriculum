# Module 9 References

Brown, A. R. (n.d.). *6 Communicating Association Between Variables*. DATA 3230 Textbook. https://abrown9008.github.io/DATA-3230-Textbook/association.html

This module adapts section 6.3 of Dr. Brown's real chapter (association between two categorical variables with bar charts: grouped, stacked, 100% stacked, and a final `viridis`/`geom_label()` polished version), substituting his `ggplot2::diamonds` example (cut crossed with color) with two real categorical variables built from `ames_housing.csv` (`style_group`, collapsed from the real `house_style` column, crossed with the real `bldg_type` column).

De Cock, D. (2011). Ames, Iowa: Alternative to the Boston Housing Data as an End of Semester Regression Project. *Journal of Statistics Education*, 19(3). https://doi.org/10.1080/10691898.2011.11889627

Wickham, H. (2016). *ggplot2: Elegant Graphics for Data Analysis*. Springer-Verlag New York. https://ggplot2.tidyverse.org

Wickham, H., Pedersen, T. L., & Seidel, D. (2024). *scales: Scale Functions for Visualization* [R package]. https://scales.r-lib.org

Garnier, S., Ross, N., Rudis, R., Camargo, A. P., Sciaini, M., & Scherer, C. (2024). *viridis: Colorblind-Friendly Color Maps for R* [R package]. https://sjmgarnier.github.io/viridis/

ggplot2 reference: `geom_bar()` and position adjustments `position_dodge()`, `position_stack()`, and `position_fill()`. https://ggplot2.tidyverse.org/reference/geom_bar.html

ggplot2 reference: `geom_label()`. https://ggplot2.tidyverse.org/reference/geom_text.html

viridis reference: `scale_fill_viridis()` and the viridis color map's design for perceptual uniformity and colorblind accessibility. https://sjmgarnier.github.io/viridis/reference/scale_viridis.html
