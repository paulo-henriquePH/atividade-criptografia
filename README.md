# Laboratório e reprodução com dados brasileiros

Extraia o ZIP inteiro e abra os notebooks a partir desta pasta. Ambos contêm as saídas da execução. Para leitura, as saídas já estão salvas.

1. **01_laboratorio.ipynb** — notebook da aula ADULT, partes A a D e respostas de “Para entregar”. Ele lê os dois CSV originais em `dados/`.
2. **02_reproducao_brasil.ipynb** — reprodução do protocolo de 1% do repositório dos autores em Julia, com controle ADULT e aplicação às candidaturas a vereador no Espírito Santo em 2024.

## Reexecutar

A execução utilizou Python 3.12, NumPy 2.3.5, pandas 2.2.3, SciPy 1.17.0, scikit-learn 1.8.0 e Julia 1.10.10. No mesmo ambiente do kernel Python, instale:

```bash
python -m pip install numpy==2.3.5 pandas==2.2.3 scipy==1.17.0 scikit-learn==1.8.0 matplotlib==3.10.8 jupyterlab
jupyter lab
```

Para o segundo notebook, instale [Julia 1.10.10](https://julialang.org/downloads/oldreleases/) e disponibilize o comando `julia` no PATH. Também é possível definir a variável de ambiente `JULIA` com o caminho completo do executável antes de iniciar o Jupyter. Use “Restart Kernel and Run All Cells”. A primeira execução baixa as dependências Julia registradas em `metodo/Manifest.toml` e pode demorar vários minutos.

## Proveniência

- O notebook do laboratório e seus dois CSV vêm do material distribuído pelo professor. A quadratura determinística usada na CDF bivariada está comentada na Parte B.
- O pacote de pesquisa, sua licença GPL-3.0, o exemplo e o ADULT dos autores estão em `metodo/CorrectMatch.jl/`. A pasta `metodo/` também contém a interface do experimento e a rotina histórica de compatibilidade, ambas mostradas no notebook.
- O recorte congelado do TSE está em `dados/tse_es_2024.csv.gz`. O notebook documenta filtros, codificação, data de referência, URL e hash do ZIP oficial. O script `preparar_tse.py` permite reconstruir o recorte.
- A reprodução é do experimento de estimação e avaliação de risco. As taxas são específicas da base, do quase-identificador e dos sorteios. Todas as comparações brasileiras são internas ao cadastro.
