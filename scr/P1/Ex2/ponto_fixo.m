function proxima_iteracao = ponto_fixo(x)
x1 = x(1);
x2 = x(2);
G_1 = (4*(x1^3) + 4*x1*x2 + 2*(x2^2) -14)/42;
G_2 = (4*(x2^3) + 4*x1*x2 + 2*(x1^2) -22)/26;
proxima_iteracao = [G_1 ; G_2];
end

%Esta função calcula a iteração seguinte pelo método do ponto fixo