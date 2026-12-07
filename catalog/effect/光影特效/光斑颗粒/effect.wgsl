struct Params { amount: f32, size: f32, speed: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);

    var acc = 0.0;
    for (var i = 0; i < 16; i = i + 1) {
        let fi = f32(i);
        let seed = vec2<f32>(fi * 3.7, fi * 1.9);
        let x = hash21(seed);
        let y = fract(hash21(seed + vec2<f32>(11.0, 0.0)) + frame.clip_time * params.speed);

        let d = length((uv - vec2<f32>(x, y)) * vec2<f32>(frame.size.x / max(frame.size.y, 1.0), 1.0));
        acc = acc + smoothstep(params.size * 0.012, 0.0, d);
    }

    return vec4<f32>(c.rgb + vec3<f32>(1.0, 0.93, 0.8) * min(acc, 1.0) * params.amount * 0.5, c.a);
}
