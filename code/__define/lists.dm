#define LAZYACCESS(L, K)      (L ? L[K] : null)
#define LAZYSET(L, K, V)      if(L) { L[K] = V; } else { L = list((K) = V);  }
#define LAZYSETALIST(L, K, V) if(L) { L[K] = V; } else { L = alist((K) = V); }
#define LAZYADD(L, V)         if(L) { L += V;   } else { L = list(V);        }
#define LAZYDISTINCTADD(L, V) if(L) { L |= V;   } else { L = list(V);        }
#define LAZYREMOVE(L, K)      if(L) { L -= K; if(!length(L)) { L = null; } }

#define LAZYINITLIST(L)       if(!L) { L = list(); }
#define LAZYINITALIST(L)      if(!L) { L = alist(); }
