Dock
====

Upload tool voor ziekenhuizen. 

## Development

    go test ./...

Some tests need the PostgreSQL test database from `docker-compose.yml` (`docker compose up -d`).

## Releasing

Requirements: Go, Docker, `make` and the GitHub CLI (`gh`). On Windows, run `make` from Git Bash.

1. Merge everything for the release into `master` and check out `master`, with a clean working tree.
2. Run `make release VERSION=v1.5` (use the new version number). This builds the service, the installer
   (`Dock_v1.5.exe`) and the handleiding (PDF), creates a GitHub prerelease and uploads both files.
3. Test the installer from the prerelease on a Windows server: a fresh installation, and an upgrade of the
   previous version.
4. On GitHub, add release notes and untick "Set as a pre-release" to make it the latest release.

To build without releasing: `make installer VERSION=v1.5` and `make -C doc handleiding.pdf VERSION=v1.5`.

The web interface files in `pkg/uploader/assets/resources` are embedded through the generated
`pkg/uploader/assets/assets.go`. After changing them, run `make generate` and commit the result.
