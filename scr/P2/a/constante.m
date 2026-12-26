function [b] = constante(n,r)

    v = @(k, x) (x.^(k+1)) .* (1-x);

    b = zeros(n+1,1);
    for i = 0:n
        b(i+1,1) = integral(@(x) (-1) .* r(x) .* v(i,x),0,1);
    end