% é preciso criar uma função que recebe um polinómio p e que faz um grafico nos complexos
%das funcoes das raizes (que dependem dos coeficientes do polinomio)
%ou sera apenas que querem que eu mostre os zeros dos polinomios?? n tenho a certeza
%vou primeiro assumir o segundo pq e mais facil lowk....
function plotraiz1(p)
arguments
    p (1,:) {mustBeNumeric, mustBeFinite}
end
raizes=roots(p);
c = linspace(1,10,length(real(raizes)));
scatter(real(raizes),imag(raizes),[],c,"filled")
end

