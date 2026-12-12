# Right-click in kitty (kitty.conf): copy the selection to the clipboard and
# clear it, or paste the clipboard when nothing is selected. Like Ghostty's
# right-click-action = copy-or-paste.
from kittens.tui.handler import result_handler


def main(args):
    pass


@result_handler(no_ui=True)
def handle_result(args, answer, target_window_id, boss):
    window = boss.window_id_map.get(target_window_id)
    if window is None:
        return
    if window.has_selection():
        window.copy_to_clipboard()
        window.clear_selection()
    else:
        boss.paste_from_clipboard()
