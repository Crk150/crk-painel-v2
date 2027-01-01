--// SENHA (hash SHA-256 com sal; a senha não fica em texto puro)
local PASSWORD_SALT = "crk-painel-v2|"
local PASSWORD_HASH = "4d5391d1592550304eda3e78c22752442319903f2d3c9ef170397b4a03adfadc"
local MAX_LOGIN_ATTEMPTS = 5
local LOGIN_LOCK_SECONDS = 30
local loginAttempts = 0
local lockedUntil = 0

--// SHA-256 em Lua puro (usa bit32, disponível no Luau)
local function sha256hex(message)
	local bit = bit32

	local function rrotate(x, n)
		return bit.bor(bit.rshift(x, n), bit.lshift(x, 32 - n))
	end

	local K = {
		0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
		0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
		0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
		0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
		0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
		0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
		0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
		0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
	}

	local bytes = {}
	for i = 1, #message do
		bytes[i] = message:byte(i)
	end
	local bitlen = #bytes * 8
	bytes[#bytes + 1] = 0x80
	while (#bytes % 64) ~= 56 do
		bytes[#bytes + 1] = 0
	end
	bytes[#bytes + 1] = 0
	bytes[#bytes + 1] = 0
	bytes[#bytes + 1] = 0
	bytes[#bytes + 1] = 0
	bytes[#bytes + 1] = bit.band(math.floor(bitlen / 16777216), 0xff)
	bytes[#bytes + 1] = bit.band(math.floor(bitlen / 65536), 0xff)
	bytes[#bytes + 1] = bit.band(math.floor(bitlen / 256), 0xff)
	bytes[#bytes + 1] = bit.band(bitlen, 0xff)

	local h0, h1, h2, h3 = 0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a
	local h4, h5, h6, h7 = 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19

	local w = {}
	for chunk = 1, #bytes, 64 do
		for i = 0, 15 do
			local j = chunk + i * 4
			w[i] = bit.bor(
				bit.lshift(bytes[j], 24),
				bit.bor(bit.lshift(bytes[j + 1], 16), bit.bor(bit.lshift(bytes[j + 2], 8), bytes[j + 3]))
			)
		end
		for i = 16, 63 do
			local s0 = bit.bxor(rrotate(w[i - 15], 7), bit.bxor(rrotate(w[i - 15], 18), bit.rshift(w[i - 15], 3)))
			local s1 = bit.bxor(rrotate(w[i - 2], 17), bit.bxor(rrotate(w[i - 2], 19), bit.rshift(w[i - 2], 10)))
			w[i] = (w[i - 16] + s0 + w[i - 7] + s1) % 4294967296
		end

		local a, b, c, d, e, f, g, h = h0, h1, h2, h3, h4, h5, h6, h7

		for i = 0, 63 do
			local S1 = bit.bxor(rrotate(e, 6), bit.bxor(rrotate(e, 11), rrotate(e, 25)))
			local ch = bit.bxor(bit.band(e, f), bit.band(bit.bnot(e), g))
			local temp1 = (h + S1 + ch + K[i + 1] + w[i]) % 4294967296
			local S0 = bit.bxor(rrotate(a, 2), bit.bxor(rrotate(a, 13), rrotate(a, 22)))
			local maj = bit.bxor(bit.bxor(bit.band(a, b), bit.band(a, c)), bit.band(b, c))
			local temp2 = (S0 + maj) % 4294967296

			h = g
			g = f
			f = e
			e = (d + temp1) % 4294967296
			d = c
			c = b
			b = a
			a = (temp1 + temp2) % 4294967296
		end

		h0 = (h0 + a) % 4294967296
		h1 = (h1 + b) % 4294967296
		h2 = (h2 + c) % 4294967296
		h3 = (h3 + d) % 4294967296
		h4 = (h4 + e) % 4294967296
		h5 = (h5 + f) % 4294967296
		h6 = (h6 + g) % 4294967296
		h7 = (h7 + h) % 4294967296
	end

	local function hex32(v)
		return string.format("%08x", v)
	end
	return hex32(h0) .. hex32(h1) .. hex32(h2) .. hex32(h3)
		.. hex32(h4) .. hex32(h5) .. hex32(h6) .. hex32(h7)
end

