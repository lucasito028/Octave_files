clc
clear all
close all

%inser????o de variqaveis
%x = rand(1,25);
x = [49.8 50.2 49.9 50.1 49.7 50.0 50.3 50.4 49.8 50.2 49.9 50.0 50.1 50.3 50.5 49.7 49.9 50.0 50.2 50.3 50.6 50.1 50.0 50.4 49.8 50.0 50.2 50.3 50.7 50.2]
% CALCULO DA M????DIA E DO DESVIO PADR????O
md = mean(x);
dp = std(x);
n = length(x)
% EXCECU????????O/FORMA????????O DO PLOT
z = ones(1,n)

LSC = md + (3*(dp/sqrt(n)))
LSC = LSC * z
LIC = md - (3*(dp/sqrt(n)))
LIC = LIC * z
LM = md;
LM = LM * z

LSCSigma2 = md + (2*(dp/sqrt(n)))
LSCSigma2 = LSCSigma2 * z
LICSigma2 = md - (2*(dp/sqrt(n)))
LICSigma2 = LICSigma2 * z

LSCSigma1 = md + (1*(dp/sqrt(n)))
LSCSigma1 = LSCSigma1 * z
LICSigma1 = md - (1*(dp/sqrt(n)))
LICSigma1 = LICSigma1 * z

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

plot(LSCSigma2, 'b--')
hold on
plot(LICSigma2, 'b--')
hold on


plot(LSCSigma1, 'g--')
hold on
plot(LICSigma1, 'g--')
hold on

%plot(LSCp, 'k--')
%hold on
%plot(LICp, 'k--')
%hold on
%plot(LMp, 'm')



xlabel('tempo')
ylabel('variaveis')
legend('Variaveis', 'LSC Sigma 3', 'LIC Sigma 3', 'LM', 'LSC Sigma 2', 'LIC Sigma 2', 'LSC Sigma 1', 'LIC Sigma 1')
%legend('Variaveis', 'LSC', 'LIC', 'LM')
grid on

base = dp / sqrt(n);

% --- LIMITES SIGMA ---
% 3 sigma
LSC_3 = md + (3 * base);
LIC_3 = md - (3 * base);

% 2 sigma
LSC_2 = md + (2 * base);
LIC_2 = md - (2 * base);

% 1 sigma
LSC_1 = md + (1 * base);
LIC_1 = md - (1 * base);
% --- Cp ---
Cp_1 = (LSC_1 - LIC_1) / (6 * dp);
Cp_2 = (LSC_2 - LIC_2) / (6 * dp);
Cp_3 = (LSC_3 - LIC_3) / (6 * dp);

% --- Cpk ---
Cpk_1 = min((LSC_1 - md) / (3 * dp), (md - LIC_1) / (3 * dp));
Cpk_2 = min((LSC_2 - md) / (3 * dp), (md - LIC_2) / (3 * dp));
Cpk_3 = min((LSC_3 - md) / (3 * dp), (md - LIC_3) / (3 * dp));

% --- Margem de erro (95%) ---
margem_erro = 1.96 * base;

% --- FUN\u00c7\u00c3O DE CLASSIFICA\u00c7\u00c3O ---
function classif = classificar(valor)
    if valor < 1
        classif = "Processo incapaz";
    elseif valor <= 1.33
        classif = "Processo razoavelmente capaz";
    else
        classif = "Processo altamente capaz";
    end
end

% --- CLASSIFICA\u00c7\u00d5ES ---
class_Cp_1 = classificar(Cp_1);
class_Cpk_1 = classificar(Cpk_1);

class_Cp_2 = classificar(Cp_2);
class_Cpk_2 = classificar(Cpk_2);

class_Cp_3 = classificar(Cp_3);
class_Cpk_3 = classificar(Cpk_3);

% --- PRINTS ---
printf("Media = %.4f\n", md);
printf("Desvio padrao = %.4f\n", dp);
printf("Margem de erro (95%%) = %.4f\n", margem_erro);

printf("\n--- SIGMA 1 ---\n");
printf("LSC_1 = %.4f\n", LSC_1);
printf("LIC_1 = %.4f\n", LIC_1);
printf("Cp_1 = %.4f\n", Cp_1);
printf("Classificacao Cp_1: %s\n", class_Cp_1);
printf("Cpk_1 = %.4f\n", Cpk_1);
printf("Classificacao Cpk_1: %s\n", class_Cpk_1);

printf("\n--- SIGMA 2 ---\n");
printf("LSC_2 = %.4f\n", LSC_2);
printf("LIC_2 = %.4f\n", LIC_2);
printf("Cp_2 = %.4f\n", Cp_2);
printf("Classificacao Cp_2: %s\n", class_Cp_2);
printf("Cpk_2 = %.4f\n", Cpk_2);
printf("Classificacao Cpk_2: %s\n", class_Cpk_2);

printf("\n--- SIGMA 3 ---\n");
printf("LSC_3 = %.4f\n", LSC_3);
printf("LIC_3 = %.4f\n", LIC_3);
printf("Cp_3 = %.4f\n", Cp_3);
printf("Classificacao Cp_3: %s\n", class_Cp_3);
printf("Cpk_3 = %.4f\n", Cpk_3);
printf("Classificacao Cpk_3: %s\n", class_Cpk_3);
