# gruvbox-resume

One A4 page in LaTeX, in the colours of [gruvbox](https://github.com/morhetz/gruvbox). People find it
easy to read, and so do the machines that read it first. Every kind of job gets its own branch, and
one command keeps them all up to date.

![Two of the 50 looks](example.png)

The example belongs to Sindbad the Sailor, who has been between voyages since 809. His page as PDF:
[printable], [light paper], [light soft aqua] and [dark soft aqua].

## Make it yours

    git clone https://github.com/hsamn/gruvbox-resume resume
    cd resume
    git remote remove origin

Write your life into `resume.tex`, your name into the `Makefile`, and run `make`. Should your life
need more than one page, it says so.

Keep your copy in a private repository: it holds your phone number, and git never forgets.

`resume.tex` is what it says, `resume.cls` is how it looks and `tags.tex` is what a screen reader
hears. `fonts/` and `gruvbox.tex` come from their makers through `./update`. For US Letter, write
`letterpaper` instead of `a4paper` in `resume.cls`.

## Make the PDF

    make                                 your favourites, a line in the Makefile
    make printable                       black on white, for job portals
    make dark-soft-orange                one colour profile
    make light-hard-red dark-soft-aqua   several
    make {light,dark}-hard-{blue,aqua}   several, shorter, in bash, zsh, ksh, csh and fish
    make all                             every profile
    make text                            what a machine reads

A profile is `mode-contrast-colour`:

    light-paper light-hard light-medium light-soft dark-hard dark-medium dark-soft
    red green yellow blue purple aqua orange

Which one for whom:

    printable           job portals, printers, e-readers, weak eyes: pure black on white
    light-paper-blue    people: a white page, and a blue that colour-blind eyes see well
    light-soft-red      glaring screens, dyslexia: a cream page
    dark-hard-yellow    developers: dark, with the clearest colour of all
    dark-soft-yellow    light-sensitive eyes, late evenings

Colour is never the only sign of anything, so all of them work for colour-blind readers. With
astigmatism, light pages are easier to read than dark ones. Yellow is pale on light pages, and red
on dark ones.

The files land in `pdf/<branch>/<profile>/`. After an edit, read `make text` once: a date that moved
away from its entry means that the lines below are too short.

## Install

    macOS           brew install tectonic poppler
    Void            xbps-install -S git make curl unzip tectonic poppler-utils
    Arch, Manjaro   pacman -S git make curl unzip tectonic poppler
    Fedora          dnf install git make curl unzip poppler-utils, and Tectonic by hand

By hand, [Tectonic](https://tectonic-typesetting.github.io) is a single file from its releases page.
The BSDs have no package for it yet: `cargo install tectonic` builds it. GNU and BSD `make` both
work, and so does any `sh`. Poppler is only for `make text`, curl and unzip only for `./update`.

The first build downloads about 20 MB of LaTeX and says so, later ones work offline.

## Variants

Every variant is a branch, and its name tells which branch it is based on:

    main
    ├── envoy
    └── merchant
        └── merchant.gems

Change a variant: switch to its branch, edit, commit.

New variant of `merchant`: `git switch -c merchant.spices merchant`, edit, commit.

Changed a branch that others are based on? `./sync` rebases them all, parents first, as if the
change had been there from the beginning. There are no merges, only straight lines of commits.
At a conflict, solve it as git says and run it again.

Push with `git push --all --force-with-lease --force-if-includes`. On the next computer, `./sync`
takes it over, new variants too. A refused push means that another computer was faster: `./sync`,
then push again. After a clone, `./sync` brings the variants, because a clone has only `main`.

## Fonts and colours

`./update` asks the makers for new releases of the fonts and new colours of gruvbox, and brings what
is new. Run it on `main`, look at the PDFs, commit, and `./sync` carries it to the variants. Should
gruvbox ever get one more colour, add its name to `COLOURS` in the Makefile.

## Credits

Simplicity after [Jake's Resume](https://github.com/jakegut/resume). Fonts: Inter, Source Serif 4
and JetBrains Mono, each under the SIL Open Font License (see `fonts/`). Everything else is under the
MIT License.

[printable]: https://github.com/hsamn/gruvbox-resume/releases/latest/download/Sindbad-the-Sailor-printable.pdf
[light paper]: https://github.com/hsamn/gruvbox-resume/releases/latest/download/Sindbad-the-Sailor-light-paper-blue.pdf
[light soft aqua]: https://github.com/hsamn/gruvbox-resume/releases/latest/download/Sindbad-the-Sailor-light-soft-aqua.pdf
[dark soft aqua]: https://github.com/hsamn/gruvbox-resume/releases/latest/download/Sindbad-the-Sailor-dark-soft-aqua.pdf
