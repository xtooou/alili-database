struct Params { soft: f32 }

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    let spread = sin(progress * 3.14159) * 0.05;
    var acc = vec4<f32>(0.0);
    for (var i = 0; i < 9; i = i + 1) {
        let t = (f32(i) / 8.0) - 0.5;
        acc = acc + from_at(clamp(uv + vec2<f32>(t * spread, 0.0), vec2<f32>(0.0), vec2<f32>(1.0)));
    }
    let blurred = acc / 9.0;
    return mix(blurred, to_at(uv), smoothstep(0.0, 1.0, progress));
}
