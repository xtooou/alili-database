struct Params { amount: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let p = floor(uv * frame.size / 3.0);
    let n = hash21(p) * 0.6 + hash21(p * 3.1) * 0.4;

    let fibre = (n - 0.5) * params.amount * 0.18;
    let tint = vec3<f32>(0.06, 0.04, 0.0) * params.amount;

    return vec4<f32>(c.rgb * (1.0 + fibre) + tint * (1.0 - c.rgb), c.a);
}
