#!/system/bin/sh
PENDING=/data/adb/dresos_microg_boot_pending
REASON=/data/adb/dresos_microg_disabled_reason
CACHE=/data/system/package_cache
PFD=/data/adb/post-fs-data.d
SURVIVOR="$PFD/dresos_microg_postremove.sh"

rm -f "$PENDING" "$REASON"
[ -d "$CACHE" ] && rm -rf "$CACHE"/* 2>/dev/null

[ -d "$PFD" ] || mkdir -p "$PFD"
cat > "$SURVIVOR" <<'EOF'
#!/system/bin/sh
CACHE=/data/system/package_cache
[ -d "$CACHE" ] && rm -rf "$CACHE"/* 2>/dev/null
rm -f "$0"
EOF
chmod 0700 "$SURVIVOR"
