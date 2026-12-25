struct step {
    char to, left, right; /* 'a' to 'z' */
    int to_version, left_version, right_version;
};
void number(struct step *s, int n);
