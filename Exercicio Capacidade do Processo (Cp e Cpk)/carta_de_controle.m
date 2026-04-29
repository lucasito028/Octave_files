clc
clear all
close all

%inser????o de variqaveis
%x = rand(1,25);
x = [-2.45 -1.41 -4.90 6.12 2.82 8.57 -9.80 -2.45 -1.22 -2.21 -1.47 -1.96 -1.71 5.39 -1.96 -1.47 -2.20 5.88 -2.45 -9.81 4.41 -7.84 1.13 -1.47 1.81 6.86 -3.43 -1.42 1.76 -6.86 -3.92 4.89 1.72 -2.06 9.80 9.78 -1.18 -5.88 -4.90 -1.27 1.96 -1.96 8.82 1.96 1.57 -4.90 2.25 -1.18 2.94 -1.86 7.84 2.94 -1.37 -3.92 -6.86 -1.08 2.84 -1.76 3.53 -2.45 -1.47 -2.94 -7.84 -9.80 -9.77 -1.67 3.43 4.90 4.12 -1.96 -8.82 -8.82 -1.96 -1.57 -2.35 -2.25 1.18 -9.83 -9.80 2.06 -3.14 4.21 3.92 6.86 -1.76 2.84 -3.92 -6.86 -3.92 1.47 -2.55 3.63 9.80 9.76 -1.18 2.25 2.35 -1.27 1.96 8.82 -7.64 3.04 -9.80 -4.90 -6.27 1.67 -2.74 -1.86 -4.90 5.98 -1.37 8.13 2.16 4.61 4.95 6.76 -2.16 3.23 -4.31 -2.95 -6.47 -3.82 -8.62 -1.67 -5.10 4.89 -1.57 8.33 1.96 4.80 -1.95 1.27 -8.04 3.43 1.18 5.59 -9.79 2.06 -3.14 -1.47 -5.29 -5.00 -7.45 -2.84 -3.92 5.00 -3.91 7.15 -2.55 3.63 -4.70 9.74 -6.86 2.25 -3.33 1.01 1.97 8.81 -1.96 3.04 -4.12 -6.18 -6.27 -4.02 2.94 9.51 7.85 1.17 -1.37 -8.92 -3.53 4.61 -5.68 6.76 3.53 8.92 1.37 -2.95 -7.83 1.86 -2.94 -7.35 -5.10 6.17 4.12 8.33 1.96 1.05 -1.95 1.27 -2.35 3.43 -4.51 5.59 4.71 7.74 2.55 -1.47 3.93]
% CALCULO DA M?�DIA E DO DESVIO PADR?�O
md = mean(x);
dp = std(x);
n = length(x)
% EXCECU?�?�O/FORMA?�?�O DO PLOT
z = ones(1,n)

LSC = md + (3*(dp/sqrt(n)))
LSC = LSC * z
LIC = md - (3*(dp/sqrt(n)))
LIC = LIC * z
LM = md;
LM = LM * z
LSCp = 75.1
LSCp = LSCp * z
LICp = 74.9
LICp = LICp * z
LMp = 75
LMp = LMp * z
figure()
plot(x, 'o--')
hold on
plot(LSC, 'r--')
hold on
plot(LIC, 'r--')
hold on
plot(LM, 'r')
hold on
%plot(LSCp, 'k--')
%hold on
%plot(LICp, 'k--')
%hold on
%plot(LMp, 'm')

xlabel('tempo')
ylabel('variaveis')
%legend('Variaveis', 'LSC', 'LIC', 'LM', 'LSCp', 'LICp', 'LMp')
legend('Variaveis', 'LSC', 'LIC', 'LM')
grid on

% Deixando a Variavel apenas 1
LSC_val = md + (3*(dp/sqrt(n)));
LIC_val = md - (3*(dp/sqrt(n)));

% Erro (3 * (dp / sqrt(n)))
base = (dp / sqrt(n));
erro = 3 * base;

% Cp
Cp = (LSC_val - LIC_val) / (6 * dp);

% Cpk
Cpk = min((LSC_val - md) / (3 * dp), (md - LIC_val) / (3 * dp));

% Margem de erro (95%)
margem_erro = 1.96 * base;

% Classifica\u00e7\u00e3o do processo
if Cp < 1
    classificacao = "Processo incapaz";
elseif Cp <= 1.33
    classificacao = "Processo razoavelmente capaz";
else
    classificacao = "Processo altamente capaz";
end

printf("Media = %.4f\n", md);
printf("Desvio padrao = %.4f\n", dp);
printf("Limite Superior= %.4f\n", LSC_val);
printf("Limite Inferior = %.4f\n", LIC_val);
printf("Cp = %.4f\n", Cp);
printf("Cpk = %.4f\n", Cpk);
printf("Margem de erro = %.4f\n", margem_erro);
printf("Classificacao: %s\n", classificacao);
