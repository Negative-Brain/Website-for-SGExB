#!/bin/bash

DOWNLOAD_DIR="release_assets"
OUTPUT="index.html"

# Start of the HTML
cat > "$OUTPUT" << EOF
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>SGExB Engine Downloads</title>
</head>
<body>
  <h1>SGExB Engine Downloads</h1>
  <ul>
EOF

# Add a list item for every file in the downloads directory
if [ -d "$DOWNLOAD_DIR" ]; then
  for file in "$DOWNLOAD_DIR"/*; do
    if [ -f "$file" ]; then
      filename=$(basename "$file")
      echo "    <li><a href=\"$DOWNLOAD_DIR/$filename\">$filename</a></li>" >> "$OUTPUT"
    fi
  done
else
  echo "    <li>No files found</li>" >> "$OUTPUT"
fi

# End of the HTML
cat >> "$OUTPUT" << EOF
  </ul>
</body>
</html>
EOF

echo "Generated $OUTPUT"
