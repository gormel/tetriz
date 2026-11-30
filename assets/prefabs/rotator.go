components {
  id: "input"
  component: "/input/input.script"
}
embedded_components {
  id: "sprite"
  type: "sprite"
  data: "default_animation: \"rotate_brown_64x64\"\n"
  "material: \"/builtins/materials/sprite.material\"\n"
  "textures {\n"
  "  sampler: \"texture_sampler\"\n"
  "  texture: \"/main/main.atlas\"\n"
  "}\n"
  ""
}
embedded_components {
  id: "count_text"
  type: "label"
  data: "size {\n"
  "  x: 32.0\n"
  "  y: 32.0\n"
  "}\n"
  "color {\n"
  "  x: 0.5019608\n"
  "  y: 0.0\n"
  "  z: 0.0\n"
  "}\n"
  "outline {\n"
  "  x: 1.0\n"
  "  y: 1.0\n"
  "  z: 1.0\n"
  "}\n"
  "text: \"16\"\n"
  "font: \"/assets/fonts/scene_counter.font\"\n"
  "material: \"/builtins/fonts/font-vector.material\"\n"
  ""
  position {
    x: 32.0
    y: -32.0
  }
}
