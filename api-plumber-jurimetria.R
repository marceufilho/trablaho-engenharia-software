library(rpart)

modelo <- readRDS("/home/marceu/modelo_tree.rds")

#* @apiTitle API de Árvore de Decisão com o dataset dados_jurimetria
#* @param area
#* @param valor_acao
#* @param tipo_parte_autora
#* @param ente_publico_reu
#* @param advogado_especializado
#* @param foro
#* @get /prever
function(area, valor_acao, tipo_parte_autora,
         ente_publico_reu, advogado_especializado, foro) {
  
  valor_acao <- as.numeric(valor_acao)
  if(is.na(valor_acao)) {
    return(list(error = "Parâmetro inválido"))
  }
  
  novo_dado <- data.frame(
    area = area,
    valor_acao = valor_acao,
    tipo_parte_autora = tipo_parte_autora,
    ente_publico_reu = ente_publico_reu,
    advogado_especializado = advogado_especializado,
    foro = foro
  )
  
  predicao <- predict(modelo, newdata = novo_dado, type = "class")
  
  return(list(
    entrada = novo_dado,
    resultado_previsto = as.character(predicao)
  ))
}

