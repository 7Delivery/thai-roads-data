# ถนนสายหลักของประเทศไทย

ไฟล์ถนนสายหลักจาก OpenStreetMap อัปเดตอัตโนมัติทุกวันอาทิตย์ 02:17 น. repo นี้มีเฉพาะข้อมูลถนนสาธารณะ

- ไฟล์อยู่ที่สาขา [`road-data`](../../tree/road-data): `roads-th.osm.pbf` และ `roads-th.json` (วันที่ข้อมูล จำนวนเส้น ขนาด)
- ที่มา: [Geofabrik](https://download.geofabrik.de/asia/thailand.html) คัดด้วย `tools/build-roads.sh`
- สั่งอัปเดตทันที: แท็บ Actions → อัปเดตไฟล์ถนนทั้งประเทศ → Run workflow
- ต้องเปิด repo นี้เป็นสาธารณะ เพราะเว็บที่ใช้โหลดไฟล์จาก raw.githubusercontent.com โดยตรง

ข้อมูล © [OpenStreetMap contributors](https://www.openstreetmap.org/copyright) ใช้ตามสัญญา [ODbL 1.0](https://opendatacommons.org/licenses/odbl/1-0/)
