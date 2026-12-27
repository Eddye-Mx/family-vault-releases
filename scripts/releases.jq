# Convierte la respuesta de GET /repos/{owner}/{repo}/releases al releases.json de la página.
# Las notas salen de la descripción del release: una por línea, sin títulos ni viñetas.
{
  releases: [
    .[]
    | select(.draft | not)
    | {
        version: (.tag_name | ltrimstr("v")),
        date: (.published_at | .[0:10]),
        prerelease: .prerelease,
        apk: ([.assets[] | select(.name | endswith(".apk")) | .browser_download_url] | first),
        notes: [
          (.body // "")
          | split("\n")[]
          | gsub("\r"; "")
          | select(test("^\\s*#") | not)
          | select(test("^\\s*\\*\\*Full Changelog\\*\\*") | not)
          | sub("^\\s*[-*+]\\s+"; "")
          | gsub("^\\s+|\\s+$"; "")
          | select(length > 0)
        ]
      }
  ]
  | sort_by(.date) | reverse
}
