function [e] = erro(c,k)

    v = @(i, x) x.*(1-x).*(x.^i);           %% cria as funçoes v_i
    u = @(x) arrayfun(@(a) sum(c.' .* v(0:(size(c,1)-1), a)), x); %% cria u
    
    if k == 1
        e = sqrt( integral(@(x) (((exp(1+x) + x - x*exp(2) - exp(1-x))/(exp(2)-1)) - u(x)).^2,0,1)); % alinea i
    elseif k == 2
        e = sqrt( integral(@(x) (((x >= 0 & x < 1/2).*(1/2*x.^2 - 1/4*x) + (x > 1/2 & x <= 1).*(-1/2*(x-1).^2 - 1/4*(x-1))) - u(x)).^2,0,1)); % alinea ii
    else
        e = "Ind.";

    end    
    end