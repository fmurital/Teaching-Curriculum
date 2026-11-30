# Module 10 Practice Questions

These questions are ungraded practice. An answer key is available to instructors in the private repository.

1. Dr. Austin R. Brown's real DATA 3230 Textbook has exactly six chapters. Why does this module not follow one of his chapters the way Modules 2 through 9 did?
2. What three aesthetics does `geom_tile()` need mapped from data, and how is that similar to what `geom_bar()` needs?
3. `cor()` returns a correlation matrix in wide format. Why does `geom_tile()` need the long format `reshape2::melt()` produces instead?
4. In this module's polished heatmap, `scale_fill_viridis(option = "C", limits = c(-1, 1))` fixes the color scale's real range. Why does fixing it to -1 and 1, rather than letting `ggplot2` choose automatically, matter for a correlation heatmap specifically?
5. This module's real strongest non-diagonal correlation is between `overall_qual` and `sale_price`, at 0.79. Does this number appear anywhere in a previous module's real output? If so, where?
6. Module 9's `style_group` by `bldg_type` association was shown as grouped, stacked, and 100% stacked bar charts. This module shows the exact same real counts as a heatmap. Name one real question a 100% stacked bar chart answers that a heatmap of raw counts does not.
7. In your own words, what is the real difference in purpose between Tableau and R with `ggplot2`, based on this module's notes?
8. Dr. Brown's own textbook preface lists a reference book about a tool other than R. Which tool, and what is the book's title?
