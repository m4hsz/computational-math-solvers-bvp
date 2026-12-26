function [tempo,resultado] = Metodo_do_tiro(h,q,r)
t_0 = 0;
t_f = 1;                 
t = t_0:h:t_f;                        % divide o intervalo em "pedaços" de comprimento h.
Numero_de_pontos = length(t);         % conta o número de "pedaços" em que o intervalo foi seccionado.
z_0 = [0;0];                          % As condições iniciais de z são z(0)=0 e z'(0)=0, é isso que este vetor representa
Z = Runge_Kutta(t,h,q,r,z_0);          % Aplica o método de Runge-Kutta às equações para descobrir z
w_0 = [0;1];                           % As condições iniciais de w são w(0)=0 e w'(0)=1, é isso que este vetor representa
W = Runge_Kutta(t,h,q,@(x) 0,w_0);    %Aplica o método de Runge-Kutta às equações para descobrir w
z_final = Z(1,Numero_de_pontos);           %Vai buscar o elemento da primeira linha e última coluna de Z
w_final = W(1,Numero_de_pontos);           %Vai buscar o elemento da primeira linha e última coluna de W
s = -z_final/w_final;
y = zeros(1,Numero_de_pontos);             %Cria uma matriz 1xNumero_de_Pontos
for j = 1:Numero_de_pontos                 %Para cada t_j, substitui a entrada da coluna j de y pela imagem aproximada
    y(j) = Z(1,j) + s*W(1,j);              
end
resultado = y;                         %vetor das imagens aproximadas
tempo = t;                             % vetor dos t_j
end
