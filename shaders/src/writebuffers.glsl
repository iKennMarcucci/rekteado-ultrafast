#if defined GBUFFER_ENTITIES || defined GBUFFER_ENTITIES_GLOW || defined GBUFFER_BLOCK || defined GBUFFER_BLOCK_TRANSLUCENT || defined GBUFFER_TEXTURED || defined GBUFFER_HAND || defined GBUFFER_HAND_WATER || defined GBUFFER_ARMOR_GLINT || defined GBUFFER_SPIDEREYES || defined GBUFFER_WEATHER || defined GBUFFER_PARTICLES || defined GBUFFER_PARTICLES_TRANSLUCENT
    #if defined GBUFFER_ENTITIES && MC_VERSION >= 260000
        /* DRAWBUFFERS:142 */
        blockColor = clamp(blockColor, vec4(0.0), vec4(vec3(50.0), 1.0));
        gl_FragData[0] = blockColor;
        // Text writes alpha 0 here: it blends to nothing, so name tags stay out of the reflection buffer (gaux1).
        gl_FragData[1] = lfx_isText ? vec4(blockColor.rgb, 0.0) : blockColor;
        gl_FragData[2] = lfx_isText ? vec4(0.8) : vec4(1.0);  // text marked 0.8: deferred keeps it out of reflections too
    #else
        /* DRAWBUFFERS:12 */
        blockColor = clamp(blockColor, vec4(0.0), vec4(vec3(50.0), 1.0));
        gl_FragData[0] = blockColor;
        // Sign text marks 0.8 instead of 1.0 (still an object for selective TAA/FXAA); deferred keeps it out of reflections.
        gl_FragData[1] = lfx_isText ? vec4(0.8) : vec4(1.0);
    #endif
#elif defined GBUFFER_WATER
    /* DRAWBUFFERS:12 */
    gl_FragData[0] = blockColor;
    gl_FragData[1] = vec4(0.0);
#elif (defined SPECIAL_TRANS && MC_VERSION >= 11300)
    /* DRAWBUFFERS:1 */
    gl_FragData[0] = blockColor;
#elif defined SET_FOG_COLOR
    /* DRAWBUFFERS:17 */
    blockColor = clamp(blockColor, vec3(0.0), vec3(50.0));
    gl_FragData[0] = vec4(blockColor,1.0);
    gl_FragData[1] = vec4(blockColor,1.0);
    // colortex2 is the selective-TAA entity mask. Prepare is a full-screen pass,
    // so clear it here before entity/hand programs mark their pixels.
    // gl_FragData[2] = vec4(0.0);
#elif MC_VERSION < 11604 && defined GBUFFER_SKYBASIC
    /* DRAWBUFFERS:17 */
    blockColor = clamp(blockColor,vec4(0.0),vec4(vec3(50.0),1.0));
    gl_FragData[0]=blockColor; gl_FragData[1]=blockColor;
#else
    /* DRAWBUFFERS:1 */
    blockColor=clamp(blockColor,vec4(0.0),vec4(vec3(50.0),1.0));
    gl_FragData[0]=blockColor;
#endif
