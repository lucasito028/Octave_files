clc
clear all
close all

%inser????o de variqaveis
%x = rand(1,25);
x = [0.751267059305653 0.255095115459269 0.505957051665142 0.699076722656686 0.890903252535799 0.959291425205444 0.547215529963803 0.138624442828679 0.149294005559057 0.257508254123736 0.840717255983663 0.254282178971531 0.814284826068816 0.243524968724989 0.929263623187228 0.349983765984809 0.196595250431208 0.251083857976031 0.616044676146639 0.473288848902729]
% CALCULO DA M????DIA E DO DESVIO PADR????O
md = mean(x);
dp = std(x);
n = length(x);
% EXCECU????????O/FORMA????????O DO PLOT
z = ones(1,n);

LSC = md + (3*(dp/sqrt(n)));
LSC = LSC * z;
LIC = md - (3*(dp/sqrt(n)));
LIC = LIC * z;
LM = md;
LM = LM * z;
LSCp = 0.7;
LSCp = LSCp * z;
LICp = 0.3;
LICp = LICp * z;
LMp = 0.5;
LMp = LMp * z;

figure();
plot(x, 'o--');
hold on
plot(LSC, 'r--');
hold on
plot(LIC, 'r--');
hold on
plot(LM, 'r');
%hold on
%plot(LSCp, 'k--');
%hold on
%plot(LICp, 'k--');
%hold on
%plot(LMp, 'm');

xlabel('tempo');
ylabel('variaveis');
%legend('LSC', 'LIC', 'LM', 'LSCp', 'LICp', 'LMp');
legend('Variaveis', 'LSC', 'LIC', 'LM');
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
