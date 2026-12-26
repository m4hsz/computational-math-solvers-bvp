function [A] = sistema4(n,q,t0,t1)

    v = @(k, x) ((x-t0).^(k+1)) .* (t1-x);%construcao do polinomio considerando a fronteira

    vxx = @(k, x) k.*(k+1).*(x-t0).^(k-1).*(t1-x) - 2.*(k+1).*(x-t0).^(k);

    A = zeros(n+1,n+1) ;   %aqui, considera-se o integral no intervalo da fronteira    
    for j = 0:n
        for i = 0:n
                A(i+1,j+1) = integral(@(x) v(i,x) .*(vxx(j,x) + q(x).* v(j,x)),t0,t1); 
        end
    end
end

