function numerodecondicao2(p,z,n)
arguments
    p (1,:) {mustBeNumeric, mustBeFinite}
    z (1,:) {mustBeNumeric, mustBeFinite}
    n (1,1) {mustBeNumeric}
end
a = length(p)-n;%guarda o indice do coeficiente
pd=polyder(p);%deriva o polinómio
k=abs(abs(z).^(n-1)*(p(a))./polyval(pd,z)); %Calcula o condicionamento
c=1:length(z);
scatter(1:length(z),k,[],c,"filled")% cria o gráfico de disperção

end