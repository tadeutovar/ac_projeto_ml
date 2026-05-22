# Pacotes
library(rpart)
library(rpart.plot)
library(caret)

# Dados
data(iris)

# Garantir que a variável alvo é numérica
iris$Petal.Length <- as.numeric(iris$Petal.Length)

# Separação treino/teste
set.seed(123)

indice_treino <- createDataPartition(
  y = iris$Petal.Length,
  p = 0.7,
  list = FALSE
)

treino <- iris[indice_treino, ]
teste  <- iris[-indice_treino, ]

# Modelo de REGRESSÃO
modelo_tree <- rpart(
  Petal.Length ~ .,
  data = treino,
  method = "anova"
)

# Visualização da árvore
rpart.plot(
  modelo_tree,
  type = 4,
  extra = 101,
  fallen.leaves = TRUE,
  box.palette = "Greens"
)

# Predição
pred_tree <- predict(modelo_tree, teste)

# Garantir numérico
pred_tree <- as.numeric(pred_tree)
obs <- as.numeric(teste$Petal.Length)

# Avaliação
RMSE(pred_tree, obs)
MAE(pred_tree, obs)