function [A] = sistema2(n,q)

    v = @(k, x) (x.^(k+1)) .* (1-x);%constroi o polinómio

    vxx = @(k, x) ((k+1).*x.^(k-1).*(k-(x.*(k+2))));%segunda derivada de cada vi

    A = zeros(n+1,n+1) ; % constroi a matriz onde a linha i representa a i-esima eq.
    for j = 0:n
        for i = 0:n
                A(i+1,j+1) = integral(@(x) v(i,x) .*(vxx(j,x) + q(x).* v(j,x)),0,1);
        end
    end
end


