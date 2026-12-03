# O que uma amostra de 1% revela sobre a unicidade de registros?

Nesta atividade individual de Engenharia de Software, investiguei se uma amostra pequena permite estimar quantos registros são únicos na população e quão provável é acertar uma correspondência. A análise segue o método de [Rocher, Hendrickx e de Montjoye (2019)](https://doi.org/10.1038/s41467-019-10933-3).

## Notebooks da entrega

- [Laboratório com a base ADULT](01_laboratorio_entrega.ipynb) — partes A a D e os cinco itens de **“Para entregar”**, na ordem do enunciado.
- [Reprodução com microdados do TSE](02_reproducao_brasil_entrega.ipynb) — justificativa da base, controle com o ADULT dos autores, análise das candidaturas e implicações para divulgação.

Todas as células de código foram executadas, e as saídas estão salvas nos notebooks.

## Reprodução com dados brasileiros

Escolhi os [microdados públicos de candidaturas do TSE](https://dadosabertos.tse.jus.br/dataset/candidatos-2024) porque cada registro representa uma candidatura e os filtros definem um universo verificável: candidaturas a vereador no primeiro turno de 2024 no Espírito Santo. Combinei idade em faixas de cinco anos, gênero, estado civil, escolaridade, ocupação e município da candidatura em um quase-identificador. São atributos que outra pessoa poderia conhecer pelo convívio ou pela campanha, embora não necessariamente nas mesmas categorias do cadastro.

Antes da aplicação ao TSE, fiz um controle com o ADULT distribuído pelos autores. Em cada rodada com o TSE, ajustei a cópula gaussiana com [CorrectMatch.jl 1.4.1](https://github.com/imperial-aisp/CorrectMatch.jl/tree/ff2aca9cf9a0b998b0a0b8c3407c28865bd13f06), usando apenas os perfis de uma amostra de 1% sorteada sem reposição. Usei o tamanho da população nas simulações e reservei as contagens do cadastro completo para a avaliação. A unicidade indica se há um único registro compatível; κ estima a chance de escolher o registro certo. Comparei κ com `1/m`, sendo `m` o número de registros compatíveis considerados equiprováveis.

Na rodada principal, a cópula estimou 72,67% de unicidade, contra 84,91% observados: uma subestimação de 12,24 pontos percentuais. Os outros sorteios também subestimaram a unicidade. Na rodada principal, 56 de 56 perfis com κ ≥ 0,95 eram de fato únicos, mas nos outros sorteios esse mesmo corte incluiu perfis repetidos. A análise por faixa também mostrou que a chance média de acerto nem sempre ficou próxima da referência.

## O que isso diz sobre a publicação?

Nesse cadastro, retirar nomes e publicar apenas 1% não garante que os perfis deixem de ser distinguíveis. Sem município, a unicidade no cadastro completo caiu para 25,9%; sem município nem ocupação, para 1,3%. A conclusão vale para o recorte e os atributos analisados, supondo que as características conhecidas coincidam com as registradas. Nenhum registro foi associado a uma pessoa real, e nenhuma identidade foi investigada.

## Reexecução e proveniência

A execução usou Python 3.12 e, no segundo notebook, [Julia 1.10.10](https://julialang.org/downloads/oldreleases/). Os comandos abaixo preparam o ambiente Python e abrem o JupyterLab a partir da raiz do repositório.

```bash
python -m pip install numpy==2.3.5 pandas==2.2.3 scipy==1.17.0 scikit-learn==1.8.0 matplotlib==3.10.8 jupyterlab
jupyter lab
```

O segundo notebook localiza o executável pelo `PATH` ou pela variável de ambiente `JULIA`. A primeira execução instala as dependências Julia registradas em [`metodo/Manifest.toml`](metodo/Manifest.toml) e pode levar alguns minutos.

- **Laboratório:** os dois CSV em [`dados/`](dados/) vêm do material distribuído pelo professor.
- **Método:** a [cópia do pacote dos autores](metodo/CorrectMatch.jl/) inclui a licença GPL-3.0, os exemplos e o ADULT de referência. O [exemplo de 2019](https://github.com/imperial-aisp/CorrectMatch.jl/blob/50b731272a44f2aba876d1145bdcf6e7cc73eed0/examples/uniqueness.jl) fundamenta o protocolo; a [interface do experimento](metodo/experimento_bic.jl) e a [rotina de compatibilidade](metodo/bic.jl) documentam a execução local.
- **TSE:** [`dados/tse_es_2024.csv.gz`](dados/tse_es_2024.csv.gz) é a cópia congelada usada na avaliação. O notebook registra o link e o hash do ZIP oficial, e [`preparar_tse.py`](preparar_tse.py) documenta como o recorte foi extraído.
