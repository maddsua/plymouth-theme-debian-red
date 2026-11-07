BUILD_DIR=.build
PACKAGE_VERSION=0.0.0
PACKAGE_DIR=$(BUILD_DIR)/plymouth-theme-debian-red-$(PACKAGE_VERSION)-all
PACKAGE_CONTROL_DIR=$(PACKAGE_DIR)/DEBIAN
PACKAGE_CONTROL=$(PACKAGE_CONTROL_DIR)/control
PACKAGE_THEMES_DIR=$(PACKAGE_DIR)/usr/share/plymouth/themes
PACKAGE_THEME_DIR=$(PACKAGE_THEMES_DIR)/debian-red
PACKAGE_ARCHIVE=$(PACKAGE_DIR).deb

.PHONY: all all-before all-after action-custom
all: all-before build all-after

clean: action-custom
	rm -fr $(BUILD_DIR)

$(PACKAGE_CONTROL): control
	mkdir -p $(PACKAGE_CONTROL_DIR)
	cp control $(PACKAGE_CONTROL)
	echo "Version: $(PACKAGE_VERSION)" >> $(PACKAGE_CONTROL)

build: $(PACKAGE_ARCHIVE)

install: $(PACKAGE_ARCHIVE)
	sudo apt install ./$(PACKAGE_ARCHIVE)

$(PACKAGE_ARCHIVE): $(PACKAGE_CONTROL)
	mkdir -p $(PACKAGE_THEMES_DIR)
	cp -rT theme $(PACKAGE_THEME_DIR)
	cp previews/main.png $(PACKAGE_THEME_DIR)/preview.png
	dpkg-deb --root-owner-group -v --build $(PACKAGE_DIR)
