// TODO: subsystem
// TODO: check to see if something has not cleaned up in a certain time (before hard del) and report

#define DISPOSED(D) (!istype(D, /datum) || !isnull(D.gc_collected))
#define DISPOSE(D)                                       \
if(!DISPOSED(D)) {                                       \
	try { D.Dispose(); }                                 \
	catch(var/exception/error) {                         \
		to_log("Error during disposal of [D]: [error]"); \
	};                                                   \
	D.gc_collected = world.time;                         \
}
#define DISPOSE_LIST(L) for(var/datum/DISP_THING in L) { DISPOSE(DISP_THING); }; L.Cut(); L = null;

#define DISPOSE_NULL(D) DISPOSE(D); D = null;
