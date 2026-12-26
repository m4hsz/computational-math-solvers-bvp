function classificacao = classificacao_extremos(x)
if norm(gradiente(x))>10^(-2)
    classificacao = "Não é um extremo";
elseif trace(hessiana(x))< 0 && det(hessiana(x))>0
    classificacao = "máximo local";
elseif trace(hessiana(x))> 0 && det(hessiana(x))>0
    classificacao = "mínimo local";
elseif det(hessiana(x))<0
    classificacao = "Ponto de sela";
else
    classificacao = "indefinido";
end
end


% Esta classificacao de extremos é apenas conclusiva para campos escalares
% cujo conjunto de partida é R(onde o gradiente é a primeira derivada e a hessiana a segunda) ou R^2, e é apenas nesses que será aplicado.
% Explicação mais em detalhe está presente no relatório.