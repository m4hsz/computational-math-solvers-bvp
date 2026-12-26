function [e] = erro3(c,t0,t1,y0,y1)

    v = @(k, x) ((x-t0).^(k+1)) .* (t1-x);           %% cria as funçoes v_i
    u = @(x) (y0*((x-t1)/(t0-t1)) + y1*((x-t0)/(t1-t0))) + arrayfun(@(a) sum(c.' .* v(0:(size(c,1)-1), a)), x); %% cria u
    
    e = sqrt( integral(@(x) ((6 .* cos(x) + 3 .* ((x.^2) - 2)) - u(x)).^2,0,1));  
    end