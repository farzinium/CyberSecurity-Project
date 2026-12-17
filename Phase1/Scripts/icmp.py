
import argparse
import subprocess
import time
from datetime import datetime

parser = argparse.ArgumentParser(
	description="Bounded ICMP load test"
)

parser.add_argument(
	"--rate",
	type=float,
	default=5,
	help="Packets per second (max 20)"
)

parser.add_argument(
	"--duration",
	type=int,
	default=20,
	help="Test duration in seconds (max 60)"
)

parser.add_argument(
	"--target",
	default="192.168.1.199"
)

args = parser.parse_args()

if not 1 <= args.duration <= 60:
	raise ValueError("Duration must be between 1 and 60 seconds")

count = int(args.rate * args.duration)

print(f"Target: {args.target}")
print(f"Rate: {args.rate} packets/sec")
print(f"Duration: {args.duration} sec")
print(f"Total packets: {count}")

interval = 1 / args.rate

start = time.monotonic()
next_send = start
sent = 0

with open("icmp_results.csv", "w") as log:
	log.write("timestamp,packet_number,result\n")

	while sent < count:
		now = time.monotonic()

		if now < next_send:
			time.sleep(next_send - now)
			
		result = subprocess.run(
			["ping", "-c", "1", "-W", "1", args.target],
			stdout=subprocess.DEVNULL,
			stderr=subprocess.DEVNULL
		)

		status = "success" if result.returncode == 0 else "failed"

		sent += 1
		timestamp = datetime.now().isoformat()

		log.write(f"{timestamp},{sent},{status}\n")
		log.flush()

		next_send += interval

print(f"Finished. Sent: {sent}")
print("Results saved to icmp_results.csv")
