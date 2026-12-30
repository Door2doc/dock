COMMIT =	$(shell git rev-list -1 HEAD | head -c 8)
NOW = 		$(shell date +"%Y-%m-%d %H:%M:%S")
CLEAN =		$(shell git status -s)
SOURCES = 	$(shell find . -name '*.go')
ESC = 		$(shell go env GOPATH)/bin/esc

.PHONY:	release
release:
ifneq "$(CLEAN)" ""
	$(error There are uncommitted changes: "$(CLEAN)")
endif
ifeq "$(VERSION)" ""
	$(error There is no version specified)
endif
	git push origin master
	$(MAKE) clean
	$(MAKE) Dock_$(VERSION).exe
	$(MAKE) -C doc handleiding.pdf
	cp doc/handleiding.pdf doc/Handleiding_Dock.pdf
	gh release create $(VERSION) --prerelease --title "$(VERSION)" --notes ""
	gh release upload $(VERSION) "Dock_$(VERSION).exe#Windows installer" doc/Handleiding_Dock.pdf

installer: Dock_$(VERSION).exe

Dock_$(VERSION).exe: d2d-upload_windows_amd64.exe installer.nsi
	sync
	-MSYS_NO_PATHCONV=1 docker run --rm -w /app -v "$(CURDIR)":/app hp41/nsis:3.01-1 -DVERSION=$(VERSION) installer.nsi
	MSYS_NO_PATHCONV=1 docker run --rm -w /app -v "$(CURDIR)":/app hp41/nsis:3.01-1 -DVERSION=$(VERSION) installer.nsi
	mv _installer.exe $@


d2d-upload_windows_amd64.exe:	$(SOURCES)
	GOOS=windows GOARCH=amd64 go build -o $@ -ldflags '-X "main.GitCommit=$(COMMIT)" -X "main.Version=$(VERSION)" -X "main.Built=$(NOW)"' ./cmd/d2d-upload

.PHONY:	clean
clean:
	rm -f *.exe

.PHONY:	test
test:
	go test ./...


$(ESC):
	go install github.com/mjibson/esc@latest



# Regenerates the embedded web assets. Only needed after changing pkg/uploader/assets/resources;
# the result is committed. Run it on a checkout with LF line endings.
.PHONY:	generate
generate:	$(ESC)
	$(ESC) -o pkg/uploader/assets/assets.go -pkg assets -prefix pkg/uploader/assets/resources pkg/uploader/assets/resources
