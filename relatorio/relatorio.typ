#import "modelo/IFES-DOC/ifes-doc.typ": *

#show: setup.with(
  title: [Resolução da Lista de Exercícios Teóricos],
  subtitle: [Classificadores e Explicabilidade — Reconhecimento de Padrões],
  author: "Alan Pancieri Berger Saar",
  affiliation: "PPCOMP - Campus Serra - IFES",
  course: "Reconhecimento de Padrões (Turma 2026/1)",
  date: "11 de Julho de 2026",
)

#let questao(num, tipo, pergunta) = {
  block(
    fill: luma(250),
    inset: (x: 12pt, y: 10pt),
    radius: 4pt,
    stroke: 0.5pt + luma(210),
    width: 100%,
    breakable: true,
  )[
    #text(weight: "bold", fill: color-primary)[Questão #num. (#tipo)] \
    #v(4pt)
    #pergunta
  ]
}

#let resposta(conteudo) = {
  block(
    width: 100%,
    inset: (left: 10pt, top: 4pt, bottom: 8pt),
    stroke: (left: 2pt + color-primary.lighten(50%)),
  )[
    #text(weight: "bold", fill: color-primary.darken(20%))[Resposta:] \
    #v(2pt)
    #conteudo
  ]
}

= Módulo 1 — Fundamentos de Classificação

#questao(1, "Múltipla escolha", [
  Um sistema de diagnóstico que, a partir de uma imagem de lâmina histopatológica, deve indicar simultaneamente a presença ou ausência de cada uma de 5 patologias distintas (podendo haver mais de uma ao mesmo tempo) é um problema de:
  
  a) Classificação binária \
  b) Classificação multiclasse \
  c) Classificação multilabel \
  d) Regressão ordinal
])

#resposta([
  *Alternativa correta: c) Classificação multilabel*
  
  *Justificativa:* 
  A classificação multilabel é o paradigma indicado quando cada instância de dados pode ser associada a um conjunto de rótulos não mutuamente exclusivos. No cenário proposto, a imagem histopatológica pode apresentar qualquer combinação das 5 patologias (ex: nenhuma, apenas uma, ou múltiplas simultaneamente), sendo cada patologia modelada por uma saída binária independente (presença/ausência).
])

#questao(2, "Dissertativa curta", [
  Explique, com um exemplo próprio (diferente do usado no enunciado da questão anterior), a diferença conceitual entre classificação multiclasse e classificação multilabel. Por que essa distinção afeta a escolha da função de perda e das métricas de avaliação?
])

#resposta([
  *Diferença Conceitual e Exemplo:*
  - *Classificação Multiclasse:* Cada exemplo pertence a exatamente uma única classe dentre $K$ possíveis ($K > 2$). Os rótulos são mutuamente exclusivos. Exemplo: Classificar o gênero de um livro em uma prateleira física onde ele só pode estar em uma seção (ex: "Ficção Científica", *ou* "Biografia", *ou* "História").
  - *Classificação Multilabel:* Cada exemplo pode ser associado a múltiplos rótulos simultaneamente. Os rótulos não são mutuamente exclusivos. Exemplo: Atribuir palavras-chave (*tags*) a uma postagem de blog (ex: uma mesma postagem pode receber as tags "Tecnologia", "Inteligência Artificial" e "Educação" ao mesmo tempo).

  *Impacto na Função de Perda e Métricas:*
  - *Função de Perda:* Na classificação multiclasse, utiliza-se a ativação *Softmax* na camada de saída (que gera uma distribuição de probabilidade sobre todas as classes cuja soma é igual a 1) associada à perda de *Entropia Cruzada Categorizada* (Categorical Cross-Entropy). Na classificação multilabel, utiliza-se a ativação *Sigmoide* para cada neurônio de saída de forma independente, associada à perda de *Entropia Cruzada Binária* (Binary Cross-Entropy) calculada para cada rótulo, pois as decisões de presença de cada classe são tratadas de forma independente.
  - *Métricas de Avaliação:* Métricas multiclasse (como acurácia padrão) medem se o modelo acertou a única classe correta. Em problemas multilabel, a acurácia clássica (Exact Match Ratio ou subset accuracy) é extremamente rígida (exige o acerto de todo o conjunto de rótulos), sendo necessário adotar métricas como a perda de Hamming (*Hamming Loss*), que computa a fração de rótulos incorretos, ou calcular médias macro/micro de F1-score adaptadas para multirrótulos.
])

#questao(3, "Múltipla escolha", [
  Em um problema de classificação multiclasse com $K$ classes, a estratégia "um-contra-todos" (_one-vs-rest_) consiste em:
  
  a) Treinar um único classificador que produz $K$ saídas simultâneas \
  b) Treinar $K$ classificadores binários, cada um separando uma classe das demais \
  c) Treinar $1/2 K (K - 1)$ classificadores binários, um para cada par de classes \
  d) Treinar um classificador hierárquico em árvore
])

#resposta([
  *Alternativa correta: b) Treinar $K$ classificadores binários, cada um separando uma classe das demais*
  
  *Justificativa:*
  A estratégia *one-vs-rest* (OvR) ou *one-vs-all* decompõe o problema multiclasse em $K$ problemas de classificação binária independentes. Para cada classe $i in {1, ..., K}$, treina-se um classificador binário projetado para distinguir os exemplos pertencentes à classe $i$ (classe positiva) de todos os outros exemplos pertencentes às demais $K-1$ classes (classe negativa). No momento da inferência, o rótulo da classe cujo classificador apresentar a maior confiança é atribuído ao exemplo.
])

#questao(4, "Múltipla escolha", [
  Classificadores generativos se caracterizam por modelar:
  
  a) Diretamente a fronteira de decisão entre as classes \
  b) A distribuição condicional $P(Y | X)$ \
  c) A distribuição conjunta $P(X, Y)$, permitindo derivar $P(Y | X)$ via Bayes \
  d) Apenas a distribuição marginal $P(X)$
])

#resposta([
  *Alternativa correta: c) A distribuição conjunta $P(X, Y)$, permitindo derivar $P(Y | X)$ via Bayes*
  
  *Justificativa:*
  Os classificadores generativos buscam aprender como os dados de cada classe são gerados. Para isso, estimam a distribuição conjunta $P(X, Y) = P(X | Y) P(Y)$. Uma vez obtidos o verossimilhança $P(X | Y)$ e a probabilidade a priori $P(Y)$, utiliza-se o Teorema de Bayes para calcular a probabilidade a posteriori $P(Y | X) = (P(X | Y) P(Y)) / P(X)$ e tomar a decisão de classificação.
])

#questao(5, "Múltipla escolha", [
  Dos classificadores abaixo, qual é tipicamente classificado como discriminativo?
  
  a) Naive Bayes \
  b) Regressão Logística \
  c) Modelo de Misturas Gaussianas (GMM) usado como classificador \
  d) Linear Discriminant Analysis (LDA)
])

#resposta([
  *Alternativa correta: b) Regressão Logística*
  
  *Justificativa:*
  A Regressão Logística é um classificador discriminativo clássico pois modela diretamente a probabilidade a posteriori $P(Y | X)$ por meio de uma função sigmoide aplicada a uma combinação linear dos atributos de entrada, focando em aprender a fronteira de decisão entre as classes. Por outro lado, Naive Bayes, GMM e LDA são modelos generativos, pois estimam a distribuição dos dados para cada classe ($P(X | Y)$) para depois computar a probabilidade condicional via regra de Bayes.
])

#questao(6, "Dissertativa curta", [
  Um colega argumenta que "classificadores generativos são sempre piores, então não há razão para estudá-los". Concorde ou discorde, apresentando pelo menos uma vantagem prática de um classificador generativo frente a um discriminativo (considere, por exemplo, cenários com poucos dados rotulados ou necessidade de detectar outliers).
])

#resposta([
  *Discordo do argumento.* 
  Embora os classificadores discriminativos (como SVM, Regressão Logística ou redes neurais) costumem apresentar maior capacidade assintótica e menor erro em cenários com abundância de dados, os classificadores generativos possuem vantagens cruciais:
  
  1. *Eficiência com Poucos Dados:* Modelos generativos (como o Naive Bayes) tipicamente convergem para seu limite de erro assintótico muito mais rapidamente (com complexidade de dados de ordem $O(log N)$, onde $N$ é o número de atributos) do que modelos discriminativos (que necessitam de $O(N)$ amostras). Assim, são mais robustos e evitam overfitting em cenários de escassez extrema de dados.
  2. *Detecção de Outliers e Anomalias:* Por modelarem a densidade conjunta $P(X, Y)$, modelos generativos permitem calcular a probabilidade marginal $P(X) = sum_(y) P(X | Y=y) P(Y=y)$. Se $P(X)$ for extremamente baixo para uma nova instância, podemos identificá-la com segurança como um *outlier* (exemplo fora da distribuição de treino), algo que modelos discriminativos puros (que aprendem apenas a separação $P(Y | X)$) não conseguem fazer nativamente.
  3. *Tratamento de Dados Faltantes:* Na presença de valores nulos nos atributos, classificadores generativos podem simplesmente marginalizar as variáveis ausentes na fase de inferência sem a necessidade de imputação explícita complexa.
])

#questao(7, "Cálculo", [
  Um classificador binário foi avaliado em um conjunto de teste com 100 exemplos positivos e 900 negativos, produzindo a seguinte matriz de confusão:
  
  #align(center)[
    #table(
      columns: (1.5fr, 1.2fr, 1.2fr),
      align: center + horizon,
      [], [*Predito Positivo*], [*Predito Negativo*],
      [*Real Positivo*], [70], [30],
      [*Real Negativo*], [20], [880]
    )
  ]
  
  Calcule: acurácia, precisão, recall (sensibilidade), especificidade e F1-score. Mostre os cálculos.
])

#resposta([
  A partir da matriz de confusão fornecida, identificamos os seguintes componentes:
  - *Verdadeiros Positivos ($T P$):* $70$
  - *Falsos Negativos ($F N$):* $30$
  - *Falsos Positivos ($F P$):* $20$
  - *Verdadeiros Negativos ($T N$):* $880$
  - *Total de Exemplos ($N$):* $T P + F N + F P + T N = 70 + 30 + 20 + 880 = 1000$

  Abaixo são apresentados os cálculos detalhados para cada métrica:

  1. *Acurácia (Accuracy):* Mede a proporção geral de predições corretas.
     #formula($ text("Acurácia") = (T P + T N) / N = (70 + 880) / 1000 = 950 / 1000 = 0.95 " (95.0%)" $)

  2. *Precisão (Precision):* Mede a proporção de predições positivas que são de fato corretas.
     #formula($ text("Precisão") = (T P) / (T P + F P) = 70 / (70 + 20) = 70 / 90 = 7/9 approx 0.7778 " (77.78%)" $)

  3. *Recall ou Sensibilidade (Sensitivity):* Mede a proporção de exemplos positivos reais corretamente identificados pelo modelo.
     #formula($ text("Recall") = (T P) / (T P + F N) = 70 / (70 + 30) = 70 / 100 = 0.70 " (70.0%)" $)

  4. *Especificidade (Specificity):* Mede a proporção de exemplos negativos reais corretamente identificados.
     #formula($ text("Especificidade") = (T N) / (T N + F P) = 880 / (880 + 20) = 880 / 900 = 88/90 approx 0.9778 " (97.78%)" $)

  5. *F1-score:* Média harmônica entre Precisão e Recall.
     #formula($ F_1 = 2 dot (text("Precisão") dot text("Recall")) / (text("Precisão") + text("Recall")) = 2 dot (7/9 dot 0.70) / (7/9 + 0.70) = 2 dot (4.9 / 9) / (13.3 / 9) = 9.8 / 13.3 approx 0.7368 " (73.68%)" $)
])

#questao(8, "Dissertativa curta", [
  Com base na matriz de confusão da questão anterior, explique por que a acurácia isoladamente pode transmitir uma impressão enganosa do desempenho do modelo nesse cenário. Qual(is) métrica(s) você recomendaria reportar em conjunto com ou no lugar da acurácia, e por quê?
])

#resposta([
  *Por que a Acurácia é Enganosa:*
  O conjunto de dados é altamente desbalanceado, com $90\%$ de amostras pertencentes à classe negativa ($900/1000$). Devido a essa assimetria, um classificador trivial e inútil que simplesmente predissesse a classe negativa para todos os exemplos obteria uma acurácia de $90\%$. No caso analisado, a acurácia de $95\%$ sugere uma excelente performance geral, mas mascara o fato de que o modelo falhou em detectar $30\%$ dos casos positivos reais ($F N = 30$, resultando em um Recall de apenas $70\%$).

  *Métricas Recomendadas:*
  1. *F1-score:* Por ser a média harmônica entre precisão e recall, ela resume de forma equilibrada o desempenho na classe de interesse (positiva) sem ser inflacionada pelo grande volume de verdadeiros negativos.
  2. *Recall (Sensibilidade) e Precisão:* Devem ser reportados em conjunto para expor explicitamente a taxa de detecção dos casos de interesse e o custo em termos de alarmes falsos.
  3. *Área sob a Curva Precision-Recall (PR-AUC):* Em cenários desbalanceados, a PR-AUC avalia o balanço de precisão/recall sob diversos limiares de decisão, sendo muito mais informativa do que a acurácia.
])

#questao(9, "Múltipla escolha", [
  Em um contexto de triagem médica onde deixar de detectar um caso positivo (falso negativo) tem consequência muito mais grave do que um falso alarme (falso positivo), a métrica que deve receber maior peso na escolha do modelo é:
  
  a) Especificidade \
  b) Recall (sensibilidade) \
  c) Acurácia \
  d) Todas têm peso igual, pois a matriz de confusão já resume tudo
])

#resposta([
  *Alternativa correta: b) Recall (sensibilidade)*
  
  *Justificativa:*
  O Recall (ou Sensibilidade) mede a capacidade do modelo de capturar todos os casos positivos reais. Como a fórmula é $T P / (T P + F N)$, a taxa de Recall é inversamente proporcional à ocorrência de Falsos Negativos ($F N$). Em cenários onde omitir um diagnóstico positivo é crítico (ex: detecção de patologias graves), o objetivo primário é minimizar $F N$ (e, consequentemente, maximizar o Recall), mesmo que isso acarrete um aumento moderado de Falsos Positivos ($F P$, alarmes falsos).
])

#questao(10, "Dissertativa curta", [
  Defina especificidade e explique a diferença entre especificidade e recall (sensibilidade). Por que ambas são chamadas de "recall", porém de classes opostas, em algumas formulações do problema?
])

#resposta([
  *Definições:*
  - *Especificidade (True Negative Rate - TNR):* É a proporção de casos negativos reais que são classificados corretamente como negativos. Representa a taxa de acerto do modelo na classe negativa.
  - *Recall/Sensibilidade (True Positive Rate - TPR):* É a proporção de casos positivos reais que são classificados corretamente como positivos. Representa a taxa de acerto do modelo na classe positiva.

  *Diferença:*
  Enquanto a Sensibilidade foca na classe positiva e penaliza a ocorrência de falsos negativos ($F N$), a Especificidade foca na classe negativa e penaliza a ocorrência de falsos positivos ($F P$).

  *Conexão como "Recalls" de Classes Opostas:*
  Ambas as métricas representam a taxa de cobertura de uma classe sob a perspectiva do valor real. Se invertermos a definição de qual classe é considerada de interesse (tornando a classe negativa a "classe positiva alvo"), o "Recall" dessa nova classe alvo será matematicamente idêntico à Especificidade da formulação original. Por essa razão, a Especificidade pode ser formalmente vista como o *Recall da classe negativa*.
])

#questao(11, "Múltipla escolha", [
  Para um problema multiclasse, o F1-macro e o F1-weighted diferem porque:
  
  a) F1-macro é sempre maior que F1-weighted \
  b) F1-macro calcula a média do F1 por classe sem considerar o desbalanceamento, enquanto F1-weighted pondera pela frequência de cada classe \
  c) F1-weighted ignores classes minoritárias \
  d) Não há diferença matemática entre eles
])

