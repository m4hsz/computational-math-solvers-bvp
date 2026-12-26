function proxima_iteracao= metodo_newton(x)
proxima_iteracao = (x) - inv(hessiana(x))*gradiente(x);
end

% Esta função calcula a iteração seguinte pelo método de newton, nos casos
% em que a matriz hessiana de x é invertível.



