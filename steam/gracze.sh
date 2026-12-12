#!/bin/sh
set -e
appid=570
dane=$(curl -fsS --max-time 20 "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$appid")
echo "Steam $appid | gracze teraz: $(echo "$dane" | jq .response.player_count)"