#resposta([
  *Alternativa correta: b) F1-macro calcula a média do F1 por classe sem considerar o desbalanceamento, enquanto F1-weighted pondera pela frequência de cada classe*
  
  *Justificativa:*
  No cálculo do *F1-macro*, computa-se o F1-score individual para cada uma das classes de forma independente e, em seguida, calcula-se a média aritmética simples desses valores, tratando todas as classes com o mesmo peso (importância igual), independentemente do número de amostras de cada uma. Já o *F1-weighted* calcula a média ponderada dos F1-scores das classes, onde o peso associado a cada classe é o seu suporte (proporção de exemplos pertencentes a ela no conjunto de teste), refletindo o desbalanceamento do dataset.
])

#questao(12, "Interpretação", [
  Considere a matriz de confusão de 3 classes (linhas = classe real, colunas = classe predita):
  
  #align(center)[
    #table(
      columns: (1.5fr, 1fr, 1fr, 1fr),
      align: center + horizon,
      [], [*Pred. A*], [*Pred. B*], [*Pred. C*],
      [*Real A*], [50], [5], [2],
      [*Real B*], [8], [40], [10],
      [*Real C*], [1], [12], [45]
    )
  ]
  
  a) Qual classe apresenta a maior quantidade de falsos positivos? Justifique numericamente. \
  b) Qual par de classes o modelo mais confunde entre si? O que isso pode sugerir sobre a similaridade dessas classes no espaço de atributos?
])

#resposta([
  *a) Maior quantidade de Falsos Positivos (FP):*
  Os falsos positivos de uma classe $X$ correspondem à soma dos valores da coluna $X$ (onde o modelo predisse $X$) excluindo a interseção com o valor real correto (diagonal principal). Computamos:
  - *Classe A:* $F P_A = 8 " (do Real B)" + 1 " (do Real C)" = 9$
  - *Classe B:* $F P_B = 5 " (do Real A)" + 12 " (do Real C)" = 17$
  - *Classe C:* $F P_C = 2 " (do Real A)" + 10 " (do Real B)" = 12$
  
  Portanto, a *Classe B* apresenta a maior quantidade de falsos positivos, com um total de *17* casos.

  *b) Par de classes com maior confusão:*
  Para avaliar a confusão mútua entre dois pares de classes, somamos as taxas de erro cruzadas entre eles:
  - *Confusão A e B:* Real A classificado como B ($5$) + Real B classificado como A ($8$) = $13$ instâncias.
  - *Confusão A e C:* Real A classificado como C ($2$) + Real C classificado como A ($1$) = $3$ instâncias.
  - *Confusão B e C:* Real B classificado como C ($10$) + Real C classificado como B ($12$) = $22$ instâncias.

  O modelo mais confunde as classes *B e C* entre si (22 erros de classificação cruzada).
  *Significado no Espaço de Atributos:* Essa forte confusão sugere que as distribuições das classes B e C no espaço de atributos possuem uma alta sobreposição geográfica. Em termos práticos, as características extraídas para representar essas duas classes são fisicamente semelhantes ou correlacionadas, tornando a fronteira de decisão entre elas menos nítida para o classificador em comparação com a classe A.
])

#questao(13, "Dissertativa curta", [
  Em aplicações críticas (ex.: diagnóstico, segurança), explique por que a assimetria de custo entre falsos positivos e falsos negativos deve ser considerada já na escolha do limiar (threshold) de decisão do classificador, e não apenas na escolha do modelo.
])

#resposta([
  A fase de treinamento de um classificador busca otimizar uma função de perda média para encontrar os melhores pesos/estruturas, gerando probabilidades contínuas (ex: $P(Y=1 | X)$). O limiar padrão de decisão é fixado em $0.5$. Contudo, a escolha do melhor modelo não altera os custos de decisão em produção. Se um Falso Negativo ($F N$) é drasticamente mais custoso que um Falso Positivo ($F P$), a única forma de mitigar o risco prático é alterar o *limiar de decisão* (ex: classificar como positivo se $P(Y=1 | X) >= 0.1$). Isso transfere o ponto de operação ao longo da curva ROC/PR para uma região de maior Recall, minimizando o custo total esperado, decisão esta que não pode ser representada alterando apenas a arquitetura do modelo sem modificar o limiar.
])

#questao(14, "Múltipla escolha", [
  A curva ROC (_Receiver Operating Characteristic_) relaciona:
  
  a) Precisão e recall em diferentes limiares \
  b) Taxa de verdadeiros positivos (recall) e taxa de falsos positivos em diferentes limiares \
  c) Acurácia e F1-score em diferentes limiares \
  d) Precisão e especificidade em diferentes limiares
])

#resposta([
  *Alternativa correta: b) Taxa de verdadeiros positivos (recall) e taxa de falsos positivos em diferentes limiares*
  
  *Justificativa:*
  A curva ROC é um gráfico bidimensional que ilustra a performance de um classificador binário à medida que o limiar de decisão varia de 0 a 1. O eixo vertical representa a Taxa de Verdadeiros Positivos ($T P R$ ou Recall) e o eixo horizontal representa a Taxa de Falsos Positivos ($F P R = 1 - "Especificidade"$).
])

#questao(15, "Dissertativa curta", [
  Um classificador aleatório (que atribui classes por sorteio, ignorando os atributos) produz, em expectativa, uma AUC-ROC igual a quanto? E o que significaria, na prática, obter uma AUC-ROC menor que esse valor?
])

#resposta([
  *Expectativa para Classificador Aleatório:*
  Um classificador aleatório produz um valor esperado de $text("AUC-ROC") = 0.5$. Graficamente, isso corresponde a uma linha diagonal ligando a origem $(0,0)$ ao ponto $(1,1)$, o que indica que a taxa de acerto do modelo (verdadeiros positivos) cresce exatamente na mesma proporção que a taxa de alarmes falsos (falsos positivos).

  *Significado de AUC-ROC < 0.5:*
  Na prática, obter uma $text("AUC-ROC") < 0.5$ significa que o classificador está performando *pior* que o acaso, fazendo predições sistematicamente invertidas (isto é, prevendo positivo quando a classe real é negativa e vice-versa). Como o problema é binário, esse comportamento revela que o classificador realmente aprendeu padrões corretos dos dados, porém os associou às classes invertidas. Para corrigir o modelo e torná-lo útil (obtendo $text("AUC") > 0.5$), basta inverter logicamente suas saídas (substituir a probabilidade estimada $p$ por $1 - p$).
])

#questao(16, "Múltipla escolha / avançada", [
  Em um dataset fortemente desbalanceado (ex.: 1% de exemplos positivos), a curva Precision-Recall é geralmente preferida à curva ROC para avaliar o desempenho porque:
  
  a) A curva ROC não pode ser calculada em dados desbalanceados \
  b) A curva PR é sensível à baixa proporção de positivos, evidenciando problemas de precisão que a ROC pode mascarar (devido ao grande número de verdadeiros negativos) \
  c) A curva PR sempre gera valores de AUC mais altos, favorecendo o modelo \
  d) Não há diferença prática entre as duas curvas nesse cenário
])

#resposta([
  *Alternativa correta: b) A curva PR é sensível à baixa proporção de positivos, evidenciando problemas de precisão que a ROC pode mascarar (devido ao grande número de verdadeiros negativos)*
  
  *Justificativa:*
  A curva ROC usa a taxa de falsos positivos ($F P R = F P / (T N + F P)$) no eixo X. Se a classe negativa for extremamente numerosa ($T N$ muito grande), mesmo que o modelo gere muitos falsos positivos ($F P$), o denominador inflado fará com que a $F P R$ permaneça baixa, resultando em uma curva ROC enganosamente excelente. A curva Precision-Recall contorna isso utilizando a Precisão ($T P / (T P + F P)$), que ignora os $T N$ e é altamente sensível aos falsos positivos, revelando a real eficiência do modelo na classe minoritária.
])

#questao(17, "Dissertativa, integradora", [
  Suponha que você tenha dois classificadores, A e B, com a mesma AUC-ROC, mas você percebe que a curva Precision-Recall de A é visivelmente superior à de B. Isso é possível? Explique o que essa situação revela sobre as limitações de resumir o desempenho de um classificador em um único número (AUC).
])

#resposta([
  *Possibilidade:*
  Sim, essa situação é perfeitamente possível e ocorre com frequência em problemas com desbalanceamento de classes.

  *Explicação e Limitações do Resumo em AUC:*
  A curva ROC avalia o desempenho cobrindo a totalidade dos verdadeiros negativos ($T N$). Se o dataset possuir muitos exemplos negativos, os falsos positivos adicionais gerados pelo classificador B terão impacto insignificante no cálculo da $F P R$ ($F P / (T N + F P)$). Consequentemente, as curvas ROC de A e B e seus respectivos valores de AUC-ROC permanecerão quase idênticos. No entanto, na curva PR, a precisão ($T P / (T P + F P)$) expõe diretamente o impacto absoluto dos falsos positivos. O classificador B, ao errar mais na classe positiva, apresentará uma queda substancial de precisão que a curva PR captura perfeitamente.
  
  Isso revela que comprimir o comportamento de um classificador em um único indicador agregado (como a AUC-ROC) oculta informações cruciais sobre a distribuição dos erros do modelo em regiões específicas do espaço de probabilidade, em particular a taxa de falsos positivos relativos à classe minoritária, provando que um modelo com o mesmo perfil de ROC pode ter desempenho radicalmente diferente em termos práticos de precisão.
])


= Módulo 2 — Boas Práticas Metodológicas

#questao(18, "Múltipla escolha", [
  Vazamento de dados (_data leakage_) ocorre quando:
  
  a) O conjunto de teste é maior que o conjunto de treino \
  b) Informação do conjunto de teste (ou informação que não estaria disponível no momento da predição real) influencia, direta ou indiretamente, o treinamento do modelo \
  c) O modelo é treinado com poucos exemplos \
  d) O classificador escolhido é excessivamente simples para o problema
])

#resposta([
  *Alternativa correta: b) Informação do conjunto de teste (ou informação que não estaria disponível no momento da predição real) influencia, direta ou indiretamente, o treinamento do modelo*
  
  *Justificativa:*
  O vazamento de dados acontece sempre que informações externas ao conjunto de treinamento (especialmente do conjunto de teste ou de distribuições futuras) são utilizadas na etapa de treinamento do modelo ou em seu pré-processamento (como ajuste de escalas ou seleção de variáveis). Isso invalida a independência do conjunto de teste e leva a métricas de desempenho artificialmente otimistas, falhando drasticamente em produção real.
])

#questao(19, "Identificação de cenário", [
  Para cada situação abaixo, identifique se há vazamento de dados e, em caso positivo, explique como ele ocorre e como corrigi-lo:
  
  a) Normalizar (padronizar/standardizar) todos os dados (treino + teste juntos) antes de fazer o split treino/teste. \
  b) Realizar seleção de atributos (_feature selection_) usando o dataset completo, e só depois dividir em treino/teste. \
  c) Em uma série temporal de pacientes, embaralhar aleatoriamente os registros antes de fazer um split treino/teste convencional (não temporal). \
  d) Preencher valores faltantes (imputação) usando a média calculada sobre o dataset completo, antes do split treino/teste.
])

#resposta([
  *a) Normalização global:*
  - *Ocorrência de Vazamento:* *Sim.* Ao calcular a média ($mu$) e o desvio padrão ($sigma$) globais englobando os dados de teste, informações estatísticas do teste (distribuição) são transferidas para o conjunto de treino.
  - *Correção:* Executar primeiro a divisão treino/teste. Ajustar os parâmetros de escala ($mu$ e $sigma$) utilizando *única e exclusivamente* o conjunto de treino (usando `.fit()`) e aplicar essa transformação em ambos os conjuntos de treino e teste (usando `.transform()`).

  *b) Seleção de atributos global:*
  - *Ocorrência de Vazamento:* *Sim.* A seleção de atributos utiliza informações da variável-alvo ($Y$) para escolher quais features são estatisticamente relevantes. Se realizada globalmente, o modelo treinado escolherá características cujas correlações ou dependências foram validadas no conjunto de teste, o que é um viés otimista ilegal.
  - *Correção:* Realizar o split treino/teste e efetuar a seleção de atributos operando exclusivamente sobre a partição de treino. Manter apenas as colunas selecionadas correspondentes na partição de teste.

  *c) Embaralhar série temporal:*
  - *Ocorrência de Vazamento:* *Sim.* Pacientes podem ter exames sequenciais. Embaralhar aleatoriamente rompe a independência temporal. Dados "futuros" de um paciente (ou da série histórica) podem ir para o treino e dados "passados" para o teste. Isso faz o modelo prever o passado usando correlações futuras que não existiriam no momento da inferência em tempo real.
  - *Correção:* Adotar uma divisão temporal restrita (ex: dados até 2025 para treino, 2026 para teste) ou fazer a divisão baseada em blocos de sujeitos (*Group Split*) onde um paciente nunca compartilha registros em ambas as partições.

  *d) Imputação global:*
  - *Ocorrência de Vazamento:* *Sim.* A média utilizada para preencher os valores nulos do treino incorporará os valores das amostras de teste, enviesando a média de treino em direção aos dados de teste.
  - *Correção:* Dividir o conjunto de dados primeiro. Computar a média para imputação com base apenas nos dados de treino e utilizá-la para preencher tanto os dados faltantes de treino quanto os de teste.
])

#questao(20, "Dissertativa curta", [
  Em dados agrupados por sujeito/paciente (ex.: várias amostras/exames do mesmo paciente ao longo do tempo), por que um split aleatório simples em nível de amostra pode causar vazamento de dados, mesmo sem nenhuma das falhas de pré-processamento da questão anterior? Qual estratégia de split você recomendaria?
])

#resposta([
  *Por que ocorre o Vazamento:*
  Medições repetidas de um mesmo paciente carregam características inerentes àquele indivíduo (alta dependência e correlação intra-sujeito), tais como assinaturas biológicas, ruídos específicos de sensores ou anatomia consistente. Se fizermos um split aleatório por amostra, dados do paciente $X$ estarão simultaneamente no treino e no teste. O classificador pode simplesmente memorizar os padrões individuais do paciente $X$ para predizer o seu resultado, ao invés de aprender os padrões universais da patologia. Em produção, diante de um paciente inédito, a acurácia despencará.

  *Estratégia Recomendada:*
  Recomenda-se utilizar uma validação cruzada baseada em grupos (*Group-based Split*), especificamente o `GroupKFold` ou `LeaveOneGroupOut`. Nessas estratégias, o agrupamento é definido pelo identificador do paciente, garantindo que todas as amostras de qualquer paciente específico fiquem confinadas a um único fold (ou seja, 100% no treino ou 100% no teste), simulando a generalização para indivíduos não vistos.
])

#questao(21, "Múltipla escolha", [
  O procedimento de K-Fold Cross-Validation consiste em:
  
  a) Treinar o modelo $K$ vezes com o mesmo conjunto de treino e testar em conjuntos de teste diferentes \
  b) Dividir os dados em $K$ partições (folds) de tamanho aproximadamente igual, treinando em $K - 1$ partições e testando na partição restante, repetindo o processo $K$ vezes \
  c) Treinar o modelo uma única vez e avaliar $K$ vezes com diferentes seeds \
  d) Selecionar aleatoriamente $K$ hiperparâmetros e escolher o melhor
])

#resposta([
  *Alternativa correta: b) Dividir os dados em $K$ partições (folds) de tamanho aproximadamente igual, treinando em $K - 1$ partições e testando na partição restante, repetindo o processo $K$ vezes*
  
  *Justificativa:*
  A validação cruzada $K$-Fold divide o conjunto de dados em $K$ subconjuntos (partições ou *folds*) de tamanho igual. O processo realiza um loop de $K$ iterações: a cada passo, um fold diferente é reservado para teste/validação, enquanto os outros $K-1$ folds são agrupados para treinar o modelo. Ao final das $K$ iterações, cada amostra do dataset original terá sido testada exatamente uma vez, e as métricas obtidas em cada fold são integradas (média e desvio padrão) para estimar o erro de generalização.
])

