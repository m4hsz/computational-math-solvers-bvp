function resultado = Runge_Kutta(t,h,q,r,y_1)             % y_0 é o vetor (y(0),y'(0)), que funciona como "ponto de partida"
Numero_de_pontos=length(t);     % Calcula, com base no conjunto de t_j que é t, o número de pontos
Z = zeros(2,Numero_de_pontos);  %Cria uma matriz  2xNumero_de_pontos cheia de zeros.
Z(:,1) = y_1;                   % Atualiza a primeira coluna para bater certo com as CI.
for j = 1:(Numero_de_pontos-1)
    t_j = t(j);
    y_j = Z(:,j);
k_1 = F1(t_j, y_j,q,r);                         % Cálculo dos vários passos do algoritmo 
k_2 = F1(t_j + h/3, y_j + (h/3)*k_1,q,r);       % dado no enunciado.
k_3 = F1(t_j + 2*h/3, y_j + (2*h/3)*k_2,q,r);
Z(:,j+1) = y_j + (h/4)*(k_1 + 3*k_3);           % Atualiza a Matriz Z, na coluna j+1,
end                                             % substituindo-a pelo vetor y_{j+1}
resultado = Z;                                  %devolve a matriz Z
end




