# Bisqwitt Git

Private Gitea on Railway. Mount /data persistently, route HTTPS to port 3000 and provide the following variables plus unique random INITIAL_PASSWORD, MIRROR_PASSWORD, GITEA__security__SECRET_KEY, GITEA__security__INTERNAL_TOKEN and GITEA__oauth2__JWT_SECRET.

```
PORT=3000
GITEA__DEFAULT__APP_NAME=Bisqwitt Git
GITEA__server__ROOT_URL=https://git.bisqwitt.dev/
GITEA__server__DOMAIN=git.bisqwitt.dev
GITEA__server__DISABLE_SSH=true
GITEA__security__INSTALL_LOCK=true
GITEA__service__DISABLE_REGISTRATION=true
GITEA__service__REQUIRE_SIGNIN_VIEW=true
GITEA__repository__DEFAULT_PRIVATE=private
GITEA__actions__ENABLED=false
GITEA__database__DB_TYPE=sqlite3
```

Sign in as bisqwitt and replace the initial password. The non-admin buglab account owns exercise copies. Push fixes to the original Buglab remote for verification. Back up /data before upgrades.