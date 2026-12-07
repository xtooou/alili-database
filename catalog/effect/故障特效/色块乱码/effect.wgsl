struct Params { amount: f32, count: f32, speed: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let cell = floor(uv * params.count);
    let t = floor(frame.clip_time * params.speed);
    let n = hash21(cell + vec2<f32>(t, t * 2.0));

    var out_col = c.rgb;
    if (n > 0.93) {
        out_col = vec3<f32>(1.0) - c.rgb;
    } else if (n > 0.86) {
        out_col = c.gbr;
    }

    return vec4<f32>(mix(c.rgb, out_col, params.amount), c.a);
}
