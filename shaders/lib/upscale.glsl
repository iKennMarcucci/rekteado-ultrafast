/* Rekteado UltraFast - upscale.glsl
Upscales the world, drawn at lfxRenderScale of the window, to full size in the final pass.

Catmull-Rom bicubic filter in 5 bilinear taps (sharper than plain bilinear), clamped to the 2x2 source texels around the
pixel so bright edges don't ring or halo (the same idea as FSR 1's EASU), plus an optional unsharp boost that stays
inside that clamp.
*/

vec3 lfx_upscale(sampler2D image, vec2 uv, vec2 sourceSize) {
    vec2 invSize = 1.0 / sourceSize;
    vec2 samplePos = uv * sourceSize;
    vec2 texPos1 = floor(samplePos - 0.5) + 0.5;  // centre of the top-left texel of the 2x2 footprint
    vec2 f = samplePos - texPos1;

    // Catmull-Rom weights
    vec2 w0 = f * (-0.5 + f * (1.0 - 0.5 * f));
    vec2 w1 = 1.0 + f * f * (-2.5 + 1.5 * f);
    vec2 w2 = f * (0.5 + f * (2.0 - 1.5 * f));
    vec2 w3 = f * f * (-0.5 + 0.5 * f);

    // The middle two texels are fetched with one bilinear tap; corners are dropped (5 taps instead of 16).
    vec2 w12 = w1 + w2;
    vec2 texPos0 = (texPos1 - 1.0) * invSize;
    vec2 texPos3 = (texPos1 + 2.0) * invSize;
    vec2 texPos12 = (texPos1 + w2 / w12) * invSize;

    float wTop = w12.x * w0.y;
    float wLeft = w0.x * w12.y;
    float wCentre = w12.x * w12.y;
    float wRight = w3.x * w12.y;
    float wBottom = w12.x * w3.y;

    vec3 result =
        texture2DLod(image, vec2(texPos12.x, texPos0.y), 0.0).rgb * wTop +
        texture2DLod(image, vec2(texPos0.x, texPos12.y), 0.0).rgb * wLeft +
        texture2DLod(image, texPos12, 0.0).rgb * wCentre +
        texture2DLod(image, vec2(texPos3.x, texPos12.y), 0.0).rgb * wRight +
        texture2DLod(image, vec2(texPos12.x, texPos3.y), 0.0).rgb * wBottom;
    result /= (wTop + wLeft + wCentre + wRight + wBottom);

    // Anti-ringing: keep the result within the 2x2 texels it sits between.
    vec2 base = texPos1 * invSize;
    vec3 a = texture2DLod(image, base, 0.0).rgb;
    vec3 b = texture2DLod(image, base + vec2(invSize.x, 0.0), 0.0).rgb;
    vec3 c = texture2DLod(image, base + vec2(0.0, invSize.y), 0.0).rgb;
    vec3 d = texture2DLod(image, base + invSize, 0.0).rgb;
    vec3 lo = min(min(a, b), min(c, d));
    vec3 hi = max(max(a, b), max(c, d));

    if (UPSCALE_SHARPNESS > 0.0) {
        // Push away from the plain bilinear result; the clamp below keeps it free of halos.
        vec3 bilinear = texture2DLod(image, uv, 0.0).rgb;
        result += (result - bilinear) * (UPSCALE_SHARPNESS * 2.0);
    }

    return clamp(result, lo, hi);
}