#questao(22, "Dissertativa curta", [
  Explique por que, em problemas de classificação com classes desbalanceadas, deve-se preferir Stratified K-Fold ao invés de K-Fold "simples". O que poderia dar errado com um fold específico no K-Fold simples?
])

#resposta([
  *Importância da Estratificação:*
  No `Stratified K-Fold`, a divisão dos dados garante que cada partição (fold) possua aproximadamente a mesma distribuição proporcional de classes que o dataset original. No K-Fold simples, os folds são gerados de forma puramente aleatória sem restrições.

  *O que pode dar errado no K-Fold Simples:*
  Em cenários com forte desbalanceamento (ex: 2% positivos), o K-Fold simples pode, por aleatoriedade, gerar um fold de teste que contenha pouquíssimas amostras da classe positiva (ou nenhuma). Isso inviabiliza o cálculo de métricas essenciais como Recall ou F1-score (ocasionando erros de divisão por zero ou variância extrema), e impede o modelo de ser testado de forma robusta na classe de interesse nesse fold. Além disso, alguns folds de treino podem ficar com proporções de classe tão distorcidas que alteram a convergência e o comportamento de aprendizado do modelo de um fold para o outro.
])

#questao(23, "Dissertativa curta", [
  Descreva o procedimento de validação cruzada Monte Carlo (também chamada de _repeated random sub-sampling validation_) e aponte uma diferença estrutural importante em relação ao K-Fold (dica: pense em quantas vezes um mesmo exemplo pode aparecer no conjunto de teste ao longo das repetições, e se todos os exemplos têm garantia de serem testados).
])

#resposta([
  *Descrição do Procedimento:*
  Na validação cruzada Monte Carlo, o dataset é repetidamente dividido de forma aleatória em conjuntos de treino e teste de acordo com uma proporção fixa pré-definida (ex: 80% treino e 20% teste), repetindo esse processo por $S$ iterações independentes (com diferentes sementes aleatórias).

  *Diferença Estrutural em Relação ao K-Fold:*
  No K-Fold convencional, o particionamento é fixado no início, garantindo que o dataset seja coberto sem sobreposição (cada exemplo é testado exatamente uma vez). Na validação Monte Carlo, os splits são gerados de maneira independente em cada etapa. Assim, por probabilidade, um exemplo específico pode acabar sendo selecionado no conjunto de teste em múltiplas iterações consecutivas, enquanto outras amostras do dataset podem nunca ser selecionadas para teste ao longo de todo o experimento. A vantagem do Monte Carlo é permitir que o número de iterações ($S$) e a proporção do teste sejam selecionados de forma independente.
])

#questao(24, "Múltipla escolha", [
  Leave-One-Out Cross-Validation (LOOCV) é um caso particular de K-Fold em que:
  
  a) $K = 2$ \
  b) $K$ é igual ao número de amostras do dataset ($K = N$) \
  c) $K$ é escolhido por validação cruzada aninhada \
  d) Não há relação entre LOOCV e K-Fold
])

#resposta([
  *Alternativa correta: b) $K$ é igual ao número de amostras do dataset ($K = N$)*
  
  *Justificativa:*
  O LOOCV representa a versão limite do K-Fold, onde o número de folds $K$ é igual ao número total de observações no dataset ($N$). A cada rodada, o modelo é treinado em $N-1$ exemplos e testado em apenas uma única amostra residual. O processo é repetido $N$ vezes. Embora produza estimadores não viesados do desempenho, o LOOCV possui um custo computacional extremamente elevado para datasets médios ou grandes e apresenta alta variância no teste por fold.
])

#questao(25, "Dissertativa, integradora", [
  Muitos dos classificadores que vocês usarão (incluindo florestas aleatórias e os métodos de boosting) têm componentes estocásticos (ex.: amostragem de dados/atributos, inicialização aleatória). Explique por que treinar e avaliar um desses modelos em um único split treino/teste é insuficiente para se ter confiança na métrica de desempenho reportada, e como a validação cruzada (repetida com múltiplas seeds, se necessário) ajuda a quantificar essa incerteza.
])

#resposta([
  *Insuficiência de um Único Split:*
  Modelos estocásticos possuem variabilidade intrínseca gerada por sorteios pseudoaleatórios internos (ex: seleção de subconjuntos de atributos na Random Forest, ou subamostragem de linhas no XGBoost). Se treinados e avaliados em um único split treino/teste fixo, a métrica obtida será apenas um ponto amostral sob forte influência daquela partição de dados e da semente de inicialização do algoritmo. Não é possível saber se o desempenho reportado se manteria caso mudássemos a partição ou inicializássemos o gerador de números aleatórios com outra seed.

  *Como a Validação Cruzada Mitiga a Incerteza:*
  Ao aplicar a validação cruzada (idealmente combinada com repetições e diferentes sementes - *Repeated K-Fold*), o modelo é forçado a rodar sob múltiplas condições de partição e múltiplas sementes de aleatoriedade. Isso gera uma distribuição amostral de resultados (ex: 50 avaliações de acurácia). A partir dessa amostra, calculamos estatísticas descritivas como a média (que fornece a expectativa real do modelo) e o desvio padrão/variância. O desvio padrão quantifica a incerteza do modelo, permitindo a construção de intervalos de confiança e a execução de testes de hipótese para validar se a diferença entre classificadores é estatisticamente significativa ou mero fruto de ruído estocástico.
])

#questao(26, "Cálculo/Interpretação", [
  Um classificador estocástico foi avaliado com 5-Fold Cross-Validation, obtendo as seguintes acurácias por fold: 0,91; 0,79; 0,88; 0,90; 0,87.
  
  a) Calcule a média e o desvio padrão das acurácias. \
  b) Um colega decide reportar apenas o resultado do fold com acurácia 0,91, pois "foi o que teve melhor desempenho". Explique por que essa prática é metodologicamente incorreta.
])

#resposta([
  *a) Cálculos:*
  - Vetor de acurácias ($x_i$): $[0.91, 0.79, 0.88, 0.90, 0.87]$ com $N = 5$.
  - Média ($mu$):
    #formula($ mu = (0.91 + 0.79 + 0.88 + 0.90 + 0.87) / 5 = 4.35 / 5 = 0.87 $)

  - Desvio Padrão: Calcularemos o desvio padrão amostral ($s$, divisor $N-1 = 4$) e o populacional ($sigma$, divisor $N = 5$).
    #formula($ sum_(i=1)^(5) (x_i - mu)^2 = (0.91-0.87)^2 + (0.79-0.87)^2 + (0.88-0.87)^2 + (0.90-0.87)^2 + (0.87-0.87)^2 $)
    #formula($ = 0.04^2 + (-0.08)^2 + 0.01^2 + 0.03^2 + 0.0^2 = 0.0016 + 0.0064 + 0.0001 + 0.0009 + 0.0 = 0.0090 $)

    - *Desvio Padrão Amostral ($s$):* Geralmente adotado em relatórios de experimentos.
      #formula($ s = sqrt(0.0090 / 4) = sqrt(0.00225) approx 0.0474 " (4.74%)" $)
    - *Desvio Padrão Populacional ($sigma$):*
      #formula($ sigma = sqrt(0.0090 / 5) = sqrt(0.0018) approx 0.0424 " (4.24%)" $)

  *b) Prática metodologicamente incorreta:*
  A prática do colega constitui *cherry-picking* (seleção seletiva de resultados). O fold que resultou em $0.91$ representa um cenário otimista onde os exemplos desse fold de teste específico eram mais simples de classificar ou a inicialização estocástica foi favorável. Ao reportar apenas essa métrica, omite-se a variabilidade real do modelo, incluindo a queda para $0.79$ no segundo fold. A acurácia representativa do comportamento do modelo em dados gerais é dada pela média ($0.87 +- 0.047$), e ignorar os piores folds gera uma estimativa excessivamente otimista que induz a erro sobre a robustez do classificador em produção.
])

#questao(27, "Dissertativa curta", [
  Suponha que um pesquisador use o mesmo K-Fold tanto para ajustar hiperparâmetros (ex.: via GridSearchCV) quanto para estimar o desempenho final do modelo já ajustado, usando os mesmos folds em ambas as etapas. Explique por que isso tende a produzir uma estimativa de desempenho otimista (viesada para cima).
])

#resposta([
  Se o mesmo K-Fold for utilizado simultaneamente para buscar os hiperparâmetros ótimos e para avaliar o modelo final, o conjunto de teste de cada fold perde a sua propriedade de "teste cego". Como os hiperparâmetros foram selecionados *especificamente* para maximizar a métrica nesses mesmos conjuntos de validação, os modelos avaliados estão "viciados" nesses folds. Esse processo transfere indiretamente informações do teste para o processo de tomada de decisão do modelo, resultando em um vazamento de dados que inflaciona a métrica final e mascara o erro real de generalização para dados completamente inéditos.
])

#questao(28, "Múltipla escolha", [
  A validação cruzada aninhada (_nested cross-validation_) resolve o problema acima porque:
  
  a) Utiliza um número maior de folds no laço externo do que no interno \
  b) Separa completamente o laço de ajuste de hiperparâmetros (CV interno) do laço de avaliação de desempenho (CV externo), garantindo que os dados de teste externos nunca influenciem a escolha de hiperparâmetros \
  c) Elimina a necessidade de um conjunto de teste, pois o treino já é suficiente \
  d) É equivalente a rodar o K-Fold duas vezes com o mesmo split, para reduzir a variância
])

#resposta([
  *Alternativa correta: b) Separa completamente o laço de ajuste de hiperparâmetros (CV interno) do laço de avaliação de desempenho (CV externo), garantindo que os dados de teste externos nunca influenciem a escolha de hiperparâmetros*
  
  *Justificativa:*
  A validação cruzada aninhada (*Nested CV*) implementa dois loops de validação em cascata. O loop externo estima a capacidade de generalização do modelo, reservando um fold de teste externo para avaliação. O loop interno opera exclusivamente sobre os folds de treino externos restantes para sintonizar os hiperparâmetros (por exemplo, via GridSearchCV). Dessa forma, a combinação ótima de hiperparâmetros é decidida sem que o modelo jamais tenha "visto" o fold de teste externo, preservando a integridade estatística do teste final.
])

#questao(29, "Dissertativa curta", [
  Descreva, em alto nível (não é necessário código), como você estruturaria uma validação cruzada aninhada com CV externo de 5 folds e CV interno de 3 folds para comparar dois classificadores diferentes, cada um com seu próprio espaço de hiperparâmetros.
])

#resposta([
  A estrutura de alto nível do pipeline aninhado seria:
  
  1. *Laço Externo (5 Folds):* Dividimos o dataset completo em 5 partições. Em cada uma das 5 iterações:
     - Reservamos 1 fold como *Teste Externo* ($T_("ext")$).
     - Agrupamos as outras 4 partições como *Desenvolvimento Externo* ($D_("ext")$).
  2. *Laço Interno (3 Folds) - Sintonia:* Sobre o conjunto $D_("ext")$, criamos um particionamento de 3 folds. Para cada combinação de hiperparâmetros dos classificadores:
     - Treinamos o classificador em 2 folds internos e avaliamos no fold interno de validação restante.
     - Calculamos a performance média interna.
     - Definimos a melhor configuração de hiperparâmetros para o Classificador A ($H_A^(*)$) e para o Classificador B ($H_B^(*)$).
  3. *Treinamento e Avaliação Externos:* 
     - Treinamos o Classificador A (usando $H_A^(*)$) e o Classificador B (usando $H_B^(*)$) utilizando o conjunto $D_("ext")$ completo.
     - Avaliamos ambos os modelos no conjunto $T_("ext")$ e salvamos as métricas obtidas.
  4. *Comparação Final:* Ao fim das 5 repetições do laço externo, comparamos as distribuições das 5 métricas de teste externo de A e B (por exemplo, via teste de hipótese pareado).
])

#questao(30, "Múltipla escolha", [
  Um modelo que apresenta alta acurácia no conjunto de treino e baixa acurácia no conjunto de teste está, mais provavelmente, sofrendo de:
  
  a) Underfitting \
  b) Overfitting \
  c) Vazamento de dados no conjunto de treino \
  d) Erro de rotulagem (label noise) apenas no conjunto de treino
])

#resposta([
  *Alternativa correta: b) Overfitting*
  
  *Justificativa:*
  O overfitting (sobreajuste) ocorre quando um classificador aprende não apenas os padrões estruturais dos dados de treinamento, mas também memoriza os ruídos e variações estocásticas específicos daquela amostra de treino. Esse excesso de flexibilidade faz com que ele apresente um erro de treinamento próximo de zero (alta acurácia), mas perca a capacidade de generalizar regras para novos dados, resultando em desempenho insatisfatório no conjunto de teste.
])

#questao(31, "Dissertativa curta", [
  Explique o conceito de trade-off viés-variância (_bias-variance tradeoff_) e relacione explicitamente viés alto com underfitting e variância alta com overfitting.
])

#resposta([
  O erro esperado de generalização de qualquer modelo pode ser decomposto na soma de três termos: $"Viés"^2 + "Variância" + "Erro Irredutível"$.
  - *Viés Alto (Underfitting):* O viés representa o erro decorrente de premissas simplistas adotadas no modelo (ex: tentar aproximar uma fronteira de decisão senoidal por uma reta linear). Um viés alto faz com que o classificador ignore características importantes e falhe em capturar os padrões dos dados, resultando em baixo desempenho no treino e no teste (*underfitting*).
  - *Variância Alta (Overfitting):* A variância mede a sensibilidade do modelo às flutuações amostrais do treino. Um classificador com variância alta é extremamente complexo (ex: árvore profunda sem poda) e reage drasticamente a pequenas alterações no treino, ajustando-se a ruídos que não se repetem no teste (*overfitting*).
  - *O Trade-off:* À medida que aumentamos a complexidade do modelo, o viés diminui, mas a variância aumenta. O objetivo do projeto de aprendizado de máquina é encontrar o ponto ótimo de equilíbrio para minimizar a soma de ambos.
])

#questao(32, "Interpretação de curva de aprendizado", [
  Curvas de aprendizado (_learning curves_) plotam o desempenho em treino e validação em função do tamanho do conjunto de treino. Descreva o padrão esperado (formato das duas curvas e a relação entre elas) para:
  
  a) Um modelo sofrendo de underfitting. \
  b) Um modelo sofrendo de overfitting. \
  c) Um modelo bem ajustado (bom compromisso viés-variância).
])

#resposta([
  *a) Underfitting:*
  As curvas de treino e validação convergem rapidamente para valores muito próximos entre si, porém em um patamar de erro alto (ou acurácia baixa). O *gap* (distância) entre as duas curvas é quase nulo. À medida que mais dados de treino são adicionados, o desempenho de validação não melhora significativamente, pois a rigidez do modelo (viés alto) impede que ele absorva novas informações.

  *b) Overfitting:*
  A curva de treino exibe um desempenho persistentemente alto (erro muito próximo de zero), independentemente do tamanho do conjunto de treino. Por outro lado, a curva de validação permanece em um patamar de desempenho inferior. Ocorre um *gap* largo e persistente entre ambas, indicando que o modelo memorizou o treino e é incapaz de transferir essa acurácia para os dados de validação.

  *c) Modelo bem ajustado:*
  À medida que o tamanho do conjunto de treino cresce, o desempenho de treino cai levemente (pois regras genéricas substituem a memorização exata de poucos dados) e o desempenho de validação sobe progressivamente. As curvas convergem para um valor de desempenho elevado, com um *gap* estreito e estável entre elas, sinalizando boa capacidade de generalização com variância controlada.
])

#questao(33, "Dissertativa curta", [
  Cite duas técnicas distintas para mitigar overfitting em modelos de árvore/ensemble (ex.: profundidade máxima, regularização, número de estimadores, early stopping etc.) e explique brevemente o mecanismo de cada uma.
])

