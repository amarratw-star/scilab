// La suite de Syracuse

// Terme suivant de la suite
function v = suivant(u)
    if modulo(u,2) == 0 then
        v = u/2
    else
        v = 3*u+1
    end
endfunction


// 1.a) Renvoie le vecteur (u_0, ..., u_N)
function u = IterN(x,N)
    u = zeros(1,N+1)
    u(1) = x // attention : u(n+1) contient u_n
    for n = 1:N
        u(n+1) = suivant(u(n))
    end
endfunction


// 2.a) Renvoie le vecteur (u_0, ..., u_T(x)) : tous les termes jusqu'au premier valant 1
function u = IterT(x)
    u = x
    while u($) <> 1
        u($+1) = suivant(u($))
    end
endfunction


// 3.a) Renvoie le temps de vol T(x) sans garder les valeurs de la suite
function T = Tvol(x)
    T = 0
    u = x
    while u <> 1
        u = suivant(u)
        T = T+1
    end
endfunction


// 4.a) TVvect(k) contient le temps de vol T(k) pour chaque terme k de la suite.
// Convention : TVvect(k) = 0 signifie "T(k) pas encore connu" (sauf k = 1 où T(1) = 0).
// Le deuxième argument (facultatif) est un TVvect déjà rempli : on s'arrête alors
// dès qu'on tombe sur une valeur dont le temps de vol est connu (utile pour le 4.d).
function b = connu(k,TVvect)
    if k == 1 then
        b = %t
    elseif k <= length(TVvect) then
        b = TVvect(k) > 0
    else
        b = %f
    end
endfunction

function TVvect = TvolFast(x,TVvect)
    if argn(2) < 2 then
        TVvect = []
    end
    // calcul des termes de la suite jusqu'à 1 (ou jusqu'à une valeur déjà connue)
    u = x
    while ~connu(u($),TVvect)
        u($+1) = suivant(u($))
    end
    L = length(u)
    if u(L) == 1 then
        Tfin = 0
    else
        Tfin = TVvect(u(L))
    end
    TVvect(1) = 0
    // u(k) est à L-k étapes de u(L), donc T(u(k)) = T(u(L)) + L-k
    for k = 1:(L-1)
        TVvect(u(k)) = Tfin + L-k
    end
endfunction
