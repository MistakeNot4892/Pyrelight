#define LAZYSETALIST(L, K, V)   if(L) { L[K] = V; } else { L = alist((K) = V); }
#define LAZYREMOVEALIST(L, K)   if(L) { L -= K; if(!length(L)) { L = null; } }
#define LAZYADD(L, V)           if(L) { L += V; } else { L = list(V); }
#define LAZYDISTINCTADD(L, V)   if(L) { L |= V; } else { L = list(V); }
#define TYPE_IS_ABSTRACT(D)     (D::abstract_type == D)
#define INSTANCE_IS_ABSTRACT(D) (D.abstract_type == D.type)

#define SUBTYPESOF(T) (typesof(T)-T)

#define INIT_FAIL null
#define INIT_GOOD 1
#define INIT_DEFER 2

#define BITFLAG(N) (1 << N)

#define REPO_NO_INIT BITFLAG(0)

#define COLOR_WHITE "#ffffff"

#define NONUNIT_CEILING(x, y) (ceil((x) / (y)) * (y))

#define SECOND *10