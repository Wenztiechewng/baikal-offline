"""Run with Python 3.11+ and the original v1.5 APK. Counts, not timing."""
import sqlite3
import sys
import zipfile

with zipfile.ZipFile(sys.argv[1]) as apk:
    db = sqlite3.connect(":memory:")
    db.deserialize(apk.read("assets/map.sqlite"))
db.execute("pragma temp_store=memory")
q = db.execute
sql="""SELECT g.kind FROM bounds b JOIN geom g ON g.id=b.id WHERE b.x1>=? AND b.x0<=? AND b.y1>=? AND b.y0<=? AND g.scale>=? ORDER BY CASE g.kind WHEN 3 THEN -4 WHEN 1 THEN -3 WHEN 2 THEN -2 WHEN 0 THEN -1 ELSE g.kind END LIMIT 85000"""
for m in (1,5,10,20,50,100,200):
    x,y=19028,32150
    w,h=1080*m,1920*m
    count = draws = 0
    for (kind,) in q(sql, (x-.7*w, x+.7*w, y-.7*h, y+.7*h, .72*m)):
        count += 1
        draws += 1 + (8 <= kind <= 11)
    print(f"{m} m/px: {count} features, {draws} base path draws per uncached frame")

# Compare direct projection with a translated cached image on a fixed layer.
for w, h in [(1080,1920), (719,1281)]:
    px, py = min(w//6,192), min(h//6,192)
    for m in (.75, 1, 20, 50, 1500):
        x, y = 19028, 32150
        misses = 0
        for frame in range(61):
            cx, cy = 19028 + 6*frame*m, 32150 - 3*frame*m
            dx, dy = (x-cx)/m, (cy-y)/m
            if frame == 0 or abs(dx)>px or abs(dy)>py:
                misses += 1
                x, y = cx, cy
                dx = dy = 0
            assert dx-px <= 0 <= dx+px and dy-py <= 0 <= dy+py
            for a,b in [(0,0),(19028,32150),(cx,cy)]:
                assert abs((w/2+px+(a-x)/m+dx-px)-(w/2+(a-cx)/m)) < 1e-6
                assert abs((h/2+py-(b-y)/m+dy-py)-(h/2-(b-cy)/m)) < 1e-6
        assert misses == (2 if w==1080 else 4)
print("Projection and coverage checks passed")
