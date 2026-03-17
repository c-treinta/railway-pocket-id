RAILWAY_PROJECT ?= templates-test

deploy:
	railway link -p $(RAILWAY_PROJECT)
	railway add --database postgres
	railway add --service pocket-id-app
	cd app && railway up --service pocket-id-app
	railway variable set --service pocket-id-app \
	  DB_PROVIDER=postgres \
	  'DATABASE_CONNECTION_STRING=${{Postgres.DATABASE_URL}}'

destroy:
	@echo "Delete services via Railway dashboard: pocket-id-app, Postgres"
	@echo "https://railway.app/project/$(RAILWAY_PROJECT)"

status:
	railway service status --all --json

logs:
	railway logs --service pocket-id-app --lines 100

.PHONY: deploy destroy status logs
