This is an Attractive Resume Template built with Typst, an open source LaTeX alternative written in Rust that compiles to PDF.

![Sagar Resume April 2026](assets/images/sagar-resume.png)

Latest resume (Sagar, April 2026): [assets/pdf/sagar_resume_april_2026.pdf](assets/pdf/sagar_resume_april_2026.pdf)

To compile your own PDF, make sure Typst is installed. The provided `flake.nix` and optional `.envrc` help set up a shell with Typst available. The template uses the Mulish Google Font bundled in `assets/fonts`.

Build locally with the bundled fonts:

```
./build.sh
```

Or run Typst directly:

```
typst --font-path ./assets/fonts compile resume.typ resume.pdf
```
