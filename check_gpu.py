"""Checks that the graphics card really works with PyTorch and 4-bit models."""
import sys

import torch

print("PyTorch:", torch.__version__)
if not torch.cuda.is_available():
    sys.exit("PROBLEM: PyTorch can't see the GPU. Update your NVIDIA driver and run the setup again.")

free, total = torch.cuda.mem_get_info()
print("GPU:", torch.cuda.get_device_name(0))
print(f"Memory: {free / 1e9:.1f} GB free of {total / 1e9:.1f} GB")

# A real calculation. An unsupported card fails here even if it is detected.
x = torch.randn(256, 256, device="cuda", dtype=torch.float16)
print("GPU calculation: OK", tuple((x @ x).shape))

import bitsandbytes as bnb

layer = bnb.nn.Linear4bit(256, 256, bias=False, quant_type="nf4", compute_dtype=torch.float16).to("cuda")
print("4-bit model layer: OK", tuple(layer(x).shape))

if free / 1e9 >= 6.5:
    print("\nThe 7B model should fit.")
else:
    print("\nThe notebook will use the 3B model. Close games and browsers to free memory for the 7B model.")
