import math

def calcular_estatisticas(dados):
    n = len(dados)
    
    if n < 2:
        return "Erro: é necessário pelo menos 2 valores."
    
    # Média
    media = sum(dados) / n
    
    # Desvio padrão (amostral)
    soma_quadrados = sum((x - media) ** 2 for x in dados)
    dp = math.sqrt(soma_quadrados / (n - 1))
    
    # Erro (3 * (dp / sqrt(n)))
    base = (dp / math.sqrt(n))
    erro = 3 * base
    
    # Limites
    LIC = media - erro
    LSC = media + erro
    
    # Cp
    Cp = (LSC - LIC) / (6 * dp)
    
    # Cpk
    Cpk = min((LSC - media) / (3 * dp), (media - LIC) / (3 * dp))
    
    margem_erro = 1.96 * base

    # Classificação do processo
    if Cp < 1:
        classificacao = "Processo incapaz"
    elif 1 <= Cp <= 1.33:
        classificacao = "Processo razoavelmente capaz"
    else:
        classificacao = "Processo altamente capaz"

    # Retorno em string
    return (
        f"Média: {media:.4f}\n"
        f"Desvio Padrão: {dp:.4f}\n"
        f"LIC: {LIC:.4f}\n"
        f"LSC: {LSC:.4f}\n"
        f"Cp: {Cp:.4f}\n"
        f"Cpk: {Cpk:.4f}\n"
        f"Margem De Erro: {margem_erro:.4f}\n"
        f"Classificação: {classificacao}"
    )


# Exemplo
dados = [0.751267059305653, 0.255095115459269, 0.505957051665142, 0.699076722656686, 0.890903252535799, 0.959291425205444, 0.547215529963803, 0.138624442828679, 0.149294005559057, 0.257508254123736, 0.840717255983663, 0.254282178971531, 0.814284826068816, 0.243524968724989, 0.929263623187228, 0.349983765984809, 0.196595250431208, 0.251083857976031, 0.616044676146639, 0.473288848902729]

print(calcular_estatisticas(dados))