#resposta([
  1. *Limitação da Profundidade Máxima (`max_depth`):* O mecanismo consiste em fixar um teto para o número de ramificações que uma árvore de decisão pode realizar. Ao restringir o crescimento vertical, impede-se que o algoritmo crie divisões específicas demais para isolar pequenas quantidades de amostras no treino, forçando a árvore a realizar agrupamentos mais representativos e robustos na base das folhas.
  2. *Parada Antecipada (`early_stopping`):* Em algoritmos de boosting, monitora-se a perda de uma partição de validação a cada árvore adicionada ao ensemble. O mecanismo interrompe o treinamento se a métrica de validação parar de melhorar por um número $X$ de rodadas consecutivas. Isso impede que as árvores adicionais comecem a ajustar-se ao ruído e resíduos específicos das amostras de treino.
])

#questao(34, "Múltipla escolha", [
  O GridSearchCV busca a melhor combinação de hiperparâmetros:
  
  a) Testando aleatoriamente um subconjunto de combinações do espaço de busca \
  b) Testando exaustivamente todas as combinações possíveis dentro de uma grade (grid) definida a priori \
  c) Usando um algoritmo bayesiano para guiar a busca \
  d) Usando gradiente descendente sobre os hiperparâmetros
])

#resposta([
  *Alternativa correta: b) Testando exaustivamente todas as combinações possíveis dentro de uma grade (grid) definida a priori*
  
  *Justificativa:*
  O *GridSearchCV* realiza uma busca exaustiva (força bruta) parametrizada por uma grade de valores fornecida pelo desenvolvedor. O algoritmo computa o produto cartesiano de todos os hiperparâmetros e testa cada uma das combinações geradas por meio de validação cruzada. Ao término, a combinação que apresentar o melhor desempenho médio nos folds de validação é selecionada.
])

#questao(35, "Dissertativa curta", [
  Explique por que o RandomizedSearchCV pode ser preferível ao GridSearchCV quando o espaço de hiperparâmetros é grande (muitos parâmetros e/ou muitos valores possíveis por parâmetro), tanto em termos de custo computacional quanto de qualidade da busca.
])

#resposta([
  *Custo Computacional:*
  No `GridSearchCV`, a complexidade de tempo cresce exponencialmente com o acréscimo de hiperparâmetros devido ao produto cartesiano. Se testarmos 5 parâmetros com 5 valores cada em um 5-fold CV, teremos $5^5 times 5 = 15.625$ treinamentos. No `RandomizedSearchCV`, define-se um número máximo fixo de interações ($N_("iter")$), o que torna o custo computacional linear e completamente previsível (ex: se fixarmos $N_("iter") = 50$, serão executados apenas $50 times 5 = 250$ treinamentos), economizando recursos valiosos.

  *Qualidade da Busca:*
  Muitos hiperparâmetros têm impacto marginal sobre o desempenho final do modelo (ex: o tipo de critério de split vs a profundidade da árvore). O GridSearch desperdiça tempo avaliando repetidamente o mesmo valor de parâmetro importante em combinação com leves alterações de parâmetros irrelevantes. O RandomizedSearch, ao amostrar aleatoriamente, distribui seus testes de forma contínua e uniforme no espaço dimensional de todos os hiperparâmetros, cobrindo uma diversidade muito maior de valores para os hiperparâmetros que realmente importam, o que frequentemente resulta em modelos de qualidade semelhante ou superior com uma fração do custo computacional.
])

#questao(36, "Cálculo", [
  Considere um GridSearchCV com os seguintes hiperparâmetros para um classificador de árvore:
  
  - max_depth: [3, 5, 7, 10]
  - min_samples_split: [2, 5, 10]
  - n_estimators: [100, 300, 500]
  
  Combinado com 5-Fold Cross-Validation, quantos treinamentos completos do modelo serão executados ao final da busca? Mostre o cálculo.
])

#resposta([
  Para determinar o total de treinamentos, procedemos em duas etapas:

  1. *Cálculo do número de combinações da grade ($C$):*
     Temos a quantidade de valores em cada hiperparâmetro:
     - $|"max_depth"| = 4$
     - $|"min_samples_split"| = 3$
     - $|"n_estimators"| = 3$
     
     #formula($ C = 4 dot 3 dot 3 = 36 " combinações na grade" $)

  2. *Cálculo dos treinamentos durante a validação cruzada ($T_("cv")$):*
     Cada uma das $36$ combinações é treinada $5$ vezes devido ao 5-Fold CV.
     #formula($ T_("cv") = 36 dot 5 = 180 " treinamentos" $)

  3. *Treinamento de Refit Final ($T_("refit")$):*
     Por padrão, após encontrar a melhor combinação de hiperparâmetros, o GridSearchCV executa um re-treinamento final utilizando a melhor parametrização sobre o conjunto de desenvolvimento/treino completo para gerar o modelo que será retornado.
     #formula($ T_("refit") = 1 " treinamento" $)

  *Total de Treinamentos:*
  - *Sem considerar o re-fit:* $180$ treinamentos.
  - *Considerando o pipeline completo (com o re-fit):*
    #formula($ T_("total") = T_("cv") + T_("refit") = 180 + 1 = 181 " treinamentos completos" $)
])

#questao(37, "Dissertativa, integradora", [
  Para um classificador de boosting (ex.: XGBoost, LightGBM ou CatBoost), cite os 3 ou 4 hiperparâmetros que você consideraria mais importantes de ajustar primeiro (priorizando impacto no desempenho e no controle de overfitting), e justifique brevemente a escolha de cada um.
])

#resposta([
  Em modelos de gradient boosting, os hiperparâmetros primários recomendados para sintonização são:

  1. *`learning_rate` (ou taxa de encolhimento/shrinkage) e `n_estimators` (número de estimadores):* Devem ser ajustados de forma coordenada. O `learning_rate` pondera a contribuição de cada nova árvore ao ensemble. Reduzir a taxa de aprendizado (ex: de 0.1 para 0.01) suaviza o aprendizado, mas exige aumentar proporcionalmente o número de árvores (`n_estimators`). Este trade-off reduz drasticamente o risco de overfitting e melhora o poder de generalização do modelo.
  2. *`max_depth` (ou `num_leaves` no LightGBM):* Define o limite de complexidade estrutural de cada árvore fraca. Árvores muito profundas geram sobreajuste dos resíduos. Em gradient boosting, diferentemente da Random Forest, as árvores base devem ser rasas (geralmente `max_depth` entre 3 e 8) para atuar como classificadores fracos e evitar o overfitting sequencial.
  3. *`subsample` e `colsample_bytree` (ou equivalentes):* Controlam as taxas de subamostragem de linhas (exemplos) e de colunas (atributos) a serem consideradas no treinamento de cada árvore base. Introduzir esse comportamento estocástico diminui a correlação entre as árvores construídas em sequência, mitigando o risco do modelo se ajustar excessivamente ao ruído do conjunto de treino.
])

#questao(38, "Múltipla escolha", [
  Em um dataset com 98% de exemplos da classe negativa e 2% da classe positiva, um classificador que sempre prediz "negativo" obtém:
  
  a) Acurácia de aproximadamente 50% \
  b) Acurácia de aproximadamente 98%, porém recall de 0% para a classe positiva \
  c) Acurácia de aproximadamente 2% \
  d) Um resultado indefinido, pois o classificador não aprendeu nada
])

#resposta([
  *Alternativa correta: b) Acurácia de aproximadamente 98%, porém recall de 0% para a classe positiva*
  
  *Justificativa:*
  O classificador obtém acurácia de 98% porque classifica corretamente $98\%$ do dataset (todas as amostras negativas). No entanto, como o classificador nunca predisse a classe positiva, o número de Verdadeiros Positivos ($T P$) é igual a 0. Consequentemente, o Recall para a classe positiva será:
  #formula($ text("Recall") = (T P) / (T P + F N) = 0 / (0 + 20) = 0 \% $)
  Isso demonstra o perigo de usar a acurácia isolada como métrica de qualidade em problemas desbalanceados.
])

#questao(39, "Dissertativa curta", [
  Diferencie as seguintes estratégias para lidar com desbalanceamento de classes, indicando ao menos uma vantagem e uma desvantagem/risco de cada uma:
  
  a) Ajuste de pesos de classe (ex.: class_weight='balanced'). \
  b) Oversampling da classe minoritária (ex.: SMOTE). \
  c) Undersampling da classe majoritária.
])

#resposta([
  *a) Ajuste de Pesos de Classe (`class_weight`):*
  - *Mecanismo:* O algoritmo multiplica o custo do erro de classificação na função de perda por um fator proporcionalmente maior para as classes raras.
  - *Vantagem:* Não altera fisicamente os dados de treino nem cria novas amostras, preservando o tamanho original do dataset e o custo computacional de treinamento.
  - *Desvantagem:* Pode forçar a fronteira de decisão para longe das amostras minoritárias de forma muito agressiva, tornando o classificador excessivamente sensível a ruídos ou outliers da classe minoritária.

  *b) Oversampling (SMOTE):*
  - *Mecanismo:* Gera novas observações sintéticas da classe rara via interpolação matemática de vizinhos próximos no espaço de atributos.
  - *Vantagem:* Evita a perda de informações do dataset original e cria novas combinações plausíveis, definindo fronteiras de decisão mais ricas em problemas geométricos.
  - *Desvantagem:* Aumenta o tamanho do dataset e, consequentemente, o tempo de treinamento; além disso, se houver sobreposição excessiva de classes, pode gerar amostras sintéticas ruidosas no meio da classe majoritária, piorando o desempenho.

  *c) Undersampling:*
  - *Mecanismo:* Remove amostras da classe majoritária para equalizar as proporções de classe no treino.
  - *Vantagem:* Reduz drasticamente o tamanho do dataset de treino, acelerando consideravelmente o tempo de treinamento dos modelos.
  - *Desvantagem:* Risco grave de descartar observações cruciais e informativas sobre o formato e dispersão da classe majoritária, reduzindo a capacidade geral de generalização do modelo.
])

#questao(40, "Dissertativa curta", [
  Explique por que técnicas de balanceamento (como SMOTE) devem ser aplicadas somente no conjunto de treino de cada fold da validação cruzada, e nunca no conjunto de teste/validação. Relacione sua resposta com o conceito de vazamento de dados discutido na Seção 1.
])

#resposta([
  *Importância de Aplicar Apenas no Treino:*
  O conjunto de validação ou teste deve servir como um "teste cego" que simula o mundo real. O mundo real apresenta dados com a sua distribuição desbalanceada original. Se aplicarmos SMOTE sobre todo o dataset antes da partição da validação cruzada, criaremos amostras sintéticas no teste que foram calculadas com base nas informações do conjunto de treino.

  *Relação com Vazamento de Dados:*
  Esse procedimento gera um vazamento de dados (*data leakage*) de duas maneiras: primeiro, introduz no conjunto de teste informações estatísticas da vizinhança geométrica do treino; segundo, pode fazer com que amostras geradas a partir do mesmo ponto fiquem presentes simultaneamente no treino e no teste de um mesmo fold. Como consequência, o modelo será avaliado sobre amostras sintéticas "fáceis" que ele já aprendeu indiretamente, inflando artificialmente as métricas de validação cruzada. Quando implantado em produção com dados novos e desbalanceados, o modelo falhará catastroficamente.
])


= Módulo 3 — Comparação Rigorosa de Modelos

#questao(41, "Múltipla escolha", [
  Ao comparar 3 classificadores usando 10-Fold Cross-Validation e reportando um boxplot das métricas obtidas em cada fold para cada classificador, o boxplot permite visualizar principalmente:
  
  a) Apenas a média de cada classificador, de forma mais bonita que uma tabela \
  b) A tendência central (mediana), a dispersão (variabilidade entre folds) e possíveis outliers do desempenho de cada classificador \
  c) O tempo de treinamento de cada classificador \
  d) A importância de cada atributo (feature) para cada classificador
])

#resposta([
  *Alternativa correta: b) A tendência central (mediana), a dispersão (variabilidade entre folds) e possíveis outliers do desempenho de cada classificador*
  
  *Justificativa:*
  O boxplot (diagrama de caixa) resume graficamente a distribuição de uma variável numérica (no caso, as acurácias/métricas por fold). Ele exibe visualmente a mediana (linha interna), a faixa interquartil ou IQR (tamanho da caixa, medindo a dispersão), os limites dos dados (bigodes) e pontos extremos fora da distribuição esperada (outliers). Isso enriquece a análise em relação a um valor médio pontual único.
])

#questao(42, "Dissertativa curta", [
  Dois classificadores, A e B, são comparados via 10-Fold CV usando AUC-ROC. O classificador A tem mediana de AUC ligeiramente maior que B, porém sua caixa (IQR) é bem mais larga e possui outliers (folds com desempenho muito ruim). O classificador B tem mediana ligeiramente menor, mas caixa estreita e sem outliers. Discuta: qual modelo você recomendaria para um cenário de produção crítica (ex.: aplicação clínica), e por quê a "média mais alta" não é necessariamente o único critério relevante?
])

#resposta([
  *Recomendação:* 
  Recomenda-se o *Classificador B*.

  *Discussão:*
  Em cenários clínicos críticos, a previsibilidade e a robustez do comportamento do modelo são essenciais. O Classificador A, embora tenha mediana ligeiramente superior, exibe alta variabilidade (IQR largo) e instabilidade severa em certas partições (presença de outliers com performance muito ruim). Em produção, isso significa que para certos grupos de pacientes ou sob variações de dados comuns, o Classificador A pode falhar gravemente.
  
  O Classificador B, por sua vez, apresenta consistência estatística (IQR estreito) e estabilidade confiável (ausência de outliers de mau desempenho), garantindo um nível mínimo previsível de qualidade. A "média ou mediana mais alta" não é o único critério relevante porque ela ignora a variância de desempenho e o *risco de cauda* (risco de falha severa pontual), fatores que devem ser rigorosamente minimizados em sistemas de apoio à decisão de alto impacto.
])

#questao(43, "Múltipla escolha", [
  Ao construir boxplots comparativos entre vários classificadores a partir de CV, é fundamental que:
  
  a) Cada classificador seja avaliado em folds/splits diferentes dos demais, para não enviesar a comparação \
  b) Todos os classificadores sejam avaliados exatamente sobre os mesmos folds (mesma partição dos dados), garantindo comparação pareada e justa \
  c) Apenas o classificador com melhor desempenho médio seja reportado no boxplot \
  d) Os folds sejam gerados novamente (com nova seed) para cada classificador testado
])

#resposta([
  *Alternativa correta: b) Todos os classificadores sejam avaliados exatamente sobre os mesmos folds (mesma partição dos dados), garantindo comparação pareada e justa*
  
  *Justificativa:*
  Para que a comparação entre múltiplos algoritmos seja cientificamente justa, devemos isolar a fonte de variação que desejamos estudar (os algoritmos em si) de fontes externas de ruído (o sorteio aleatório das partições de dados). Avaliar todos os classificadores exatamente sobre os mesmos folds elimina o "efeito do fold" na comparação direta e constitui um pré-requisito obrigatório para podermos aplicar testes de hipótese pareados.
])

#questao(44, "Dissertativa curta", [
  Explique por que o item anterior (usar os mesmos folds para todos os classificadores) é importante não apenas para uma comparação visual justa, mas também é um pré-requisito estatístico para aplicar testes pareados (ex.: teste de Wilcoxon) posteriormente — o que antecipa a próxima seção.
])

#resposta([
  A avaliação de classificadores sobre as mesmas partições de dados garante que as observações resultantes (ex: acurácias no Fold 1) estejam emparelhadas sob as mesmas condições de teste (mesmo subconjunto de dados difíceis/fáceis). Isso remove a variância induzida pela divisão amostral aleatória da comparação.
  
  Estatisticamente, isso permite formular a análise em termos de *amostras pareadas*. Testes como o de Wilcoxon (ou teste t pareado) não avaliam as duas distribuições de forma independente; eles analisam a distribuição das *diferenças individuais par-a-par* em cada fold ($D_i = X_A^{(i)} - X_B^{(i)}$) para verificar se sua mediana é significativamente diferente de zero. Sem avaliar os modelos exatamente nos mesmos folds, o pareamento seria impossível e os testes perderiam poder estatístico pela introdução da variância indesejada do particionamento.
])

