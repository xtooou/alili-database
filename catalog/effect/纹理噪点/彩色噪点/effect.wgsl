struct Params { amount: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let p = floor(uv * frame.size / 2.0);

    let r = hash21(p + vec2<f32>(0.0, 0.0)) - 0.5;
    let g = hash21(p + vec2<f32>(37.0, 11.0)) - 0.5;
    let b = hash21(p + vec2<f32>(71.0, 53.0)) - 0.5;

    let n = vec3<f32>(r, g, b) * params.amount * 0.3;
    return vec4<f32>(c.rgb + n, c.a);
}
