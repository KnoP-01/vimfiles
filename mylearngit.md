* `diff`:   git diffdir  HEAD <Hash> 
            git diffdir <Hash1> <Hash2>
            git diffdir <Hash> <Hash>~1

* `blame`:  git blame -L<StartZeile>,<EndZeile> -- <datei>
            git blame -- <datei>

* `log`:    git log --all --decorate --oneline --graph
            git logi --grep='<Suchbegriff>'
              logi ist ein Alias fuer git log --regexp-ignore-case
            git log -L 15,+1:'path/to/your/file.txt'
            git lg

Dateinamen in Log per --stat/--name-status:

Die Dateiliste direkt im Log:
  git log --oneline --stat

Nur Namen plus Status-Buchstabe, kompakter:
  git log --oneline --name-status

Für einen einzelnen Commit:
  git show --stat \<HEAD|Hash>

Die Umkehrfrage — welche Commits haben Datei X angefasst:
  git log --oneline -- pfad/zur/datei



- Anpassen von Commit Messages:
  git commit --amend
    Nur letzter Commit
  git rebase --interactive HEAD~x
  

Nur einzelne Zeilen aus Arbeitsverzeichnis stagen (Patch):
  git add -p \<Datei>

- Vergleich Remote mit Local Repo:

    git rev-parse main && git ls-remote origin refs/heads/main

  Sind beide Hashes gleich, ist alles aktuell.
  Sind sie verschieden, prüfst du, ob der Remote-Hash lokal schon bekannt ist:

    git merge-base --is-ancestor <remote-hash> main && echo "local gleich oder weiter"

  Fall	                                                Exit-Code	Ausgabe
  Hash ist Vorfahr von main (gleich oder lokal weiter)	0	        das echo
  Hash existiert lokal, ist aber kein Vorfahr	        1	        nichts
  Hash existiert lokal nicht	                        128	        fatal: Not a valid ...



- Anpassen von Tags:

    GIT_COMMITTER_DATE="2026-10-02 02:04:30 +0200" git tag -f -a V1.1.0-graeff 'V1.1.0-graeff^{}'
    git push --force origin refs/tags/V1.1.0-graeff

  
------------------------------------------------------------------------------
# RegEx
  
------------------------------------------------------------------------------
# To Practice On
  
------------------------------------------------------------------------------
# New Discoveries
## Uncategorized
  
------------------------------------------------------------------------------
<!-- 
vim:sw=2 sts=2 et textwidth=80 
-->