#questao(45, "Interpretação múltipla-métrica", [
  Ao comparar classificadores, é comum reportar boxplots para múltiplas métricas simultaneamente (ex.: acurácia, F1, AUC-ROC) em vez de uma única métrica. Justifique essa prática: descreva um cenário hipotético em que dois classificadores tenham AUC-ROC muito parecidas via CV, mas F1-score claramente diferentes, e explique o que isso revelaria sobre o comportamento dos modelos.
])

#resposta([
  *Justificativa:*
  Modelos de classificação otimizam diferentes aspectos da fronteira de decisão e das probabilidades. Reportar múltiplas métricas evita pontos cegos e expõe o real comportamento operacional do modelo.

  *Cenário Hipotético:*
  Considere um problema de classificação desbalanceado (ex: detecção de fraudes com 1% de casos positivos). O Classificador A e o Classificador B apresentam uma AUC-ROC idêntica de $0.92$ via CV. No entanto, o Classificador A obtém F1-score de $0.78$ no limiar $0.5$, enquanto o Classificador B apresenta F1-score de apenas $0.40$ no mesmo limiar.

  *Revelação sobre o Comportamento:*
  A AUC-ROC é uma métrica global de ordenação (baseada em TPR vs FPR) que mede a capacidade do modelo de dar scores mais altos para a classe positiva do que para a classe negativa em *qualquer* limiar de decisão. A igualdade de AUC indica que ambos os modelos conseguem separar as classes igualmente bem caso encontremos o limiar ideal.
  
  Por outro lado, o F1-score é calculado em um limiar operacional fixo (por padrão, $0.5$). O baixo F1-score do Classificador B revela que, embora ele saiba ordenar os scores (alta AUC), ele está pessimamente calibrado: ou suas probabilidades estimadas estão deslocadas para baixo (gerando muitos Falsos Negativos e baixo Recall) ou estão deslocadas para cima (gerando muitos Falsos Positivos e baixa Precisão). Isso demonstra que o Classificador A está muito melhor calibrado para tomar decisões sob o limiar $0.5$ ou que o Classificador B exige um processo urgente de calibração ou alteração de limiar para ser útil em produção.
])

#questao(46, "Dissertativa curta", [
  Considere que, no boxplot da Questão 2 (ou 42), você quer saber se a diferença de mediana entre os classificadores A e B é estatisticamente significativa, e não apenas fruto do acaso dos folds sorteados. Por que a simples inspeção visual do boxplot (ou a comparação direta das médias) é insuficiente para essa conclusão?
])

#resposta([
  A simples inspeção visual não quantifica a probabilidade de a diferença de desempenho ter ocorrido ao acaso (variabilidade amostral). Duas médias ou caixas de boxplot podem parecer visualmente separadas, mas se o tamanho amostral (número de folds) for pequeno e o desvio padrão amostral for alto, essa diferença visual pode não ser estatisticamente robusta. O teste estatístico formal de hipótese é a única ferramenta capaz de calcular a probabilidade de observar tal diferença sob a hipótese nula ($p$-valor), separando a verdadeira diferença de desempenho do ruído introduzido pelo sorteio das partições.
])

#questao(47, "Múltipla escolha", [
  Para comparar dois classificadores avaliados com os mesmos folds de K-Fold CV (portanto, observações pareadas), o teste estatístico mais apropriado é tipicamente:
  
  a) Teste t de Student para amostras independentes \
  b) Teste de Wilcoxon (signed-rank test), por não assumir normalidade das diferenças e respeitar o pareamento entre folds \
  c) Teste do qui-quadrado ($chi^2$) \
  d) ANOVA de um fator
])

#resposta([
  *Alternativa correta: b) Teste de Wilcoxon (signed-rank test), por não assumir normalidade das diferenças e respeitar o pareamento entre folds*
  
  *Justificativa:*
  Como os dois classificadores são avaliados nos mesmos folds de dados, as medições de acurácia geram observações pareadas (dependência estatística por fold), o que descarta testes de amostras independentes. O teste de Wilcoxon é a escolha adequada por ser não-paramétrico (não assume que as diferenças entre os folds seguem uma distribuição normal, o que é comum ocorrer em amostras pequenas como $K=10$) e avaliar a significância baseando-se nos postos (ranks) das diferenças absolutas pareadas.
])

#questao(48, "Dissertativa curta", [
  Explique por que, ao comparar mais de dois classificadores simultaneamente (ex.: 3 ou mais algoritmos de boosting), não é estatisticamente correto simplesmente realizar múltiplos testes de Wilcoxon par-a-par (ex.: A vs B, A vs C, B vs C) sem nenhum ajuste. Qual problema estatístico isso introduz, e qual família de testes (cite ao menos um) é recomendada para esse cenário?
])

#resposta([
  *Problema da Inflação do Erro Tipo I:*
  Cada teste de hipótese individual possui um nível de significância de erro tipo I tolerado (geralmente $alpha = 0.05$, ou seja, 5% de chance de afirmar que há diferença quando na verdade não há). Ao realizar múltiplos testes independentes simultâneos (ex: 3 comparações par-a-par), a probabilidade acumulada de cometer pelo menos um erro Tipo I em toda a família de testes (*Family-Wise Error Rate - FWER*) cresce exponencialmente ($1 - (1-alpha)^c$). Para 3 testes, o erro real sobe para cerca de $14.3\%$. Isso aumenta dramaticamente o risco de falsos positivos na pesquisa.

  *Estratégia Recomendada:*
  Deve-se utilizar primeiramente um teste global Omnibus para validar se há qualquer diferença no grupo completo, como o *Teste de Friedman* (alternativa não-paramétrica para múltiplas medidas pareadas). Se a hipótese nula for rejeitada, aplica-se uma família de testes *post-hoc* com correções de significância de múltiplas hipóteses, como o *Teste de Nemenyi* ou o ajuste de *Bonferroni-Holm*.
])

#questao(49, "Aplicação conceitual", [
  O teste de Friedman seguido do post-hoc de Nemenyi é frequentemente usado para comparar múltiplos classificadores em múltiplos datasets simultaneamente. Explique, em linhas gerais, o que cada uma das duas etapas testa (Friedman primeiro, Nemenyi depois) e por que essa abordagem em duas etapas é preferível a testar tudo de uma vez com o post-hoc diretamente.
])

#resposta([
  *Etapa 1 - Teste de Friedman (Omnibus):*
  Avalia a hipótese nula de que todos os classificadores comparados apresentam o mesmo desempenho geral. Ele converte os resultados de acurácia de cada classificador em rankings para cada dataset e analisa se a variabilidade dos rankings médios agregados difere do esperado sob aleatoriedade.

  *Etapa 2 - Teste de Nemenyi (Post-hoc):*
  Caso o teste de Friedman rejeite a hipótese nula, o teste de Nemenyi é acionado para identificar *quais* pares de modelos de fato diferem entre si. Ele compara os rankings médios de cada par e calcula uma Diferença Crítica ($C D$). Se a diferença de ranking de dois modelos for maior que $C D$, conclui-se que eles são significativamente diferentes.

  *Por que usar o pipeline em duas etapas:*
  Esta abordagem controla rigorosamente a taxa de falsos alarmes (Erro Tipo I). Executar o teste de Nemenyi diretamente sobre todas as combinações de modelos sem a barreira de aprovação global do teste de Friedman levaria a um número elevado de falsos positivos devido à flutuação estatística casual natural gerada em múltiplos cruzamentos simultâneos.
])

#questao(50, "Dissertativa, integradora", [
  Um resultado de significância estatística (ex.: $p < 0.05$) indica que a diferença observada é improvável de ter ocorrido por acaso. Isso significa necessariamente que a diferença é relevante na prática (ex.: vale a pena trocar de algoritmo em produção)? Justifique distinguindo significância estatística de significância prática (efeito de magnitude/tamanho de efeito).
])

#resposta([
  Não, significância estatística não garante relevância prática.
  - *Significância Estatística:* Significa apenas que a diferença observada no experimento (por exemplo, um ganho de acurácia de $0.05\%$) é real e reprodutível, improvável de ser produto do acaso amostral. Em cenários com bases de teste muito grandes, mesmo diferenças minúsculas e insignificantes tornam-se estatisticamente significativas ($p < 0.05$).
  - *Significância Prática:* Avalia o impacto econômico e operacional desse ganho no mundo real. Se um classificador B for $0.05\%$ melhor do que A, mas for $100$ vezes mais lento, consumir muito mais memória e exigir infraestrutura distribuída complexa, a significância prática desaconselha a troca. A relevância prática exige quantificar a *magnitude do efeito* (tamanho de efeito) e realizar uma análise de custo-benefício que considere latência, custo de processamento, manutenibilidade do código e o impacto real do ganho na aplicação.
])

#questao(51, "Múltipla escolha", [
  Um classificador é considerado bem calibrado quando:
  
  a) Sua acurácia é maior que 90% \
  b) Dentre todas as predições às quais o modelo atribuiu probabilidade próxima de, por exemplo, 0,7, aproximadamente 70% delas realmente pertencem à classe positiva \
  c) Sua AUC-ROC é igual a 1,0 \
  d) Ele nunca erra a classe predita, mesmo que as probabilidades estejam incorretas
])

#resposta([
  *Alternativa correta: b) Dentre todas as predições às quais o modelo atribuiu probabilidade próxima de, por exemplo, 0,7, aproximadamente 70% delas realmente pertencem à classe positiva*
  
  *Justificativa:*
  A calibração de probabilidades avalia se o valor numérico contínuo retornado pelo modelo ($p$) reflete a frequência empírica real de ocorrência do evento de interesse na população. Se um classificador bem calibrado atribui probabilidade de $70\%$ a $1000$ pacientes, espera-se que exatamente $700$ desses pacientes sejam de fato positivos, tornando a confiança numérica do modelo útil para estimativa direta de risco real.
])

#questao(52, "Dissertativa curta", [
  Explique por que dois classificadores podem ter a mesma acurácia (e até a mesma AUC-ROC) e, ainda assim, um deles ser muito melhor calibrado que o outro. Por que isso importa em aplicações onde a probabilidade prevista é usada diretamente na tomada de decisão (ex.: priorizar pacientes por risco estimado), e não apenas a classe predita?
])

#resposta([
  *Por que podem diferir:*
  A acurácia e a AUC-ROC dependem essencialmente do ordenamento correto dos scores e da fronteira de decisão rígida ($p >= 0.5$). Se o Modelo A prevê probabilidades de $0.51$ para os casos positivos e o Modelo B prevê $0.99$ para os mesmos casos, ambos obterão exatamente a mesma acurácia e a mesma curva ROC. Contudo, se as amostras com score $0.99$ do Modelo B tiverem, na realidade, apenas 60% de acertos, o Modelo B está severamente descalibrado por superconfiança, enquanto o Modelo A pode estar perfeitamente calibrado.

  *Importância na Tomada de Decisão Baseada em Risco:*
  Em triagem hospitalar, pacientes são ordenados e encaminhados para UTI baseando-se no risco estimado. Se o Modelo B (mal calibrado) aponta risco de $90\%$ para um paciente cujo risco real é de apenas $50\%$, recursos escassos de terapia intensiva serão ocupados desnecessariamente, prejudicando pacientes em estados mais graves. Modelos calibrados fornecem probabilidades reais confiáveis, permitindo cálculos de custo-benefício econômico e decisões éticas mais assertivas no suporte médico.
])

#questao(53, "Múltipla escolha", [
  Modelos baseados em árvores/ensembles de árvores (como Random Forest e alguns métodos de boosting) são frequentemente citados como tendo probabilidades mal calibradas por padrão, tendendo a produzir probabilidades:
  
  a) Sempre próximas de 0,5, independentemente da confiança real \
  b) Empurradas em direção aos extremos (muito próximas de 0 ou de 1) mesmo quando a confiança real deveria ser intermediária, ou o inverso, dependendo do método de agregação \
  c) Idênticas às probabilidades de uma regressão logística \
  d) Sempre perfeitamente calibradas, ao contrário de modelos lineares
])

#resposta([
  *Alternativa correta: b) Empurradas em direção aos extremos (muito próximas de 0 ou de 1) mesmo quando a confiança real deveria ser intermediária, ou o inverso, dependendo do método de agregação*
  
  *Justificativa:*
  Dependendo da arquitetura, os ensembles distorcem as probabilidades de forma sistemática. Na Random Forest, a média sobre árvores independentes evita previsões extremas de 0 ou 1 nas folhas, empurrando as probabilidades em direção ao centro (0.5), gerando subconfiança. Já no Gradient Boosting, as árvores sequenciais são otimizadas para focar nos resíduos e diminuir a entropia, o que tende a empurrar os scores contínuos de predição em direção aos extremos (0 e 1), gerando probabilidades com forte viés de superconfiança.
])

#questao(54, "Dissertativa curta", [
  Descreva, em linhas gerais, o que fazem as duas técnicas clássicas de recalibração de probabilidades: Platt scaling (regressão logística sobre os scores do modelo) e isotonic regression (ajuste não-paramétrico monotônico). Em qual situação (ex.: tamanho do conjunto de calibração) cada uma tende a ser mais apropriada?
])

#resposta([
  *Descrição das Técnicas:*
  - *Platt Scaling:* Ajusta um modelo paramétrico de Regressão Logística unidimensional ($P(Y=1 | X) = 1 / (1 + e^(A f(X) + B))$) onde a variável de entrada é a saída contínua não calibrada do modelo base $f(X)$. Encontra os coeficientes $A$ e $B$ para suavizar sigmoidalmente a curva de calibração.
  - *Isotonic Regression:* É um método não-paramétrico baseado em otimização isotônica que ajusta uma função em escada monotônica crescente. Ela agrupa os scores em partições e encontra valores constantes que minimizam o erro quadrático em relação às classes reais, sem impor formato funcional pré-definido.

  *Situação de Uso:*
  - O *Platt Scaling* é indicado para cenários com conjuntos de calibração *pequenos*, pois seu baixo número de parâmetros (apenas 2 coeficientes) impede o overfitting.
  - A *Isotonic Regression* é mais apropriada para conjuntos de calibração *grandes* e abundantes de dados, pois sua natureza flexível não-paramétrica pode capturar distorções complexas de calibração, mas é altamente propensa a overfitting em amostras pequenas.
])

#questao(55, "Dissertativa, integradora", [
  Um reliability diagram (diagrama de confiabilidade/calibração) plota a probabilidade predita média (eixo X) contra a fração observada de positivos (eixo Y), idealmente próximo da diagonal y = x. Explique como você usaria esse diagrama, em conjunto com o Brier score, para decidir se vale a pena aplicar uma etapa de recalibração antes de usar as probabilidades de um classificador de boosting em um sistema de apoio à decisão.
])

#resposta([
  *Uso do Reliability Diagram:*
  Dividimos as previsões do modelo em intervalos (bins) de probabilidade. Para cada intervalo, plotamos a média das probabilidades previstas contra a frequência empírica real de casos positivos. Se a curva do modelo de boosting ficar consistentemente abaixo da diagonal $y = x$, isso sinaliza superconfiança (o modelo diz que a chance é de 90%, mas apenas 60% se realizam). Se a curva desviar muito da diagonal, visualmente confirmamos a descalibração.

  *Uso do Brier Score:*
  O Brier Score calcula o erro quadrático médio das probabilidades: $B S = 1/N sum_i (p_i - y_i)^2$. Ele pode ser decomposto estatisticamente em três termos: $"Brier" = "Incerteza" - "Resolução" + "Calibração"$. O termo de Calibração mede numericamente a distância em relação à diagonal ideal.

  *Decisão de Recalibrar:*
  Analisamos ambos os indicadores. Se o diagrama exibe curvas de desvio acentuadas e o Brier Score do modelo for elevado (com o termo de Calibração representando uma parcela significativa desse erro), isso indica que o modelo possui potencial de melhoria. Aplicamos o método de calibração (ex: Platt Scaling) em um conjunto de validação separado. Em seguida, geramos um novo diagrama e calculamos o Brier score pós-calibração. Se a curva do diagrama pós-calibração se aproximar da diagonal e o Brier Score total cair significativamente, confirmamos que a calibração foi benéfica e a adotamos como etapa obrigatória no pipeline de inferência em produção.
])


