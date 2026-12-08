-- align shortcuts
function IpeletByName(name)
   for _, ipelet in pairs(_G.ipelets) do
      if ipelet.name == name then
         return(ipelet)
      end
   end
end

IpeletByName("align").skip = 8.0
-- align top to bottom
shortcuts.ipelet_14_align = "Alt+Shift+T"
-- set skip
shortcuts.ipelet_19_align = "Alt+Shift+S"
-- strut
shortcuts.ipelet_1_strut = "Alt+Shift+R"

shortcuts.ipelet_1_hide = "Alt+Shift+H"
shortcuts.ipelet_1_decorator = "Alt+Shift+D"

shortcuts.close = nil -- Free Ctrl+W
shortcuts.new_view = "Ctrl+W"

-- custom settings
prefs.developer = true
prefs.auto_run_latex = false
prefs.trackpad_scroll.direction.x = -1
prefs.scroll.direction.x = -1
prefs.keyboard = "onboard &"
prefs.styles = { "basic", "kit-colors", "nicecolors" }

-- prefs.external_editor = "emacsclient -c %s"
-- prefs.external_editor = "emacs %s -f TeX-mode"
prefs.external_editor = "emacsclient -c -a '' -e '(progn (find-file \"%s\") (LaTeX-mode))'"

-- Mouse back/forward: previous/next view; with Shift: previous/next page
-- (button8 = back, button9 = forward; replaces Ipe's default button8 = "shredder")
mouse.button8       = function(model) model:action("previous_view") end
mouse.button9       = function(model) model:action("next_view") end
mouse.button8_shift = function(model) model:action("previous_page") end
mouse.button9_shift = function(model) model:action("next_page") end
