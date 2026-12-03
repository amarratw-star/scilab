clear  // efface toutes les variables assignées
close(winsid())  // ferme toutes les fenêtres graphiques
exec('AMARRAT.sci')

couleurs = ['*r','*b','*g','*m','*k'];

///////
// 1.b)
for x = 3:7
    disp('x = ' + string(x))
    disp(IterN(x,20))
end

// 1.c)
scf(1);
X = 3:7;
for i = 1:length(X)
    plot(0:20, IterN(X(i),20), couleurs(i))
end
legend('x = ' + string(X))
xlabel('n')
ylabel('u_n')
title('Suite de Syracuse, N = 20')


///////
// 2.b)
for x = 24:27
    disp('x = ' + string(x))
    disp(IterT(x))
end

// 2.c)
scf(2);
X = 24:27;
for i = 1:length(X)
    u = IterT(X(i));
    plot(0:(length(u)-1), u, couleurs(i))
end
legend('x = ' + string(X))
xlabel('n')
ylabel('u_n')
title('Suite de Syracuse jusqu''au premier 1')


///////
// 3.b)
for x = 24:27
    disp('T(' + string(x) + ') = ' + string(Tvol(x)))
end

// 3.c)
X = 3:100;
T = zeros(1,length(X));
for i = 1:length(X)
    T(i) = Tvol(X(i));
end
scf(3);
plot(X, T, '*')
xlabel('x')
ylabel('T(x)')
title('Temps de vol pour x de 3 à 100')


///////
// 4.b)
TVvect = TvolFast(26)
k = find(TVvect > 0);  // valeurs rencontrées dont le temps de vol a été stocké
Tk = TVvect(k);
disp([k(:) Tk(:)]) // colonne 1 : valeur u_n, colonne 2 : T(u_n)

// 4.c)
scf(4);
plot([1 ; k(:)], [0 ; Tk(:)], '*') // on ajoute le point (1, T(1) = 0)
xlabel('u_n')
ylabel('T(u_n)')
title('Temps de vol des termes de la suite pour x = 26')

// 4.d) On ne relance TvolFast que pour les x dont le temps de vol n'est pas déjà connu,
// et chaque calcul s'arrête dès qu'il rencontre une valeur déjà connue.
TV = [];
for x = 3:100
    if ~connu(x,TV) then
        TV = TvolFast(x,TV);
    end
end
Tfast = TV(3:100);
Tfast = Tfast(:)';
disp(Tfast)
disp('Même résultat qu''au 3.c) : ' + string(and(Tfast == T)))

scf(5);
plot(3:100, Tfast, '*')
xlabel('x')
ylabel('T(x)')
title('Temps de vol pour x de 3 à 100 (TvolFast)')

// 4.e) Comparaison des temps de calcul (on répète 100 fois pour avoir des temps mesurables)
tic()
for r = 1:100
    for x = 3:100
        Tvol(x);
    end
end
t_3c = toc()

tic()
for r = 1:100
    TV = [];
    for x = 3:100
        if ~connu(x,TV) then
            TV = TvolFast(x,TV);
        end
    end
end
t_4d = toc()

format(5)
disp(['Méthode 4.d) ', string(t_3c/t_4d), 'fois plus rapide que la méthode 3.c)'])
format(10)
// La méthode 4.d) ne recalcule jamais une partie de suite déjà parcourue :
// le nombre total d'itérations est bien plus petit qu'avec Tvol, qui repart de x
// et refait tout le chemin jusqu'à 1 pour chaque entier.
