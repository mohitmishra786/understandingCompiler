struct room { int left, right, left_alone, right_alone; };
struct result { int count[2][2]; }; /* [left is alone][right is alone] */
typedef void step(struct room *);
struct result as_written(void), looked_first(void);
