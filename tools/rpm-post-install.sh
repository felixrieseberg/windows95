# RPM %post scriptlet. electron-installer-redhat chmods chrome-sandbox to 4755
# in its staging directory, but the spec template copies files into %{buildroot}
# with `cp -r`, which drops the setuid bit. Put it back so the Chromium SUID
# sandbox works on distros that restrict unprivileged user namespaces (Fedora 43).
if [ -f /usr/lib/windows95/chrome-sandbox ]; then
  chmod 4755 /usr/lib/windows95/chrome-sandbox
fi
