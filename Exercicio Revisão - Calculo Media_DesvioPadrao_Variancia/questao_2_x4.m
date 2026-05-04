clc
clear all
close all

%inser????o de variqaveis
%x = rand(1,25);
x = [10.450541598502498	10.0838213779969326 10.228976968716819 10.913337361501670 10.152378018969223 10.825816977489547 10.538342435260057 10.996134716626886 10.0781755287531837 10.442678269775446]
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
LSCp = 0.7
LSCp = LSCp * z
LICp = 0.3
LICp = LICp * z
LMp = 0.5
LMp = LMp * z
figure()
plot(x, 'o--')
hold on
plot(LSC, 'r--')
hold on
plot(LIC, 'r--')
hold on
plot(LM, 'r')
%hold on
%plot(LSCp, 'k--')
%hold on
%plot(LICp, 'k--')
%hold on
%plot(LMp, 'm')



xlabel('tempo')
ylabel('variaveis')
%legend('LSC', 'LIC', 'LM', 'LSCp', 'LICp', 'LMp')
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


variancia = dp*dp;

printf("Varian\u00e7a calculada: %.6f\n", variancia);
printf("Media = %.4f\n", md);
printf("Desvio padrao = %.4f\n", dp);
printf("Limite Superior= %.4f\n", LSC_val);
printf("Limite Inferior = %.4f\n", LIC_val);
printf("Cp = %.4f\n", Cp);
printf("Cpk = %.4f\n", Cpk);
printf("Margem de erro = %.4f\n", margem_erro);
printf("Classificacao: %s\n", classificacao);

% -------- M\u00c9DIA --------
soma_str = "";
for i = 1:length(x)
    if i == 1
        soma_str = sprintf("%.6f", x(i));
    else
        soma_str = sprintf("%s + %.6f", soma_str, x(i));
    end
end

printf("\n===== CALCULO DA MEDIA =====\n");
printf("Media = (%s) / %d\n", soma_str, n);
printf("Media = %.6f\n\n", md);

% -------- VARI\u00c2NCIA --------
var_str = "";
soma_var = 0;

for i = 1:length(x)
    termo = (x(i) - md)^2;
    soma_var = soma_var + termo;

    if i == 1
        var_str = sprintf("(%.6f - %.6f)^2", x(i), md);
    else
        var_str = sprintf("%s + (%.6f - %.6f)^2", var_str, x(i), md);
    end
end

variancia_calc = soma_var / (n - 1);

printf("===== CALCULO DA VARIANCIA =====\n");
printf("Variancia = [%s] / (%d - 1)\n", var_str, n);
printf("Variancia = %.6f\n\n", variancia_calc);

% -------- DESVIO PADR\u00c3O --------
dp_calc = sqrt(variancia_calc);

printf("===== CALCULO DO DESVIO PADRAO =====\n");
printf("Desvio padrao = sqrt(%.6f)\n", variancia_calc);
printf("Desvio padrao = %.6f\n", dp_calc);
