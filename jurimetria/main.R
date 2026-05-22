# Instalar pacotes (apenas na primeira vez)
install.packages("rpart")
install.packages("rpart.plot")
install.packages("caret")

# Carregar bibliotecas
library(rpart)
library(rpart.plot)
library(caret)

# Importar arquivo CSV
dados <- read.csv(
  file.choose(),
  sep = ",",
  header = TRUE,
  stringsAsFactors = TRUE
)

# Verificar nomes das colunas
names(dados)

# Verificar estrutura dos dados
str(dados)

# Transformar variável alvo em fator
dados$resultado <- as.factor(dados$resultado)

# Separação treino/teste
set.seed(123)

indice_treino <- createDataPartition(
  y = dados$resultado,
  p = 0.7,
  list = FALSE
)

treino <- dados[indice_treino, ]
teste  <- dados[-indice_treino, ]

# Criar modelo de árvore de decisão
modelo_tree <- rpart(
  resultado ~ .,
  data = treino,
  method = "class"
)

# Mostrar resumo do modelo
print(modelo_tree)

# Plotar árvore
rpart.plot(
  modelo_tree,
  type = 4,
  extra = 104,
  fallen.leaves = TRUE,
  box.palette = "Blues"
)

# Fazer previsões
pred_tree <- predict(
  modelo_tree,
  teste,
  type = "class"
)

# Matriz de confusão
confusionMatrix(
  pred_tree,
  teste$resultado
)