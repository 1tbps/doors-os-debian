# doors-release

Identificação do Doors OS base Debian: troca o `/usr/lib/os-release`, o `/etc/issue`
e o `/etc/issue.net`. Os originais do Debian (pacote `base-files`) ficam desviados para
`*.debian` pelo `dpkg-divert`, então as atualizações do Debian não trocam o nome de volta.

O `ID` continua `debian` para o Discover e os programas que olham a distribuição.
Traz também o repositório de atualizações do Doors (`/etc/apt/sources.list.d/doors.sources`)
e a chave dele (`/usr/share/keyrings/doors-archive-keyring.pgp`).

Os textos `@...@` são preenchidos pelo `scripts/empacotar-release.sh`
(com os valores de `config/doors.env`) antes de empacotar.
