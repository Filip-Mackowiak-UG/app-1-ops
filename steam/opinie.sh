#!/bin/sh
set -e
gra=$(cat steam/gra.json)
appid=$(echo "$gra" | jq .appid)
nazwa=$(echo "$gra" | jq -r .nazwa)
parametry=$(jq -nc --argjson appid "$appid" '{appid: $appid, languages: ["all"], num_per_page: 1, purchase_type: 1}')
dane=$(curl -fsS --max-time 20 -G "https://api.steampowered.com/IUserReviewsService/GetAppReviews/v1/" --data-urlencode "input_json=$parametry")
echo "$nazwa | ocena: $(echo "$dane" | jq -r .response.query_summary.review_score_desc) | recenzji: $(echo "$dane" | jq .response.query_summary.total_reviews)"
