function [b] = constante4(n,r,q,t0,t1,y0,y1)

    v = @(k, x) ((x-t0).^(k+1)) .* (t1-x);

    b = zeros(n+1,1);
    for i = 0:n
        b(i+1,1) = integral(@(x) (r(x) - (q(x).*((y0.*(x-t1)./(t0-t1))+(y1.*((x-t0)./(t1-t0)))) )).* v(i,x),t0,t1);
    end