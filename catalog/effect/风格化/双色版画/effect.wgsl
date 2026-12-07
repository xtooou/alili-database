struct Params { amount: f32, hue: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let l = luma(c.rgb);

    let dark = vec3<f32>(0.12, 0.08, 0.14);
    let light = vec3<f32>(
        0.5 + 0.5 * sin(params.hue * 6.2832),
        0.5 + 0.5 * sin(params.hue * 6.2832 + 2.094),
        0.5 + 0.5 * sin(params.hue * 6.2832 + 4.188),
    );

    let printed = mix(dark, light, smoothstep(0.25, 0.75, l));
    return vec4<f32>(mix(c.rgb, printed, params.amount), c.a);
}
