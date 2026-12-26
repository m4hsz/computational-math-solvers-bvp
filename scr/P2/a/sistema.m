function [A] = sistema(n,q)

    v = @(k, x) (x.^(k+1)).*(1-x);  %% definir v_i e v'_i
    vx = @(k, x) (k+1).*(x.^k).*(1-x) - (x.^(k+1));

    A = zeros(n+1,n+1) ;             %% construair a matriz onde a linha i representa a i-esima eq.
    for j = 0:n
        for i = 0:n
                A(i+1,j+1) = integral(@(x) vx(i,x) .* vx(j,x) - q(x) .* v(i,x) .* v(j,x),0,1);
        end
    end
end