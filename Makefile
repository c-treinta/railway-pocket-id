RAILWAY_PROJECT ?= templates-test
ENCRYPTION_KEY ?= $(shell openssl rand -hex 16)

deploy:
	railway link -p $(RAILWAY_PROJECT)
	railway add --database postgres
	railway add --service pocket-id-app
	railway up app --path-as-root --service pocket-id-app
	railway variable set --service pocket-id-app \
	  DB_PROVIDER=postgres \
	  ENCRYPTION_KEY=$(ENCRYPTION_KEY) \
	  'DATABASE_CONNECTION_STRING=$${{Postgres.DATABASE_URL}}'

destroy:
	@echo "Delete services via Railway dashboard: pocket-id-app, Postgres"
	@echo "https://railway.com/project/$(RAILWAY_PROJECT)"

status:
	railway service status --all --json

logs:
	railway logs --service pocket-id-app --lines 100

.PHONY: deploy destroy status logs
