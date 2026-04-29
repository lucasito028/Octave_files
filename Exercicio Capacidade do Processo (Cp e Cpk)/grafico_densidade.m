% =========================
% DADOS (substitua pelos seus)
% =========================
y = [-2.45 -1.41 -4.90 6.12 2.82 8.57 -9.80 -2.45 -1.22 -2.21 -1.47 -1.96 -1.71 5.39 -1.96 -1.47 -2.20 5.88 -2.45 -9.81 4.41 -7.84 1.13 -1.47 1.81 6.86 -3.43 -1.42 1.76 -6.86 -3.92 4.89 1.72 -2.06 9.80 9.78 -1.18 -5.88 -4.90 -1.27 1.96 -1.96 8.82 1.96 1.57 -4.90 2.25 -1.18 2.94 -1.86 7.84 2.94 -1.37 -3.92 -6.86 -1.08 2.84 -1.76 3.53 -2.45 -1.47 -2.94 -7.84 -9.80 -9.77 -1.67 3.43 4.90 4.12 -1.96 -8.82 -8.82 -1.96 -1.57 -2.35 -2.25 1.18 -9.83 -9.80 2.06 -3.14 4.21 3.92 6.86 -1.76 2.84 -3.92 -6.86 -3.92 1.47 -2.55 3.63 9.80 9.76 -1.18 2.25 2.35 -1.27 1.96 8.82 -7.64 3.04 -9.80 -4.90 -6.27 1.67 -2.74 -1.86 -4.90 5.98 -1.37 8.13 2.16 4.61 4.95 6.76 -2.16 3.23 -4.31 -2.95 -6.47 -3.82 -8.62 -1.67 -5.10 4.89 -1.57 8.33 1.96 4.80 -1.95 1.27 -8.04 3.43 1.18 5.59 -9.79 2.06 -3.14 -1.47 -5.29 -5.00 -7.45 -2.84 -3.92 5.00 -3.91 7.15 -2.55 3.63 -4.70 9.74 -6.86 2.25 -3.33 1.01 1.97 8.81 -1.96 3.04 -4.12 -6.18 -6.27 -4.02 2.94 9.51 7.85 1.17 -1.37 -8.92 -3.53 4.61 -5.68 6.76 3.53 8.92 1.37 -2.95 -7.83 1.86 -2.94 -7.35 -5.10 6.17 4.12 8.33 1.96 1.05 -1.95 1.27 -2.35 3.43 -4.51 5.59 4.71 7.74 2.55 -1.47 3.93];

% Limites de especifica\u00e7\u00e3o (defina conforme o problema)

% =========================
% C\u00c1LCULOS
% =========================
md = mean(y);
dp = std(y);

LSL = md + (3*(dp/sqrt(n)));
LIC = md - (3*(dp/sqrt(n)));

% \u00cdndices de capacidade
Cp = (LIC - LSL) / (6 * dp);
Cpk = min((LIC - md)/(3*dp), (md - LSL)/(3*dp));

% =========================
% CURVA NORMAL
% =========================
x = linspace(md - 4*dp, md + 4*dp, 1000);
pdf = normpdf(x, md, dp);

figure;
plot(x, pdf, 'b', 'LineWidth', 2);
hold on;

% \u00c1rea entre \u00b13\u03c3
x_fill = linspace(md - 3*dp, md + 3*dp, 500);
y_fill = normpdf(x_fill, md, dp);
fill([x_fill fliplr(x_fill)], [y_fill zeros(size(y_fill))], ...
     [0.7 0.8 0.9], 'EdgeColor', 'none');

% Linhas importantes
plot([md md], [0 max(pdf)], '--k', 'LineWidth', 1.5);
plot([LSL LSL], [0 max(pdf)], 'r', 'LineWidth', 2);
plot([LIC LIC], [0 max(pdf)], 'r', 'LineWidth', 2);

% Texto
text(md, max(pdf)*0.9, 'M\u00e9dia', 'HorizontalAlignment', 'center');
text(LSL, max(pdf)*0.95, 'LSL', 'color', 'r', 'HorizontalAlignment', 'center');
text(LIC, max(pdf)*0.95, 'LIC', 'color', 'r', 'HorizontalAlignment', 'center');

% Mostrar Cp e Cpk no gr\u00e1fico
info = sprintf('Cp = %.2f\nCpk = %.2f', Cp, Cpk);
text(md, max(pdf)*0.6, info, 'HorizontalAlignment', 'center');

title('Distribui\u00e7\u00e3o Normal e Capacidade do Processo');
xlabel('Valores de y');
ylabel('Densidade');

hold off;
