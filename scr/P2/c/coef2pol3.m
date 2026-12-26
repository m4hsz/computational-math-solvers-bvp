function [s] = coef2pol3(a,c,t0,t1,y0,y1)

    s = (y0*((a-t1)/(t0-t1)) + y1*((a-t0)/(t1-t0)));

    v = @(k, x) ((x-t0).^(k+1)) .* (t1-x);
    
    for i = 0:(size(c,1)-1)
        s = s + v(i,a)*(c(i+1,1));
    end
end