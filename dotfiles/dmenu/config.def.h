static int topbar = 1;                      /* -b  option; if 0, dmenu appears at bottom     */
static const char *fonts[] = {
	"Terminess Nerd Font Propo:size=16:style=Bold"
};
static const char *prompt      = NULL;      /* -p  option; prompt to the left of input field */
static const char *colors[SchemeLast][2] = {
	/*     fg         bg       */
	[SchemeNorm] = { "#666666", "#121518" },
	[SchemeSel] = { "#f5f5f5", "#778899" },
	[SchemeOut] = { "#000000", "#00ffff" },
};
static unsigned int lines      = 0;

static const char worddelimiters[] = " ";
