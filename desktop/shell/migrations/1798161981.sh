echo "The buttons on Bluetooth headphones control the player"

# The package starts BlueZ's mpris-proxy with the user's session services; it
# hands play/pause, next and previous on Bluetooth headphones to the running
# player. Those services are already up in a session that was updated, and a
# logout does not end them, so start it here once. One the owner masked stays
# off.
systemctl --user start mpris-proxy.service || true