= Módulo 4 — Ensemble e Boosting

#questao(56, "Múltipla escolha", [
  A ideia central do bagging (_bootstrap aggregating_) é:
  
  a) Treinar modelos sequencialmente, cada um corrigindo os erros do anterior \
  b) Treinar múltiplos modelos em paralelo, cada um sobre uma amostra bootstrap (com reposição) dos dados, e agregar as predições (ex.: por votação ou média) \
  c) Treinar um único modelo complexo capaz de capturar todas as interações entre atributos \
  d) Combinar as predições de vários modelos através de um meta-modelo treinado sobre elas
])

#resposta([
  *Alternativa correta: b) Treinar múltiplos modelos em paralelo, cada um sobre uma amostra bootstrap (com reposição) dos dados, e agregar as predições (ex.: por votação ou média)*
  
  *Justificativa:*
  O bagging (Bootstrap Aggregating) baseia-se na criação de diversidade por meio de subamostragem aleatória dos dados com reposição (amostras bootstrap). Treina-se um modelo independente (em paralelo) sobre cada amostra. Para obter a resposta final, agregam-se as saídas individuais (calculando-se a média simples dos scores ou por voto majoritário), reduzindo a variabilidade do resultado.
])

#questao(57, "Dissertativa curta", [
  Diferencie bagging, boosting e stacking quanto à forma como os modelos base são combinados e quanto ao objetivo principal de cada estratégia (redução de variância, redução de viés, ou combinação heterogênea via meta-modelo).
])

#resposta([
  - *Bagging:* Os modelos base (tipicamente homogêneos e complexos, como árvores profundas não podadas) são combinados de forma paralela e independente. O resultado é a média aritmética simples ou voto majoritário. O objetivo principal é a *redução de variância* (evitar overfitting).
  - *Boosting:* Os modelos base (tipicamente homogêneos e simples, como árvores rasas ou decision stumps) são construídos de forma sequencial e aditiva, onde cada novo classificador tenta ajustar-se aos resíduos de erro do conjunto das árvores anteriores. O resultado final é a soma ponderada de todos os modelos. O objetivo principal é a *redução de viés* (aprimorar estimadores fracos).
  - *Stacking:* Os modelos base (heterogêneos em termos de algoritmo, ex: SVM + Redes Neurais + Random Forest) são treinados em paralelo sobre o dataset original. Suas predições são combinadas de forma não-linear ou ponderada alimentando um *meta-modelo* (modelo de nível superior) que aprende a predizer a saída real. O objetivo é a *combinação heterogênea sinérgica*, otimizando a combinação dos diferentes espaços de hipóteses.
])

#questao(58, "Múltipla escolha", [
  Random Forest é um exemplo clássico de:
  
  a) Boosting \
  b) Bagging, com a adição de aleatoriedade também na escolha de atributos por split \
  c) Stacking \
  d) Um método puramente generativo
])

#resposta([
  *Alternativa correta: b) Bagging, com a adição de aleatoriedade também na escolha de atributos por split*
  
  *Justificativa:*
  A Random Forest (Floresta Aleatória) aprimora a estratégia clássica de bagging sobre árvores de decisão. Além de treinar cada árvore em uma amostra bootstrap diferente, ela introduz aleatoriedade na própria estruturação dos nós: a cada split, avalia-se apenas um subconjunto aleatório de atributos ($m approx sqrt(d)$). Isso diminui a correlação entre as árvores construídas, otimizando a redução de variância ao efetuar a média do ensemble.
])

#questao(59, "Dissertativa curta", [
  Explique por que o bagging é particularmente eficaz em reduzir a variância de modelos base com alta variância e baixo viés (ex.: árvores de decisão profundas e não podadas), mas tem pouco efeito sobre modelos com viés alto (ex.: um classificador linear simples demais para o problema).
])

#resposta([
  *Eficácia em Alta Variância:*
  A média aritmética de $M$ variáveis aleatórias independentes e identicamente distribuídas (i.d.i.) com variância $s^2$ reduz a variância do conjunto para $s^2 / M$. Embora os modelos do bagging possuam alguma correlação (reduzindo a eficiência teórica de $1/M$), a média de centenas de árvores profundas e instáveis cancela seus erros aleatórios específicos de partição, resultando em uma fronteira de decisão estável e com variância significativamente controlada.
  
  *Inutilidade sob Viés Alto:*
  A média de predições preserva matematicamente o viés esperado dos estimadores individuais ($E[bar(X)] = E[X]$). Se os classificadores base possuem viés alto (ex: modelos lineares simples sob dados fortemente não lineares), todos cometerão sistematicamente os mesmos erros de modelagem em qualquer amostra bootstrap. Combiná-los por média apenas replicará o mesmo viés incorreto, sem melhorar a capacidade de ajuste do modelo.
])

#questao(60, "Dissertativa curta", [
  No stacking, um meta-modelo é treinado para combinar as predições de vários modelos base heterogêneos (ex.: uma árvore, um SVM, uma rede neural). Por que é uma prática recomendada gerar as predições dos modelos base que alimentam o meta-modelo usando validação cruzada (out-of-fold predictions), ao invés de simplesmente usar as predições desses modelos sobre o próprio conjunto de treino em que foram ajustados?
])

#resposta([
  *Risco de Overfitting e Vazamento:*
  Modelos base de alta capacidade (como redes neurais ou árvores de decisão profundas) conseguem facilmente memorizar o conjunto de treinamento, obtendo acurácias próximas de 100% no treino. Se usarmos essas predições para treinar o meta-modelo, ele observará um cenário irreal no qual esses estimadores base nunca erram. Como consequência, o meta-modelo aprenderá a dar peso máximo para os classificadores mais complexos e ignorará os outros.
  
  *Solução via Out-of-fold Predictions:*
  Usar validação cruzada para gerar as previsões de entrada do meta-modelo garante que cada previsão associada a um exemplo $i$ tenha sido feita por um modelo base que *não viu* o exemplo $i$ na fase de ajuste. Isso simula o comportamento dos modelos em ambiente de teste real. O meta-modelo é assim treinado de forma realista, aprendendo quando cada modelo base costuma falhar ou acertar, livre de vazamento de dados.
])

#questao(61, "Dissertativa curta", [
  Descreva, em linhas gerais e sem rederivar as fórmulas matemáticas completas, a ideia central do gradient boosting: como cada novo modelo fraco (weak learner) adicionado ao ensemble é ajustado em relação ao desempenho do ensemble construído até então?
])

#resposta([
  A ideia central do *Gradient Boosting* é construir o ensemble de forma aditiva, sequencial e focada em erros residuais. O processo se resume nos seguintes passos:
  
  1. O modelo é inicializado com uma constante simples (ex: a média das classes reais ou o log da razão de chances).
  2. A cada rodada $m$, calcula-se o gradiente negativo da função de perda (erro) em relação às previsões atuais do ensemble para cada exemplo. Esse vetor de gradientes aponta na direção de maior redução do erro, atuando como resíduos generalizados.
  3. Uma nova árvore de decisão (estimador fraco) é ajustada não para prever a classe real $Y$, mas para prever esses gradientes calculados.
  4. Essa nova árvore é multiplicada por uma taxa de aprendizado ($"learning rate"$) e somada às predições acumuladas, atualizando a fronteira de decisão. Cada árvore subsequente é, portanto, guiada a corrigir os erros residuais restantes das árvores anteriores, similar a um gradiente descendente em espaço de funções.
])

#questao(62, "Múltipla escolha", [
  No gradient boosting, cada nova árvore adicionada ao modelo é tipicamente ajustada para prever:
  
  a) As mesmas classes-alvo originais, de forma independente das árvores anteriores \
  b) Os resíduos/gradientes do erro cometido pelo ensemble atual (uma aproximação da direção que mais reduziria a função de perda) \
  c) Uma amostra bootstrap completamente nova dos dados, ignorando o desempenho anterior \
  d) Apenas os exemplos classificados incorretamente pela árvore anterior, com peso dobrado
])

#resposta([
  *Alternativa correta: b) Os resíduos/gradientes do erro cometido pelo ensemble atual (uma aproximação da direção que mais reduziria a função de perda)*
  
  *Justificativa:*
  O Gradient Boosting aplica otimização numérica via gradiente descendente. Cada árvore inserida em sequência atua para minimizar o erro remanescente do ensemble anterior. Para isso, os alvos de treinamento da nova árvore passam a ser os gradientes da função de perda calculados sobre as amostras, que representam a direção e a magnitude do ajuste de predição necessário para diminuir a perda global.
])

#questao(63, "Dissertativa curta", [
  A alternativa anterior (peso dobrado para exemplos incorretos) descreve, na verdade, a lógica de outro algoritmo de boosting clássico. Qual? Explique brevemente em que ele difere do gradient boosting moderno.
])

#resposta([
  *Algoritmo Descrito:*
  O cenário refere-se ao *AdaBoost (Adaptive Boosting)*.

  *Diferenças em relação ao Gradient Boosting:*
  - *Mecanismo de Correção:* O AdaBoost foca nos erros aumentando iterativamente o *peso amostral das linhas* (exemplos classificados erroneamente recebem pesos maiores na rodada seguinte), forçando os classificadores base subsequentes a focar nas instâncias difíceis. O Gradient Boosting mantém o peso dos dados constante e treina os estimadores base para prever os *gradientes do erro* (resíduos contínuos).
  - *Combinação de Estimadores:* O AdaBoost agrega os estimadores por voto ponderado, onde o peso de cada classificador ($alpha_m$) depende diretamente da sua taxa de acerto no treino. O Gradient Boosting combina as árvores de forma puramente aditiva usando pesos constantes definidos pela taxa de aprendizado ($"learning rate"$).
  - *Função de Perda:* O AdaBoost é restrito matematicamente à otimização da função de perda exponencial. O Gradient Boosting é generalizado para minimizar qualquer função de perda diferenciável (MSE, MAE, perda logística, etc.).
])

#questao(64, "Dissertativa curta", [
  Explique o papel do hiperparâmetro learning rate (taxa de aprendizado, também chamado de shrinkage) no gradient boosting. Por que reduzir o learning rate geralmente exige aumentar o número de estimadores (árvores) para manter um desempenho comparável, e qual o benefício prático desse trade-off em termos de generalização?
])

#resposta([
  *Papel do Learning Rate:*
  O `learning_rate` (fator de encolhimento ou *shrinkage*) atua multiplicando a saída de cada nova árvore adicionada ao ensemble por uma fração contínua (ex: $0.1$ ou $0.01$). Isso impede que um único estimador fraco tome passos muito largos na modelagem, suavizando o gradiente.

  *Necessidade de Mais Árvores:*
  Ao reduzir a taxa de aprendizado, a contribuição individual de cada nova árvore torna-se pequena. Logo, são necessárias muito mais etapas iterativas (mais árvores, ou seja, maior `n_estimators`) para que o ensemble avance na otimização e chegue ao mesmo ponto de ajuste dos dados que obteria com passos largos.

  *Benefício de Generalização:*
  Ajustar o modelo por meio de passos pequenos e incrementais funciona como uma regularização robusta. Isso impede que as primeiras árvores sigam caminhos errôneos induzidos por outliers ou ruído amostral inicial, reduzindo consideravelmente a variância e gerando fronteiras de decisão muito mais suaves e generalistas em dados de teste.
])

#questao(65, "Dissertativa, integradora", [
  Explique por que o gradient boosting, ao contrário do bagging, é mais suscetível a overfitting se o número de estimadores for excessivo e não houver early stopping ou regularização adequada. Relacione sua resposta com a natureza sequencial e aditiva do processo (cada árvore tenta corrigir os erros anteriores, inclusive erros causados por ruído nos dados).
])

#resposta([
  Na Random Forest (Bagging), as árvores são independentes e a média agregada apenas converge para um limite estável de variância à medida que adicionamos mais árvores. O Bagging é inerentemente protegido contra overfitting por redundância paralela.
  
  No Gradient Boosting, o processo é sequencial e foca obstinadamente em corrigir os resíduos de erro. Nas primeiras iterações, o modelo captura padrões gerais importantes. Porém, com um número excessivo de estimadores (ex: milhares de árvores) e na ausência de regularização, o erro de treinamento aproxima-se de zero, e os resíduos restantes passam a representar puramente ruído estocástico das amostras de treino. A natureza aditiva forçará as novas árvores a ajustar regras extremamente específicas e complexas sobre esse ruído residual. Isso destrói a generalização do modelo, gerando um overfitting severo que se agrava continuamente a cada árvore extra adicionada após o ótimo de validação.
])

#questao(66, "Múltipla escolha", [
  A principal diferença estrutural entre o crescimento de árvore level-wise (usado originalmente pelo XGBoost) e leaf-wise (usado pelo LightGBM) é:
  
  a) Level-wise expande todos os nós de um mesmo nível antes de passar ao próximo, enquanto leaf-wise sempre expande a folha que promete a maior redução de perda, independentemente do nível/profundidade \
  b) Level-wise é sempre mais rápido que leaf-wise, pois processa menos nós \
  c) Leaf-wise é uma técnica exclusiva de redes neurais, não de árvores \
  d) Não há diferença prática entre as duas estratégias
])

#resposta([
  *Alternativa correta: a) Level-wise expande todos os nós de um mesmo nível antes de passar ao próximo, enquanto leaf-wise sempre expande a folha que promete a maior redução de perda, independentemente do nível/profundidade*
  
  *Justificativa:*
  A estratégia *level-wise* (crescimento por nível) divide todos os nós de uma mesma linha horizontal uniformemente antes de descer para o próximo nível de profundidade, gerando árvores balanceadas. A estratégia *leaf-wise* (crescimento por folha) busca em toda a árvore a folha específica que apresentará a maior redução no valor da perda e a divide, ignorando os demais ramos e gerando árvores tipicamente desbalanceadas e mais profundas com menos divisões.
])

#questao(67, "Dissertativa curta", [
  O crescimento leaf-wise do LightGBM tende a produzir árvores mais profundas e desbalanceadas do que o crescimento level-wise, para o mesmo número de folhas. Isso costuma trazer ganho de acurácia, mas com qual risco associado (especialmente em datasets pequenos)? Qual hiperparâmetro é comumente usado para mitigar esse risco?
])

#resposta([
  *Risco Associado:*
  O crescimento *leaf-wise* é extremamente flexível e foca unicamente em reduzir a perda. Em datasets pequenos, isso pode fazer com que o algoritmo crie ramificações muito profundas, contendo pouquíssimas amostras de treino nas folhas terminais, ajustando-se a ruídos particulares do treino e gerando *overfitting*.

  *Hiperparâmetros de Mitigação:*
  Para mitigar esse comportamento, utiliza-se principalmente o hiperparâmetro *`max_depth`* (que limita rigidamente a profundidade máxima da árvore), em conjunto com o *`min_data_in_leaf`* (ou `min_child_weight` no XGBoost), que proíbe splits que resultem em folhas contendo menos de $X$ amostras, garantindo representatividade estatística aos ramos.
])

#questao(68, "Cenário", [
  Um pesquisador tem um dataset com diversos atributos categóricos de alta cardinalidade (ex.: identificador de hospital, código de procedimento médico com centenas de categorias possíveis). Ele decide usar o CatBoost sem fazer nenhum one-hot encoding manual desses atributos.
  
  Explique a principal vantagem do tratamento nativo de atributos categóricos do CatBoost (baseado em uma forma de _ordered target encoding_) em comparação com fazer one-hot encoding manual em atributos de alta cardinalidade antes de usar XGBoost ou LightGBM tradicionalmente.
])

