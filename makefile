.PHONY: README.md

README.md: guessinggame.sh
	@{ \
		printf '# Guessing Game — Devinez le nombre de fichiers\n\n'; \
		printf 'Exécution de **make** le %s.\n\n' "$$(date -u '+%d/%m/%Y à %H:%M:%S UTC')"; \
		printf 'Le script `guessinggame.sh` contient **%s lignes**.\n\n' "$$(wc -l < $<)"; \
		printf '## Comment jouer\n\n'; \
		printf 'Lancez le jeu dans un terminal avec la commande suivante.\n\n'; \
		printf '```bash\nbash guessinggame.sh\n```\n\n'; \
		printf 'Devinez le nombre de fichiers ordinaires du répertoire courant. Les fichiers cachés comptent. Les dossiers et les liens symboliques sont exclus.\n'; \
	} > $@
