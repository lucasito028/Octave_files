clc
clear all
close all

%inser????o de variqaveis
%x = rand(1,25);
x = [810 805 798 802 795 800 812 813 809 800 798 801 804 811 815 793 799 801 805 807 816 800 799 813 797 801 804 810 811 817]
% CALCULO DA M?âDIA E DO DESVIO PADR?ÉO
md = mean(x);
dp = std(x);
n = length(x)
% EXCECU?á?ÉO/FORMA?á?ÉO DO PLOT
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
LMp = 800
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
plot(LMp, 'm')



xlabel('tempo')
ylabel('variaveis')
%legend('Variaveis', 'LSC', 'LIC', 'LM', 'LSCp', 'LICp', 'LMp')
legend('Variaveis', 'LSC', 'LIC', 'LM', 'LMp')
%legend('LSC', 'LIC', 'LM')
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
