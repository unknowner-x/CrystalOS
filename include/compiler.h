#ifndef COMPILER_H
#define COMPILER_H
#if defined (__STDC_VERSION__) && __STDC_VERSION__ >= 202311L
#   define ATTR(...) [[gnu::__VA_ARGS__]]
#else
#   define _ATTR_(...) __attribute__((__VA_ARGS__))
#endif

#define _PACKED_ _ATTR_(packed)

#endif //COMPILER_H