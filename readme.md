Showcasing long form writing with Markdown and LaTeX
---
This repo showcases an approach to writing long form while conforming to the
principle, [separation of content and presentation](
https://en.wikipedia.org/wiki/Separation_of_content_and_presentation)
(think HTML vs. CSS). You can think of this much like a modern approach to
writing in [WordStar](https://en.wikipedia.org/wiki/WordStar) — You know, that
DOS word processor [George R.R. Martin](
https://en.wikipedia.org/wiki/George_R._R._Martin) uses.

The example here is creating a manuscript for a [novel](./novel.md), using the
latex package, [sffms](https://ctan.org/pkg/sffms). I could see this approach
being used for other forms of writing, one example being screenplays, using
tools like [fountain](https://fountain.io) or [screenplay](
https://ctan.org/pkg/screenplay).

Here's some instructions to get setup and going. I was using Debian running
inside [WSL](https://learn.microsoft.com/en-us/windows/wsl/install) as my
operating system. Tooling should be the same for any OS, however, setup can
differ based on package manager.

``` bash
# Install an editor
# 1. Vim
# 2. Joe's Own Editor — includes the joe and jstar (like wordstar) programs
# 3. GNU nano
# 4. Emacs
apt install vim joe nano emacs

# Install Pandoc
apt install pandoc

# Install TexLive
apt install texlive-full

# Configure TexLive
tlmgr init-usertree
tlmgr update --all

# Configure Build Script (if Linux or Mac)
chmod +x build.sh

# Edit novel.md with an editor (choose one)
vim novel.md
joe novel.md
jstar novel.md
jmacs novel.md
nano novel.md
emacs novel.md

# Run Build
./build.sh
# or
./build.bat

# Check Output
ls output
# or
dir output
```

FWIW, I was having some issues with rendering certain file types. In this
example, PDF renders perfectly, while RTF looks acceptable (RTF bypasses the
sffms styling). DOCX and ODT were causing LibreOffice Writer to crash. All that
to say, I imagine PDF and RTF to work well for most people. If you're using a
similar workflow, definitely let us know what you're doing differently,
especially if you're having better luck with getting file types other than PDF
to render accurately.
