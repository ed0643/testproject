$json = [Console]::In.ReadToEnd() | ConvertFrom-Json
$f = $json.tool_input.file_path
if ($f) {
    node "node_modules/prettier/bin/prettier.cjs" --write --ignore-unknown $f
}
