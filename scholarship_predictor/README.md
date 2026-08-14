# Scholarship Eligibility Predictor

A Decision Tree-based Shiny application in R that predicts scholarship eligibility
based on a student's GPA, test score, family income, number of dependents, and
attendance percentage.

## Project Structure

```
scholarship_predictor/
├── app.R              # Main Shiny app (data loading, model training, UI/server)
├── data/
│   └── scholarship_data.csv   # Place your dataset here (not included)
└── README.md
```

## Setup

1. Install R and RStudio.
2. Open `app.R` in RStudio.
3. Install the required packages (uncomment the line at the top of `app.R` and run it once):
   ```r
   install.packages(c("readr", "rpart", "rpart.plot", "shiny"))
   ```
4. Place your `scholarship_data.csv` file inside the `data/` folder.
   The CSV should contain these columns: `GPA`, `TestScore`, `Income`, `Dependents`,
   `Attendance`, `Eligible`.
5. Click **Run App** in RStudio, or run:
   ```r
   shiny::runApp("app.R")
   ```

## How It Works

- Trains a Decision Tree classifier (`rpart`) on the historical scholarship dataset.
- Displays the tree structure visually with `rpart.plot`.
- Provides an interactive Shiny form where you can enter a student's details and
  get an instant eligibility prediction.
