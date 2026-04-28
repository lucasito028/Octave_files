clc
clear all
close all

%inserção de variqaveis
%x = rand(1,25);
x = [10.351659507062997 10.830828627896291 10.585264091152724 10.549723608291140 10.917193663829810 10.285839018820374 10.757200229110721 10.753729094278495 10.380445846975357 10.567821640725221]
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
legend('LSC', 'LIC', 'LM')
grid on









