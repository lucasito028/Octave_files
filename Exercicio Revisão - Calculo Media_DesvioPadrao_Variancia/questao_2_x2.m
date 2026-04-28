clc
clear all
close all

%inserção de variqaveis
%x = rand(1,25);
x = [10.0758542895630636 10.0539501186666072 10.530797553008973	10.779167230102011 10.934010684229183 10.129906208473730 10.568823660872193 10.469390641058206 10.0119020695012414 10.337122644398882]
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









