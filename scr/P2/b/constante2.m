function [b] = constante2(n,r)%funçao que constroi a constante

    v = @(k, x) (x.^(k+1)) .* (1-x);%constroi o polinómio

    b = zeros(n+1,1);
    for i = 0:n
        b(i+1,1) = integral(@(x) r(x) .* v(i,x),0,1);
    end