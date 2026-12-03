"""Recria o recorte do TSE a partir do ZIP oficial recebido como argumento."""
from pathlib import Path
from zipfile import ZipFile
import sys
import numpy as np
import pandas as pd

def preparar(arquivo):
    campos = ['CD_ELEICAO', 'NR_TURNO', 'DS_CARGO', 'SQ_CANDIDATO', 'SG_UE',
              'DT_NASCIMENTO', 'CD_GENERO', 'CD_ESTADO_CIVIL', 'CD_GRAU_INSTRUCAO', 'CD_OCUPACAO']
    with ZipFile(arquivo) as z, z.open('consulta_cand_2024_ES.csv') as f:
        dados = pd.read_csv(f, usecols=campos, encoding='latin1', sep=';', dtype=str)
    recorte = dados.query('CD_ELEICAO == "619" and NR_TURNO == "1" and DS_CARGO == "VEREADOR"').copy()
    assert recorte.SQ_CANDIDATO.notna().all() and recorte.SQ_CANDIDATO.is_unique
    nasc = pd.to_datetime(recorte.DT_NASCIMENTO, format='%d/%m/%Y', errors='coerce')
    idade = 2024 - nasc.dt.year - ((nasc.dt.month > 10) | ((nasc.dt.month == 10) & (nasc.dt.day > 6)))
    qi = recorte[['CD_GENERO','CD_ESTADO_CIVIL','CD_GRAU_INSTRUCAO','CD_OCUPACAO','SG_UE']].copy()
    qi.columns = ['genero','estado_civil','escolaridade','ocupacao','municipio']
    qi.insert(0, 'idade_quinquenal', (idade // 5).astype('Int64').astype('string'))
    qi = qi.replace(['-1','-3','-4','#NULO#','#NE#'], pd.NA)
    print('Arquivo estadual:', len(dados), '| Recorte:', len(recorte), '| Incompletos:', qi.isna().any(axis=1).sum())
    qi = qi.dropna()
    # Rótulos arbitrários preservam igualdade. Nenhum identificador ou mapa de rótulos é exportado.
    rng = np.random.default_rng(3391)
    for coluna in qi:
        niveis = sorted(qi[coluna].unique())
        qi[coluna] = qi[coluna].map(dict(zip(niveis, rng.permutation(len(niveis))+1)))
    return qi.sort_values(list(qi)).reset_index(drop=True)
if __name__ == '__main__':
    preparar(sys.argv[1]).to_csv(Path(__file__).parent/'dados/tse_es_2024.csv.gz', index=False,compression={'method':'gzip','mtime':0})
