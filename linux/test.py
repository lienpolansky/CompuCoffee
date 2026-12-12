#!/usr/bin/env python3
"""Runs the installed app against a stand-in desktop service.

Checks that it asks the desktop to stay awake, and that closing it ends the
request. Run as: xvfb-run dbus-run-session -- python3 linux/test.py
"""
import subprocess
import sys

from gi.repository import Gio, GLib

XML = """<node><interface name="org.freedesktop.ScreenSaver">
<method name="Inhibit"><arg type="s" direction="in"/><arg type="s" direction="in"/>
<arg type="u" direction="out"/></method></interface></node>"""
loop = GLib.MainLoop()
seen = []


def on_call(bus, sender, path, iface, method, args, invocation):
    seen.append(args.unpack()[0])
    Gio.bus_watch_name_on_connection(bus, sender, Gio.BusNameWatcherFlags.NONE,
                                     None, lambda *_: (seen.append("released"), loop.quit()))
    invocation.return_value(GLib.Variant("(u)", (1,)))
    GLib.timeout_add_seconds(3, close)


def close():
    assert app.poll() is None, "app exited early"
    subprocess.run(["import", "-window", "root", "linux-screenshot.png"], check=False)
    app.terminate()
    return False


bus = Gio.bus_get_sync(Gio.BusType.SESSION)
bus.register_object("/org/freedesktop/ScreenSaver",
                    Gio.DBusNodeInfo.new_for_xml(XML).interfaces[0], on_call, None, None)
Gio.bus_own_name_on_connection(bus, "org.freedesktop.ScreenSaver",
                               Gio.BusNameOwnerFlags.NONE, None, None)
app = subprocess.Popen(sys.argv[1:] or ["compucoffee"])
GLib.timeout_add_seconds(20, loop.quit)
loop.run()
assert seen == ["CompuCoffee", "released"], seen
assert app.wait(5) == 0, app.returncode
print("PASS")
