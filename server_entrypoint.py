import sys
import asyncio
import logging
from pathlib import Path
sys.path.insert(0, '/app')

from potoken_generator.extractor import PotokenExtractor
from potoken_generator.server import PotokenServer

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
    # Explicitly specify /usr/bin/chromium as the browser path
    chromium_path = Path('/usr/bin/chromium')
    if not chromium_path.exists():
        chromium_path = Path('/usr/bin/chromium-browser')
        
    logging.info(f"Using Chromium path: {chromium_path}")
    
    extractor = PotokenExtractor(loop, update_interval=args.update_interval, browser_path=chromium_path)
    await extractor.run_once()
    extractor_task = loop.create_task(extractor.run())
    server = PotokenServer(extractor, port=args.port, bind_address=args.bind_address)
    server_task = loop.create_task(asyncio.to_thread(server.run))
    await asyncio.gather(extractor_task, server_task)

if __name__ == '__main__':
    args = args_parse()
    asyncio.run(run(args))
