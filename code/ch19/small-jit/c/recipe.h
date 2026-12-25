/* A recipe is a list of steps that change one number. */
struct step { char op; int number; }; /* op is + - or *, number is not negative */
unsigned long interpret(const struct step *s, int steps, unsigned long x);
typedef unsigned long recipe(unsigned long x);
int translate(const struct step *s, int steps, unsigned char *code);
recipe *allow(unsigned char *code, int bytes);
unsigned char *room(void);
enum { ROOM = 1 << 16 };
