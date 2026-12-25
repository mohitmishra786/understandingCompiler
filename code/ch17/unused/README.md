# Code that nobody needs

## Question

A file has five functions, and the program needs one. Can the linker drop the rest?

## Hint

The linker cannot cut a section apart. It can only take or leave it.

## Explanation

Relocations tell which section needs which other one. Start with the first function of the
program, mark everything that can be reached, and leave the rest out. `mark` does this. It
works only if each function has a section of its own: `-ffunction-sections -fdata-sections` for
the compiler and `--gc-sections` for the linker.

## Answer

Yes, if the compiler gives each function its own section.

<!-- explorer -->
[Open this example in Compiler Explorer](https://godbolt.org/clientstate/eNqtUsFuwjAM%2FRUru0BXYHDYJEr3CzvsSJEa0rREpA6KUyRU8e9zCGN8wFwpcZ5f814sj4I0kXFIYr0dhWnEepkLK7EbZKfFWiiRC3KDV%2FHwYlDZodGwodDsnbPzw2eFFPygAliDRxjBYIDWuz6H4Aq4FrDIQILX1ikZWIgJQFrd0joSa0DZa2ISXfq9s5FQB1dDtqjw7EwDvfTHiWKPAZ61srjmN8GYUUp5i84gQ60b3UyLCitkD993TQJDkGo5SGyAXET0WftLOBjsIBxkABPYc6s98TPm%2F2SlwrFC4DAtTBK2pd00YTG8DoPHIgEPApTAUvoOt87DJN5uGH8reNskTU5fX58uiyKxsDW7eewzlCXQUz3G7TnJ%2B9337x%2FB5fDXwWuFPAfK9SdjuSePWRGqW76vuOROIQ2RmH2tYMbjUarlh7ju%2BPsBKr3HfQ%3D%3D)
