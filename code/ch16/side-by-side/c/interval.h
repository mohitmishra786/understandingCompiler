struct range { double low, high; };
double middle(double *x, int n); /* the median, and x is sorted afterwards */
struct range interval(const double *x, int n);
