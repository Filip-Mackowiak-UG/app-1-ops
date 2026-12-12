#!/bin/sh
set -e
gra=$(cat steam/gra.json)
appid=$(echo "$gra" | jq .appid)
nazwa=$(echo "$gra" | jq -r .nazwa)
dane=$(curl -fsS --max-time 20 "https://api.steampowered.com/ISteamNews/GetNewsForApp/v2/?appid=$appid&count=1&maxlength=300&feeds=steam_community_announcements")
news=$(echo "$dane" | jq '.appnews.newsitems[0]')
echo "$nazwa | $(echo "$news" | jq -r .title) | $(echo "$news" | jq -r .url)"
