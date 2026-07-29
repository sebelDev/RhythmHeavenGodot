## Decodes .tex files from Rhythm Heaven Groove
class_name TexDecode extends RefCounted

## I'll say this is absolutely hopeless. Why am i trying to decode TEXTURE FILES instead of SPR FILES when that can already easily be done?
## I should be doing this for SPR files not TEX files.
static func decode_bytes(bytes: PackedByteArray) -> Image:
	
	var read_offset = 0
	
	return null


'''
#include "TextureDecode.hpp"

#include <Macro.hpp>

#include <Error.hpp>

#include <util/bc7decomp.h>
#include <util/bc7enc.h>
#include <util/stb_image_resize2.h>

namespace td {

namespace detail {

static const u32 BPTC_BLOCK_W = 4;
static const u32 BPTC_BLOCK_H = 4;

static inline u32 div_round_up(u32 x, u32 d) {
    return (x + d - 1) / d;
}

} // namespace detail

Buffer decodeBPTC(
    const void *source,
    u32 width, u32 height, u32 depth
) {
    u32 size = width * height * depth * 4;

    Buffer buffer (size);

    u32 readOffset = 0;
    u32 writeOffset = 0;

    u32 w = detail::div_round_up(width, detail::BPTC_BLOCK_W);
    u32 h = detail::div_round_up(height, detail::BPTC_BLOCK_H);

    for (u32 z = 0; z < depth; z++) {
        for (u32 yy = 0; yy < h; yy++) {
            for (u32 xx = 0; xx < w; xx++) {
                u32 pixels[4 * 4];
                bc7decomp::unpack_bc7(
                    reinterpret_cast<const u8 *>(source) + readOffset,
                    reinterpret_cast<bc7decomp::color_rgba *>(pixels)
                );

                u32 *currentPixel = pixels;
                for (u32 y = yy * detail::BPTC_BLOCK_H; y < ((yy + 1) * detail::BPTC_BLOCK_H); y++) {
                    for (u32 x = xx * detail::BPTC_BLOCK_W; x < ((xx + 1) * detail::BPTC_BLOCK_W); x++) {
                        *buffer.data<u32>(writeOffset + ((y * width) + x) * 4) = *currentPixel++;
                    }
                }

                readOffset += 16;
            }
        }

        writeOffset += width * height * 4;
    }

    return buffer;
}

Buffer encodeBPTC(
    const void *source,
    u32 width, u32 height, u32 depth
) {
    bc7enc_compress_block_init();

    bc7enc_compress_block_params encodeParam;
    bc7enc_compress_block_params_init(&encodeParam);

    u32 size = detail::div_round_up(width, detail::BPTC_BLOCK_W) *
               detail::div_round_up(height, detail::BPTC_BLOCK_H) *
               depth * 16;

    Buffer buffer (size);

    u32 readOffset = 0;
    u32 writeOffset = 0;

    u32 w = detail::div_round_up(width, detail::BPTC_BLOCK_W);
    u32 h = detail::div_round_up(height, detail::BPTC_BLOCK_H);

    for (u32 z = 0; z < depth; z++) {
        for (u32 yy = 0; yy < h; yy++) {
            for (u32 xx = 0; xx < w; xx++) {
                u32 pixels[4 * 4];

                u32 *currentPixel = pixels;
                for (u32 y = yy * detail::BPTC_BLOCK_H; y < ((yy + 1) * detail::BPTC_BLOCK_H); y++) {
                    for (u32 x = xx * detail::BPTC_BLOCK_W; x < ((xx + 1) * detail::BPTC_BLOCK_W); x++) {
                        *currentPixel++ = *(u32 *)((u8 *)source + (readOffset + ((y * width) + x) * 4));
                    }
                }

                bc7enc_compress_block(buffer.data(writeOffset), pixels, &encodeParam);
                writeOffset += 16;
            }
        }

        readOffset += width * height * 4;
    }

    return buffer;
}

} // namespace td
'''
