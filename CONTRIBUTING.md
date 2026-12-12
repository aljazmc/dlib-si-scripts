# Contributing to dlib-si-scripts

Hello, and thank you for being here! Whether a download fails or your favourite
periodical is missing, your help is welcome.

| You want to… | Do this |
| --- | --- |
| Report a bug | Look through the [issues](https://github.com/aljazmc/dlib-si-scripts/issues) first. If it is new, open one with the command you ran, the whole output, what you expected, and your operating system. **Never attach `cookies.txt`.** |
| Suggest an idea | Open an issue before you write the code. Tell us the problem it solves, and we will find the best way together. |
| Add a periodical | See [Adding a periodical](#adding-a-periodical). |
| Improve the docs | Send a pull request right away. Typos count too. |

New to pull requests? You are welcome here. Open yours even if you are unsure
about something, and say what it is: we will sort it out together.

## Making a change

1. Fork the repository and create a branch from `main`, named after the change,
   such as `feat/slovenski-cebelar`.
2. Make **one change**. Two fixes are two pull requests.
3. Try it:

   ```sh
   ./Analiza.sh      # or the script you changed
   shellcheck *.sh
   ```

   A small periodical such as *Analiza* is enough, to go easy on the library.

   No ShellCheck? [Install
   it](https://github.com/koalaman/shellcheck#installing), or paste the script
   into [shellcheck.net](https://www.shellcheck.net/).

4. Commit it as described in [Commits](#commits).
5. Open a pull request against `main`. Say what you changed, why, and how you
   tried it.

## Coding standards

We are easy-going about questions and strict about code. These rules hold for
every change, whoever makes it:

- **ShellCheck reports nothing.** Fix what it finds; don't silence it. If it is
  wrong, disable that one check on that one line, with a comment that says why.
- **Quote every expansion**, `"$file"`, and declare the variables of a function
  `local`.
- **Fail loudly.** Say on stderr what went wrong and what to do about it, and
  exit with 1.
- **Indent with two spaces**, never with tabs.
- **Every script stands on its own.** It needs no other file of this repository.
  Only its header and the `download` call at its end are its own; the functions
  are the same in all 156 scripts. **If you change a function, change it in
  every script.**
- **Bash, GNU tools and `wget` only.** No new dependencies.
- **Be kind to the library.** Never download in parallel, and never fetch again
  what is already there.
- **Cookies stay private.** Nothing prints, copies or commits them.
- **Comments say why**, not what. The code already says what.
- **The README stays true.** A change that makes it wrong also corrects it, in
  the same pull request.

This shows whether the functions are still the same everywhere. It has to print
one line:

```sh
for f in *.sh; do sed -n '/^download() {/,/^download "/p' "$f" | sed '$d' | md5sum; done | sort -u
```

## Adding a periodical

1. Find it on [dlib.si](https://www.dlib.si), so that the results list its
   issues and nothing else. Sort them by date, with 100 on a page.
2. Copy a script and name it after the periodical, in `CamelCase` and with plain
   letters: *Slovenski čebelar* is `SlovenskiCebelar.sh`.
3. Change the title in its header, and the call at its end:

   ```sh
   download "<folder>" "<address of the results>" <pages> <second format>
   ```

   | Argument | Value |
   | --- | --- |
   | folder | where the issues go, such as `"Slovenski Cebelar"` |
   | address | of the search results; with more than one page, it ends with `page=` |
   | pages | the number of pages of results; leave it out if there is one |
   | second format | `TEXT`, the default, or `SIBELIUS` for sheet music |

4. Run it, and compare the number of files with the number of results.
5. Add the title to the list in the README, and raise the counts there.

## Commits

Commit messages follow [Conventional
Commits](https://www.conventionalcommits.org/en/v1.0.0/), **without exception**.
The history is our changelog, so it has to read like one. A pull request with
other messages waits until they are rewritten.

```
<type>(<optional scope>): <what the commit does>
```

| Type | For | Example |
| --- | --- | --- |
| `feat` | a new periodical or ability | `feat: add SlovenskiCebelar.sh` |
| `fix` | something that was broken | `fix: exit with 1 when a download stops` |
| `docs` | only documentation | `docs: explain how to export the cookies` |
| `refactor` | code that does the same as before | `refactor: make every script self-contained` |
| `style` | formatting only | `style: indent the functions with two spaces` |
| `chore` | settings and housekeeping | `chore: make all scripts executable` |

1. **Pick the type by what changes for the user**, not by the size of the
   change. A new periodical is a `feat`, a wrong address a `fix`.
2. **Write an order, in lower case, without a full stop**: `add`, not `added` or
   `adds`.
3. **Be specific.** Someone who reads only this line should know what changed.
4. **Keep it to one line** of at most 72 characters. The reasons go into the
   pull request.
5. **One commit, one change.** If you need an "and", you probably need two
   commits.
6. **Name a scope only if it helps**: the script, as in `fix(NoviAkordi): …`.
7. **Mark a breaking change** with `!`, as in `feat!:`, and explain in the pull
   request what people have to do.

| Instead of | Write | Because |
| --- | --- | --- |
| `update Jutro` | `fix(Jutro): fetch the last page of results` | It has a type, and says what was wrong. |
| `feat: Added a script.` | `feat: add SlovenskiCebelar.sh` | An order, without a full stop, and it names the script. |
| `chore: fix download, cleanup` | `fix: remove empty files after a download` | A bug fix is a `fix`. The cleanup is a commit of its own. |

Got one wrong? `git commit --amend` rewords the last commit, and
`git rebase -i main` the earlier ones.

## Before you open the pull request

- [ ] The script ran to its end, and the number of files is right
- [ ] `shellcheck *.sh` reports nothing
- [ ] The functions are the same in every script
- [ ] The list and the counts in the README are up to date
- [ ] No `cookies.txt` and no downloads are committed
- [ ] Every commit is a Conventional Commit, on one line

Thank you for taking the time. It makes a difference!
