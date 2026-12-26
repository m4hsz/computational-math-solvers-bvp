function hess = hessiana(x)
x1 = x(1);
x2 = x(2);
derivada_2_vezes_em_x1 = 12*(x1^2)+4*x2-42;
derivada_em_x1_e_em_x2 = 4*(x1+x2);
derivada_2_vezes_em_x2 = 12*(x2^2)+4*x1-26;
hess = [derivada_2_vezes_em_x1,derivada_em_x1_e_em_x2;derivada_em_x1_e_em_x2,derivada_2_vezes_em_x2];
end

%calcula a matriz hessiana de f no ponto x = (x1,x2)
