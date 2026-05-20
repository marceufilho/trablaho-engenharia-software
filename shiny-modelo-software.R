library(shiny)
library(ggplot2)
library(plotly)
library(DT)
library(caret)
library(rpart)
library(rpart.plot)

# Carrega o modelo de árvore treinado previamente
modelo <- readRDS("/home/marceu/Downloads/modelo_tree_software.rds")

# Dataset de exemplo (substitua pelo seu dataset real de software)
# Supondo um dataset com métricas de software e uma variável alvo "defeito"
set.seed(123)
software_data <- data.frame(
  loc = sample(50:5000, 200, replace = TRUE),
  complexidade = sample(1:50, 200, replace = TRUE),
  num_metodos = sample(1:100, 200, replace = TRUE),
  acoplamento = sample(0:30, 200, replace = TRUE),
  modulo = sample(c("Frontend", "Backend", "Database", "API"), 200, replace = TRUE),
  defeito = sample(c("Sim", "Nao"), 200, replace = TRUE)
)

ui <- fluidPage(
  titlePanel("Gráficos Interativos + Árvore de Decisão (Software)"),
  
  sidebarLayout(
    sidebarPanel(
      selectInput("modulo", "Selecione o módulo:", 
                  choices = unique(software_data$modulo),
                  selected = "Frontend"),
      
      h4("Parâmetros para Previsão:"),
      numericInput("loc", "Linhas de código (LOC):", value = 500, step = 10),
      numericInput("complexidade",