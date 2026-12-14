components {
  id: "input"
  component: "/input/input.script"
}
components {
  id: "entity_link"
  component: "/main/entity_link.script"
}
embedded_components {
  id: "sprite"
  type: "sprite"
  data: "default_animation: \"spawner_bg_180x180\"\n"
  "material: \"/builtins/materials/sprite.material\"\n"
  "size {\n"
  "  x: 180.0\n"
  "  y: 180.0\n"
  "}\n"
  "textures {\n"
  "  sampler: \"texture_sampler\"\n"
  "  texture: \"/main/main.atlas\"\n"
  "}\n"
  ""
}
