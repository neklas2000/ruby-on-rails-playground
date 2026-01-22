class AppSetting < ApplicationRecord
  enum :language, {
    english: "en",
    german: "de"
  }
  enum :color_mode, {
    light: "light",
    dark: "dark"
  }
  enum :primary_action_position, {
    screen_bottom_right: "bottom_right",
    toolbar_bottom_right: "toolbar_bottom_right"
  }
  enum :snackbar_position, {
    top_left: "top_left",
    top_center: "top_center",
    top_right: "top_right",
    bottom_left: "bottom_left",
    bottom_center: "bottom_center",
    bottom_right: "bottom_right"
  }

  has_one :user
end
