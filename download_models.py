#!/usr/bin/env python3
"""Download models from Hugging Face during Docker build"""
import os
import sys
from huggingface_hub import hf_hub_download

REPO_ID = 'alghzlee/sepsis-treatment-model'
LOCAL_DIR = 'app/data'
FILES = [
    'best_agent_ensemble.pt',
    'best_ae_mimic.pth', 
    'best_bc_mimic.pth',
    'phys_actionsb.npy',
    'agent_actionsb.npy',
    'phys_bQ.npy'
]

def main():
    os.makedirs(LOCAL_DIR, exist_ok=True)
    print(f'[Docker Build] Downloading models from {REPO_ID}...')
    
    for filename in FILES:
        try:
            print(f'  - Downloading {filename}...')
            path = hf_hub_download(
                repo_id=REPO_ID,
                filename=filename,
                local_dir=LOCAL_DIR,
                local_dir_use_symlinks=False
            )
            size_mb = os.path.getsize(path) / 1024 / 1024
            print(f'    ✓ {filename} ({size_mb:.1f} MB)')
        except Exception as e:
            print(f'    ✗ Failed: {e}')
            sys.exit(1)
    
    print('[Docker Build] All models downloaded successfully!')

if __name__ == '__main__':
    main()
