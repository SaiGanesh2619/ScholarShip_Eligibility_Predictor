# --------------------------------------------------------
# Scholarship Eligibility Predictor (Decision Tree + Shiny)
# --------------------------------------------------------

# Install required packages (run once, then comment out)
# install.packages(c("readr", "rpart", "rpart.plot", "shiny"))

library(readr)
library(rpart)
library(rpart.plot)
library(shiny)

# --------------------------------------------------------
# LOAD DATA
# --------------------------------------------------------
# Place scholarship_data.csv inside the data/ folder of this project
data <- read_csv("data/scholarship_data.csv")
data$Eligible <- as.factor(data$Eligible)

# --------------------------------------------------------
# TRAIN DECISION TREE
# --------------------------------------------------------
model <- rpart(
  Eligible ~ GPA + TestScore + Income + Dependents + Attendance,
  data = data,
  method = "class",
  control = rpart.control(cp = 0.01)
)

print(model)
rpart.plot(model)

# --------------------------------------------------------
# SHINY APP FOR GUI
# --------------------------------------------------------
ui <- fluidPage(
  titlePanel("Scholarship Eligibility Predictor (Decision Tree)"),

  sidebarLayout(
    sidebarPanel(
      numericInput("gpa", "GPA:", value = 3.5, min = 0, max = 4, step = 0.1),
      numericInput("score", "Test Score:", value = 90, min = 0, max = 100),
      numericInput("income", "Family Income:", value = 30000, min = 0),
      numericInput("dependents", "Dependents:", value = 2, min = 0),
      numericInput("attendance", "Attendance (%):", value = 90, min = 0, max = 100),
      actionButton("predict", "Predict Eligibility")
    ),

    mainPanel(
      h3("Prediction Result"),
      verbatimTextOutput("result"),
      hr(),
      h3("Decision Tree Plot"),
      plotOutput("treePlot")
    )
  )
)

server <- function(input, output) {

  # Make prediction when user clicks button
  observeEvent(input$predict, {
    newdata <- data.frame(
      GPA = input$gpa,
      TestScore = input$score,
      Income = input$income,
      Dependents = input$dependents,
      Attendance = input$attendance
    )

    pred <- predict(model, newdata, type = "class")

    output$result <- renderText({
      paste("Eligibility Prediction:", pred)
    })
  })

  # Show decision tree plot
  output$treePlot <- renderPlot({
    rpart.plot(model)
  })
}

# Run the app inside RStudio
shinyApp(ui = ui, server = server)
