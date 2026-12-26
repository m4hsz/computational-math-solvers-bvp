function grad = gradiente(x)
x1 = x(1);
x2 = x(2);
derivada_x1 = 4*(x1^3)+4*x1*x2-42*x1+2*(x2^2)-14;
derivada_x2 = 4*(x2^3)+4*x1*x2-26*x2+2*(x1^2)-22;
grad = [derivada_x1 ; derivada_x2];
end

% Esta função calcula o gradiente da função f no ponto x