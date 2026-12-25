extern "C" long refuse(const char *text);

// ANCHOR: digits
extern "C" long number_cpp(const char *text)
{
    long value = 0;
    for (; *text; text++) {
        if (*text < '0' || *text > '9') [[unlikely]]
            return refuse(text);
        value = value * 10 + (*text - '0');
    }
    return value;
}
// ANCHOR_END: digits
