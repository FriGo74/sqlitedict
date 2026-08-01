test-all:
	@ echo '- removing old data'
	@ rm -f -R tests/db/
	@ echo '- creating new tests/db/ (required for tests)'
	@ mkdir -p tests/db
	@ pytest tests --verbosity=1

test-all-with-coverage:
	@ echo '- removing old data'
	@ rm -f -R tests/db/
	@ echo '- creating new tests/db/ (required for tests)'
	@ mkdir -p tests/db
	@ pytest tests --cov=sqlitedict --cov-report=term-missing
