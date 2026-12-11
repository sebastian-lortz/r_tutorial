# R tutorial – Research Methods, Year 1
 
Step-by-step R tutorials (Quarto `.qmd`, html + pdf) for first-year students with no programming experience. Each week explains an idea and lets students try it in **Your turn** tasks. Students work on the University Workplace (UWP), in one folder, `quantitative_research_methods`, on their X: drive, and build on the class survey data (`class_survey.csv`). The explanations use an example dataset; the **Your turn** tasks use the students' own data, with the placeholders `your_iv` and `your_dv`.
 
## Weeks
 
| Week | File | Topic | Main R |
|---|---|---|---|
| 1 | `r_tutorial_week_01.qmd` | UWP, folders, RStudio, scripts, working directory, objects, vectors, indexing, functions | `<-`, `c()`, `[ ]`, `mean()`, `getwd()` |
| 2 | `r_tutorial_week_02.qmd` | Load, inspect, clean and describe the class data | `read.csv()`, `$`, `summary()`, `ifelse()`, `as.factor()`, `table()`, `hist()`, `boxplot()`, `write.csv()` |
| 3 | `r_tutorial_week_03.qmd` | Sample vs population, sampling distribution, standard error, 95% CI by hand (Table A) | `sample()`, `set.seed()`, `rnorm()`, `replicate()` |
| 4 | `r_tutorial_week_04.qmd` | Hypothesis testing: one-sample t-test by hand, Welch two-sample t-test, raw difference, Type I/II errors, power | `t.test()`, `pt()` |
| 5 | `r_tutorial_week_05.qmd` | Simple regression: dummy vs t-test, correlation, slope test, R², assumptions, deviating observations | `lm()`, `summary()`, `cor.test()`, `plot(model)` |
| 6 | `r_tutorial_week_06.qmd` | Threats to validity: comparable groups, confounding, dropout (example data `reading_support.csv`, on Brightspace) | `tapply()`, `prop.table()`, `is.na()`, `na.rm = TRUE` |
| FAQ | `faq/r_tutorial_faq.qmd` | Common error messages and their solutions, for students | – |
 
## Rendering
 
Render all weeks (HTML and PDF) and this README from the repository folder in the Terminal:
 
```bash
for f in week0*/r_tutorial_week_0*.qmd; do quarto render "$f"; done
quarto render faq/r_tutorial_faq.qmd
quarto render README.md
```
 
The teal **Your turn** box in the PDF files comes from the filter `your-turn.lua` (set in `_quarto.yml`).
 
This needs R, Quarto and, for the PDF files, TinyTeX (install once with `quarto install tinytex`). Week 6 also writes `reading_support.csv` next to its `.qmd`; upload this file to Brightspace.
 
## Adding an error to the FAQ
 
Add each new error to `faq/r_tutorial_faq.qmd`, under the section that fits best (R cannot find something / R gives unexpected output / Something is wrong with my code / Problems with tests and models). Use this template, then render the FAQ again:
 
```markdown
## `Error in ... : the message, with ... for the part that changes`
 
> For example:
>
> `the full message as a student saw it`
 
**Problem:** What the message means, in simple words.
 
**Solution:**
 
1.  First thing to check.
2.  Second thing to check.
```
 
## Design conventions
 
### Panels
 
| Element | Markdown | Look (flatly) | Used for | Title |
|---|---|---|---|---|
| Your turn | `::: your-turn` + `### Your turn {.unnumbered}` | Teal bg `#eaf4f1`, border `#18bc9c` (custom CSS) | The task to do now; after (almost) every explanation. Each subtask has a code: section number + letter (`**5c.**`) | "Your turn" |
| Note | `::: {.callout-note}` | Blue | Examples, analogies, concepts, checklists | "Example: …" or short concept |
| Tip | `::: {.callout-tip}` | Green | Shortcuts, links between ideas | Short descriptive |
| Optional | `::: {.callout-tip collapse="true"}` | Green, folded | Extra material | "Going further (optional): …" |
| Warning | `::: {.callout-warning}` | Orange | Common mistakes, error messages | "Watch out" / "Watch out: …" |
| Important | `::: {.callout-important}` | Red | Must not miss, serious research errors | Short direct |
| Blockquote | `>` | Grey | Once only (week 1, console output) | – |
 
### Inline formatting
 
| What | Format | Example |
|---|---|---|
| Code, functions, objects, files | `` `...` `` | `mean()`, `survey`, `week5.R` |
| Key terms (first use) | `**...**` | **working directory** |
| UI, menus, keys | `*...*` | *Session* > *Set Working Directory*, *Ctrl* + *Enter* |
| Maths | `$...$`, `$$...$$` | $H_0: \beta = 0$ |
| Numbers from data in text | `` `r ...` `` | slope, CI, p in example conclusions |
 
### Plot colours
 
| Colour | Meaning |
|---|---|
| `steelblue` | Data (bars, dots, curves); first group |
| red | Cut-offs, CI edges (dashed); regression line (solid) |
| black | Population value |
| grey | Background (CI hits, residual lines) |
 