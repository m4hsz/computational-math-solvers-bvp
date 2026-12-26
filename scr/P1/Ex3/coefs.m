function [c_k] = coefs(K,F,S) %% calcula o K-esimo coeficiente com base em F e S
    m = size(F,2);
    if m < K
        c_k = "ind";
    elseif m == K
        c_k = (-1)^m;
    elseif m == K-1
        c_k == (-1)^(m+1) * F(1,1);
    else
        res=1;
        for j = 0:1:m-K-2
            res = res * S(1,j+1); %%ajustado pelo o indice d amatriz começar em 1
        end
        c_k = res * F(1,(m-K-1)+1) * (-1)^(m+1); %%mesmo ajuste
end