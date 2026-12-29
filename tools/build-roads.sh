#!/usr/bin/env bash
# คัดเฉพาะถนนสายหลักจากไฟล์ OpenStreetMap ทั้งประเทศ ให้เล็กพอที่หน้าเว็บโหลดเองได้
# ใช้: build-roads.sh <thailand-latest.osm.pbf> <โฟลเดอร์ผลลัพธ์> [จำนวนเส้นขั้นต่ำ]
set -euo pipefail
src=$1; out=$2; min=${3:-20000}; tmp=$(mktemp -d); mkdir -p "$out"
osmium tags-filter --no-progress "$src" w/highway=motorway,trunk,primary,secondary -o "$tmp/main.osm.pbf"
# ถนนรองใช้เฉพาะเส้นที่ระบุว่ามีตั้งแต่ 3 เลน (เกณฑ์เดียวกับที่หน้าเว็บใช้)
osmium tags-filter --no-progress "$src" w/highway=tertiary -o "$tmp/ter.osm.pbf"
osmium tags-filter --no-progress "$tmp/ter.osm.pbf" w/lanes=3,4,5,6,7,8,9,10,11,12 -o "$tmp/ter3.osm.pbf"
stamp=$(osmium fileinfo -g header.option.osmosis_replication_timestamp "$src" || true)
[ -n "$stamp" ] || stamp=$(date -u +%Y-%m-%dT%H:%M:%SZ)
osmium merge --no-progress "$tmp/main.osm.pbf" "$tmp/ter3.osm.pbf" -o "$tmp/all.osm.pbf"
osmium cat --no-progress "$tmp/all.osm.pbf" -f pbf,add_metadata=false --output-header="osmosis_replication_timestamp=$stamp" -o "$out/roads-th.osm.pbf" --overwrite
ways=$(osmium fileinfo -e -g data.count.ways "$out/roads-th.osm.pbf"); size=$(stat -c %s "$out/roads-th.osm.pbf")
echo "ways=$ways size=$size date=$stamp"
# ไฟล์ผิดปกติ: หยุด ไม่เผยแพร่ทับของเดิม
[ "$ways" -ge "$min" ] || { echo "ถนนน้อยผิดปกติ ไม่เผยแพร่"; exit 1; }
[ "$size" -lt 95000000 ] || { echo "ไฟล์ใหญ่เกินที่ GitHub รับ"; exit 1; }
printf '{"date":"%s","ways":%s,"size":%s}\n' "$stamp" "$ways" "$size" > "$out/roads-th.json"
cat > "$out/README.md" <<'TXT'
# ถนนสายหลักของประเทศไทย
สร้างอัตโนมัติโดย `.github/workflows/roads.yml` จาก [Geofabrik](https://download.geofabrik.de/asia/thailand.html) สำหรับหน้า Trade Area 7Delivery Analytic

ข้อมูล © [OpenStreetMap contributors](https://www.openstreetmap.org/copyright) ใช้ตามสัญญา [ODbL 1.0](https://opendatacommons.org/licenses/odbl/1-0/)
TXT
rm -rf "$tmp"
