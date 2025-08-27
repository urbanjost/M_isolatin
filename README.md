# M_isolatin

### A WIP (Work In Progress)

## converting ISOLATIN to Unicode codebytes


ISOLATIN encoding has supplemented ASCII-7bit for many years, using the remaining unused byte values
in basic ASCII from 128 to 255 to encode additional characters common to many other languages (primarily
European). To incorporate those files into the Unicode processing provided by the 
M_unicode and M_ucb4 modules requires some additional encoding. Extensions to provide this
translation were provided as part of the enhancements to the M_unicode module provided by Francois Jacq
while initially discussing Fortran Unicode processing in the 
[Fortran Discourse forum](https://fortran-lang.discourse.group/t/how-to-use-utf-8-in-gfortran/9949)

The improvements included procedures for handling ASCII encoding extensions
often used for internationalization that pre-date Unicode, such as the
Latin encodings. To simplify the M_unicode module the ISOLATIN-specific procedures where then used to

create the supplemental module **M_isolatin**.
