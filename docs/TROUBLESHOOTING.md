# Local troubleshooting

Run commands from the directory containing docker-compose.yml.

- Check services: `docker compose ps`
- Inspect logs: `docker compose logs app db`
- Open http://localhost:8080 after both services start.
- If Compose cannot find its configuration, navigate to the correct project directory.
- PostgreSQL error 28P01 indicates failed authentication. Existing database volumes retain their original password even if .env changes. Start db, run `docker compose exec db psql -U greenleaf -d postgres`, then use `\password greenleaf` to set the password matching POSTGRES_PASSWORD in .env, if local authentication permits. Exit with `\q` and run `docker compose up -d --force-recreate`.
- Changing ADMIN_PASSWORD does not reset an existing administrator account.
- Stop services with `docker compose down`. Do not add -v unless you intend to delete persisted database and upload data.
- Never publish .env or real credentials.
