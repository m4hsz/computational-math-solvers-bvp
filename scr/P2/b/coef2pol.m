function [s] = coef2pol(a,c)
    s = 0;
    v = @(i, x) x .* (1-x) .* (x.^i);
    for i = 0:(size(c,1)-1)
        s = s + v(i,a)*(c(i+1,1));
    end
end