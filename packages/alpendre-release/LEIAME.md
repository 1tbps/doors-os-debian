# alpendre-release

Identificação do Alpendre OS base Debian: troca o `/usr/lib/os-release`, o `/etc/issue`
e o `/etc/issue.net`. Os originais do Debian (pacote `base-files`) ficam desviados para
`*.debian` pelo `dpkg-divert`, então as atualizações do Debian não trocam o nome de volta.

O `ID` continua `debian` para o Discover e os programas que olham a distribuição.
Traz também o repositório de atualizações do Alpendre (`/etc/apt/sources.list.d/alpendre.sources`)
e a chave dele (`/usr/share/keyrings/alpendre-archive-keyring.pgp`).

Traz ainda o repositório oficial do GitHub CLI (`/etc/apt/sources.list.d/github-cli.sources`) e a
chave dele (`/usr/share/keyrings/githubcli-archive-keyring.gpg`), para o `apt install gh` funcionar:
o `gh` não está no Debian testing e, no Ubuntu, está numa versão antiga. Se a máquina já tinha o
`github-cli.list` posto à mão, o `postinst` desliga as linhas dele (o mesmo repositório com outra
chave faz o `apt update` dar erro).

Os textos `@...@` são preenchidos pelo `scripts/empacotar-release.sh`
(com os valores de `config/alpendre.env`) antes de empacotar.
