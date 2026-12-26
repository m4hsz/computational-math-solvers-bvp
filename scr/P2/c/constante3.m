function [b] = constante3(n,r,q,t0,t1,y0,y1)

    v = @(k, x) ((x-t0).^(k+1)) .* (t1-x);
    vx = @(k, x) (k+1).*((x-t0).^k) .* (t1-x) - (x-t0).^(k+1);

    b = zeros(n+1,1);
    for i = 0:n
        b(i+1,1) = - integral(@(x) ((y1 - y0)/(t1 - t0)) .* vx(i,x) - q(x).* (y0*(x - t1)/(t0 - t1) + y1*(x - t0)/(t1 - t0)) .*v(i,x) + r(x).*v(i,x),t0,t1);
    end