#resposta([
  *Desvantagens do One-Hot Encoding Manual:*
  Aplicar *one-hot encoding* em features categóricas de alta cardinalidade (ex: centenas de códigos de procedimentos) inflaciona a dimensionalidade do dataset, gerando matrizes esparsas imensas. Isso desacelera severamente o tempo de treino, consome muita memória RAM e dilui o poder informativo de partição das árvores, que precisam de múltiplos splits aninhados para agrupar categorias que poderiam ser analisadas juntas.

  *Vantagem do Tratamento Nativo do CatBoost:*
  O CatBoost implementa o *Ordered Target Encoding* de forma nativa. Ele mapeia as categorias para valores numéricos contínuos com base na média dos valores da variável alvo de cada categoria. Para evitar o vazamento de dados e o viés de predição (*target leakage/prediction shift*), o CatBoost calcula a estatística amostral sob uma ordenação temporal ou de permutação aleatória dos dados, usando apenas os valores de alvo das observações que aparecem *antes* do registro atual na permutação. Isso mantém o atributo condensado em uma única coluna contínua, agiliza drasticamente o processamento, melhora a qualidade estatística dos splits e previne o overfitting de forma automática.
])

#questao(69, "Múltipla escolha", [
  O conceito de _ordered boosting_, uma característica distintiva do CatBoost, busca principalmente mitigar:
  
  a) O alto custo computacional de treinar em datasets muito grandes \
  b) Um tipo de vazamento de dados (target leakage) que ocorre quando estatísticas calculadas sobre o próprio alvo (target) de um exemplo são usadas para codificar seus atributos categóricos, usando permutações aleatórias e estatísticas calculadas apenas com exemplos anteriores na ordem \
  c) O desbalanceamento de classes \
  d) A necessidade de normalização de atributos numéricos
])

#resposta([
  *Alternativa correta: b) Um tipo de vazamento de dados (target leakage) que ocorre quando estatísticas calculadas sobre o próprio alvo (target) de um exemplo são usadas para codificar seus atributos categóricos, usando permutações aleatórias e estatísticas calculadas apenas com exemplos anteriores na ordem*
  
  *Justificativa:*
  Tanto na codificação de variáveis categóricas quanto no cálculo de gradientes durante o boosting convencional, o valor alvo $Y$ é comumente reutilizado em múltiplas etapas, introduzindo viés de seleção e um vazamento implícito (deslocamento de predição ou *prediction shift*). O *ordered boosting* do CatBoost utiliza permutações aleatórias para calcular resíduos e treinar novas árvores baseando-se unicamente nas amostras anteriores na ordem de permutação, mitigando esse vazamento de dados de forma matemática sistemática.
])

#questao(70, "Dissertativa curta", [
  Cite pelo menos duas técnicas de otimização (implementadas por LightGBM e/ou XGBoost) voltadas para acelerar o treinamento em datasets grandes ou de alta dimensionalidade (ex.: agrupamento de valores em histogramas, amostragem baseada em gradiente, agrupamento de atributos esparsos/ mutuamente exclusivos). Explique brevemente o mecanismo de uma delas.
])

#resposta([
  *Duas Técnicas de Otimização:*
  1. *EFB (Exclusive Feature Bundling) - LightGBM:* Agrupa variáveis esparsas que quase nunca assumem valores não nulos simultaneamente (ex: colunas geradas por one-hot encoding) em um único atributo denso integrado.
  2. *Treinamento Baseado em Histogramas - XGBoost e LightGBM:* Agrupa atributos contínuos em caixas discretas (bins) baseadas em histogramas, reduzindo o número de pontos candidatos avaliados a cada split.

  *Mecanismo do Treinamento Baseado em Histogramas:*
  Em vez de ordenar todas as amostras em tempo de execução para avaliar cada possível ponto de corte contínuo ($O(N)$ em ordenação por atributo), o algoritmo aloca as variáveis contínuas em caixas (bins, normalmente $255$ bins) e constrói histogramas acumulando os gradientes de cada bin. A avaliação de splits é executada apenas nas divisões entre as caixas ($O(B)$, onde $B << N$). Isso diminui radicalmente o custo de busca, economiza memória cache e acelera o processamento em datasets gigantes sem degradação perceptível de acurácia.
])

#questao(71, "Tabela comparativa", [
  Preencha (ou responda com base no que já foi discutido em aula/leituras) a tabela abaixo, indicando qual das três bibliotecas apresenta a característica de forma mais nativa/vantajosa:
  
  #align(center)[
    #styled-table(
      col-widths: (2fr, 1.2fr, 1.2fr, 1.2fr),
      headers: ("Característica", "XGBoost", "LightGBM", "CatBoost"),
      rows: (
        ("Tratamento nativo de atributos categóricos", "Suporte básico / Recente", "Muito bom (splits em bins categóricos)", "Excelente (Vencedor - Ordered Target Encoding)"),
        ("Velocidade de treino em datasets muito grandes", "Boa (após melhorias de hist)", "Excelente (Vencedor - GOSS e EFB)", "Lenta (custo das permutações em CPU)"),
        ("Robustez a ruído/outliers na variável-alvo", "Média", "Média", "Excelente (Vencedor - Ordered Boosting)"),
        ("Maturidade do ecossistema/comunidade", "Excelente (Vencedor - Mais antigo)", "Muito boa / Ampla adoção", "Boa / Crescendo rapidamente")
      )
    )
  ]
])

#resposta([
  Conforme sintetizado na tabela acima:
  - O *CatBoost* destaca-se pelo tratamento categórico robusto de alta cardinalidade e pela robustez ao overfitting de ruídos (graças ao ordered boosting).
  - O *LightGBM* é o vencedor em velocidade computacional de treinamento massivo devido às otimizações de subamostragem GOSS e junção EFB.
  - O *XGBoost* é o algoritmo de maior difusão, possuindo o ecossistema mais maduro e integrado da comunidade de ciência de dados.
])

#questao(72, "Dissertativa, integradora", [
  Considerando os três algoritmos estudados, discuta o seguinte cenário: um hospital precisa de um modelo de triagem para ser executado em tempo real, em um servidor com recursos computacionais limitados, processando milhares de novos casos por hora. Qual(is) característica(s) dos três algoritmos você priorizaria na escolha, e por quê? Sua resposta deve considerar não apenas acurácia, mas também velocidade de inferência e uso de memória.
])

#resposta([
  *Critérios Priorizados:*
  Em um sistema de produção em tempo real com recursos de servidor restritos, os fatores críticos são a *velocidade de inferência* (latência por predição) e o *consumo de memória RAM* do modelo salvo. A velocidade de treinamento torna-se um fator secundário.

  *Discussão e Escolha:*
  - *CatBoost (Recomendado por Velocidade de Inferência):* O CatBoost constrói árvores simétricas (*oblivious trees*), o que significa que o mesmo split é aplicado em todas as ramificações de um mesmo nível. Essa simetria permite que a estrutura da árvore seja compilada em código e executada de forma extremamente eficiente usando instruções de vetores da CPU e tabelas de consulta (*lookup tables*), sem desvios condicionais de decisão complexos no processador. Isso resulta na menor latência de inferência em tempo real dentre as três bibliotecas.
  - *LightGBM (Alternativa para Restrição de Memória):* Se a restrição de RAM no servidor for o limitador absoluto, o LightGBM é a opção ideal, pois suas árvores leaf-wise alcançam o mesmo nível de desempenho com menos nós gerais do que os outros ensembles, resultando em arquivos de modelo serializados muito menores e de baixo footprint.
  
  *Conclusão:* Priorizaria o *CatBoost* devido ao tempo de inferência ultrarrápido proporcionado pelas árvores simétricas oblíquas, a menos que o limite de memória física do servidor exigisse o uso do *LightGBM*.
])

#questao(73, "Cuidado conceitual", [
  Um aluno afirma: "CatBoost é sempre a melhor escolha, pois lida nativamente com categóricas e geralmente tem boa acurácia com poucos ajustes". Aponte pelo menos uma limitação ou trade-off dessa afirmação (dica: pense em velocidade de treino, tamanho do dataset, ou necessidade de paralelismo em clusters distribuídos).
])

#resposta([
  A afirmação de que o CatBoost é "sempre" a melhor escolha falha em reconhecer as seguintes limitações práticas:
  
  1. *Custo Computacional em CPU:* O processo do CatBoost de gerar permutações aleatórias sucessivas e calcular ordered boosting é computacionalmente caro. Sem a disponibilidade de aceleração por GPU, o tempo de treinamento em CPU convencional é notavelmente superior ao do LightGBM, limitando buscas hiperparamétricas exaustivas.
  2. *Desempenho com Dados Puramente Numéricos e Big Data:* Se o dataset for puramente numérico e de dimensões massivas (escala de gigabytes), as otimizações exclusivas do LightGBM (como GOSS e EFB) executam o treinamento com velocidade e consumo de memória RAM substancialmente menores do que o CatBoost, sem perda de acurácia.
  3. *Paralelismo Distribuído:* A maturidade e facilidade de integração do XGBoost e LightGBM em ecossistemas de processamento distribuído (como Apache Spark e clusters Kubernetes) são historicamente superiores, sendo preferidos em fluxos corporativos de engenharia de dados em larga escala.
])

#questao(74, "Dissertativa curta", [
  Modelos de gradient boosting são frequentemente chamados de "caixas-pretas" apesar de serem, estruturalmente, ensembles de árvores (que individualmente são interpretáveis). Explique por que a agregação de centenas ou milhares de árvores compromete a interpretabilidade direta do modelo final, mesmo que cada árvore isolada seja simples de entender.
])

#resposta([
  Uma única árvore de decisão é interpretável porque o fluxo de regras se/então pode ser mapeado visualmente da raiz até as folhas. Contudo, no Gradient Boosting, as predições resultam da soma ponderada de centenas ou milhares de árvores ajustadas sequencialmente sobre resíduos. A interpretabilidade direta se dissolve por dois fatores:
  - *Escala Cognitiva:* É impossível para a mente humana processar e computar simultaneamente a soma das decisões lógicas de 1000 árvores distintas para entender um diagnóstico.
  - *Interações Não-Lineares de Alta Ordem:* Como cada árvore busca corrigir a falha combinada das anteriores, elas dividem o espaço amostral em divisões extremamente complexas e dependentes de variáveis cruzadas. A lógica local transforma-se em uma representação distribuída e contínua de padrões, impossibilitando a extração de regras inteligíveis.
])

#questao(75, "Dissertativa, integradora - conecta com o próximo módulo", [
  Diante da limitação de interpretabilidade discutida na questão anterior, qual categoria de técnica (não é necessário detalhar o método específico ainda) permite obter explicações pós-hoc sobre as predições de um modelo de boosting já treinado, atribuindo a cada atributo uma contribuição quantitativa para uma predição individual?
])

#resposta([
  A categoria de técnica desejada é a de *Métodos Locais de Atribuição de Atributos Pós-hoc (Post-hoc Local Feature Attribution Methods)*. Dentre essa categoria, os métodos fundamentados na *Teoria dos Jogos Cooperativos* (como o *SHAP - SHapley Additive exPlanations*, baseado em valores de Shapley) e métodos de substitutos locais (como o *LIME - Local Interpretable Model-agnostic Explanations*) são os principais expoentes utilizados para quantificar a contribuição individual de cada variável nas decisões de modelos de boosting complexos.
])


= Módulo 5 — Interpretabilidade de Modelos

#questao(76, "Múltipla escolha", [
  Em um contexto de apoio à decisão clínica (ex.: um modelo que estima risco de readmissão hospitalar), a interpretabilidade do modelo é importante principalmente porque:
  
  a) Torna o modelo automaticamente mais acurado \
  b) Permite que profissionais de saúde auditem, confiem e questionem as razões por trás de uma predição antes de agir sobre ela, além de apoiar requisitos regulatórios e éticos \
  c) Reduz o tempo de treinamento do modelo \
  d) É um requisito técnico do scikit-learn para modelos de ensemble
])

#resposta([
  *Alternativa correta: b) Permite que profissionais de saúde auditem, confiem e questionem as razões por trás de uma predição antes de agir sobre ela, além de apoiar requisitos regulatórios e éticos*
  
  *Justificativa:*
  Em cenários médicos críticos de alto impacto, decisões baseadas em previsões de aprendizado de máquina exigem responsabilização ética e legal. A interpretabilidade permite que a equipe médica entenda as variáveis fisiológicas e clínicas que determinaram a classificação (por exemplo, se o risco elevado é devido a exames laboratoriais ou histórico clínico), possibilitando julgar se a predição é clinicamente plausível ou fruto de ruído estatístico.
])

#questao(77, "Dissertativa curta", [
  Distinga os três termos frequentemente usados de forma intercambiável na literatura: transparência (_transparency_), interpretabilidade (_interpretability_) e explicabilidade (_explainability_). Um modelo pode ser pouco transparente (ex.: uma caixa-preta complexa) e, ainda assim, ser explicável? Justifique.
])

#resposta([
  *Distinção de Termos:*
  - *Transparência:* É a propriedade de um modelo cujo funcionamento interno pode ser totalmente compreendido e simulado cognitivamente por um ser humano (ex: regressões lineares simples ou árvores de decisão rasas). O modelo é inteligível por si só.
  - *Interpretabilidade:* É a facilidade com que um humano consegue associar uma causa (variação dos atributos de entrada) a um efeito (variação da saída do modelo), mesmo sem compreender a totalidade da álgebra interna do algoritmo.
  - *Explicabilidade:* Refere-se à presença de métodos ou modelos substitutos externos (*post-hoc*) que traduzem as decisões complexas de uma caixa-preta em representações compreensíveis para humanos (ex: mapas de calor de imagens ou valores de importância local).

  *Explicabilidade em Modelos Não Transparentes:*
  Sim, um modelo pouco transparente (como um ensemble de boosting ou rede neural profunda) pode ser perfeitamente explicável. Embora seja impossível simular mentalmente suas milhões de operações internas (baixa transparência), podemos aplicar ferramentas pós-hoc locais (como SHAP ou LIME) que geram explicações locais fiéis sobre os motivos individuais de uma determinada decisão. Assim, o modelo original permanece como caixa-preta, mas suas saídas tornam-se explicáveis.
])

#questao(78, "Cenário", [
  Um modelo de gradient boosting é usado para priorizar pacientes em uma fila de triagem, atribuindo uma pontuação de risco. Um paciente com comorbidades conhecidas recebe uma pontuação de risco baixa, contrariando a expectativa clínica da equipe médica.
  
  Explique por que, nesse cenário, uma explicação pós-hoc da predição individual (ex.: quais atributos empurraram a pontuação para baixo) é mais útil para a equipe médica do que apenas saber a métrica de desempenho agregada do modelo (ex.: "o modelo tem AUC de 0,91 no conjunto de teste").
])

#resposta([
  Uma métrica de desempenho populacional (como AUC-ROC de $0.91$) indica apenas que o classificador apresenta alta taxa de acerto médio na população geral. No entanto, ela não fornece nenhuma informação ou garantia de acerto sobre a predição individual do paciente sob análise.
  
  Se um paciente com comorbidades graves recebeu uma recomendação de risco baixo errônea, a equipe médica precisa realizar uma auditoria clínica imediata para entender o porquê do erro (por exemplo, se o modelo usou variáveis proxy incorretamente, ou se a combinação de comorbidades causou um desvio estatístico nas folhas das árvores). Saber que o modelo acerta em 91% dos outros casos é irrelevante para este paciente específico cuja vida está em jogo. A explicação pós-hoc local identifica os fatores exatos que determinaram a pontuação de risco baixa (ex: um exame de sangue específico que anulou as comorbidades na decisão), permitindo que os médicos corrijam a decisão de forma segura.
])

#questao(79, "Dissertativa curta", [
  Além do contexto médico, cite dois outros domínios de aplicação (ex.: crédito/finanças, justiça criminal, educação, sistemas autônomos) em que a interpretabilidade de modelos é especialmente importante, e explique brevemente por quê em cada um.
])

