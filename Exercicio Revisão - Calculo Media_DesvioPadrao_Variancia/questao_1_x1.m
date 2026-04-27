clc
clear all
close all

%inserção de variqaveis
%x = rand(1,25);
x = [0.751267059305653 0.255095115459269 0.505957051665142 0.699076722656686 0.890903252535799 0.959291425205444 0.547215529963803 0.138624442828679 0.149294005559057 0.257508254123736 0.840717255983663 0.254282178971531 0.814284826068816 0.243524968724989 0.929263623187228 0.349983765984809 0.196595250431208 0.251083857976031 0.616044676146639 0.473288848902729]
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









