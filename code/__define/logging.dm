#define MSG_LOG_DEFAULT "chatoutput"
#define MSG_LOG_DEBUG   "output"

#define TO_OUTPUT(TARGET, MSG, PARAMS) (TARGET) << output((MSG), (PARAMS))