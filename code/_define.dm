#define LAZYSET(L, K, V)        if(L) { L[K] = V; } else { L = list((K) = V); }
#define LAZYSETALIST(L, K, V)   if(L) { L[K] = V; } else { L = alist((K) = V); }
#define LAZYREMOVE(L, K)        if(L) { L -= K; if(!length(L)) { L = null; } }
#define LAZYADD(L, V)           if(L) { L += V; } else { L = list(V); }
#define LAZYDISTINCTADD(L, V)   if(L) { L |= V; } else { L = list(V); }
#define LAZYACCESS(L, K)        (L ? L[K] : null)

#define STYLE_SMALLFONTS(X, S, C1) "<span style=\"margin: 'auto'; vertical-align: 'middle'; font-family: 'Small Fonts'; color: [C1]; font-size: [S]px\">[X]</span>"
#define STYLE_SMALLFONTS_OUTLINE(X, S, C1, C2) "<span style=\"margin: 'auto'; vertical-align: 'middle'; font-family: 'Small Fonts'; color: [C1]; -dm-text-outline: 1 [C2]; font-size: [S]px\">[X]</span>"

#define TYPE_IS_ABSTRACT(D)     (D::abstract_type == D)
#define INSTANCE_IS_ABSTRACT(D) (D.abstract_type == D.type)

#define SUBTYPESOF(T) (typesof(T)-T)

#define INIT_FAIL null
#define INIT_GOOD 1
#define INIT_DEFER 2

#define BITFLAG(N) (1 << N)

#define REPO_NO_INIT BITFLAG(0)

#define COLOR_WHITE "#ffffff"
#define COLOR_BLACK "#000000"

#define NONUNIT_CEILING(x, y) (ceil((x) / (y)) * (y))

#define SECOND *10
#define MINUTE *600