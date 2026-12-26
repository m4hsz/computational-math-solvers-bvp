function [A] = sistema3(n,q,t0,t1)

    v = @(k, x) ((x-t0).^(k+1)) .* (t1-x);
    vx = @(k, x) (k+1).*((x-t0).^k) .* (t1-x) - (x-t0).^(k+1);


    A = zeros(n+1,n+1) ;             %% construair a matriz onde a linha i representa a i-esima eq.
    for j = 0:n
        for i = 0:n
                A(i+1,j+1) = integral(@(x) vx(i,x) .* vx(j,x) - q(x) .* v(i,x) .* v(j,x),t0,t1);
        end
    end
end