import sys
import asyncio
import logging
sys.path.insert(0, '/app')

# Use our patched extractor (with no_sandbox=True)
from extractor import PotokenExtractor
from server import PotokenServer

logging.basicConfig(level=logging.INFO,
                    format='%(asctime)s [%(name)s] %(levelname)s %(message)s')

import argparse

def args_parse():
    parser = argparse.ArgumentParser()
    parser.add_argument('--port', '-p', type=int, default=8080)
    parser.add_argument('--bind-address', default='0.0.0.0')
    parser.add_argument('--update-interval', '-u', type=int, default=300)
    return parser.parse_args()

async def run(args):
    loop = asyncio.get_running_loop()
    extractor = PotokenExtractor(loop, update_interval=args.update_interval)
    await extractor.run_once()
    extractor_task = loop.create_task(extractor.run())
    server = PotokenServer(extractor, port=args.port, bind_address=args.bind_address)
    server_task = loop.create_task(asyncio.to_thread(server.run))
    await asyncio.gather(extractor_task, server_task)

if __name__ == '__main__':
    args = args_parse()
    asyncio.run(run(args))
