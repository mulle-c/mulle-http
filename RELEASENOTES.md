### 0.1.16






* Skip dependency resolution when `LINK_PHASE` is off, avoiding `"MULLE__FOO__LIBRARY` was not found" configure failures during parallel multi-phase crafts
* Clear `LIBRARY_COMPILE_TARGET` and `LIBRARY_LINK_TARGET` for header-only (INTERFACE) libraries, so callers can detect them and skip target personalization that would otherwise fail

### 0.1.15





* Skip dependency resolution when `LINK_PHASE` is off, avoiding `"MULLE__FOO__LIBRARY` was not found" configure failures during parallel multi-phase crafts
* Clear `LIBRARY_COMPILE_TARGET` and `LIBRARY_LINK_TARGET` for header-only (INTERFACE) libraries, so callers can detect them and skip target personalization that would otherwise fail

### 0.1.14





* README now documents installing mulle-http via the mulle-core library instead of as a standalone component
* removed Quickstart section and legacy standalone install instructions


* license terms now explicitly stated in each source file header
* API documentation restructured as asset/dox/api/toc/index.md

### 0.1.13

Various small improvements
