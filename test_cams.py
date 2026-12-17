import cv2, time, threading

CAMS = {"arm": 0, "panoramic": 2}
SECONDS = 10
results = {}

def run(name, idx):
    cap = cv2.VideoCapture(idx, cv2.CAP_DSHOW)
    cap.set(cv2.CAP_PROP_FOURCC, cv2.VideoWriter_fourcc(*"MJPG"))
    cap.set(cv2.CAP_PROP_FRAME_WIDTH, 640)
    cap.set(cv2.CAP_PROP_FRAME_HEIGHT, 480)
    cap.set(cv2.CAP_PROP_FPS, 30)
    if not cap.isOpened():
        results[name] = "FAILED to open"
        return
    for _ in range(10):  # warm-up frames
        cap.read()
    frames, start = 0, time.time()
    while time.time() - start < SECONDS:
        ok, _ = cap.read()
        if ok:
            frames += 1
    results[name] = f"{frames / SECONDS:.1f} fps"
    cap.release()

threads = [threading.Thread(target=run, args=(n, i)) for n, i in CAMS.items()]
for t in threads: t.start()
for t in threads: t.join()
for n, r in results.items():
    print(f"{n} (camera {CAMS[n]}): {r}")