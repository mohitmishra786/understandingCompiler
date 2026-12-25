# Two loops or one

## Question

Two loops run over the same array. Does the compiler make one loop of them?

## Hint

Which values does the second loop load that the first one had in a register?

## Explanation

It would be allowed here, because `restrict` excludes any overlap. None of the
C compilers does it, not at `-O3` either. If you write one loop yourself, a
load disappears, because the value is still in a register.

The Rust version has two steps in its source and one loop in its result: an
iterator does nothing until somebody asks for an element, and then all steps
run for this one element.

## Answer

No. You have to do it, or use something that is made of single steps.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqlUu2OmzAQfJWVK1VAIAIitRXX%2B9UH6AMEhAiYyJLxIn%2Fk0OXy7l2TS49Euava8mfZtWfWsztHZrgxApVhxfbIRMeKLGayUXvX7DkrWMtiZtDp1icHFB3YJ6zHxhAu6CU2FiLNjdWitdDEcFvaxaWCm6%2BldvZyc4pBotqDCkt1PN%2FtUUMwFwU8QvpA4TsoCqtV%2BMbWbEVFx5MPEeQPf4PdLbCrmYngp1KVapaIis8S%2F03g%2F8iD458Evvt8f3CaVdDKWhxGIbl%2BWytr99mXnI5wtOd9s%2BTnBpJeYWI158mBtxa1eOaQGNs9ttlXdoov2NZbIt9k3%2B4TLLA%2BdUqjlIlEHM2Crbrw5VcW087Ypct6BR26neRdPUpnatpGgM4W8HlwFrb9Jq9imCidf3%2BPTHILtBUnrfGzWQvLdRCuh2YMXg4vcPAzXKfLwgoyKiyNgzHoEIQC6jcT1NSSSJ7FGLxyX60oQmqlr4Zfqk9bhfVA%2BiSvSjW6HThlmp4Dn4hRQcl%2BlAzuqKy1OQuNvFASN8uMXv3kU1WAMzTmK9EEoVfQlIvCSNHyoug1DrVunsjE2ppZA10i%2BEXsvfnGH1AEkweHH7hLZ1mapjfu8CuvTr8AoDhd8g%3D%3D)