#resposta([
  1. *Análise de Crédito e Finanças:* Em muitos países, leis de proteção de dados (como LGPD e GDPR) exigem transparência algorítmica. Caso um cidadão tenha um pedido de financiamento residencial negado por um classificador automatizado, a instituição é obrigada por lei a fornecer uma explicação clara das causas da decisão (ex: restrições cadastrais, score de crédito). A interpretabilidade também é vital para auditar e evitar preconceitos ou vieses discriminatórios injustos na concessão financeira.
  2. *Justiça Criminal:* Modelos estatísticos que avaliam o risco de reincidência de réus para balizar a concessão de liberdade condicional demandam interpretabilidade absoluta. Sem a capacidade de explicar individualmente as predições, o sistema corre o risco de automatizar preconceitos históricos presentes nos dados prisionais (como discriminação racial ou de classe socioeconômica) sem nenhuma possibilidade de apelação ou auditoria pelos réus e juízes.
])

#questao(80, "Múltipla escolha", [
  Um argumento comum contra o uso de modelos "caixa-preta" complexos em domínios sensíveis é o risco de o modelo aprender:
  
  a) Padrões estatisticamente válidos, porém indesejáveis ou discriminatórios (ex.: usar uma variável proxy de raça ou classe social) sem que isso seja percebido sem uma análise de interpretabilidade \
  b) Menos rápido do que modelos lineares \
  c) Apenas com dados numéricos, nunca categóricos \
  d) Um número menor de parâmetros do que o necessário
])

#resposta([
  *Alternativa correta: a) Padrões estatisticamente válidos, porém indesejáveis ou discriminatórios (ex.: usar uma variável proxy de raça ou classe social) sem que isso seja percebido sem uma análise de interpretabilidade*
  
  *Justificativa:*
  Os classificadores buscam correlações estatísticas para minimizar a função de perda de treino. Se o dataset de entrada contiver atributos correlacionados com variáveis protegidas (como endereço residencial atuando como proxy para classe social ou raça), o modelo aprenderá essas regras discriminatórias implícitas. Sem análises de interpretabilidade local e global, esse comportamento passará despercebido no teste estatístico padrão, perpetuando injustiças de forma automatizada.
])

#questao(81, "Múltipla escolha", [
  Uma limitação conhecida da feature importance nativa baseada em ganho (_gain_) é que ela pode:
  
  a) Ser negativa para atributos irrelevantes \
  b) Superestimar a importância de atributos de alta cardinalidade/muitos valores distintos, que tendem a ser escolhidos mais vezes para splits apenas por oferecerem mais pontos de corte possíveis \
  c) Só funcionar em problemas de regressão, nunca em classificação \
  d) Exigir necessariamente uma validação cruzada aninhada para ser calculada
])

#resposta([
  *Alternativa correta: b) Superestimar a importância de atributos de alta cardinalidade/muitos valores distintos, que tendem a ser escolhidos mais vezes para splits apenas por oferecerem mais pontos de corte possíveis*
  
  *Justificativa:*
  Features de alta cardinalidade (ex: CEPs, IDs) oferecem múltiplos pontos de divisão possíveis ao algoritmo de construção de árvore. Por probabilidade pura, splits nessas variáveis tendem a reduzir a impureza local dos nós do treino de forma oportunista (overfitting), fazendo com que apareçam no topo das importâncias baseadas em frequência ou ganho médio de split, mesmo que possuam baixo poder real de generalização no teste.
])

#questao(82, "Dissertativa curta", [
  Explique, de forma conceitual (sem entrar na fórmula combinatória completa), por que essa ideia de "considerar todas as combinações possíveis de atributos presentes/ausentes" torna a atribuição de importância do SHAP mais robusta do que simplesmente observar a frequência de uso de um atributo nos splits de uma árvore.
])

#resposta([
  A importância nativa baseada em splits avalia o impacto de cada atributo de forma isolada e sequencial. Isso gera inconsistência na presença de colinearidade (variáveis correlacionadas): se duas variáveis compartilham a mesma informação, o algoritmo divide os splits entre elas, fazendo ambas parecerem artificialmente irrelevantes.
  
  O SHAP baseia-se nos valores de Shapley da teoria dos jogos. Ele avalia a contribuição marginal de um atributo em *todas as possíveis combinações* (subconjuntos) de variáveis presentes e ausentes. Isso significa que a importância de um atributo é estimada sob diferentes contextos de concorrência com outras variáveis, garantindo consistência matemática: se uma variável melhora o modelo em qualquer cenário de atributos, seu valor de SHAP é matematicamente garantido a aumentar, fornecendo uma distribuição justa de crédito livre de distorções induzidas pela estrutura de split da árvore.
])

#questao(83, "Dissertativa curta", [
  Cite duas propriedades desejáveis que os valores de Shapley garantem matematicamente (ex.: eficiência/aditividade, simetria, dummy/nulidade, consistência) e explique o que cada uma significa na prática da interpretação de um modelo.
])

#resposta([
  1. *Eficiência (Aditividade Local):* Garante que a soma das contribuições de todos os atributos para uma predição específica é exatamente igual à diferença entre a saída prevista do modelo para o caso ($f(x)$) e a predição média global esperada ($E[f(x)]$). Na prática, isso garante que a explicação local é matematicamente exata e consistente, não deixando nenhuma parcela da decisão sem atribuição a um culpado.
  2. *Consistência (Monotonicidade):* Garante que, se o modelo mudar de forma que o impacto marginal de um determinado atributo aumenta (ou se mantém igual) para todas as combinações possíveis de variáveis, a importância atribuída (valor de SHAP) desse atributo deve obrigatoriamente crescer ou permanecer igual. Na prática, impede o surgimento de paradoxos comuns nos métodos tradicionais, onde tornar um atributo mais influente na decisão reduzia sua métrica de importância relatada.
])

#questao(84, "Múltipla escolha", [
  A principal diferença entre a feature importance nativa (uma única lista de importância global por atributo) e o SHAP é que o SHAP permite:
  
  a) Calcular importância apenas para modelos lineares \
  b) Obter, para cada atributo, uma contribuição específica por predição individual (não apenas uma média global), além de indicar a direção do efeito (aumenta ou diminui a predição) \
  c) Substituir completamente a necessidade de validação cruzada \
  d) Treinar o modelo mais rapidamente, pois SHAP simplifica internamente a árvore
])

#resposta([
  *Alternativa correta: b) Obter, para cada atributo, uma contribuição específica por predição individual (não apenas uma média global), além de indicar a direção do efeito (aumenta ou diminui a predição)*
  
  *Justificativa:*
  Enquanto os métodos tradicionais de importância nativa geram um valor único de peso médio agregado por atributo, o SHAP computa os valores de Shapley em nível local (instância por instância). Cada predição do dataset recebe sua própria tabela de contribuições contendo valores positivos (que empurram o score para cima) ou negativos (que puxam o score para baixo), permitindo tanto análises individuais quanto agregações globais ricas.
])

#questao(85, "Dissertativa curta", [
  No Módulo 4, discutimos que XGBoost, LightGBM e CatBoost podem apresentar feature importances nativas diferentes para o mesmo dataset, mesmo com desempenho preditivo semelhante.
  
  Diante disso, explique por que comparar os valores de SHAP (e não apenas a importância nativa de cada biblioteca) entre os três modelos é uma forma mais confiável de investigar se eles "concordam" sobre quais atributos realmente importam para as predições.
])

#resposta([
  As importâncias nativas das três bibliotecas baseiam-se em algoritmos de split e critérios distintos (ex: contagem de splits, ganho ou cobertura), que são afetados pelas escolhas de arquitetura de cada modelo (como splits categóricos do CatBoost vs. splits de histogramas numéricos do LightGBM). Isso torna essas importâncias estatisticamente incomparáveis entre si.
  
  O SHAP remove esse viés do algoritmo aplicando a mesma métrica axiomática de contribuição marginal baseada em teoria dos jogos de forma externa e agnóstica ao modelo. Ao avaliar a concordância através de valores de SHAP, medimos o impacto real das variáveis no comportamento final da predição sob o mesmo critério matemático padronizado, permitindo uma comparação estatística justa e interpretável das bibliotecas.
])

#questao(86, "Dissertativa curta", [
  Diferencie interpretação local (explicar uma predição individual específica) de interpretação global (explicar o comportamento geral do modelo como um todo). Dê um exemplo de pergunta que cada tipo de interpretação responde.
])

#resposta([
  - *Interpretação Local:* Avalia os motivos específicos por trás de uma predição única para um indivíduo específico do dataset. Pergunta respondida: *"Quais exames de saúde específicos do paciente João de 75 anos causaram a estimativa de risco de readmissão de 88%?"*
  - *Interpretação Global:* Avalia o comportamento geral do modelo completo cobrindo toda a população para identificar padrões agregados importantes. Pergunta respondida: *"Em média, quais são as 3 variáveis clínicas mais influentes para estimar o risco de internação no hospital para qualquer paciente?"*
])

#questao(87, "Múltipla escolha", [
  Um gráfico do tipo SHAP summary plot (que agrega os valores de SHAP de todos os exemplos de um conjunto de dados, mostrando a distribuição de valores de SHAP por atributo, ordenados por importância média) é uma ferramenta de interpretação:
  
  a) Exclusivamente local \
  b) Exclusivamente global \
  c) Que agrega informação de nível local (cada ponto do gráfico é uma predição individual) para revelar um padrão global de importância e direção de efeito \
  d) Inaplicável a modelos de árvore
])

#resposta([
  *Alternativa correta: c) Que agrega informação de nível local (cada ponto do gráfico é uma predição individual) para revelar um padrão global de importância e direção de efeito*
  
  *Justificativa:*
  O *SHAP Summary Plot* é uma visualização rica que plota, para cada atributo, uma distribuição contínua de pontos horizontais, onde cada ponto representa o valor de SHAP de um paciente do dataset. A cor do ponto sinaliza o valor do atributo (azul para baixo, vermelho para alto) e a posição horizontal mostra se o impacto foi positivo ou negativo. Isso permite visualizar ao mesmo tempo a importância global (ordenamento vertical) e a dinâmica local detalhada (distribuição e direção).
])

#questao(88, "Múltipla escolha", [
  Um gráfico do tipo SHAP force plot ou waterfall plot, aplicado a uma única predição, é uma ferramenta de interpretação:
  
  a) Local, pois decompõe a predição de um exemplo específico na soma da baseline (valor esperado do modelo) mais a contribuição de cada atributo para aquele exemplo \
  b) Global, pois soma as contribuições de todos os exemplos do dataset \
  c) Equivalente à feature importance nativa, apenas com visual diferente \
  d) Aplicável apenas a modelos lineares
])

#resposta([
  *Alternativa correta: a) Local, pois decompõe a predição de um exemplo específico na soma da baseline (valor esperado do modelo) mais a contribuição de cada atributo para aquele exemplo*
  
  *Justificativa:*
  O *force plot* e o *waterfall plot* locais descrevem visualmente o "caminho de decisão" de uma única amostra. O gráfico inicia com a predição média do modelo (valor de base ou *baseline*) e mostra de forma aditiva como cada atributo do exemplo empurrou a previsão para cima (setas/valores positivos) ou para baixo (setas/valores negativos) até culminar na probabilidade predita final.
])

#questao(89, "Cenário", [
  Uma equipe de pesquisa em medicina de precisão treina um classificador de boosting para prever resposta a um tratamento, com base em variáveis clínicas e biomarcadores. O objetivo do estudo é duplo: (i) publicar um artigo destacando quais biomarcadores são, em geral, mais relevantes para a resposta ao tratamento na população estudada; e (ii) construir uma ferramenta de apoio à decisão que explique, para cada paciente individual, por que o modelo sugeriu determinada resposta esperada.
  
  Para cada um dos dois objetivos, indique se a análise mais apropriada é de natureza local ou global, e qual(is) visualização(ões) SHAP você utilizaria em cada caso.
])

#resposta([
  - *Objetivo (i) Publicar Artigo (Padrão Geral):* A análise mais apropriada é de natureza *global*. Visualização SHAP recomendada: *SHAP Summary Plot* (que mostra a importância relativa e a direção do efeito dos biomarcadores sobre todo o grupo estudado) ou um gráfico de barras clássico de importância absoluta (*SHAP Feature Importance Plot*).
  - *Objetivo (ii) Ferramenta de Decisão Clínica (Paciente Individual):* A análise é de natureza *local*. Visualização SHAP recomendada: *SHAP Waterfall Plot* ou *SHAP Force Plot* para o paciente específico (permitindo que o médico veja visualmente quais biomarcadores daquele indivíduo influenciaram a predição de resposta ao tratamento).
])

#questao(90, "Dissertativa, integradora", [
  O SHAP dependence plot mostra, para um único atributo, como o valor de SHAP (eixo Y) varia em função do valor daquele atributo (eixo X), frequentemente colorido por um segundo atributo para revelar possíveis interações.
  
  Explique por que esse gráfico ocupa uma posição intermediária entre a interpretação puramente local (uma predição) e a puramente global (uma única importância agregada) — e que tipo de padrão (ex.: relação não-linear, interação entre dois atributos) ele pode revelar que uma importância global agregada, sozinha, não revelaria.
])

#resposta([
  *Posição Intermediária:*
  O *SHAP Dependence Plot* situa-se no meio do caminho porque ele não comprime o comportamento do modelo em um único valor populacional abstrato de importância, e também não foca em um único caso isolado. Em vez disso, ele plota os valores de SHAP de todas as instâncias do conjunto de dados para uma variável contínua específica. Vemos a dispersão completa dos impactos individuais ao longo de toda a escala de variação da variável.

  *Padrões Revelados:*
  1. *Relações Não-Lineares Complexas:* O gráfico revela a exata assinatura não linear de comportamento da variável (por exemplo, se o impacto no risco cardíaco é neutro na faixa normal de batimentos, mas sobe em forma de curva em U para taquicardias e bradicardias). Métricas globais tradicionais reduziriam isso a um valor linear médio sem sentido.
  2. *Efeitos de Interação entre Atributos:* Ao colorir a dispersão dos pontos pelos valores de uma segunda variável (ex: idade), o gráfico revela se o impacto de um atributo depende do contexto de outro (ex: pressão alta tem valor de SHAP muito mais alto se o paciente for idoso do que jovem). Isso expõe a estrutura profunda de regras de decisão do ensemble de forma gráfica e legível.
])

#questao(91, "Dissertativa, integradora — fecha o bloco teórico", [
  Retome o cenário do hospital com restrição de recursos computacionais (Módulo 4, Questão 72). Calcular valores de SHAP exatos pode ser computacionalmente caro para alguns tipos de modelo, embora existam implementações otimizadas para árvores (TreeSHAP) que tornam esse cálculo eficiente especificamente para modelos como XGBoost, LightGBM e CatBoost.
  
  Reflita: em um cenário de produção com restrição de tempo, faz mais sentido calcular SHAP para todas as predições em tempo real, ou há uma alternativa mais equilibrada (ex.: calcular sob demanda, apenas quando solicitado por um profissional, ou de forma assíncrona)? Justifique considerando o trade-off entre transparência e custo computacional.
])

#resposta([
  *Reflexão e Recomendação:*
  Em um servidor com recursos limitados de CPU e milhares de predições por hora, calcular SHAP em tempo real para 100% das predições gerará uma sobrecarga de processamento desnecessária, visto que os médicos não consultarão as explicações de todos os pacientes.

  *Estratégia sob Demanda (On-Demand):*
  A alternativa mais equilibrada e recomendada é o *Cálculo de SHAP sob Demanda*. O sistema executa apenas a inferência contínua rápida do modelo base de boosting em tempo real (que é extremamente barata em termos computacionais) para atualizar a fila de risco geral. Se o médico se deparar com uma situação atípica (ex: contradição clínica da Questão 78) ou necessitar de uma auditoria detalhada de risco, ele aciona o botão *"Ver Justificativa"* na tela do prontuário. Apenas nessa requisição específica o servidor executa o algoritmo `TreeSHAP` localmente para aquele paciente e exibe a explicação aditiva.

  *Justificativa do Trade-off:*
  Essa abordagem fornece transparência absoluta (o médico tem a explicação sempre que desejar) ao mesmo tempo que reduz o custo computacional no servidor em mais de 90%, viabilizando o sistema de apoio médico em tempo real de forma estável e escalável.
])



