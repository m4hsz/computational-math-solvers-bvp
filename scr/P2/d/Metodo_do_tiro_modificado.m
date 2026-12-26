function [tempo,resultado] = Metodo_do_tiro_modificado(h,q,r,y_0,a,b)             %y_0 é o vetor [y(a);y(b)]
t = a:h:b;                        % divide o intervalo [a,b] em "pedaços" de comprimento h.
Numero_de_pontos = length(t);         % conta o número de "pedaços" em que o intervalo foi seccionado.
z_0 = [y_0(1);0];                     % Adapta as condições iniciais para z, que agora ja não é só [0;0]
Z = Runge_Kutta(t,h,q,r,z_0);          % Aplica o método de Runge-Kutta às equações para descobrir z
funcao_nula = @(x) 0;                % Define-se a função que retorna sempre 0
w_0 = [0;1];                         % As condições iniciais para w mantêm-se
W = Runge_Kutta(t,h,q,funcao_nula,w_0);    % Aplica o método de Runge-Kutta às equações para descobrir w
z_final = Z(1,Numero_de_pontos);           % Vai buscar o elemento da primeira linha e última coluna de Z
w_final = W(1,Numero_de_pontos);           % Vai buscar o elemento da primeira linha e última coluna de W
s = (y_0(2)-z_final)/w_final;              % Adapta o valor de s para as condições não-homogéneas
y = zeros(1,Numero_de_pontos);             % cria uma matriz 1xNumero_de_pontos cheia de zeros
for j = 1:Numero_de_pontos
    y(j) = Z(1,j) + s*W(1,j);             %Para cada j, substitui a entrada j de y pela imagem aproximada obtida
end
resultado = y;                            %Vetor das imagens aproximadas
tempo = t;                                %Vetor do t_j
end