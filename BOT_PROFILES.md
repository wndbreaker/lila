# Computer opponent profiles

Set each computer opponent’s name and picture in your server’s `conf/application.conf`:

```hocon
round.computerProfiles {
  level1 {
    name = "Beginner Bot"
    avatar = "/assets/images/bots/beginner.png"
  }
}
```

Use `level1` through `level8`. Each field is optional; omit the name to keep the translated Stockfish label, and omit the picture to keep the normal status icon. Names replace the entire label. Put your image at `public/images/bots/beginner.png` for the example above, rebuild assets, and restart lila. Pictures must be paths on your site, not external URLs.

The backend includes `aiName` and `aiAvatar` in round player JSON. The website game page displays them for players and spectators; accessible game descriptions use the custom name too. Engine levels and game rules remain unchanged. Existing API clients can ignore the added fields. Mobile clients need their own display update to use these fields. PGN exports, game lists, and analysis pages retain their existing labels.

AI disclosure: these changes were generated with OpenAI Codex using the request to customize computer opponent names and pictures in wndbreaker/lila. Human review and manual testing are still required by AI_POLICY.md before contributing upstream.
