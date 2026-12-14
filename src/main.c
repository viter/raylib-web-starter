#include "raylib.h"
#include <emscripten/emscripten.h>

static Vector2 pos = {400, 225};

static void UpdateDrawFrame(void) {
  if (IsKeyDown(KEY_RIGHT))
    pos.x += 4;
  if (IsKeyDown(KEY_LEFT))
    pos.x -= 4;
  if (IsKeyDown(KEY_DOWN))
    pos.y += 4;
  if (IsKeyDown(KEY_UP))
    pos.y -= 4;
  if (IsMouseButtonDown(MOUSE_BUTTON_LEFT))
    pos = GetMousePosition();

  BeginDrawing();
  ClearBackground(RAYWHITE);
  DrawText("Arrow keys or mouse move the circle", 20, 20, 20, DARKGRAY);
  DrawCircleV(pos, 20, GREEN);
  DrawFPS(700, 20);
  EndDrawing();
}

int main(void) {
  InitWindow(800, 450, "raylib web test");
  emscripten_set_main_loop(UpdateDrawFrame, 0, 1);
  CloseWindow();
  return 0;
}
