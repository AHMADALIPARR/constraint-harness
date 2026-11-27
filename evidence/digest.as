// Copyright (C) 2026 AHMADALIPARR
// SPDX-License-Identifier: LicenseRef-Sovereign-Leviathan-SL-AGPL3-001
// Full SHA-256 (FIPS 180-4) for artifact fingerprints.
// Produces the full 64-hex-char digest. The document raw_hash stays at
// 32 hex chars in mxml/parser.as for Python parity; this module is the
// full-fingerprint path used by the evidence ledger and artifact sealing.
// The message schedule lives in fixed linear memory (VM_SHA_W_PTR);
// nothing here allocates on the heap.

import { VM_SHA_W_PTR, VM_DIGEST_PTR, VM_DIGEST_HEX_PTR } from "../vm/schema";

const K256: Array<u32> = [
  0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
  0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
  0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
  0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
  0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
  0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
  0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
  0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2
];

const HEX_DIGITS: string = "0123456789abcdef";

// Compute the SHA-256 digest of msgLen bytes at msgPtr.
// Writes 32 raw digest bytes at outPtr.
export function sha256Digest(msgPtr: i32, msgLen: i32, outPtr: i32): void {
  let h0: u32 = 0x6a09e667;
  let h1: u32 = 0xbb67ae85;
  let h2: u32 = 0x3c6ef372;
  let h3: u32 = 0xa54ff53a;
  let h4: u32 = 0x510e527f;
  let h5: u32 = 0x9b05688c;
  let h6: u32 = 0x1f83d9ab;
  let h7: u32 = 0x5be0cd19;
  // Padded length: msgLen + 1 (0x80) + 8 (length) rounded up to 64.
  let totalLen: i32 = msgLen + 1 + 8;
  let paddedLen: i32 = ((totalLen + 63) / 64) * 64;
  let w: i32 = VM_SHA_W_PTR;
  let blockStart: i32 = 0;
  while (blockStart < paddedLen) {
    for (let t: i32 = 0; t < 16; t++) {
      let b: i32 = blockStart + t * 4;
      let v: u32 = 0;
      for (let k: i32 = 0; k < 4; k++) {
        let idx: i32 = b + k;
        let byte: u32 = 0;
        if (idx < msgLen) {
          byte = load<u8>(msgPtr + idx) as u32;
        } else if (idx == msgLen) {
          byte = 0x80;
        } else if (idx >= paddedLen - 8) {
          // Length in bits, big-endian, in the last 8 bytes.
          let bitLen: u64 = (msgLen as u64) * 8;
          let shift: i32 = (paddedLen - 1 - idx) * 8;
          byte = ((bitLen >> shift) & 0xff) as u32;
        } else {
          byte = 0;
        }
        v = (v << 8) | byte;
      }
      store<u32>(w + t * 4, v);
    }
    for (let t: i32 = 16; t < 64; t++) {
      let w15: u32 = load<u32>(w + (t - 15) * 4);
      let w2: u32 = load<u32>(w + (t - 2) * 4);
      let s0: u32 = rotr(w15, 7) ^ rotr(w15, 18) ^ (w15 >> 3);
      let s1: u32 = rotr(w2, 17) ^ rotr(w2, 19) ^ (w2 >> 10);
      store<u32>(w + t * 4, load<u32>(w + (t - 16) * 4) + s0 + load<u32>(w + (t - 7) * 4) + s1);
    }
    let a: u32 = h0; let b: u32 = h1; let c: u32 = h2; let d: u32 = h3;
    let e: u32 = h4; let f: u32 = h5; let g: u32 = h6; let hh: u32 = h7;
    for (let t: i32 = 0; t < 64; t++) {
      let S1: u32 = rotr(e, 6) ^ rotr(e, 11) ^ rotr(e, 25);
      let ch: u32 = (e & f) ^ ((~e) & g);
      let temp1: u32 = hh + S1 + ch + K256[t] + load<u32>(w + t * 4);
      let S0: u32 = rotr(a, 2) ^ rotr(a, 13) ^ rotr(a, 22);
      let maj: u32 = (a & b) ^ (a & c) ^ (b & c);
      let temp2: u32 = S0 + maj;
      hh = g; g = f; f = e; e = d + temp1;
      d = c; c = b; b = a; a = temp1 + temp2;
    }
    h0 += a; h1 += b; h2 += c; h3 += d;
    h4 += e; h5 += f; h6 += g; h7 += hh;
    blockStart += 64;
  }
  // Write the 32 raw digest bytes, big-endian (SHA-256 digest order).
  storeU32BE(outPtr + 0, h0);
  storeU32BE(outPtr + 4, h1);
  storeU32BE(outPtr + 8, h2);
  storeU32BE(outPtr + 12, h3);
  storeU32BE(outPtr + 16, h4);
  storeU32BE(outPtr + 20, h5);
  storeU32BE(outPtr + 24, h6);
  storeU32BE(outPtr + 28, h7);
}

function storeU32BE(ptr: i32, v: u32): void {
  store<u8>(ptr + 0, ((v >> 24) & 0xff) as u8);
  store<u8>(ptr + 1, ((v >> 16) & 0xff) as u8);
  store<u8>(ptr + 2, ((v >> 8) & 0xff) as u8);
  store<u8>(ptr + 3, (v & 0xff) as u8);
}

// Hex-encode 32 digest bytes at digestPtr into 64 lowercase hex chars
// at hexOutPtr.
export function digestToHex64(digestPtr: i32, hexOutPtr: i32): void {
  for (let i: i32 = 0; i < 32; i++) {
    let b: u32 = load<u8>(digestPtr + i) as u32;
    store<u8>(hexOutPtr + i * 2, HEX_DIGITS.charCodeAt((b >> 4) as i32) as u8);
    store<u8>(hexOutPtr + i * 2 + 1, HEX_DIGITS.charCodeAt((b & 0xf) as i32) as u8);
  }
}

// Hex-encode the first 16 digest bytes at digestPtr into 32 lowercase
// hex chars at hexOutPtr (the ledger entry-hash form).
export function digestToHex32(digestPtr: i32, hexOutPtr: i32): void {
  for (let i: i32 = 0; i < 16; i++) {
    let b: u32 = load<u8>(digestPtr + i) as u32;
    store<u8>(hexOutPtr + i * 2, HEX_DIGITS.charCodeAt((b >> 4) as i32) as u8);
    store<u8>(hexOutPtr + i * 2 + 1, HEX_DIGITS.charCodeAt((b & 0xf) as i32) as u8);
  }
}

// Full fingerprint: SHA-256 of msgLen bytes at msgPtr, written as 64
// lowercase hex chars at hexOutPtr.
export function sha256Hex64(msgPtr: i32, msgLen: i32, hexOutPtr: i32): void {
  // Digest into the fixed scratch, then hex-encode.
  sha256Digest(msgPtr, msgLen, VM_DIGEST_PTR);
  digestToHex64(VM_DIGEST_PTR, hexOutPtr);
}

// Convenience: full fingerprint of a message, written to the fixed
// 64-byte buffer. Returns the buffer pointer (VM_DIGEST_HEX_PTR).
export function sha256Hex64Into(msgPtr: i32, msgLen: i32): i32 {
  sha256Hex64(msgPtr, msgLen, VM_DIGEST_HEX_PTR);
  return VM_DIGEST_HEX_PTR;
}
