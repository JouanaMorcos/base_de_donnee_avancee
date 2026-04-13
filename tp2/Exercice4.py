import itertools

myrelations = [
    {'A', 'B', 'C', 'G', 'H', 'I'},
    {'X', 'Y'}
]

mydependencies = [
    [{'A'}, {'B'}],
    [{'A'}, {'C'}],
    [{'C', 'G'}, {'H'}],
    [{'C', 'G'}, {'I'}],
    [{'B'}, {'H'}]
]


# question 1
def printDependencies(F):
    for alpha, beta in F:
        print("\t", alpha, "-->", beta)


# question 2
def printRelations(T):
    for R in T:
        print("\t", R)


# question 3
def powerSet(inputset):
    res = []
    for r in range(1, len(inputset) + 1):
        res += map(set, itertools.combinations(inputset, r))
    return res


# question 4
def fermeture(F, K):
    clos = set(K)
    change = True
    while change:
        change = False
        for gauche, droite in F:
            if gauche.issubset(clos):
                avant = len(clos)
                clos = clos.union(droite)
                if len(clos) > avant:
                    change = True
    return clos


# question 5
def fermetureDeF(F, R):
    toutes_les_df = []
    for s in powerSet(R):
        alpha = set(s)
        alpha_plus = fermeture(F, alpha)
        for t in powerSet(alpha_plus):
            beta = set(t)
            toutes_les_df.append([alpha, beta])
    return toutes_les_df


# question 6
def determine(F, alpha, beta):
    clos = fermeture(F, alpha)
    return beta.issubset(clos)


# question 7
def estSuperCle(F, R, K):
    clos = fermeture(F, K)
    return R.issubset(clos)


# question 8
def estCleCandidadte(F, R, K):
    if not estSuperCle(F, R, K):
        return False
    for attr in K:
        sousEnsemble = K - {attr}
        if len(sousEnsemble) > 0 and estSuperCle(F, R, sousEnsemble):
            return False
    return True


# question 9
def toutesLesClesCandidates(R, F):
    cles = []
    for s in powerSet(R):
        k = set(s)
        if estCleCandidadte(F, R, k):
            cles.append(k)
    return cles


# question 10
def toutesLesSuperCles(R, F):
    superCles = []
    for s in powerSet(R):
        k = set(s)
        if estSuperCle(F, R, k):
            superCles.append(k)
    return superCles


# question 11
def uneCleCandidadte(R, F):
    for s in powerSet(R):
        k = set(s)
        if estCleCandidadte(F, R, k):
            return k
    return None


# question 12
def estBCNF(R, F):
    for gauche, droite in F:
        if not gauche.issubset(R) or not droite.issubset(R):
            continue
        if droite.issubset(gauche):
            continue
        if not estSuperCle(F, R, gauche):
            return False
    return True


# question 13
def schemaEstBCNF(T, F):
    for R in T:
        if not estBCNF(R, F):
            return False
    return True


# question 14
def decompositionBCNF(T, F):
    schema = list(T)
    i = 0
    while i < len(schema):
        R = schema[i]
        violation = None
        for gauche, droite in F:
            if not gauche.issubset(R) or not droite.issubset(R):
                continue
            if droite.issubset(gauche):
                continue
            if not estSuperCle(F, R, gauche):
                violation = (gauche, droite)
                break
        if violation is None:
            i += 1
        else:
            gauche, droite = violation
            R1 = gauche | droite
            R2 = R - droite
            schema.pop(i)
            schema.append(R1)
            schema.append(R2)
    return schema