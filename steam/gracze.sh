#!/bin/sh
set -e
gra=$(cat steam/gra.json)
appid=$(echo "$gra" | jq .appid)
nazwa=$(echo "$gra" | jq -r .nazwa)
dane=$(curl -fsS --max-time 20 "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$appid")
echo "$nazwa | gracze teraz: $(echo "$dane" | jq .response.player_count)"
