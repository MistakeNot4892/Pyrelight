#define STYLE_SMALLFONTS(X, S, C1) "<span style=\"margin: 'auto'; vertical-align: 'middle'; font-family: 'Small Fonts'; color: [C1]; font-size: [S]px\">[X]</span>"
#define STYLE_SMALLFONTS_OUTLINE(X, S, C1, C2) "<span style=\"margin: 'auto'; vertical-align: 'middle'; font-family: 'Small Fonts'; color: [C1]; -dm-text-outline: 1 [C2]; font-size: [S]px\">[X]</span>"

#define MESSAGE_VISIBLE 1
#define MESSAGE_AUDIBLE 2

#define STYLE_WARNING(X) ("<span style='warning'>" + (X) + "</span>")
#define STYLE_NOTICE(X)  ("<span style='notice'>"  + (X) + "</span>")
