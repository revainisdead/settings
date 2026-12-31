# Kitty runs this for alt+arrow (see kitty.conf): move the bar next to the current
# window in the direction of the arrow. Kitty's own resize_window only knows taller /
# shorter / wider / narrower, which feels backwards in the top and right windows.
#
# The bar on the right / bottom moves. A window at the right / bottom edge
# has no bar there, so the one on its left / top moves instead.

from kittens.tui.handler import result_handler

STEP = 2  # cells or lines per key press

# arrow: (side to look for a neighbor, resize if there is one, resize if not)
ARROWS = {
    'left': ('right', 'narrower', 'wider'),
    'right': ('right', 'wider', 'narrower'),
    'up': ('bottom', 'shorter', 'taller'),
    'down': ('bottom', 'taller', 'shorter'),
}


def main(args):
    pass


@result_handler(no_ui=True)
def handle_result(args, answer, target_window_id, boss):
    tab = boss.active_tab
    if tab is None:
        return
    side, with_neighbor, at_edge = ARROWS[args[1]]
    has_neighbor = tab.neighboring_group_id(side) is not None
    tab.resize_window(with_neighbor if has_neighbor else at_edge, STEP)
