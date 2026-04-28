clc
clear all
close all

%inserção de variqaveis
%x = rand(1,25);
x = [74.8 74.9 75.2 75.1 74.7 75.0 75.3 75.4 74.8 75.2 74.9 75.0 75.1 75.3 75.5 74.7 74.9 75.0 75.2 75.3 75.6 75.1 75.0 75.4 74.8 75.0 75.2 75.3 75.7 75.2]
% CALCULO DA MÉDIA E DO DESVIO PADRÃO
md = mean(x);
dp = std(x);
n = length(x)
% EXCECUÇÃO/FORMAÇÃO DO PLOT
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
plot(LSCp, 'k--')
hold on
plot(LICp, 'k--')
hold on
plot(LMp, 'm')



xlabel('tempo')
ylabel('variaveis')
legend('LSC', 'LIC', 'LM', 'LSCp', 'LICp', 'LMp')
%legend('LSC', 'LIC', 'LM')
grid on









