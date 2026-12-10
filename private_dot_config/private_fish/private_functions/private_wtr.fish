function wtr --description 'Weather, here or in the given place: wtr Berlin'
    curl "https://wttr.in/$argv[1]"
end
