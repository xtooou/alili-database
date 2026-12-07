// 只做查表，两端之外的颜色原样延长；强度由宿主按 intensity 混合。
fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    return vec4<f32>(look(c.rgb), c.a);
}
